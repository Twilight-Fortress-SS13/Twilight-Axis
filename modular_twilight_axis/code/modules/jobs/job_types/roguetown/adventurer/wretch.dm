/datum/job/roguetown/wretch/New()
	job_traits += list(TRAIT_OUTLANDER)
	job_subclasses += list(
		/datum/advclass/wretch/twilight_corsair,
		/datum/advclass/wretch/lunacyembracer,
		/datum/advclass/wretch/twilight_bloodraider,
		/datum/advclass/wretch/twilight_bloodraider_paladin,
		/datum/advclass/wretch/gudsklor,
		/datum/advclass/wretch/thehero,
		/datum/advclass/tat_class/wretch,
		/datum/advclass/wretch/herald_of_progress,
		/datum/advclass/wretch/heretic/monk,
	)
	. = ..()

/datum/wanted_bounty/wretch/ta_optional
	opt_in_question = "Wanted"
	opt_in_prompt = "How much have I done?"
	opt_in_options = list("They fear me", "I'm nobody")
	var/handled = FALSE

/datum/wanted_bounty/wretch/ta_optional/apply(mob/living/carbon/human/H, list/answers)
	if(handled)
		return
	handled = TRUE
	if(answers?[opt_in_question] == opt_in_options[1])
		..()
		if(posted)
			apply_wanted_bonus(H, answers)
	else if(answers?[opt_in_question] == opt_in_options[2])
		apply_unknown(H)

/datum/wanted_bounty/wretch/ta_optional/proc/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	return

/datum/wanted_bounty/wretch/ta_optional/proc/apply_unknown(mob/living/carbon/human/H)
	return

/datum/wanted_bounty/wretch/ta_optional/poacher/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_INT, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_INT, 1)

/datum/wanted_bounty/wretch/ta_optional/excommunicated/apply_unknown(mob/living/carbon/human/H)
	GLOB.excommunicated_players |= H.real_name

/datum/wanted_bounty/wretch/ta_optional/spellblade
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/spellblade/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_STR, 2)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_SPD, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_STR, 2)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_SPD, 1)

/datum/wanted_bounty/wretch/ta_optional/heretic
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/heretic/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
		H.put_in_hands(new /obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns)
	H.change_stat(STATKEY_WIL, 2)
	H.change_stat(STATKEY_CON, 1)

/datum/wanted_bounty/wretch/ta_optional/hereticspy
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/hereticspy/apply_unknown(mob/living/carbon/human/H)
	if(H.patron?.type == /datum/patron/inhumen/baotha)
		to_chat(H, span_purple("Я хорошо скрывался, но и тренировался плохо..."))
	else
		..()

/datum/wanted_bounty/wretch/ta_optional/hereticspy/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_PER, 1)
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
				H.put_in_hands(new /obj/item/grapplinghook)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_PER, 1)
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
				H.put_in_hands(new /obj/item/grapplinghook)

/datum/wanted_bounty/wretch/ta_optional/munitioneer
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated
	var/datum/outfit/owner_outfit

/datum/wanted_bounty/wretch/ta_optional/munitioneer/New(mob/living/carbon/human/H, datum/outfit/outfit)
	..(H)
	owner_outfit = outfit

/datum/wanted_bounty/wretch/ta_optional/munitioneer/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(answers?["Weapon"])
		if("Path of the Hammer - Steel Warhammer")
			owner_outfit.r_hand = /obj/item/rogueweapon/mace/goden/steel
		if("Path of the Crossbow - Crossbow and Bolts")
			owner_outfit.r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy
			owner_outfit.l_hand = /obj/item/quiver/bolt/heavy/bronze
		if("Path of the Pick - Pulaski Axe")
			owner_outfit.l_hand = /obj/item/rogueweapon/stoneaxe/woodcut/pick
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_PER, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_PER, 1)


/datum/wanted_bounty/wretch/ta_optional/lunacy
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/lunacy/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_unknown(mob/living/carbon/human/H)
	to_chat(H, span_warning("Поверхность не знает моего лица. Но мёртвые из рейдов приходят ко мне по ночам, и я всё чаще оборачиваюсь."))

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	if(istype(H.dna.species, /datum/species/elf/dark))
		ADD_TRAIT(H, TRAIT_ANTHRAXI, TRAIT_GENERIC)
		to_chat(H, span_warning("Они боятся меня. Моя ловкость и зоркость не подводили ни разу на рейдах мерзких чужеземцев."))
	else
		to_chat(H, span_warning("Приспособившись к новому оружию, мне стало легче избегать охотников за головой."))
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)

/datum/wanted_bounty/wretch/ta_optional/lunacy
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/lunacy/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
/datum/wanted_bounty/wretch/ta_optional/berserker/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)

/datum/wanted_bounty/wretch/ta_optional/gudsklor
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated
	var/datum/outfit/outfit

/datum/wanted_bounty/wretch/ta_optional/gudsklor/New(mob/living/carbon/human/H, datum/outfit/outfit)
	..(H)
	src.outfit = outfit

