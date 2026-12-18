// UNARMED MASTER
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
		to_chat(H, span_graggar("You must don't have dodge expert to perform this ritual!"))
		return FALSE
	if(H.get_skill_level(/datum/skill/combat/unarmed) >= 5)
		to_chat(H, span_graggar("You must don't have unarmed master to perform this ritual!"))
		return FALSE
	return ..()

/datum/graggar_ritual/unarmed_master/on_apply(mob/living/carbon/human/H)
	H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, 5, TRUE)
	altar.points--

// POWER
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
