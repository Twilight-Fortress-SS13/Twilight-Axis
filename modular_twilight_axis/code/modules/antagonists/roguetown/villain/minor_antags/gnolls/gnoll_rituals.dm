/datum/graggar_ritual
	var/name = "GRAGGAR RITUAL"
	var/desc = "GRAGGAR RITUAL"
	var/free = FALSE
	var/obj/structure/gnoll_altar/altar

/datum/graggar_ritual/proc/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	altar = new_altar
	if(!altar)
		to_chat(H, span_graggar("There is no altar!"))
		return FALSE
	if(!free && altar.points < 1)
		to_chat(H, span_graggar("You don't have enough slaughter-lux!"))
		return FALSE
	if(!H || !isgnoll(H))
		to_chat(H, span_graggar("You're not a gnoll..."))
		return FALSE
	if(free)
		if(alert(H, "[desc], do you wish to continue?", "GRAGGAR ALTAR", "Yes", "No") == "No")
			return FALSE
	else
		if(alert(H, "[desc], this will cost you 1 slaughter-lux, do you wish to continue?", "GRAGGAR ALTAR", "Yes", "No") == "No")
			return FALSE
	return TRUE

/datum/graggar_ritual/proc/on_apply(mob/living/carbon/human/H)
	return

/datum/graggar_ritual/mark
	name = "FIND MARK"
	desc = "Graggar is trying to find a worthy opponent, up to two opponents. Killing this opponent grants a reward."
	free = TRUE

/datum/graggar_ritual/mark/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(length(GLOB.marked_by_graggar) >= 2)
		to_chat(H, span_graggar("THERE IS ENOUGH VICTIMS! KILL THEM OR MARK ANOTHER!"))
		return FALSE
	return ..()

/datum/graggar_ritual/mark/on_apply(mob/living/carbon/human/H)
	var/list/potential_victims = list()
	for(var/mob/living/carbon/human/target as anything in GLOB.human_list)
		if(!target.mind)
			continue
		if(is_bad_antag(target))
			continue
		if(target.stat == DEAD)
			continue
		if(target.has_status_effect(/datum/status_effect/hunted))
			continue
		potential_victims += target
	if(!length(potential_victims))
		to_chat(H, span_graggar("WHERE IS EVERYONE?"))
		return FALSE
	var/mob/living/carbon/human/victim = pick(potential_victims)
	victim.apply_status_effect(/datum/status_effect/hunted, altar)
	message_gnolls("NEW MARKED VICTIM - [victim.name]! KILL IT OR FORCE TO GIVE IT'S LUX TO ALTAR!")

/datum/graggar_ritual/mark/proc/is_bad_antag(mob/living/carbon/human/mark)
	if(isgnoll(mark))
		return TRUE
	/*
	if(mark.mind?.has_antag_datum(/datum/antagonist/wretch))
		return TRUE
	*/
	if(mark.mind?.has_antag_datum(/datum/antagonist/werewolf))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/vampire))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/assassin))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/hag))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/bandit))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/lich))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/skeleton))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/dreamwalker))
		return TRUE
	return FALSE

/datum/status_effect/hunted
	id = "hunted"
	duration = -1
	effectedstats = list(STATKEY_WIL = 1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/hunted
	var/obj/structure/gnoll_altar/altar

/datum/status_effect/hunted/on_creation(mob/living/new_owner, obj/structure/gnoll_altar/our_judge)
	if(!our_judge)
		to_chat(new_owner, span_graggar("ERROR"))
		return FALSE
	altar = our_judge
	. = ..()

/datum/status_effect/hunted/on_apply()
	. = ..()
	owner.playsound_local(owner, 'sound/magic/bloodcurse.ogg', 50, FALSE, -1)
	ADD_TRAIT(owner, TRAIT_PSYCHOSIS, GRAGGAR_RITUAL_TRAIT)
	GLOB.marked_by_graggar |= owner
	RegisterSignal(owner, COMSIG_LIVING_DEATH, PROC_REF(mark_killed))
	return TRUE

/datum/status_effect/hunted/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, GRAGGAR_RITUAL_TRAIT)
	GLOB.marked_by_graggar -= owner
	UnregisterSignal(owner, COMSIG_LIVING_DEATH)
	return TRUE