/datum/wanted_bounty/wretch/ta_optional/gudsklor/apply_unknown(mob/living/carbon/human/H)
	..()
	outfit.r_hand = /obj/item/rogueweapon/handclaw/gronn
	outfit.l_hand = /obj/item/rogueweapon/handclaw/gronn

/datum/wanted_bounty/wretch/ta_optional/gudsklor/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			to_chat(H, span_red("Они ничтожны, как и их боги. Этими когтями я разорву их словно шавок!"))
			outfit.r_hand = /obj/item/rogueweapon/handclaw/steel
			outfit.l_hand = /obj/item/rogueweapon/handclaw/steel
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			to_chat(H, span_red("Они ничтожны, как и их боги. Этими когтями я разорву их словно шавок!"))
			outfit.r_hand = /obj/item/rogueweapon/handclaw/steel
			outfit.l_hand = /obj/item/rogueweapon/handclaw/steel

/datum/wanted_bounty/wretch/ta_optional/deserter/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)

/datum/wanted_bounty/wretch/ta_optional/heretic_spellfist/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_INT, 1)
			H.adjust_skillrank_up_to(/datum/skill/magic/holy, SKILL_LEVEL_JOURNEYMAN, TRUE)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_INT, 1)
			H.adjust_skillrank_up_to(/datum/skill/magic/holy, SKILL_LEVEL_JOURNEYMAN, TRUE)

/datum/wanted_bounty/wretch/ta_optional/maestro/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// We gain +7, cuz maestro have +7 statpack.
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 3)
			H.change_stat(STATKEY_INT, 1)
			H.inspiration.bonus_rhythm_picks += 1
			H.inspiration.maxsongs += 2
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 3)
			H.change_stat(STATKEY_INT, 1)
			H.inspiration.bonus_rhythm_picks += 1
			H.inspiration.maxsongs += 2

/datum/wanted_bounty/wretch/ta_optional/mistwalker/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)

/datum/wanted_bounty/wretch/ta_optional/necromancer/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// We gain +7, cuz necromancer have +7 statpack.
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_INT, 2)
			H.change_stat(STATKEY_CON, 1)
			H.mind.mage_aspect_config["minor"] += 1
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_INT, 2)
			H.change_stat(STATKEY_CON, 1)
			H.mind.mage_aspect_config["minor"] += 1

/datum/wanted_bounty/wretch/ta_optional/outlaw/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_INT, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_INT, 1)

/datum/wanted_bounty/wretch/ta_optional/pariah/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// We gain +6, cuz pariah have +8 statpack.
	switch(severity_key)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 2)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 2)

/datum/wanted_bounty/wretch/ta_optional/plaguebearer/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 1)


/datum/wanted_bounty/wretch/ta_optional/profane_champion/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)

/datum/wanted_bounty/wretch/ta_optional/pyromaniac/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// We gain +6, cuz pyromaniac have +8.5 statpack... LUCK SUCKS!!!
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)

/datum/wanted_bounty/wretch/ta_optional/roguemage/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 2)
			H.mind.mage_aspect_config["minor"] += 1
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 2)
			H.mind.mage_aspect_config["minor"] += 1

/datum/wanted_bounty/wretch/ta_optional/slasher/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)

/datum/wanted_bounty/wretch/ta_optional/lunatic/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_STR, 1)

/datum/wanted_bounty/wretch/ta_optional/hereticmonk/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_INT, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_SPD, 1)
			H.change_stat(STATKEY_INT, 1)

/datum/wanted_bounty/wretch/ta_optional/freeblade/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// 11 stat-balance, so... Les mites sont des créatures assez charmantes, j'aime les mites, elles sont adorables et gentilles, aimez-les et respectez-les <3
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_SPD, 1)

/datum/wanted_bounty/wretch/ta_optional/ta_herald
	var/datum/outfit/job/roguetown/wretch/herald_of_progress/outfit

/datum/wanted_bounty/wretch/ta_optional/ta_herald/New(mob/living/carbon/human/H, datum/outfit/job/roguetown/wretch/herald_of_progress/outfit)
	..(H)
	src.outfit = outfit

/datum/wanted_bounty/wretch/ta_optional/ta_herald/apply(mob/living/carbon/human/H, list/answers)
	if(posted)
		return
	..()
	if(answers?["Become a skeleton?"] == "Yes")
		outfit.skelet(H)

/datum/wanted_bounty/wretch/ta_optional/ta_herald/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_STR, 2)
			H.inspiration.bonus_rhythm_picks += 1
			H.inspiration.maxsongs++
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_STR, 2)
			H.inspiration.bonus_rhythm_picks += 1
			H.inspiration.maxsongs++

/datum/wanted_bounty/wretch/ta_optional/blood_raider_paladin/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	// +11 stat-balance, so we give +3
	switch(severity_key)
		if("ATROCITY")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_STR, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_STR, 1)
