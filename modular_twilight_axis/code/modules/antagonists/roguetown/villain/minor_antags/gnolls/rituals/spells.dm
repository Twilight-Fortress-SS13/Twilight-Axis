// RAGE
/datum/graggar_ritual/rage
	name = "RAGE"
	desc = "Gnoll that performing ritual will gain rage ability"

/datum/graggar_ritual/rage/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/altar)
	if(H.mind?.get_spell(/datum/action/cooldown/spell/rage))
		to_chat(H, span_graggar("You must don't have rage to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/rage/on_apply(mob/living/carbon/human/H)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/rage)
	altar.points--

// PACK TACTIC
/datum/graggar_ritual/pack_tactic
	name = "PACK TACTIC"
	desc = "Gnoll that performing ritual will gain pack tactic (ability, that gives +1 wil and spd to all gnolls in view)"

/datum/graggar_ritual/pack_tactic/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/altar)
	if(H.mind?.get_spell(/datum/action/cooldown/spell/gnoll/pack_tactics))
		to_chat(H, span_graggar("You must don't have pack tactic to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/pack_tactic/on_apply(mob/living/carbon/human/H)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/gnoll/pack_tactics)
	altar.points--

// MIRACLES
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