/datum/status_effect/hunted/proc/mark_killed(mob/living/L, gibbed)
	SIGNAL_HANDLER

	message_gnolls("MARKED VICTIM [L.name] HAS DIED! GOOD JOB, HOUNDS! NOT GET TO YOUR ALTAR AND GET REWARD!")
	altar.points += 1
	owner.apply_status_effect(/datum/status_effect/debuff/devitalised)
	qdel(src)

/atom/movable/screen/alert/status_effect/debuff/hunted
	name = "HUNTED"
	desc = "SOMEONE, OR SOMETHING IS FOLLOWING ME..."
	icon_state = "vbloodx"

/datum/graggar_ritual/change_mark
	name = "REMOVE MARK"
	desc = "Graggar will remove random victim from your list, at the cost of your lux..."
	free = TRUE

/datum/graggar_ritual/change_mark/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(length(GLOB.marked_by_graggar) < 2)
		to_chat(H, span_graggar("THERE IS A PLACE FOR ANOTHER MARK, FIND ANOTHER MARK AND IF YOU CAN'T KILL IT, USE REMOVE MARK!"))
		return FALSE
	if(H.has_status_effect(/datum/status_effect/debuff/devitalised))
		to_chat(H, span_graggar("YOU CAN'T REMOVE MARK WHILE YOUR LUX IS DEVITALISED!"))
		return FALSE
	return ..()

/datum/graggar_ritual/change_mark/on_apply(mob/living/carbon/human/H)
	var/list/potential_spare = list()
	for(var/mob/living/carbon/human/target as anything in GLOB.marked_by_graggar)
		if(!target)
			continue
		potential_spare += target
	if(!length(potential_spare))
		return FALSE
	var/mob/living/carbon/human/victim = pick(potential_spare)
	victim.remove_status_effect(/datum/status_effect/hunted)
	for(var/mob/living/carbon/human/gnolls as anything in GLOB.human_list)
		if(!isgnoll(gnolls))
			continue
		if(gnolls.stat == DEAD)
			continue
		gnolls.apply_status_effect(/datum/status_effect/debuff/devitalised)
	message_gnolls("MARKED VICTIM [victim.name] HAS BEEN UNMARKED!")

/datum/graggar_ritual/miracle
	name = "MIRACLES"
	desc = "Gnoll that performing ritual will gain +1 to Miracle Tier, up to T4"

/datum/graggar_ritual/miracle/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	var/datum/devotion/current_devotion = H.devotion
	if(current_devotion && current_devotion.level >= CLERIC_T4)
		to_chat(H, span_graggar("YOU'RE ALREADY BLESSED ENOUGH, BLESS OTHER HOUNDS!!!"))
		return FALSE
	return ..()

/datum/graggar_ritual/miracle/on_apply(mob/living/carbon/human/H)
	var/datum/devotion/current_devotion = H.devotion
	if(!current_devotion)
		var/datum/devotion/new_devotion = new /datum/devotion(H, H.patron)
		new_devotion.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, start_maxed = FALSE)
	else if(current_devotion.level == CLERIC_T0)
		current_devotion.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, start_maxed = FALSE)
	else if(current_devotion.level == CLERIC_T1)
		current_devotion.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, start_maxed = FALSE)
	else if(current_devotion.level == CLERIC_T2)
		current_devotion.grant_miracles(H, cleric_tier = CLERIC_T3, passive_gain = CLERIC_REGEN_MAJOR, start_maxed = FALSE)
	else if(current_devotion.level == CLERIC_T3)
		current_devotion.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MAJOR, start_maxed = TRUE)
	H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
	altar.points--

