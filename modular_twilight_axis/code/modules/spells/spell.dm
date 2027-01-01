/obj/effect/proc_holder/spell/perform(list/targets, recharge = TRUE, mob/user = usr) //if recharge is started is important for the trigger spells
	if(length(targets))
		var/list/allowed_targets = targets.Copy()
		for(var/atom/target in targets)
			if(ta_oneway_blocks_magic(user, target))
				allowed_targets -= target
		if(!length(allowed_targets))
			to_chat(user, span_warning("A magical barrier blocks my spell!"))
			revert_cast(user)
			return FALSE
		targets = allowed_targets
	if(!ignore_los)
		if(length(targets))
			var/radius
			if(range > 0)	//accounts for touch / self spells that use negative range
				radius = range
			else
				radius = 1
			if(get_dist(targets[1], user) > radius)
				to_chat(user, span_warning("It's too far!"))
				revert_cast()
				return
			var/atom/A = targets[1]
			var/turf/source_turf = get_turf(user)
			if(A.z > user.z)
				source_turf = get_step_multiz(source_turf, UP)
			if(A.z < user.z)
				source_turf = get_step_multiz(source_turf, DOWN)
	before_cast(targets, user = user)
	if(user && user.ckey)
		user.log_message(span_danger("cast the spell [name]."), LOG_ATTACK)
	if(user.mob_timers[MT_INVISIBILITY] > world.time)
		user.mob_timers[MT_INVISIBILITY] = world.time
		user.update_sneak_invis(reset = TRUE)
	if(isliving(user))
		var/mob/living/L = user
		if(L.rogue_sneaking)
			L.mob_timers[MT_FOUNDSNEAK] = world.time
			L.update_sneak_invis(reset = TRUE)
	if(cast(targets, user = user))
		// Self spells bypass the ranged_ability click pipeline, which is where
		// releasedrain stamina cost is normally applied (via mob_helpers.dm).
		// Apply it here so ALL spell types properly drain stamina on cast.
		if(!ranged_ability_user && releasedrain > 0 && isliving(user))
			var/mob/living/L = user
			var/fatigue = calculate_fatigue_drain(L)
			if(fatigue > 0)
				L.stamina_add(fatigue)
		invocation(user)
		start_recharge()
		if(sound)
			playMagSound()
		after_cast(targets, user = user)
		if(isliving(user))
			var/mob/living/L = user
			if(releasedrain > 0)
				L.stamina_add(calculate_fatigue_drain(L))
			if(L.has_status_effect(/datum/status_effect/buff/clash))
				var/mob/living/carbon/human/H = user
				H.bad_guard(span_warning("I can't focus while casting spells!"), cheesy = TRUE)
		if(action)
			action.build_all_button_icons()
		return TRUE
	return FALSE

/datum/action/cooldown/spell/mending // TA EDIT START
	point_cost = 2

/datum/action/cooldown/spell/mindlink
	point_cost = 2

/datum/action/cooldown/spell/create_campfire
	point_cost = 1 // TA EDIT END

/obj/effect/proc_holder/spell/perform(list/targets, recharge = TRUE, mob/user = usr)
	var/mob/target = targets[1]
	if(istype(target) && psydonite_check(target))
		playsound(target.loc, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		revert_cast()
		return

	return ..()

/obj/effect/proc_holder/spell/proc/psydonite_check(mob/living/target)
	return devotion_cost && HAS_TRAIT(target, TRAIT_PSYDONITE)

/obj/effect/proc_holder/spell/invoked/infestation/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))
/obj/effect/proc_holder/spell/invoked/call_dreamfiend/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/raise_spirits_vengeance/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/eoracurse/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/datum/action/cooldown/spell/miracle/anastasis
	spell_flags = NONE

/obj/effect/proc_holder/spell/invoked/projectile/blowingdust/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/projectile/TAblowingdust/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/lux_steal/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/twilight_weightofchains/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/twilight_equalize/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/twilight_churnwealthy/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))

/obj/effect/proc_holder/spell/invoked/projectile/twilight_crownfortheking/psydonite_check(mob/living/target)
	return istype(target.devotion?.patron, /datum/patron/old_god)  && (target.devotion > CLERIC_T2 || HAS_TRAIT(target, TRAIT_PURITAN))
