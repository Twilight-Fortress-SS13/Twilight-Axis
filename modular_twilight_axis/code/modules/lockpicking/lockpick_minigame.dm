#define TA_LOCKPICK_RANGE 180
#define TA_LOCKPICK_DAMAGE 1
#define TA_LOCKPICK_BASE_ATTEMPTS 10
#define TA_LOCKPICK_FAIL_VOLUME 15
#define TA_LOCKPICK_ATTEMPT_DELAY (0.6 SECONDS)
#define TA_LOCKPICK_ICON 'modular_twilight_axis/icons/ui/lockpick.dmi'
#define TA_LOCKPICK_CONTROL "ta_lockpick_browser"
#define TA_LOCKPICK_SIZE 240
#define TA_LOCKPICK_EXP_COOLDOWN (3 SECONDS)

GLOBAL_LIST_INIT(ta_lockpick_window_pct, list(0.15, 0.08, 0.04, 0.02))
GLOBAL_LIST_INIT(ta_lockpick_tier_skill, list(SKILL_LEVEL_NONE, SKILL_LEVEL_APPRENTICE, SKILL_LEVEL_EXPERT, SKILL_LEVEL_MASTER))

/obj/structure
	var/list/ta_lock_sweet_spots

/mob/living
	var/datum/ta_lockpick_session/ta_lockpick_session

/datum/status_effect/buff/matthios_vision
	var/lockpick_damage_mult = 0.5

/proc/ta_lockpick_tier(difficulty)
	if(difficulty <= 1)
		return 1
	if(difficulty < 1.8)
		return 2
	if(difficulty < 3)
		return 3
	return 4

/proc/ta_is_lockpick(obj/item/I)
	return istype(I, /obj/item/lockpick) || istype(I, /obj/item/melee/touch_attack/lesserknock)

/proc/ta_lockpick_pick_style(obj/item/I)
	if(istype(I, /obj/item/melee/touch_attack/lesserknock))
		return "spectral_pick"
	if(istype(I, /obj/item/lockpick/goldpin/silver))
		return "pick_silverpin"
	if(istype(I, /obj/item/lockpick/goldpin))
		return "pick_goldpin"
	return "pick"

/proc/ta_lockpick_has_dagger(mob/living/user)
	for(var/obj/item/I in user.held_items + user.get_item_by_slot(SLOT_MOUTH))
		if(istype(I, /obj/item/rogueweapon/huntingknife/idagger))
			return TRUE
	return FALSE

/proc/ta_lockpick_log(mob/user, atom/target, action)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	var/text = "[H.real_name]([key_name(user)]) [action] [target.name] at X:[target.x] Y:[target.y] Z:[target.z] in area: [get_area(target)]"
	message_admins("[text] [ADMIN_JMP(target)]")
	log_admin(text)

/proc/ta_lockpick_start(obj/item/pick, mob/living/user, obj/structure/target, difficulty = 1)
	if(!ta_is_lockpick(pick) || !istype(user) || !target || !user.client)
		return FALSE
	if(!ta_lockpick_has_dagger(user))
		to_chat(user, span_warning("I need a dagger in my mouth or other hand to hold the lock."))
		return TRUE
	if(user.get_skill_level(/datum/skill/misc/lockpicking) < GLOB.ta_lockpick_tier_skill[ta_lockpick_tier(difficulty)])
		to_chat(user, span_warning("I don't know how to handle such a complex lock."))
		return TRUE
	if(pick.picklvl <= 0 || (ta_lockpick_tier(difficulty) > 2 && pick.picklvl < 1))
		to_chat(user, span_warning("My lockpick is too poor to handle this lock."))
		playsound(target, 'sound/items/pickbad.ogg', HAS_TRAIT(user, TRAIT_SILENT_LOCKPICK) ? 2 : TA_LOCKPICK_FAIL_VOLUME, TRUE)
		pick.take_damage(TA_LOCKPICK_DAMAGE, BRUTE, "blunt")
		return TRUE
	if(!target.ta_lockpick_state())
		return TRUE
	qdel(user.ta_lockpick_session)
	ta_lockpick_log(user, target, "is attempting to lockpick")
	var/datum/ta_lockpick_session/session = new(user, target, pick, difficulty)
	session.ui_interact(user)
	return TRUE

