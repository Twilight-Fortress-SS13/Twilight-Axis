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
		/datum/advclass/wretch/ta_red_army,
	)
	. = ..()

/proc/bountychoice_poacher(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
	switch(crimeschoice)
		if("I'm nobody")
			H.change_stat(STATKEY_CON, -1)
		if("They fear me")
			wretch_select_bounty(H)
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_CON, 1)

/proc/bountychoice_spellblade(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
	switch(crimeschoice)
		if("I'm nobody")
			GLOB.excommunicated_players += H.real_name
		if("They fear me")
			wretch_select_bounty(H)
			H.change_stat(STATKEY_STR, 1)
			H.change_stat(STATKEY_CON, 1)

/proc/bountychoice_heretic(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
	switch(crimeschoice)
		if("I'm nobody")
			GLOB.excommunicated_players += H.real_name
		if("They fear me")
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				H.put_in_hands(new /obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns)
			wretch_select_bounty(H)
			H.change_stat(STATKEY_WIL, 2)
			H.change_stat(STATKEY_CON, 1)

/proc/bountychoice_hereticspy(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	if(H.patron?.type == /datum/patron/inhumen/baotha)
		var/crimeschoice_baotha = input(H, "Who is me", "How much have I done?") as anything in crimes
		switch(crimeschoice_baotha)
			if("I'm nobody")
				to_chat(H, span_purple("Я хорошо скрывался, но и тренировался плохо..."))
			if("They fear me")
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
					H.put_in_hands(new /obj/item/grapplinghook)
				wretch_select_bounty(H)
				H.change_stat(STATKEY_SPD, 1)
				H.change_stat(STATKEY_INT, 1)
	else
		var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
		switch(crimeschoice)
			if("I'm nobody")
				GLOB.excommunicated_players += H.real_name
			if("They fear me")
				if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
					H.put_in_hands(new /obj/item/clothing/mask/rogue/spectacles/inq)
					H.put_in_hands(new /obj/item/grapplinghook)
				wretch_select_bounty(H)
				H.change_stat(STATKEY_SPD, 1)
				H.change_stat(STATKEY_INT, 1)

/proc/bountychoice_vigilante(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
	switch(crimeschoice)
		if("I'm nobody")
			return
		if("They fear me")
			wretch_select_bounty(H)

/proc/bountychoice_lunacy(mob/living/carbon/human/H)
	var/crimes = list("I'm nobody", "They fear me")
	var/crimeschoice = input(H, "Who is me", "How much have I done?") as anything in crimes
	switch(crimeschoice)
		if("I'm nobody")
			GLOB.excommunicated_players += H.real_name
		if("They fear me")
			H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
			wretch_select_bounty(H)
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)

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

/datum/wanted_bounty/wretch/ta_optional/lunacy
	parent_type = /datum/wanted_bounty/wretch/ta_optional/excommunicated

/datum/wanted_bounty/wretch/ta_optional/lunacy/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.put_in_hands(new /obj/item/rogueweapon/handclaw(H))
	H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_unknown(mob/living/carbon/human/H)
	to_chat(H, span_warning("Поверхность не знает моего лица. Но мёртвые из рейдов приходят ко мне по ночам, и я всё чаще оборачиваюсь."))

/datum/wanted_bounty/wretch/ta_optional/blood_raider/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.change_stat(STATKEY_SPD, 1)
	H.change_stat(STATKEY_PER, 1)
	to_chat(H, span_warning("Они шепчут моё имя и запирают двери. Мой глаз и мой шаг ни разу не подводили меня на рейдах."))

/datum/wanted_bounty/wretch/ta_optional/blood_raider_paladin/apply_unknown(mob/living/carbon/human/H)
	H.change_stat(STATKEY_SPD, -1)
	to_chat(H, span_warning("Здесь меня никто не знает. Но паутина, которой жрицы связали мою кровь, уже тянет меня вперёд, и я иду, не оглядываясь."))

/datum/wanted_bounty/wretch/ta_optional/blood_raider_paladin/apply_wanted_bonus(mob/living/carbon/human/H, list/answers)
	H.change_stat(STATKEY_PER, 1)
	H.change_stat(STATKEY_WIL, 1)
	to_chat(H, span_warning("Они шепчутся о воине, который не знает усталости и не истекает кровью, как все. Паутина держит меня на ногах, пока не падёт последний враг."))