/datum/graggar_ritual/power
	name = "POWER"
	desc = "Gnoll that performing ritual will gain +1 or +2 to choosen stat (depends on stat)"

/datum/graggar_ritual/power/on_apply(mob/living/carbon/human/H)
	var/list/statkeys = list(
		STATKEY_STR,
		STATKEY_INT,
		STATKEY_PER,
		STATKEY_CON,
		STATKEY_SPD,
		STATKEY_LCK,
		STATKEY_WIL,
	)
	var/choice = tgui_input_list(H, "Choose in what way you wish to become stronger", "GRAGGAR! GRAGGAR! GRAGGAR!", statkeys)
	if(!choice)
		return FALSE
	if(H.get_stat(choice) >= 20) // Uhhhhm, just in case we have REALLY succeful gnolls... Yk!
		to_chat(H, span_graggar("YOU'RE ALREADY STRONG ENOUGH!!! BECOME STRONGER IN SOMETHING ELSE!"))
		return FALSE

	var/amount_to_adjust = 2
	if(choice == STATKEY_STR)
		amount_to_adjust = 1
	if(choice == STATKEY_SPD)
		amount_to_adjust = 1
	H.change_stat(choice, amount_to_adjust)
	altar.points--

/datum/graggar_ritual/unarmed_master
	name = "UNARMED MASTER"
	desc = "Gnoll that performing ritual will gain unarmed master, conflicts with DODGE EXPERT and T2-T4 MIRACLES"

