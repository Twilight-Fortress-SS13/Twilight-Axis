/datum/job/roguetown/templar/New()
	job_subclasses += list(
		/datum/advclass/templar/pathfinder,
		)
	. = ..()

/datum/job/roguetown/templar/after_spawn(mob/living/H, mob/M, latejoin = TRUE)
	..()
	if(ishuman(H))
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/churchiny = "Brother"
		if(H.titles_pref == TITLES_F)
			churchiny = "Sister"
		H.real_name = "[churchiny] [prev_real_name]"
		H.name = "[churchiny] [prev_name]"

		for(var/X in peopleknowme)
			for(var/datum/mind/MF in get_minds(X))
				if(MF.known_people)
					MF.known_people -= prev_real_name
					H.mind.person_knows_me(MF)

/datum/advclass/templar/monk
	subclass_languages = list(/datum/language/valorian)

/datum/outfit/job/roguetown/templar/monk/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)
	H.change_stat(STATKEY_STR, -1)

/datum/advclass/templar/crusader
	subclass_languages = list(/datum/language/valorian)

/datum/outfit/job/roguetown/templar/crusader/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/datum/advclass/templar/guardian
	subclass_languages = list(/datum/language/valorian)

/datum/outfit/job/roguetown/templar/guardian/pre_equip(mob/living/carbon/human/H)
	. = ..()
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

/* < pathfinder subclass > */

/datum/advclass/templar/pathfinder
	name = "Pathfinder"
	tutorial = "You are a pathfinder of the Church, the secretive counterspies of the Holy See. Your underhanded methods earn you the scorn of some of your brothers, but they know not of the wars you fight away from their gaze."
	outfit = /datum/outfit/job/roguetown/templar/pathfinder
	subclass_choices = list(/datum/class_choice/ta_pathfinder_undivided_cloak, /datum/class_choice/ta_pathfinder_noc_style, /datum/class_choice/ta_templar_pathfinder_weapon)
	subclass_languages = list(/datum/language/valorian)
	traits_applied = list(TRAIT_DODGEEXPERT)
	subclass_stats = list(
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 1,
		STATKEY_INT = 1,
		STATKEY_STR = -1
	)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/stealing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
	)
	category_tags = list(CTAG_TEMPLAR)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
	)
	extra_context = "This subclass can pick twin daggers, gaining Dual Wielder trait and increased speed, or ranged options, gaining increased perception and Mastery of their chosen weapon. Pathfinders of Eora can alternatively choose their signature rapier, the Heartstring."

