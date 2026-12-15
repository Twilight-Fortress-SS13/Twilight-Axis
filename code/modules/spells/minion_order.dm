/datum/action/cooldown/spell/minion_order
	name = "Order Minions"
	desc = "Issues commands to your summoned minions within 12 tiles.<br>\
	<br>\
	Cast on a turf: Order all nearby minions to move there.<br>\
	Cast on yourself: Recall minions and set them to retaliate-only.<br>\
	Cast on an enemy: Order all minions to attack that target.<br>\
	Cast on one of your minions: Toggle its stance between retaliate-only and attack-all-strangers.<br>\
	<br>\
	Does not affect ordinary carbon mobs."
	mechanics_desc = "This command has a fixed 12-tile radius and a 1-second cooldown; it does not scale with a skill. It affects allied non-client simple animals and conjured summons with AI controllers, but not ordinary carbon mobs. Targeting a turf sends them there, yourself recalls them, an enemy orders an attack, and one of your own minions toggles its stance."
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "raiseskele"
	cast_range = 12
	associated_skill = /datum/skill/misc/athletics
	charge_required = FALSE
	primary_resource_type = SPELL_COST_NONE
	cooldown_time = 1 SECONDS
	spell_requirements = SPELL_REQUIRES_SAME_Z
	zizo_spell = TRUE
	has_visual_effects = FALSE
	sound = null
	var/order_range = 12
	var/faction_ordering = FALSE // TA EDIT

/datum/action/cooldown/spell/minion_order/lich // TA EDIT
	faction_ordering = TRUE // TA EDIT

/datum/action/cooldown/spell/minion_order/cast(atom/cast_on)
	. = ..()

	if(!owner?.mind?.current)
		reset_spell_cooldown()
		return FALSE

	var/faction_tag = "[owner.mind.current.real_name]_faction"

	if(ismob(cast_on) && (istype(cast_on, /mob/living/simple_animal) || HAS_TRAIT(cast_on, TRAIT_CONJURED_SUMMON)))
		var/mob/living/minion = cast_on
		if((faction_ordering && owner.faction_check_mob(minion)) || (!faction_ordering && faction_tag && (faction_tag in minion.faction)))
			process_minions(order_type = "toggle_stance", target = minion, faction_tag = faction_tag)
			return TRUE

	if(isturf(cast_on))
		process_minions(order_type = "goto", target_location = cast_on, faction_tag = faction_tag)
		return TRUE

	if(cast_on == owner)
		process_minions(order_type = "follow", target = owner, faction_tag = faction_tag)
		return TRUE

	if(ismob(cast_on))
		var/mob/living/mob_target = cast_on
		if((faction_ordering && owner.faction_check_mob(mob_target)) || (!faction_ordering && faction_tag && (faction_tag in mob_target.faction)))
			process_minions(order_type = "aggressive", target = mob_target, faction_tag = faction_tag)
		else
			process_minions(order_type = "attack", target = mob_target, faction_tag = faction_tag)
		return TRUE

	reset_spell_cooldown()
	return FALSE

/datum/action/cooldown/spell/minion_order/proc/process_minions(order_type, turf/target_location, mob/living/target, faction_tag)
	var/count = 0
	var/msg = ""

	for(var/mob/living/minion in oview(order_range, owner))
		if(!istype(minion, /mob/living/simple_animal) && !HAS_TRAIT(minion, TRAIT_CONJURED_SUMMON))
			continue
		if(minion.client)
			continue
		if(!minion.ai_controller)
			continue
		if(!((faction_ordering && owner.faction_check_mob(minion)) || (!faction_ordering && faction_tag && (faction_tag in minion.faction))))
			continue
		if(order_type == "toggle_stance" && minion != target)
			continue
		if(order_type == "attack" && (QDELETED(target) || target.stat == DEAD))
			continue

		minion.ai_controller.CancelActions()
		minion.ai_controller.clear_blackboard_key(BB_FOLLOW_TARGET)
		minion.ai_controller.clear_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET)
		minion.ai_controller.clear_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION)
		minion.ai_controller.clear_blackboard_key(BB_TRAVEL_DESTINATION)
		minion.ai_controller.clear_blackboard_key(BB_BASIC_MOB_RETALIATE_LIST)
		minion.ai_controller.clear_blackboard_key(BB_HIGHEST_THREAT_MOB)
		minion.ai_controller.clear_blackboard_key(BB_CURRENT_PET_TARGET)
		minion.ai_controller.blackboard[BB_MOB_AGGRO_TABLE] = list()
		count += 1

		switch(order_type)
			if("goto")
				minion.ai_controller.set_blackboard_key(BB_TRAVEL_DESTINATION, target_location)
				msg = "go to [target_location]."
			if("follow")
				minion.ai_controller.set_blackboard_key(BB_FOLLOW_TARGET, target)
				if(!("neutral" in minion.faction))
					minion.faction += "neutral"
				minion.pet_passive = TRUE
				msg = "follow you."
			if("aggressive")
				if("neutral" in minion.faction)
					minion.faction -= "neutral"
				minion.pet_passive = FALSE
				msg = "act on their own."
			if("attack")
				if("neutral" in minion.faction)
					minion.faction -= "neutral"
				minion.pet_passive = FALSE
				minion.ai_controller.set_blackboard_key(BB_CURRENT_PET_TARGET, target)
				minion.ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, target)
				minion.ai_controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, target)
				msg = "attack [target.name] on sight."
			if("toggle_stance")
				if("neutral" in minion.faction)
					minion.faction -= "neutral"
					minion.pet_passive = FALSE
					msg = "attack non-marked on sight."
				else
					minion.faction += "neutral"
					minion.pet_passive = TRUE
					msg = "only retaliate when attacked."
		minion.ai_controller.nudge_target_scan() // TA EDIT
		minion.ai_controller.wake_for_combat() // TA EDIT

	if(count > 0)
		to_chat(owner, "Ordered [count] minions to [msg]")
	else
		to_chat(owner, "We weren't able to order anyone.")
