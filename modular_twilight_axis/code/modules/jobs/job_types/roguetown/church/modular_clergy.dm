/datum/outfit/job/roguetown/priest/basic/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/datum/outfit/job/roguetown/keeper/basic/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/datum/outfit/job/roguetown/druid/basic/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/datum/outfit/job/roguetown/monk/basic/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/datum/advclass/proc/get_subclass_languages() // TA EDIT START
	if(!length(subclass_languages))
		return subclass_languages
	if(!istype(src, /datum/advclass/bishop) && !istype(src, /datum/advclass/acolyte) && !istype(src, /datum/advclass/martyr) && !istype(src, /datum/advclass/templar))
		return subclass_languages
	var/church_language = SSmapping?.config?.map_name == "Desert Town" ? /datum/language/raneshi : /datum/language/valorian
	var/list/languages = subclass_languages.Copy()
	for(var/i in 1 to length(languages))
		if(languages[i] == /datum/language/valorian || languages[i] == /datum/language/grenzelhoftian)
			languages[i] = church_language
	return languages // TA EDIT END