/datum/ta_lockpick_session
	var/mob/living/user
	var/obj/structure/target
	var/obj/item/pick
	var/tier
	var/half_window
	var/hint_zone
	var/pick_damage
	var/silent
	var/next_attempt = 0
	var/next_exp = 0
	var/pins_set = 0
	var/interrupted = FALSE
	var/last_turn = 0
	var/last_dir = 0
	var/pin_tilt = 0
	var/attempt_id = 0
	var/finished = FALSE

/datum/ta_lockpick_session/New(mob/living/user, obj/structure/target, obj/item/pick, difficulty)
	. = ..()
	src.user = user
	src.target = target
	src.pick = pick
	user.ta_lockpick_session = src
	tier = ta_lockpick_tier(difficulty)
	var/skill = user.get_skill_level(/datum/skill/misc/lockpicking)
	var/per_bonus = clamp(user.STAPER - 10, -5, 10)
	var/strength = target.ta_lockpick_strength()
	half_window = TA_LOCKPICK_RANGE * GLOB.ta_lockpick_window_pct[tier] * (1 + skill * 0.1) / 2
	half_window *= (1 + per_bonus * 0.02) * max(pick.picklvl, 0.5) * 200 / (100 + strength)
	half_window = max(half_window, 1)
	hint_zone = max(10 + skill * 5 + per_bonus, 5)
	pick_damage = TA_LOCKPICK_DAMAGE * TA_LOCKPICK_BASE_ATTEMPTS / (TA_LOCKPICK_BASE_ATTEMPTS + skill)
	var/datum/status_effect/buff/matthios_vision/gilded = user.has_status_effect(/datum/status_effect/buff/matthios_vision)
	if(gilded)
		pick_damage *= gilded.lockpick_damage_mult
	silent = HAS_TRAIT(user, TRAIT_SILENT_LOCKPICK)
	var/pins = tier >= 4 ? 3 : target.ta_lockpick_pins()
	if(length(target.ta_lock_sweet_spots) != pins)
		target.ta_lock_sweet_spots = list()
		for(var/i in 1 to pins)
			target.ta_lock_sweet_spots += rand(0, TA_LOCKPICK_RANGE)
	for(var/datum/D as anything in list(user, target, pick))
		RegisterSignal(D, COMSIG_PARENT_QDELETING, PROC_REF(on_qdel))

/datum/ta_lockpick_session/Destroy()
	for(var/datum/D in list(user, target, pick))
		UnregisterSignal(D, COMSIG_PARENT_QDELETING)
	if(user?.ta_lockpick_session == src)
		user.ta_lockpick_session = null
	SStgui.close_uis(src)
	user = null
	target = null
	pick = null
	return ..()

/datum/ta_lockpick_session/proc/on_qdel(datum/source)
	SIGNAL_HANDLER
	if(source == pick && !finished)
		to_chat(user, span_warning("My lockpick snaps!"))
	qdel(src)

/datum/ta_lockpick_session/ui_state(mob/user)
	return GLOB.always_state

/datum/ta_lockpick_session/ui_status(mob/user, datum/ui_state/state)
	if(!finished && !interrupted && !target.ta_lockpick_state())
		interrupted = TRUE
		to_chat(src.user, span_warning("It swings open under my pick."))
	if(interrupted || finished || user != src.user || user.incapacitated() || !user.Adjacent(target) || user.get_active_held_item() != pick || !ta_lockpick_has_dagger(user))
		return UI_CLOSE
	return UI_INTERACTIVE

/datum/ta_lockpick_session/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new /datum/tgui/ta_lockpick(user, src, "LockpickMinigame", "Lockpicking")
		ui.open()