/datum/graggar_ritual/unarmed_master/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	var/datum/devotion/current_devotion = H.devotion
	if(current_devotion && current_devotion.level >= CLERIC_T2)
		to_chat(H, span_graggar("You must don't have T2 miracles to perform this ritual!"))
		return FALSE
	return ..()
	if(HAS_TRAIT(H, TRAIT_DODGEEXPERT))
		to_chat(span_graggar("You must don't have dodge expert to perform this ritual!"))
		return FALSE
	if(H.get_skill_level(/datum/skill/combat/unarmed) >= 5)
		to_chat(span_graggar("You must don't have unarmed master to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/unarmed_master/on_apply(mob/living/carbon/human/H)
	H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, 5, TRUE)
	altar.points--

/datum/graggar_ritual/rage
	name = "RAGE"
	desc = "Gnoll that performing ritual will gain rage ability"

/datum/graggar_ritual/rage/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/altar)
	if(H.mind?.get_spell(/datum/action/cooldown/spell/rage))
		to_chat(span_graggar("You must don't have rage to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/rage/on_apply(mob/living/carbon/human/H)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/rage)
	altar.points--

/datum/graggar_ritual/pack_tactic
	name = "PACK TACTIC"
	desc = "Gnoll that performing ritual will gain pack tactic (ability, that gives +1 wil and spd to all gnolls in view)"

/datum/graggar_ritual/pack_tactic/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/altar)
	if(H.mind?.get_spell(/datum/action/cooldown/spell/gnoll/pack_tactics))
		to_chat(span_graggar("You must don't have pack tactic to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/pack_tactic/on_apply(mob/living/carbon/human/H)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/gnoll/pack_tactics)
	altar.points--

/datum/graggar_ritual/trait
	name = "GRAGGAR TRAIT"
	desc = "GRAGGAR TRAIT"
	var/trait_to_give
	var/trait_to_remove
	var/requires_trait
	var/conflict_trait

/datum/graggar_ritual/trait/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(!trait_to_give || HAS_TRAIT(H, trait_to_give))
		to_chat("You must don't have [trait_to_give] to perform this ritual!")
		return FALSE
	if(!isnull(requires_trait))
		if(!HAS_TRAIT(H, requires_trait))
			to_chat(span_graggar("You must have [requires_trait] to perform this ritual!"))
			return FALSE
	if(!isnull(conflict_trait))
		if(HAS_TRAIT(H, conflict_trait))
			to_chat(span_graggar("You must don't have [requires_trait] to perform this ritual!"))
			return FALSE
	return ..()

/datum/graggar_ritual/trait/on_apply(mob/living/carbon/human/H)
	if(trait_to_give)
		ADD_TRAIT(H, trait_to_give, GRAGGAR_RITUAL_TRAIT)
		to_chat(H, span_notice("You feel like you've gained a new trait."))
	if(trait_to_remove)
		REMOVE_TRAIT(H, trait_to_remove, GRAGGAR_RITUAL_TRAIT)
	altar.points--

/datum/graggar_ritual/trait/blood_resistance
	name = "BLOOD RESISTANCE"
	desc = "Gnoll that performing ritual will gain blood resistance, unlocks CRITICAL RESISTANCE ritual"
	trait_to_give = TRAIT_BLOOD_RESISTANCE

/datum/graggar_ritual/trait/critical_resistance
	name = "CRITICAL RESISTANCE"
	desc = "Gnoll that performing ritual will gain critical resistance. Requires BLOOD RESISTANCE ritual"
	trait_to_give = TRAIT_CRITICAL_RESISTANCE
	trait_to_remove = TRAIT_BLOOD_RESISTANCE
	requires_trait = TRAIT_BLOOD_RESISTANCE
	conflict_trait = TRAIT_DODGEEXPERT

/datum/graggar_ritual/trait/enduring
	name = "ENDURING"
	desc = "Gnoll that performing ritual will gain enduring, unlocks NO PAIN ritual"
	trait_to_give = TRAIT_NOPAINSTUN

/datum/graggar_ritual/trait/no_pain
	name = "NO PAIN"
	desc = "Gnoll that performing ritual will gain no pain, Requires ENDURING ritual"
	trait_to_give = TRAIT_NOPAIN
	trait_to_remove = TRAIT_NOPAINSTUN
	requires_trait = TRAIT_NOPAINSTUN

/datum/graggar_ritual/trait/ritualist
	name = "RITUALIST"
	desc = "Gnoll that performing ritual will gain ritualist, Requires T2 miracles"
	trait_to_give = TRAIT_RITUALIST

/datum/graggar_ritual/trait/ritualist/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(H.devotion?.level < CLERIC_T2)
		return FALSE
	return ..()

/datum/graggar_ritual/trait/thermal_vision
	name = "THERMAL VISION"
	desc = "Gnoll that performing ritual will gain thermal vision"
	trait_to_give = TRAIT_THERMAL_VISION

/datum/graggar_ritual/trait/thermal_vision/on_apply(mob/living/carbon/human/H)
	. = ..()
	H.update_sight()

/datum/graggar_ritual/trait/dodge_expert
	name = "DODGE EXPERT"
	desc = "Gnoll that performing ritual will gain dodge expert, conflicts with CRITICAL RESISTANCE ritual"
	trait_to_give = TRAIT_DODGEEXPERT
	conflict_trait = TRAIT_CRITICAL_RESISTANCE

/datum/graggar_ritual/trait/light_step
	name = "LIGHT STEP"
	desc = "Gnoll that performing ritual will gain light step and expert sneak, conflicts with CRITICAL RESISTANCE ritual"
	trait_to_give = TRAIT_LIGHT_STEP
	conflict_trait = TRAIT_CRITICAL_RESISTANCE

/datum/graggar_ritual/trait/light_step/on_apply(mob/living/carbon/human/H)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/misc/sneaking, 4, TRUE)

/datum/graggar_ritual/trait/medical_expert
	name = "MEDICAL EXPERT"
	desc = "Gnoll that performing ritual will gain expert alchemy/medicine, conflicts with CRITICAL RESISTANCE ritual"
	trait_to_give = TRAIT_MEDICINE_EXPERT
	conflict_trait = TRAIT_CRITICAL_RESISTANCE

/datum/graggar_ritual/trait/medical_expert/on_apply(mob/living/carbon/human/H)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/misc/medicine, 4, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, 4, TRUE)
