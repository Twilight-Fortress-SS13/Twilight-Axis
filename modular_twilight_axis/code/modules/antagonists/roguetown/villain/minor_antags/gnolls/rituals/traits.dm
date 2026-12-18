
/datum/graggar_ritual/trait
	name = "GRAGGAR TRAIT"
	desc = "GRAGGAR TRAIT"
	var/trait_to_give
	var/trait_to_remove
	var/requires_trait
	var/conflict_trait

/datum/graggar_ritual/trait/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(!trait_to_give || HAS_TRAIT(H, trait_to_give))
		to_chat(H, span_graggar("You must don't have [trait_to_give] to perform this ritual!"))
		return FALSE
	if(!isnull(requires_trait))
		if(!HAS_TRAIT(H, requires_trait))
			to_chat(H, span_graggar("You must have [requires_trait] to perform this ritual!"))
			return FALSE
	if(!isnull(conflict_trait))
		if(HAS_TRAIT(H, conflict_trait))
			to_chat(H, span_graggar("You must don't have [requires_trait] to perform this ritual!"))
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
		to_chat(H, span_graggar("You must have T2-T4 miracles to perform this ritual!"))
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
