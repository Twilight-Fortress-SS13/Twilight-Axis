#define TA_LOCKPICK_RANGE 180
#define TA_LOCKPICK_DAMAGE 1
#define TA_LOCKPICK_BASE_ATTEMPTS 10
#define TA_LOCKPICK_FAIL_VOLUME 15
#define TA_LOCKPICK_ATTEMPT_DELAY (0.6 SECONDS)
#define TA_LOCKPICK_ICON 'modular_twilight_axis/icons/ui/lockpick.dmi'

GLOBAL_LIST_INIT(ta_lockpick_window_pct, list(0.20, 0.10, 0.05, 0.03))

/obj/structure
	var/ta_lock_sweet_spot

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

/proc/ta_lockpick_start(obj/item/pick, mob/living/user, obj/structure/target, difficulty = 1, needs_dagger = FALSE)
	if(!ta_is_lockpick(pick) || !istype(user) || !target || !user.client)
		return FALSE
	if(needs_dagger && !ta_lockpick_has_dagger(user))
		to_chat(user, span_warning("I need a dagger in my mouth or other hand to pry this open."))
		return TRUE
	qdel(user.ta_lockpick_session)
	ta_lockpick_log(user, target, "is attempting to lockpick")
	var/datum/ta_lockpick_session/session = new(user, target, pick, difficulty, needs_dagger)
	session.ui_interact(user)
	return TRUE

/datum/ta_lockpick_session
	var/mob/living/user
	var/obj/structure/target
	var/obj/item/pick
	var/tier
	var/needs_dagger
	var/half_window
	var/hint_zone
	var/pick_damage
	var/silent
	var/next_attempt = 0
	var/last_turn = 0
	var/last_dir = 0
	var/attempt_id = 0
	var/finished = FALSE

/datum/ta_lockpick_session/New(mob/living/user, obj/structure/target, obj/item/pick, difficulty, needs_dagger)
	. = ..()
	src.user = user
	src.target = target
	src.pick = pick
	src.needs_dagger = needs_dagger
	user.ta_lockpick_session = src
	tier = ta_lockpick_tier(difficulty)
	var/skill = user.get_skill_level(/datum/skill/misc/lockpicking)
	half_window = max(TA_LOCKPICK_RANGE * GLOB.ta_lockpick_window_pct[tier] * (1 + skill * 0.1) / 2, 1)
	hint_zone = 10 + skill * 5
	pick_damage = TA_LOCKPICK_DAMAGE * TA_LOCKPICK_BASE_ATTEMPTS / (TA_LOCKPICK_BASE_ATTEMPTS + skill)
	var/datum/status_effect/buff/matthios_vision/gilded = user.has_status_effect(/datum/status_effect/buff/matthios_vision)
	if(gilded)
		pick_damage *= gilded.lockpick_damage_mult
	silent = HAS_TRAIT(user, TRAIT_SILENT_LOCKPICK)
	if(isnull(target.ta_lock_sweet_spot))
		target.ta_lock_sweet_spot = rand(0, TA_LOCKPICK_RANGE)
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
	if(finished || user != src.user || user.incapacitated() || !user.Adjacent(target) || user.get_active_held_item() != pick)
		return UI_CLOSE
	if(needs_dagger && !ta_lockpick_has_dagger(user))
		return UI_CLOSE
	return UI_INTERACTIVE

/datum/ta_lockpick_session/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "LockpickMinigame", "Lockpicking")
		ui.open()

/datum/ta_lockpick_session/ui_close(mob/user)
	. = ..()
	if(!QDELETED(src))
		qdel(src)

/datum/ta_lockpick_session/ui_data(mob/user)
	return list(
		"icon" = "[TA_LOCKPICK_ICON]",
		"tier" = tier,
		"pick_integrity" = pick.max_integrity ? round(pick.obj_integrity / pick.max_integrity * 100) : 100,
		"last_turn" = last_turn,
		"last_dir" = last_dir,
		"attempt_id" = attempt_id,
		"cooldown" = TA_LOCKPICK_ATTEMPT_DELAY * 100,
	)

/datum/ta_lockpick_session/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || action != "turn" || world.time < next_attempt)
		return
	var/angle = text2num("[params["angle"]]")
	if(isnull(angle))
		return
	next_attempt = world.time + TA_LOCKPICK_ATTEMPT_DELAY
	attempt(clamp(angle, 0, TA_LOCKPICK_RANGE))
	return TRUE

/datum/ta_lockpick_session/proc/attempt(angle)
	var/sweet = target.ta_lock_sweet_spot
	var/distance = abs(angle - sweet)
	attempt_id++
	if(distance <= half_window)
		succeed()
		return
	last_turn = clamp(1 - (distance - half_window) / hint_zone, 0, 0.9)
	last_dir = sweet < angle ? -1 : 1
	playsound(target, 'sound/items/pickbad.ogg', silent ? 2 : TA_LOCKPICK_FAIL_VOLUME, TRUE)
	to_chat(user, span_warning("Clack."))
	if(user.mind)
		add_sleep_experience(user, /datum/skill/misc/lockpicking, user.STAINT / 4)
	SStgui.update_uis(src)
	pick.take_damage(pick_damage, BRUTE, "blunt")

/datum/ta_lockpick_session/proc/succeed()
	finished = TRUE
	playsound(target, pick('sound/items/pickgood1.ogg', 'sound/items/pickgood2.ogg'), silent ? 2 : 5, TRUE)
	to_chat(user, span_deadsay("The locking mechanism gives."))
	if(user.mind)
		add_sleep_experience(user, /datum/skill/misc/lockpicking, user.STAINT / 2)
	record_featured_stat(FEATURED_STATS_CRIMINALS, user)
	record_round_statistic(STATS_LOCKS_PICKED)
	target.ta_lock_sweet_spot = null
	target.ta_lockpick_success(user)
	var/obj/item/used_pick = pick
	qdel(src)
	if(istype(used_pick, /obj/item/melee/touch_attack/lesserknock))
		qdel(used_pick)

/obj/item/melee/touch_attack/lesserknock/afterattack(atom/target, mob/user, proximity)
	var/mob/living/L = user
	if(istype(L) && L.ta_lockpick_session?.pick == src)
		return
	return ..()

/obj/structure/proc/ta_lockpick_success(mob/user)
	return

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
		ta_lockpick_start(W, user, src, ta_lockpick_difficulty, TRUE)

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