/datum/outfit/job/roguetown/templar/pathfinder/pre_equip(mob/living/carbon/human/H)
	..()
	wrists = /obj/item/clothing/neck/roguetown/psicross/undivided
	cloak = /obj/item/clothing/cloak/undivided
	id = /obj/item/clothing/ring/gold
	backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/ritechalk = 1,
		/obj/item/lockpickring/mundane = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/storage/keyring/acolyte = 1
		)
	H.cmode_music = sound("sound/music/cmode/church/combat_reckoning.ogg")
	switch(H.patron?.type)
		if(/datum/patron/divine/undivided)
			wrists = /obj/item/clothing/neck/roguetown/psicross/undivided
			mask = /obj/item/clothing/mask/rogue/facemask/steel
		if(/datum/patron/divine/astrata)
			head = /obj/item/clothing/head/roguetown/roguehood/astrata
			wrists = /obj/item/clothing/neck/roguetown/psicross/astrata
			cloak = /obj/item/clothing/cloak/tabard/crusader/astrata
			mask = /obj/item/clothing/mask/rogue/facemask/steel
		if(/datum/patron/divine/abyssor)
			head = /obj/item/clothing/head/roguetown/roguehood/abyssor
			wrists = /obj/item/clothing/neck/roguetown/psicross/abyssor
			cloak = /obj/item/clothing/cloak/tabard/abyssorite
			mask = /obj/item/clothing/mask/rogue/facemask/steel
		if(/datum/patron/divine/xylix)
			wrists = /obj/item/clothing/neck/roguetown/luckcharm
			cloak = /obj/item/clothing/cloak/templar/xylixian
			mask = /obj/item/clothing/mask/rogue/facemask/xylixmask/armored //TA edit
			H.cmode_music = sound("sound/music/combat_jester.ogg")
			var/datum/inspiration/I = new /datum/inspiration(H)
			I.grant_inspiration(H, bard_tier = BARD_T1)
		if(/datum/patron/divine/dendor)
			wrists = /obj/item/clothing/neck/roguetown/psicross/dendor
			cloak = /obj/item/clothing/cloak/tabard/crusader/dendor
			mask = /obj/item/clothing/head/roguetown/dendormask/armored
			H.cmode_music = sound("sound/music/cmode/garrison/combat_warden.ogg")
			H.mind.AddSpell(new /datum/action/cooldown/spell/conjure_arcyne_ward/druid)
		if(/datum/patron/divine/necra)
			head = /obj/item/clothing/head/roguetown/necrahood
			wrists = /obj/item/clothing/neck/roguetown/psicross/necra
			cloak = /obj/item/clothing/cloak/templar/necran
			mask = /obj/item/clothing/mask/rogue/facemask/steel
		if(/datum/patron/divine/pestra)
			head = /obj/item/clothing/head/roguetown/roguehood/phys
			wrists = /obj/item/clothing/neck/roguetown/psicross/pestra
			cloak = /obj/item/clothing/cloak/templar/pestran
			mask = /obj/item/clothing/mask/rogue/facemask/steel
		if(/datum/patron/divine/eora) //Eora content from stonekeep
			head = /obj/item/clothing/head/roguetown/eoramask
			wrists = /obj/item/clothing/neck/roguetown/psicross/eora
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/eora
		if(/datum/patron/divine/ravox)
			head = /obj/item/clothing/head/roguetown/roguehood
			mask = /obj/item/clothing/head/roguetown/roguehood/ravoxgorget
			wrists = /obj/item/clothing/neck/roguetown/psicross/ravox
			cloak = /obj/item/clothing/cloak/templar/ravox
			backpack_contents = list(/obj/item/ritechalk, /obj/item/book/rogue/law, /obj/item/clothing/mask/rogue/facemask/steel, /obj/item/rogueweapon/scabbard/sheath = 1, /obj/item/storage/keyring/acolyte)
		if(/datum/patron/divine/malum)
			head = /obj/item/clothing/head/roguetown/roguehood
			wrists = /obj/item/clothing/neck/roguetown/psicross/malum
			cloak = /obj/item/clothing/cloak/templar/malumite
			mask = /obj/item/clothing/mask/rogue/facemask/steel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel
	beltr = /obj/item/storage/belt/rogue/pouch/coins/mid
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full // пока у них не будет нормальных шлемов
	gloves = /obj/item/clothing/gloves/roguetown/angle
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	// -- End of section for god specific bonuses --
	ADD_TRAIT(H, TRAIT_CLERGY_TA, TRAIT_GENERIC)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_2)	//Capped to T2 miracles.
	if(H.mind)
		SStreasury.give_money_account(ECONOMIC_LOWER_MIDDLE_CLASS, H, "Church Funding.")

/datum/outfit/job/roguetown/templar/pathfinder/choose_loadout(mob/living/carbon/human/H)
	. = ..()
	// -- Start of section for god specific bonuses --
	if(H.patron?.type == /datum/patron/divine/undivided)
		H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/astrata)
		H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
		H.cmode_music = sound("sound/music/cmode/church/combat_astrata.ogg")
	if(H.patron?.type == /datum/patron/divine/dendor)
		H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_APPRENTICE, TRUE)
		H.grant_language (/datum/language/beast)
	if(H.patron?.type == /datum/patron/divine/noc)
		H.adjust_skillrank(/datum/skill/misc/reading, SKILL_LEVEL_JOURNEYMAN, TRUE)
		H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/abyssor)
		H.adjust_skillrank(/datum/skill/labor/fishing, SKILL_LEVEL_APPRENTICE, TRUE)
		ADD_TRAIT(H, TRAIT_WATERBREATHING, TRAIT_GENERIC)
		H.grant_language(/datum/language/abyssal)
	if(H.patron?.type == /datum/patron/divine/necra)
		ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
		ADD_TRAIT(H, TRAIT_SOUL_EXAMINE, TRAIT_GENERIC)
		H.cmode_music = sound("sound/music/cmode/church/combat_necra.ogg")
	if(H.patron?.type == /datum/patron/divine/pestra)
		H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_APPRENTICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_NOVICE, TRUE)
		ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
	if(H.patron?.type == /datum/patron/divine/eora)
		ADD_TRAIT(H, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
		ADD_TRAIT(H, TRAIT_EMPATH, TRAIT_GENERIC)
		H.cmode_music = sound("sound/music/cmode/church/combat_eora.ogg")
		H.mind.special_items["Alt Tabard"] = /obj/item/clothing/cloak/templar/eoran/alt
		H.mind.special_items["Pink Robe"] = /obj/item/clothing/suit/roguetown/shirt/robe/eora/resprite/pink
		H.mind.special_items["Blue Robe"] = /obj/item/clothing/suit/roguetown/shirt/robe/eora/resprite
	if(H.patron?.type == /datum/patron/divine/malum)
		H.adjust_skillrank(/datum/skill/craft/blacksmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/armorsmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/weaponsmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/smelting, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/ravox)
		H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_APPRENTICE, TRUE)
		ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
	if(H.patron?.type == /datum/patron/divine/xylix)
		H.adjust_skillrank(/datum/skill/misc/climbing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/sneaking, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/music, SKILL_LEVEL_APPRENTICE, TRUE)