/datum/tgui/ta_lockpick/open()
	if(!user.client || window)
		return FALSE
	process_status()
	if(status < UI_UPDATE)
		return FALSE
	var/client/C = user.client
	var/list/map_size = splittext(winget(C, "mapwindow.map", "size"), "x")
	var/x = max(round((text2num(map_size[1]) - TA_LOCKPICK_SIZE) / 2), 0)
	var/y = max(round((text2num(map_size[2]) - TA_LOCKPICK_SIZE) / 2), 0)
	winset(C, TA_LOCKPICK_CONTROL, "parent=mapwindow;type=browser;pos=[x],[y];size=[TA_LOCKPICK_SIZE]x[TA_LOCKPICK_SIZE];anchor1=50,50;anchor2=none;auto-format=false;inner-background-color=transparent;is-visible=true")
	window = C.tgui_windows[TA_LOCKPICK_CONTROL] || new /datum/tgui_window(C, TA_LOCKPICK_CONTROL)
	opened_at = world.time
	window.acquire_lock(src)
	window.initialize(strict_mode = TRUE, assets = list(get_asset_datum(/datum/asset/simple/tgui)))
	send_assets()
	window.send_message("update", get_payload(with_data = TRUE, with_static_data = TRUE))
	SStgui.on_open(src)
	return TRUE

/datum/tgui/ta_lockpick/close(can_be_suspended = TRUE)
	var/client/C = user?.client
	. = ..(FALSE)
	if(C)
		winset(C, TA_LOCKPICK_CONTROL, "parent=none")
		winset(C, "mapwindow.map", "focus=true")

/datum/ta_lockpick_session/ui_close(mob/user)
	. = ..()
	if(!QDELETED(src))
		qdel(src)

/datum/ta_lockpick_session/ui_data(mob/user)
	return list(
		"icon" = "[TA_LOCKPICK_ICON]",
		"tier" = tier,
		"pick_style" = ta_lockpick_pick_style(pick),
		"pick_integrity" = pick.max_integrity ? round(pick.obj_integrity / pick.max_integrity * 100) : 100,
		"last_turn" = last_turn,
		"last_dir" = last_dir,
		"attempt_id" = attempt_id,
		"pins" = length(target.ta_lock_sweet_spots),
		"pins_set" = pins_set,
		"pin_tilt" = pin_tilt,
		"cooldown" = TA_LOCKPICK_ATTEMPT_DELAY * 100,
	)

/datum/ta_lockpick_session/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(action == "close")
		qdel(src)
		return TRUE
	if(action != "turn" || world.time < next_attempt || interrupted || !target.ta_lockpick_state())
		return
	var/angle = text2num("[params["angle"]]")
	if(isnull(angle))
		return
	next_attempt = world.time + TA_LOCKPICK_ATTEMPT_DELAY
	attempt(clamp(angle, 0, TA_LOCKPICK_RANGE))
	return TRUE

/datum/ta_lockpick_session/proc/attempt(angle)
	var/sweet = target.ta_lock_sweet_spots[pins_set + 1]
	var/distance = abs(angle - sweet)
	attempt_id++
	if(distance <= half_window)
		pins_set++
		if(pins_set >= length(target.ta_lock_sweet_spots))
			succeed()
			return
		last_turn = 0
		last_dir = 0
		pin_tilt = target.ta_lock_sweet_spots[pins_set + 1] < angle ? -1 : 1
		playsound(target, pick('sound/items/pickgood1.ogg', 'sound/items/pickgood2.ogg'), silent ? 2 : 5, TRUE)
		to_chat(user, span_warning("Click..."))
		give_exp(user.STAINT / 4)
		SStgui.update_uis(src)
		return
	last_turn = clamp(1 - (distance - half_window) / hint_zone, 0, 0.9)
	last_dir = sweet < angle ? -1 : 1
	playsound(target, 'sound/items/pickbad.ogg', silent ? 2 : TA_LOCKPICK_FAIL_VOLUME, TRUE)
	to_chat(user, span_warning("Clack."))
	if(world.time >= next_exp)
		next_exp = world.time + TA_LOCKPICK_EXP_COOLDOWN
		give_exp(user.STAINT / 8)
	SStgui.update_uis(src)
	pick.take_damage(pick_damage, BRUTE, "blunt")

