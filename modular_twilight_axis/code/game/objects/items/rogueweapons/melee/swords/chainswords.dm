/datum/looping_sound/chainsword_idle
	mid_sounds = list(CHAINSWORD_SOUND_IDLE)
	mid_length = 18 SECONDS
	volume = 40
	extra_range = -2
	ignore_walls = FALSE

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword
	name = "\"Eviscerator\""
	desc = "Otavan artificers and Psydonian zealots, toiling as one to forge a blade that does not cut, but devours. \
	A chain of serrated silver teeth girds its length, driven by a furnace-heart that must be fed coal like a starving hound; \
	Saint Malum's craft gives it voice, and the Orders give it purpose. Let its roar be the last hymn the inhumen ever hear."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/swords64.dmi'
	icon_state = "psychainsword"
	force = 12
	force_wielded = 25
	wbalance = WBALANCE_HEAVY
	max_integrity = 350
	special = /datum/special_intent/ta_melee/chainsword_grind

	var/current_charge = 600
	var/max_stored_charge = 600
	var/charge_per_source = 100
	var/charge_per_prime = 200
	var/idle_charge_cost = 1
	var/swing_charge_cost = 2
	var/hit_charge_cost = 5
	var/special_charge_cost = 20
	var/engine_running = FALSE
	var/running_force = 20
	var/running_force_wielded = 35
	var/list/running_gripped_intents = list(/datum/intent/sword/cut/zwei/greatsword/chainsword, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/cleave/greatsword, /datum/intent/rend)

	var/list/silent_gripped_intents
	var/list/silent_swingsound
	var/list/silent_parrysound
	var/datum/special_intent/silent_special

	var/static/list/silent_blocked_stances = list(
		/datum/rmb_intent/strong,
		/datum/rmb_intent/swift,
	)

	var/datum/looping_sound/chainsword_idle/engine_loop
	var/rev_up_length = 1 SECONDS
	var/rev_up_timer

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/getonmobprop(tag)
	. = ..()
	if(tag == "altgrip" && .)
		return .
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -6,"sy" = 6,"nx" = 6,"ny" = 7,"wx" = 0,"wy" = 5,"ex" = -1,"ey" = 7,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -50,"sturn" = 40,"wturn" = 50,"eturn" = -50,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 9,"sy" = -4,"nx" = -7,"ny" = 1,"wx" = -9,"wy" = 2,"ex" = 10,"ey" = 2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 5,"sturn" = -190,"wturn" = -170,"eturn" = -10,"nflip" = 8,"sflip" = 8,"wflip" = 1,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)
			if("altgrip")
				return list("shrink" = 0.6,"sx" = 4,"sy" = 0,"nx" = -7,"ny" = 1,"wx" = -8,"wy" = 0,"ex" = 8,"ey" = -1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -135,"sturn" = -35,"wturn" = 45,"eturn" = 145,"nflip" = 8,"sflip" = 8,"wflip" = 1,"eflip" = 0)
			if("onback")
				return list("shrink" = 0.6,"sx" = -1,"sy" = 1,"nx" = 0,"ny" = 1,"wx" = 2,"wy" = 0,"ex" = 0,"ey" = 0,"nturn" = 0,"sturn" = 0,"wturn" = 70,"eturn" = 15,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/Initialize(mapload)
	. = ..()
	silent_gripped_intents = gripped_intents
	silent_swingsound = swingsound
	silent_parrysound = parrysound
	silent_special = special
	special = null
	engine_loop = new(src, FALSE)
	RegisterSignal(src, COMSIG_ITEM_ATTACK_SUCCESS, PROC_REF(on_attack_success))

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/Destroy()
	STOP_PROCESSING(SSobj, src)
	deltimer(rev_up_timer)
	UnregisterSignal(src, COMSIG_ITEM_ATTACK_SUCCESS)
	QDEL_NULL(engine_loop)
	if(isdatum(silent_special))
		QDEL_NULL(silent_special)
	return ..()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/examine(mob/user)
	. = ..()
	if(current_charge)
		. += span_info("The furnace-heart holds [current_charge] of [max_stored_charge] measures of coal.")
	else
		. += span_warning("The furnace-heart is cold and empty.")
	if(engine_running)
		. += span_warning("The chain is running.")

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Middle-click it in hand to start or stop the engine.")
	. += span_info("Feed it coal dust (+[charge_per_source]) or fire dust (+[charge_per_prime]).")
	. += span_info("The running engine burns [idle_charge_cost] every two seconds, [swing_charge_cost] per swing, [hit_charge_cost] per hit and [special_charge_cost] per Special.")
	. += span_info("Its Special can only be used while the chain is running.")
	. += span_info("A silent chain hits weaker, is heavy, cannot rend and cannot be fought with in the strong or swift stance.")

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/MiddleClick(mob/user, params)
	if(!isliving(user) || !user.is_holding(src))
		return ..()
	if(engine_running)
		to_chat(user, span_notice("I let go of the throttle and [src] falls silent."))
		stop_engine(user)
		return TRUE
	try_start_engine(user)
	return TRUE

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/attackby(obj/item/I, mob/living/user, params)
	if(istype(I, /obj/item/alch/coaldust))
		add_charge(I, user, charge_per_source)
		return TRUE
	if(istype(I, /obj/item/alch/firedust))
		add_charge(I, user, charge_per_prime)
		return TRUE
	return ..()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/add_charge(obj/item/fuel_item, mob/living/user, amount)
	user.changeNext_move(CLICK_CD_FAST)
	// Sparks fly on every attempt, as with the drill.
	var/datum/effect_system/spark_spread/sparks = new()
	sparks.set_up(1, 1, get_turf(src))
	sparks.start()
	if(max_stored_charge - current_charge < charge_per_source)
		to_chat(user, span_warning("The furnace-heart of [src] is already full."))
		playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
		shake_camera(user, 1, 1)
		return
	current_charge = min(current_charge + amount, max_stored_charge)
	to_chat(user, span_notice("I feed [fuel_item] into the furnace-heart of [src]."))
	playsound(src, 'sound/combat/hits/blunt/woodblunt (2).ogg', 100, TRUE)
	qdel(fuel_item)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/try_start_engine(mob/living/user)
	if(!current_charge)
		to_chat(user, span_warning("The engine of [src] coughs and dies. It needs coal."))
		playsound(src, CHAINSWORD_SOUND_LOW_REV, 80, TRUE)
		return FALSE
	to_chat(user, span_notice("I pull the throttle and the chain of [src] roars to life!"))
	engine_running = TRUE
	playsound(src, CHAINSWORD_SOUND_REV_UP, 40, TRUE, -2)
	rev_up_timer = addtimer(CALLBACK(src, PROC_REF(start_idle_loop)), rev_up_length, TIMER_STOPPABLE)
	START_PROCESSING(SSobj, src)
	apply_engine_state()
	return TRUE

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/stop_engine()
	if(!engine_running)
		return
	engine_running = FALSE
	STOP_PROCESSING(SSobj, src)
	deltimer(rev_up_timer)
	rev_up_timer = null
	engine_loop.stop()
	playsound(src, CHAINSWORD_SOUND_LOW_REV, 80, TRUE)
	apply_engine_state()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/start_idle_loop()
	rev_up_timer = null
	var/mob/living/holder = loc
	if(!engine_running || !istype(holder))
		return
	engine_loop.start(holder)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/use_charge(amount, mob/living/user)
	if(!engine_running)
		return
	current_charge = max(current_charge - amount, 0)
	if(current_charge)
		return
	if(user)
		to_chat(user, span_warning("The engine of [src] sputters and dies. It needs coal!"))
	stop_engine()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/apply_engine_state()
	if(engine_running)
		force = running_force
		force_wielded = running_force_wielded
		wbalance = WBALANCE_NORMAL
		gripped_intents = running_gripped_intents
		swingsound = list(CHAINSWORD_SOUND_SWING)
		parrysound = list(CHAINSWORD_SOUND_IMPACT)
		if(silent_special)
			special = silent_special
			silent_special = null
	else
		force = initial(force)
		force_wielded = initial(force_wielded)
		wbalance = initial(wbalance)
		gripped_intents = silent_gripped_intents
		swingsound = silent_swingsound
		parrysound = silent_parrysound
		if(special)
			silent_special = special
			special = null
	update_force_dynamic()
	update_transform()

	if(!isliving(loc))
		icon_state = initial(icon_state)
		return
	var/mob/living/holder = loc
	if(holder.get_active_held_item() == src)
		var/datum/intent/current_intent = holder.a_intent
		if(istype(current_intent))
			current_intent.afterchange()
		holder.update_a_intents()
	holder.update_inv_hands()
	enforce_silent_stance(holder)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/enforce_silent_stance(mob/living/user)
	if(engine_running || !istype(user) || !user.is_holding(src))
		return
	if(!is_type_in_list(user.rmb_intent, silent_blocked_stances))
		return

	var/fallback_stance
	if(/datum/rmb_intent/feint in user.possible_rmb_intents)
		fallback_stance = /datum/rmb_intent/feint
	else
		for(var/stance_type in user.possible_rmb_intents)
			if(!(stance_type in silent_blocked_stances))
				fallback_stance = stance_type
				break
	if(!fallback_stance)
		return

	user.swap_rmb_intent(type = fallback_stance)
	to_chat(user, span_warning("Without the pull of its engine, [src] is too heavy for that stance."))

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/update_transform()
	if(engine_running)
		override_state = "psychainsword_on"
	else
		override_state = null
	return ..()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/equipped(mob/user, slot, initial)
	. = ..()
	if(slot != ITEM_SLOT_HANDS)
		stop_engine()
		return
	enforce_silent_stance(user)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/Moved(atom/OldLoc, Dir, Forced = FALSE)
	. = ..()
	if(engine_running && !isliving(loc))
		stop_engine()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/dropped(mob/user, silent)
	. = ..()
	stop_engine()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/process()
	if(!engine_running)
		return PROCESS_KILL
	var/mob/living/holder = loc
	if(!istype(holder) || !holder.is_holding(src))
		stop_engine()
		return PROCESS_KILL
	use_charge(idle_charge_cost, holder)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/pre_attack(atom/A, mob/living/user, params)
	enforce_silent_stance(user)
	if(engine_running && !user.used_intent?.noaa)
		use_charge(swing_charge_cost, user)
	return ..()

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/proc/on_attack_success(datum/source, mob/living/target, mob/living/user)
	SIGNAL_HANDLER
	if(!engine_running)
		return
	playsound(get_turf(target), CHAINSWORD_SOUND_STRIKE, 100, TRUE)
	INVOKE_ASYNC(src, PROC_REF(use_charge), hit_charge_cost, user)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/attack_obj(obj/O, mob/living/user)
	. = ..()
	if(. && engine_running)
		playsound(get_turf(O), CHAINSWORD_SOUND_IMPACT, 100, TRUE)
		use_charge(hit_charge_cost, user)

/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/attack_turf(turf/T, mob/living/user, multiplier)
	. = ..()
	if(. && engine_running && isclosedturf(T))
		playsound(T, CHAINSWORD_SOUND_IMPACT, 100, TRUE)
		use_charge(hit_charge_cost, user)

/datum/special_intent/ta_melee/chainsword_grind
	name = "Devouring Grind"
	desc = "Вдавливает работающую цепь в противника прямо перед собой: четыре быстрых рвущих удара по груди. Наносит на 50% больше урона прочности доспехов, последний рывок нарушает защиту цели на 2 секунды. Сжигает уголь и доступен только при работающем двигателе. Во время приема владелец обездвижен. Требует двуручного хвата."
	tile_coordinates = list(
		list(0, 0),
		list(0, 0, 0.4 SECONDS),
		list(0, 0, 0.8 SECONDS),
		list(0, 0, 1.2 SECONDS),
	)
	delay = 0.5 SECONDS
	cooldown = 25 SECONDS
	stamcost = 30
	commit_time = 1.8 SECONDS
	dam = 25
	requires_wielding = TRUE
	special_integrity_factor = 1.5
	sfx_post_delay = CHAINSWORD_SOUND_STRIKE

/datum/special_intent/ta_melee/chainsword_grind/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	var/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/chainsword = I
	if(!istype(chainsword) || !chainsword.engine_running)
		to_chat(user, span_warning("The chain must be running!"))
		return FALSE
	if(chainsword.current_charge <= chainsword.special_charge_cost)
		to_chat(user, span_warning("There is not enough coal in [chainsword] for this."))
		return FALSE
	return TRUE

/datum/special_intent/ta_melee/chainsword_grind/on_create()
	. = ..()
	var/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/chainsword = iparent
	chainsword.use_charge(chainsword.special_charge_cost, howner)
	playsound(howner, CHAINSWORD_SOUND_REV_UP, 100, TRUE)

/datum/special_intent/ta_melee/chainsword_grind/can_continue()
	var/obj/item/rogueweapon/greatsword/silver/psy/relic/chainsword/chainsword = iparent
	if(!istype(chainsword) || !chainsword.engine_running)
		return FALSE
	return ..()

/datum/special_intent/ta_melee/chainsword_grind/hit_target(mob/living/target)
	if(!apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(wave_number < length(tile_coordinates))
		return
	if(!QDELETED(target) && target.stat != DEAD)
		target.apply_status_effect(/datum/status_effect/debuff/exposed, 2 SECONDS)
