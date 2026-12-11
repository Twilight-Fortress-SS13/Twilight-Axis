/datum/element/tranquility_shroud

/datum/element/tranquility_shroud/Attach(datum/target)
	. = ..()
	if(!isliving(target))
		return ELEMENT_INCOMPATIBLE

	var/mob/living/owner = target
	RegisterSignal(owner, COMSIG_ATOM_ATTACKBY, PROC_REF(on_owner_attackby))
	RegisterSignal(owner, COMSIG_ATOM_ATTACK_HAND, PROC_REF(on_owner_attack_generic))
	RegisterSignal(owner, COMSIG_ATOM_ATTACK_ANIMAL, PROC_REF(on_owner_attack_npc))
	RegisterSignal(owner, COMSIG_ATOM_BULLET_ACT, PROC_REF(on_owner_bullet_act))
	RegisterSignal(owner, COMSIG_ATOM_HITBY, PROC_REF(on_owner_hitby))
	RegisterSignal(owner, COMSIG_HUMAN_LIFE, PROC_REF(on_owner_life))
	RegisterSignal(owner, COMSIG_PARENT_EXAMINE, PROC_REF(on_owner_examine))
	RegisterSignal(owner, "mob_ai_target_check", PROC_REF(on_owner_ai_target_check))
	RegisterSignal(owner, COMSIG_ENTER_AREA, PROC_REF(on_owner_enter_area))
	owner.tranquility_shroud_hide_from_nearby_undead()

/datum/element/tranquility_shroud/Detach(datum/source, ...)
	UnregisterSignal(source, list(
		COMSIG_ATOM_ATTACKBY,
		COMSIG_ATOM_ATTACK_HAND,
		COMSIG_ATOM_ATTACK_ANIMAL,
		COMSIG_ATOM_BULLET_ACT,
		COMSIG_ATOM_HITBY,
		COMSIG_HUMAN_LIFE,
		COMSIG_PARENT_EXAMINE,
		"mob_ai_target_check",
		COMSIG_ENTER_AREA,
	))
	return ..()

/datum/element/tranquility_shroud/proc/on_owner_enter_area(mob/living/source, area/rogue/under/cave/licharena/arena)
	SIGNAL_HANDLER
	if(!istype(arena) || !arena.hallowed_against_undead_disguise)
		return
	source.remove_tranquility_shroud(TRANQUILITY_SHROUD_REMOVAL_HALLOWED)

/datum/element/tranquility_shroud/proc/break_from_incoming_attack(atom/target, atom/attacker)
	if(!isliving(target) || !isliving(attacker))
		return
	var/mob/living/living_target = target
	var/mob/living/living_attacker = attacker
	if(living_attacker.tranquility_shroud_is_real_undead())
		var/datum/status_effect/tranquility_shroud/shroud = living_target.has_status_effect(/datum/status_effect/tranquility_shroud)
		if(istype(shroud))
			shroud.trigger_shroud_retaliation(living_attacker)

/datum/element/tranquility_shroud/proc/on_owner_ai_target_check(mob/living/source, mob/living/checker)
	SIGNAL_HANDLER
	if(!isliving(source) || !isliving(checker))
		return FALSE
	if(!checker.can_undead_see_target(source))
		return TRUE
	return FALSE

/datum/element/tranquility_shroud/proc/on_owner_attackby(atom/target, obj/item/weapon, mob/attacker, list/modifiers)
	SIGNAL_HANDLER
	break_from_incoming_attack(target, attacker)

/datum/element/tranquility_shroud/proc/on_owner_attack_generic(atom/target, mob/living/attacker, list/modifiers)
	SIGNAL_HANDLER
	break_from_incoming_attack(target, attacker)

/datum/element/tranquility_shroud/proc/on_owner_attack_npc(atom/target, mob/living/attacker)
	SIGNAL_HANDLER
	break_from_incoming_attack(target, attacker)

/datum/element/tranquility_shroud/proc/on_owner_bullet_act(atom/target, obj/projectile/hit_projectile)
	SIGNAL_HANDLER
	if(!hit_projectile)
		return
	break_from_incoming_attack(target, hit_projectile.firer)

