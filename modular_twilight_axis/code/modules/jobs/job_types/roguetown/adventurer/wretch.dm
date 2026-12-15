/datum/job/roguetown/wretch/New()
	job_traits += list(TRAIT_OUTLANDER)
	job_subclasses += list(
		/datum/advclass/wretch/twilight_corsair,
		/datum/advclass/wretch/lunacyembracer,
		/datum/advclass/wretch/twilight_blood_raider,
		/datum/advclass/wretch/gudsklor,
		/datum/advclass/wretch/thehero,
		/datum/advclass/tat_class/wretch,
		/datum/advclass/wretch/herald_of_progress,
		/datum/advclass/wretch/heretic/monk,
	)
	. = ..()

/proc/bountychoice_heretic(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
		H.put_in_hands(new /obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns)

/proc/bountychoice_hereticspy(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
		H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
		H.put_in_hands(new /obj/item/grapplinghook)

/proc/bountychoice_lunacy(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
	H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))

/proc/bountychoice_blood_raider(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	if(istype(H.dna.species, /datum/species/elf/dark))
		ADD_TRAIT(H, TRAIT_ANTHRAXI, TRAIT_GENERIC)
		to_chat(H, span_warning("Они боятся меня. Моя ловкость и зоркость не подводили ни разу на рейдах мерзких чужеземцев."))
	else
		to_chat(H, span_warning("Приспособившись к новому оружию, мне стало легче избегать охотников за головой."))

/proc/bountychoice_profane_champion(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.adjust_skillrank_up_to(/datum/skill/magic/holy, SKILL_LEVEL_MASTER, TRUE)

/proc/bountychoice_pariah(mob/living/carbon/human/H)
	H.mind.setup_mage_aspects(list("mastery" = FALSE, "major" = 0, "minor" = 1, "utilities" = 0))
	wretch_select_bounty(H)

/proc/bountychoice_pyromaniac(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/craft/engineering, SKILL_LEVEL_MASTER, TRUE)

/proc/bountychoice_outlaw(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.adjust_skillrank_up_to(/datum/skill/misc/lockpicking, SKILL_LEVEL_LEGENDARY, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/misc/sneaking, SKILL_LEVEL_LEGENDARY, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/misc/stealing, SKILL_LEVEL_LEGENDARY, TRUE)

/proc/bountychoice_necromancer(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.mind.mage_aspect_config["minor"] += 1
	H.mind.mage_aspect_config["utilities"] += 3
	H.mind.check_learnspell()

/proc/bountychoice_roguemage(mob/living/carbon/human/H)
	wretch_select_bounty(H)
	H.mind.mage_aspect_config["minor"] += 1
	H.mind.mage_aspect_config["utilities"] += 3
	H.mind.check_learnspell()

/*
/proc/outlaw_select_bounty(mob/living/carbon/human/H)
	var/datum/preferences/P = H?.client?.prefs
	var/list/roleprefs = P?.job_subprefs?["Wretch"]
	var/bounty_poster_key = roleprefs?["bounty_poster_key"]
	var/bounty_severity_key = roleprefs?["bounty_severity_key"]
	var/my_crime = roleprefs?["my_crime"]
	if(P?.preset_bounty_enabled)
		bounty_poster_key ||= P.preset_bounty_poster_key
		bounty_severity_key ||= P.preset_bounty_severity_key
		my_crime ||= P.preset_bounty_crime

	if(bounty_poster_key && !GLOB.bounty_posters[bounty_poster_key])
		bounty_poster_key = null

	if(bounty_severity_key && !GLOB.outlaw_bounty_severities[bounty_severity_key])
		bounty_severity_key = null

	if(!bounty_poster_key)
		var/list/poster_choices = list()
		for(var/key in GLOB.bounty_posters)
			poster_choices[GLOB.bounty_posters[key]] = key
		var/choice = input(H, "Who placed a bounty on you?", "Bounty Poster") as anything in poster_choices
		bounty_poster_key = poster_choices[choice]

	if(!bounty_severity_key)
		var/list/sev_choices = list()
		for(var/key in GLOB.outlaw_bounty_severities)
			sev_choices[GLOB.outlaw_bounty_severities[key]["name"]] = key
		var/choice = input(H, "How severe are your crimes?", "Bounty Amount") as anything in sev_choices
		bounty_severity_key = sev_choices[choice]
	var/bounty_poster = GLOB.bounty_posters[bounty_poster_key]

	var/list/sev_data = GLOB.outlaw_bounty_severities[bounty_severity_key]
	var/bounty_total = rand(sev_data["min"], sev_data["max"])
	if(bounty_severity_key == "ATROCITY" || bounty_severity_key == "UNFORGIVABLE")
		if(bounty_poster_key == "AZURIA")
			GLOB.outlawed_players += H.real_name
		else
			GLOB.excommunicated_players += H.real_name
	if(!my_crime)
		my_crime = input(H, "What is your crime?", "Crime") as text|null
	if(!my_crime)
		my_crime = "crimes against the Crown"

	var/race = H.dna.species
	var/gender = H.gender
	var/list/d_list = H.get_mob_descriptors()

	var/descriptor_height = build_coalesce_description_nofluff(
		d_list, H, list(MOB_DESCRIPTOR_SLOT_HEIGHT), "%DESC1%"
	)
	var/descriptor_body = build_coalesce_description_nofluff(
		d_list, H, list(MOB_DESCRIPTOR_SLOT_BODY), "%DESC1%"
	)
	var/descriptor_voice = build_coalesce_description_nofluff(
		d_list, H, list(MOB_DESCRIPTOR_SLOT_VOICE), "%DESC1%"
	)
	add_bounty(H.real_name, race, gender, descriptor_height, descriptor_body, descriptor_voice, bounty_total, my_crime, bounty_poster, null, TRUE)
	if(H.has_flaw(/datum/charflaw/wanted))
		to_chat(H, span_danger("You are wanted; you have a price on your head. Expect conflict to find you whether you seek it or not."))
	else
		switch(crimeschoice)
			if("I'm nobody")
				to_chat(H, span_warning("Антракс идут по мою душу, я не могу быть уверенным в завтрашнем дне..."))
			if("They fear me")
				wretch_select_bounty(H)
				H.change_stat(STATKEY_WIL, 1)
				H.change_stat(STATKEY_CON, 1)
				to_chat(H, span_warning("Приспособившись к новому оружию, мне стало легче избегать охотников за головой."))
*/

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

/datum/wanted_bounty/wretch/ta_optional/poacher/apply_unknown(mob/living/carbon/human/H)
	H.change_stat(STATKEY_CON, -1)

/datum/wanted_bounty/wretch/ta_optional/poacher/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.change_stat(STATKEY_PER, 1)
	H.change_stat(STATKEY_WIL, 1)
	H.change_stat(STATKEY_CON, 1)

/datum/wanted_bounty/wretch/ta_optional/excommunicated/apply_unknown(mob/living/carbon/human/H)
	GLOB.excommunicated_players |= H.real_name

/datum/wanted_bounty/wretch/ta_optional/spellblade
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/spellblade/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.change_stat(STATKEY_STR, 1)
	H.change_stat(STATKEY_CON, 1)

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
	if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
		H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
		H.put_in_hands(new /obj/item/grapplinghook)
	H.change_stat(STATKEY_SPD, 1)
	H.change_stat(STATKEY_INT, 1)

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
			H.change_stat(STATKEY_STR, 1)
		if("Path of the Crossbow - Crossbow and Bolts")
			owner_outfit.r_hand = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy
			owner_outfit.l_hand = /obj/item/quiver/bolt/heavy/bronze
			H.change_stat(STATKEY_STR, 1)
		if("Path of the Pick - Pulaski Axe")
			owner_outfit.l_hand = /obj/item/rogueweapon/stoneaxe/woodcut/pick
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
	switch(severity_key)
		if("MISDEED")
			to_chat(H, span_warning("К счастью или сожалению, я привлёк мало внимания в преступной жизни..."))
		if("HARM")
			H.change_stat(STATKEY_LCK, 1)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)


/datum/wanted_bounty/wretch/ta_optional/lunacy
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/lunacy/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
	H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
	switch(severity_key)
		if("MISDEED")
			to_chat(H, span_warning("К счастью или сожалению, я привлёк мало внимания в преступной жизни..."))
		if("HARM")
			H.change_stat(STATKEY_LCK, 1)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_unknown(mob/living/carbon/human/H)
	if(istype(H.dna.species, /datum/species/elf/dark))
		to_chat(H, span_warning("Моя прошлая жизнь не даёт мне покоя по ночам. Кошмары заставляют меня оглядываться назад чаще..."))
	else
		to_chat(H, span_warning("Антракс идут по мою душу, я не могу быть уверенным в завтрашнем дне..."))

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	if(istype(H.dna.species, /datum/species/elf/dark))
		ADD_TRAIT(H, TRAIT_ANTHRAXI, TRAIT_GENERIC)
		to_chat(H, span_warning("Они боятся меня. Моя ловкость и зоркость не подводили ни разу на рейдах мерзких чужеземцев."))
	else
		to_chat(H, span_warning("Приспособившись к новому оружию, мне стало легче избегать охотников за головой."))
	switch(severity_key)
		if("MISDEED")
			to_chat(H, span_warning("К счастью или сожалению, я привлёк мало внимания в преступной жизни..."))
		if("HARM")
			H.change_stat(STATKEY_LCK, 1)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)

/datum/wanted_bounty/wretch/stats
	severities = list(
		"MISDEED" = list("name" = "Misdeed", "min" = 100, "max" = 250), //T1 Debuff
		"HARM" = list("name" = "Harm towards lyfe (+1 LCK)", "min" = 250, "max" = 400), //T2 Debuff
		"ATROCITY" = list("name" = "Horrific atrocities (+1 ALL STATS, NO SPD AND STR)", "min" = 400, "max" = 500), //T3 Debuff
		"UNFORGIVABLE" = list("name" = "Unforgivable sins against mankind (+1 ALL STATS)", "min" = 501, "max" = 750), //Pacifism
	)
/datum/wanted_bounty/wretch/stats/apply(mob/living/carbon/human/H, list/answers)
	. = ..()
	switch(severity_key)
		if("MISDEED")
			to_chat(H, span_warning("К счастью или сожалению, я привлёк мало внимания в преступной жизни..."))
		if("HARM")
			H.change_stat(STATKEY_LCK, 1)
		if("ATROCITY")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
		if("UNFORGIVABLE")
			H.change_stat(STATKEY_CON, 1)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_LCK, 1)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_SPD, 1)