/datum/class_choice/ta_pathfinder_undivided_cloak
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undivided, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undivided, "patron" = /datum/patron/divine/undivided),
		"Clerical Cloak" = list("cloak" = /obj/item/clothing/cloak/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Clerical Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undividedcleric, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_pathfinder_noc_style
	name = "Regional vestments"
	options = list(
		"Classic" = list("head" = /obj/item/clothing/head/roguetown/roguehood/nochood, "wrists" = /obj/item/clothing/neck/roguetown/psicross/noc, "cloak" = /obj/item/clothing/cloak/tabard/crusader/noc, "mask" = /obj/item/clothing/mask/rogue/facemask/steel, "patron" = /datum/patron/divine/noc),
		"Zybantian" = list("head" = /obj/item/clothing/head/roguetown/roguehood/stargazer, "wrists" = /obj/item/clothing/neck/roguetown/psicross/noc, "mask" = /obj/item/clothing/mask/rogue/facemask/steel/owlmask, "cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/noc/stargazer, "patron" = /datum/patron/divine/noc, "cmode_music" = sound("sound/music/combat_desertrider.ogg")),
	)

/datum/class_choice/ta_templar_monk_noc_style
	name = "Regional vestments"
	options = list(
		"Classic" = list("neck" = /obj/item/clothing/neck/roguetown/psicross/noc, "cloak" = /obj/item/clothing/cloak/tabard/crusader/noc, "head" = /obj/item/clothing/head/roguetown/headband/monk, "patron" = /datum/patron/divine/noc),
		"Zybantian" = list("head" = /obj/item/clothing/head/roguetown/roguehood/stargazer, "neck" = /obj/item/clothing/neck/roguetown/psicross/noc, "mask" = /obj/item/clothing/mask/rogue/facemask/steel/owlmask, "cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/noc/stargazer, "patron" = /datum/patron/divine/noc, "cmode_music" = sound("sound/music/combat_desertrider.ogg")),
	)

/datum/class_choice/ta_templar_crusader_noc_style
	name = "Regional vestments"
	options = list(
		"Classic" = list("wrists" = /obj/item/clothing/neck/roguetown/psicross/noc, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm, "cloak" = /obj/item/clothing/cloak/tabard/crusader/noc, "patron" = /datum/patron/divine/noc),
		"Zybantian" = list("head" = /obj/item/clothing/head/roguetown/roguehood/stargazer, "wrists" = /obj/item/clothing/neck/roguetown/psicross/noc, "mask" = /obj/item/clothing/mask/rogue/facemask/steel/owlmask, "cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/noc/stargazer, "patron" = /datum/patron/divine/noc, "cmode_music" = sound("sound/music/combat_desertrider.ogg")),
	)

/datum/class_choice/ta_templar_pathfinder_weapon
	name = "Weapon"
	options = list(
		"Dagger + Parrying Dagger" = list("r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Rapier + Parrying Dagger" = list("r_hand" = /obj/item/rogueweapon/sword/rapier, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN), "stats" = list(STATKEY_PER = 2, STATKEY_SPD = 1, STATKEY_INT = 1)),
		"Recurve Bow + Dagger" = list("r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/special, "l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve, "beltl" = /obj/item/quiver/arrows, "stats" = list(STATKEY_PER = 3, STATKEY_SPD = 1), "skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_MASTER, /datum/skill/combat/knives = SKILL_LEVEL_EXPERT)),
		"Slurbow + Dagger" = list("r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/special, "l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow, "beltl" = /obj/item/quiver/bolt/light, "stats" = list(STATKEY_PER = 3, STATKEY_SPD = 1), "skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER, /datum/skill/combat/knives = SKILL_LEVEL_EXPERT)),
		"Plaguebringer Sickles" = list("patron" = /datum/patron/divine/pestra, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Devilsknives" = list("patron" = /datum/patron/divine/xylix, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/devilsknife, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/devilsknife, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Recurve Bow + Cackle Lash" = list("patron" = /datum/patron/divine/xylix, "r_hand" = /obj/item/rogueweapon/whip/xylix, "l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve, "beltl" = /obj/item/quiver/arrows, "stats" = list(STATKEY_PER = 3, STATKEY_SPD = 1), "skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_MASTER, /datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)),
		"Slurbow + Cackle Lash" = list("patron" = /datum/patron/divine/xylix, "r_hand" = /obj/item/rogueweapon/whip/xylix, "l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow, "beltl" = /obj/item/quiver/bolt/light, "stats" = list(STATKEY_PER = 3, STATKEY_SPD = 1), "skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER, /datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)),
		"The Heartstring and Misericorde" = list("patron" = /datum/patron/divine/eora, "r_hand" = /obj/item/rogueweapon/sword/rapier/eora, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/eora, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_PER = 2, STATKEY_SPD = 1, STATKEY_INT = 1)),
		"Twilight Fangs" = list("patron" = /datum/patron/divine/noc, "r_hand" = /obj/item/rogueweapon/huntingknife/throwingknife/steel/noc, "l_hand" = /obj/item/rogueweapon/huntingknife/throwingknife/steel/noc, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Dawnbringers" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/astrata, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/astrata, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Echoes of Triumph" = list("patron" = /datum/patron/divine/ravox, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/ravox, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/ravox, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Darkwater Rippers" = list("patron" = /datum/patron/divine/abyssor, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/abyssor, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/abyssor, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Madenning Thorns" = list("patron" = /datum/patron/divine/dendor, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/dendor, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/dendor, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"Osteotomes" = list("patron" = /datum/patron/divine/necra, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/necra, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/necra, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
		"The Equipoise" = list("patron" = /datum/patron/divine/necra, "r_hand" = /obj/item/rogueweapon/halberd/bardiche/twilight_necrascythe/preblessed, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_STR = 2, STATKEY_SPD = 1, STATKEY_PER = 1)),
		"Embertongues" = list("patron" = /datum/patron/divine/malum, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/malum, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/malum, "beltl" = /obj/item/rogueweapon/scabbard/sheath, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "stats" = list(STATKEY_SPD = 2, STATKEY_INT = 2, STATKEY_PER = 1)),
	)
	var/static/list/patron_daggers = list(
		/datum/patron/divine/malum = /obj/item/rogueweapon/huntingknife/idagger/steel/malum,
		/datum/patron/divine/necra = /obj/item/rogueweapon/huntingknife/idagger/steel/necra,
		/datum/patron/divine/dendor = /obj/item/rogueweapon/huntingknife/idagger/steel/dendor,
		/datum/patron/divine/abyssor = /obj/item/rogueweapon/huntingknife/idagger/steel/abyssor,
		/datum/patron/divine/ravox = /obj/item/rogueweapon/huntingknife/idagger/steel/ravox,
		/datum/patron/divine/astrata = /obj/item/rogueweapon/huntingknife/idagger/steel/astrata,
		/datum/patron/divine/noc = /obj/item/rogueweapon/huntingknife/throwingknife/steel/noc,
		/datum/patron/divine/eora = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/eora,
		/datum/patron/divine/xylix = /obj/item/rogueweapon/huntingknife/idagger/steel/devilsknife,
		/datum/patron/divine/pestra = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle,
	)

/datum/class_choice/ta_templar_pathfinder_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Dagger + Parrying Dagger")
			if(H.patron && patron_daggers[H.patron.type])
				outfit.r_hand = patron_daggers[H.patron.type]
		if("Recurve Bow + Dagger")
			if(H.patron && patron_daggers[H.patron.type])
				outfit.r_hand = patron_daggers[H.patron.type]
		if("Slurbow + Dagger")
			if(H.patron && patron_daggers[H.patron.type])
				outfit.r_hand = patron_daggers[H.patron.type]

/datum/class_choice/ta_templar_pathfinder_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Dagger + Parrying Dagger")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Plaguebringer Sickles")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Devilsknives")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Twilight Fangs")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Dawnbringers")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Echoes of Triumph")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Darkwater Rippers")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Madenning Thorns")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Osteotomes")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
		if("Embertongues")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