/datum/element/tranquility_shroud/proc/on_owner_hitby(atom/target, atom/movable/hit_atom, skipcatch = FALSE, hitpush = TRUE, blocked = FALSE, datum/thrownthing/throwingdatum)
	SIGNAL_HANDLER
	if(!hit_atom)
		return
	var/atom/attacker
	if(isitem(hit_atom))
		var/obj/item/hit_item = hit_atom
		attacker = hit_item.thrownby
	break_from_incoming_attack(target, attacker)

/datum/element/tranquility_shroud/proc/on_owner_life(mob/living/carbon/human/source)
	SIGNAL_HANDLER
	if(!ishuman(source) || QDELETED(source) || source.stat == DEAD)
		return
	var/datum/status_effect/tranquility_shroud/shroud = source.has_status_effect(/datum/status_effect/tranquility_shroud)
	if(!shroud)
		return
	shroud.process_sun_burn()

/datum/element/tranquility_shroud/proc/on_owner_examine(mob/living/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	if(user == source)
		var/datum/status_effect/tranquility_shroud/shroud = source.has_status_effect(/datum/status_effect/tranquility_shroud)
		if(shroud?.protection_active)
			examine_list += span_notice("The mist still lingers around me, ready to leap onto the undead.")
	if(!ishuman(source))
		return
	var/mob/living/carbon/human/human_source = source
	if(!human_source.tranquility_shroud_has_vampire_mask())
		return
	if(human_source.is_face_concealed_for_shroud())
		return
	examine_list += span_redtext("A strange light glints in [human_source]'s eyes, and fangs show behind [human_source.p_their()] lips!")

/mob/living/proc/has_tranquility_shroud()
	return !!has_status_effect(/datum/status_effect/tranquility_shroud)

/mob/living/proc/has_active_tranquility_shroud_mask()
	var/datum/status_effect/tranquility_shroud/shroud = has_status_effect(/datum/status_effect/tranquility_shroud)
	return !!(shroud && shroud.mask_active)

/mob/living/proc/remove_tranquility_shroud(reason = null, mob/living/undead_source = null)
	var/datum/status_effect/tranquility_shroud/shroud = has_status_effect(/datum/status_effect/tranquility_shroud)
	if(!shroud)
		return FALSE
	shroud.dispel(reason, undead_source)
	return TRUE

/mob/living/proc/is_player_raised_undead()
	if(summoner)
		return TRUE
	if(faction)
		if(FACTION_CABAL in faction)
			return TRUE
		for(var/faction_name as anything in faction)
			if(istext(faction_name) && findtext(faction_name, "_faction"))
				return TRUE
	return FALSE

/mob/living/proc/tranquility_shroud_is_player_controlled()
	return !!(client || ckey || mind?.key)

/mob/living/proc/tranquility_shroud_has_undead_faction()
	if(!faction)
		return FALSE
	var/static/list/undead_factions = list(
		FACTION_UNDEAD,
		FACTION_DUNDEAD,
		FACTION_LICH,
		FACTION_ZOMBIE,
		FACTION_SKELETON,
		FACTION_REVENANTS,
	)
	return !!length(faction & undead_factions)

/mob/living/proc/tranquility_shroud_is_real_undead()
	if(stat == DEAD)
		return FALSE
	if(has_active_tranquility_shroud_mask())
		return FALSE
	if(mob_biotypes & MOB_UNDEAD)
		return TRUE
	if(mind?.has_antag_datum(/datum/antagonist/zombie))
		return TRUE
	if(mind?.has_antag_datum(/datum/antagonist/skeleton))
		return TRUE
	if(mind?.has_antag_datum(/datum/antagonist/lich))
		return TRUE
	if(mind?.has_antag_datum(/datum/antagonist/vampire))
		return TRUE
	return tranquility_shroud_has_undead_faction()

/mob/living/proc/tranquility_shroud_is_npc_undead()
	if(!tranquility_shroud_is_real_undead())
		return FALSE
	if(tranquility_shroud_is_player_controlled())
		return FALSE
	if(is_player_raised_undead())
		return FALSE
	return TRUE

/mob/living/proc/tranquility_shroud_has_deadite_mask()
	var/datum/status_effect/tranquility_shroud/shroud = has_status_effect(/datum/status_effect/tranquility_shroud)
	return !!(shroud && shroud.uses_deadite_mask())

/mob/living/proc/tranquility_shroud_has_vampire_mask()
	var/datum/status_effect/tranquility_shroud/shroud = has_status_effect(/datum/status_effect/tranquility_shroud)
	return !!(shroud && shroud.uses_vampire_mask())

/mob/living/proc/tranquility_shroud_undead_examine_text(mob/examiner)
	var/datum/status_effect/tranquility_shroud/shroud = has_status_effect(/datum/status_effect/tranquility_shroud)
	if(!shroud || !shroud.mask_active || !isliving(examiner))
		return null
	var/mob/living/living_examiner = examiner
	if(shroud.uses_vampire_mask() && living_examiner.mind?.has_antag_datum(/datum/antagonist/vampire))
		return span_boldnotice("This pale flesh feels no stranger to my blood.")
	if(shroud.uses_deadite_mask() && living_examiner.tranquility_shroud_is_real_undead())
		return span_boldnotice("Another deadite.")
	return null

/mob/living/get_villain_text(mob/examiner, can_identify_face = TRUE)
	. = ..()
	var/shroud_text = tranquility_shroud_undead_examine_text(examiner)
	if(!shroud_text)
		return .
	if(.)
		. += "<br>"
	. += shroud_text

/mob/living/proc/tranquility_shroud_respects_deadites()
	if(!tranquility_shroud_is_npc_undead())
		return FALSE
	var/datum/targetting_datum/basic/ignore_faction/ignore_faction_targeting = ai_controller?.blackboard[BB_TARGETTING_DATUM]
	if(istype(ignore_faction_targeting))
		return FALSE
	return TRUE

/mob/living/proc/tranquility_shroud_respects_vampire_mask()
	return !!mind?.has_antag_datum(/datum/antagonist/vampire)

/mob/living/proc/is_lesser_npc_undead()
	if(!tranquility_shroud_is_npc_undead())
		return FALSE
	if(istype(src, /mob/living/simple_animal/hostile/boss))
		return FALSE
	if(threat_point >= THREAT_ELITE)
		return FALSE
	if(!ai_controller && !istype(src, /mob/living/simple_animal/hostile))
		return FALSE
	return TRUE

/mob/living/proc/can_undead_see_target(mob/living/target)
	if(!target || QDELETED(target))
		return TRUE
	if(!target.has_active_tranquility_shroud_mask())
		return TRUE
	if(target.tranquility_shroud_has_vampire_mask() && tranquility_shroud_respects_vampire_mask())
		return FALSE
	if(target.tranquility_shroud_has_deadite_mask() && tranquility_shroud_respects_deadites())
		return FALSE
	return !is_lesser_npc_undead()

/mob/living/proc/tranquility_shroud_hide_from_nearby_undead()
	for(var/mob/living/undead in viewers(TRANQUILITY_SHROUD_FORGET_RANGE, src))
		if(!undead.can_undead_see_target(src))
			undead.forget_tranquility_shrouded_target(src)

/mob/living/proc/forget_tranquility_shrouded_target(mob/living/target)
	if(!target || can_undead_see_target(target))
		return
	if(ai_controller)
		if(ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET] == target)
			ai_controller.clear_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET)
		if(ai_controller.blackboard[BB_HIGHEST_THREAT_MOB] == target)
			ai_controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
		var/list/aggro_table = ai_controller.blackboard[BB_MOB_AGGRO_TABLE]
		if(aggro_table && aggro_table[target])
			aggro_table -= target
		ai_controller.CancelActions()
	if(ai_controller?.blackboard[BB_BASIC_MOB_CURRENT_TARGET] == target)
		ai_controller.clear_aggro()

#undef TRANQUILITY_SHROUD_DURATION
#undef TRANQUILITY_SHROUD_APPLY_TIME
#undef TRANQUILITY_SHROUD_FORGET_RANGE
#undef TRANQUILITY_SHROUD_TRAIT_SOURCE
#undef TRANQUILITY_SHROUD_MODE_RESTLESS
#undef TRANQUILITY_SHROUD_MODE_DEADITE
#undef TRANQUILITY_SHROUD_MODE_VAMPIRE
#undef TRANQUILITY_SHROUD_SUN_BURN_DAMAGE
#undef TRANQUILITY_SHROUD_REMOVAL_HALLOWED
#undef TRANQUILITY_SHROUD_VAMPIRE_SKIN_TONE
#undef TRANQUILITY_SHROUD_DEADITE_SKIN_TONE
#undef TRANQUILITY_SHROUD_RETALIATION_FIRE_STACKS
#undef TRANQUILITY_SHROUD_RETALIATION_DURATION