/datum/ta_lockpick_session/proc/succeed()
	finished = TRUE
	playsound(target, pick('sound/items/pickgood1.ogg', 'sound/items/pickgood2.ogg'), silent ? 2 : 5, TRUE)
	to_chat(user, span_deadsay("The locking mechanism gives."))
	give_exp(user.STAINT / 2)
	record_featured_stat(FEATURED_STATS_CRIMINALS, user)
	record_round_statistic(STATS_LOCKS_PICKED)
	target.ta_lock_sweet_spots = null
	target.ta_lockpick_success(user)
	var/obj/item/used_pick = pick
	qdel(src)
	if(istype(used_pick, /obj/item/melee/touch_attack/lesserknock))
		qdel(used_pick)

/datum/ta_lockpick_session/proc/give_exp(amount)
	if(user.mind)
		add_sleep_experience(user, /datum/skill/misc/lockpicking, amount)

/obj/item/melee/touch_attack/lesserknock/afterattack(atom/target, mob/user, proximity)
	var/mob/living/L = user
	if(istype(L) && L.ta_lockpick_session?.pick == src)
		return
	return ..()

/obj/structure/proc/ta_lockpick_success(mob/user)
	return

/obj/structure/proc/ta_lockpick_state()
	return FALSE

/obj/structure/proc/ta_lockpick_strength()
	return 100

/obj/structure/proc/ta_lockpick_pins()
	return max(round(ta_lockpick_strength() / 100), 1)

/obj/structure/mineral_door/ta_lockpick_state()
	if(door_opened || isSwitchingStates || lockbroken || !keylock)
		return FALSE
	return TRUE

/obj/structure/mineral_door/ta_lockpick_strength()
	return lock_strength

/obj/structure/mineral_door/ta_lockpick_success(mob/user)
	ta_lockpick_log(user, src, "successfully lockpicked ([locked ? "unlocked" : "locked"])")
	if(ishuman(user))
		var/obj/effect/track/structure/new_track = SStracks.get_track(/obj/effect/track/structure, get_turf(src))
		new_track.handle_creation(user)
	lock_toggle(user, 0)

/obj/structure/closet
	var/ta_lockpick_difficulty = 1.5

/obj/structure/closet/ta_lockpick_success(mob/user)
	togglelock(user)

/obj/structure/closet/ta_lockpick_state()
	if(opened || obj_broken || !keylock)
		return FALSE
	return TRUE

/obj/structure/closet/ta_lockpick_strength()
	return lock_strength

/obj/structure/roguewindow/openclose
	var/ta_lockpick_difficulty = 1.8

/obj/structure/roguewindow/openclose/reinforced
	ta_lockpick_difficulty = 3

/obj/structure/roguewindow/openclose/attackby(obj/item/W, mob/user, params)
	if(!ta_is_lockpick(W) || !isliving(user))
		return ..()
	. = TRUE
	if(brokenstate)
		to_chat(user, span_warning("It's broken, there is nothing to pick."))
	else if(climbable)
		to_chat(user, span_warning("It's already open."))
	else if(get_dir(src, user) == lockdir)
		to_chat(user, span_warning("I can simply open it from this side."))
	else
		ta_lockpick_start(W, user, src, ta_lockpick_difficulty)

/obj/structure/roguewindow/openclose/ta_lockpick_pins()
	return 2

/obj/structure/roguewindow/openclose/ta_lockpick_state()
	if(brokenstate || climbable)
		return FALSE
	return TRUE

/obj/structure/roguewindow/openclose/ta_lockpick_success(mob/user)
	if(brokenstate || climbable)
		return
	ta_lockpick_log(user, src, "pried open")
	open_up(user)

#undef TA_LOCKPICK_RANGE
#undef TA_LOCKPICK_DAMAGE
#undef TA_LOCKPICK_BASE_ATTEMPTS
#undef TA_LOCKPICK_FAIL_VOLUME
#undef TA_LOCKPICK_ATTEMPT_DELAY
#undef TA_LOCKPICK_ICON
#undef TA_LOCKPICK_CONTROL
#undef TA_LOCKPICK_SIZE
#undef TA_LOCKPICK_EXP_COOLDOWN
