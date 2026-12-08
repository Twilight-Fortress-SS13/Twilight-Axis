/datum/advclass/templar/guardian
	name = "Templar" // TA EDIT
	tutorial = "You are a templar of the Church, trained in heavy weaponry and zealous warfare. You are the instrument of your God's wrath, clad in silver and faith." //TA EDIT
	outfit = /datum/outfit/job/roguetown/templar/guardian
	subclass_choices = list(/datum/class_choice/ta_guardian_undivided_cloak, /datum/class_choice/ta_guardian_undivided_helmet, /datum/class_choice/ta_guardian_noc_helmet, /datum/class_choice/ta_templar_guardian_weapon) // TA EDIT
	category_tags = list(CTAG_TEMPLAR)
	subclass_languages = list(/datum/language/grenzelhoftian)
//	maximum_possible_slots = 1 // TA EDIT
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 3,
		STATKEY_INT = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
	)
	extra_context = "This subclass gains Expert skill in their weapon of choice. Taking a ranged option will provide Expert skills in Crossbows and Journeyman skills in Swordsmanship, at the cost of starting with reduced armor and atrophying in all other weapon skills." // TA EDIT

/datum/outfit/job/roguetown/templar/guardian/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/heavy/bucket
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/crusader/tief
	armor = /obj/item/clothing/suit/roguetown/armor/plate/silver
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset
	beltr = /obj/item/clothing/neck/roguetown/psicross/astrata
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	id = /obj/item/clothing/ring/silver/cleric
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogueweapon/shield/tower/holysee
	backpack_contents = list(
		/obj/item/ritechalk = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
		/obj/item/storage/keyring/acolyte = 1
		)
	H.cmode_music = sound("sound/music/cmode/church/combat_reckoning.ogg") // this is probably awful implementation. too bad!
	switch(H.patron?.type)
		if(/datum/patron/divine/undivided)
			beltr = /obj/item/clothing/neck/roguetown/psicross/undivided
		if(/datum/patron/divine/astrata)
			beltr = /obj/item/clothing/neck/roguetown/psicross/astrata
			head = /obj/item/clothing/head/roguetown/helmet/heavy/astratan
			cloak = /obj/item/clothing/cloak/templar/astratan
		if(/datum/patron/divine/abyssor)
			beltr = /obj/item/clothing/neck/roguetown/psicross/abyssor
			head = /obj/item/clothing/head/roguetown/helmet/heavy/abyssorgreathelm
			cloak = /obj/item/clothing/cloak/tabard/abyssorite
		if(/datum/patron/divine/xylix)
			beltr = /obj/item/clothing/neck/roguetown/psicross/xylix
			cloak = /obj/item/clothing/cloak/templar/xylixian
			head = /obj/item/clothing/head/roguetown/helmet/heavy/xylixhelm
			H.cmode_music = sound("sound/music/combat_jester.ogg")
		if(/datum/patron/divine/dendor)
			beltr = /obj/item/clothing/neck/roguetown/psicross/dendor
			head = /obj/item/clothing/head/roguetown/helmet/heavy/dendorhelm
			cloak = /obj/item/clothing/cloak/tabard/crusader/dendor
			H.cmode_music = sound("sound/music/cmode/garrison/combat_warden.ogg")
		if(/datum/patron/divine/necra)
			beltr = /obj/item/clothing/neck/roguetown/psicross/necra
			head = /obj/item/clothing/head/roguetown/helmet/heavy/necran
			cloak = /obj/item/clothing/cloak/templar/necran
		if(/datum/patron/divine/pestra)
			beltr = /obj/item/clothing/neck/roguetown/psicross/pestra
			head = /obj/item/clothing/head/roguetown/helmet/heavy/pestran
			cloak = /obj/item/clothing/cloak/templar/pestran
		if(/datum/patron/divine/eora) //Eora content from stonekeep
			beltr = /obj/item/clothing/neck/roguetown/psicross/eora
			head = /obj/item/clothing/head/roguetown/helmet/heavy/eoran
			cloak = /obj/item/clothing/cloak/templar/eoran
		if(/datum/patron/divine/noc)
			beltr = /obj/item/clothing/neck/roguetown/psicross/noc
			head = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm // TA EDIT
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
		if(/datum/patron/divine/ravox)
			beltr = /obj/item/clothing/neck/roguetown/psicross/ravox
			head = /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm
			cloak = /obj/item/clothing/cloak/templar/ravox
			mask = /obj/item/clothing/head/roguetown/roguehood/ravoxgorget
		if(/datum/patron/divine/malum)
			beltr = /obj/item/clothing/neck/roguetown/psicross/malum
			cloak = /obj/item/clothing/cloak/templar/malumite
			head = /obj/item/clothing/head/roguetown/helmet/heavy/malum
		if(/datum/patron/old_god)
			beltr = /obj/item/clothing/neck/roguetown/psicross
			cloak = /obj/item/clothing/cloak/tabard/crusader/psydon
	// Patron dagger in satchel
	var/patron_dagger = get_templar_patron_dagger(H)
	if(patron_dagger)
		backpack_contents += patron_dagger

	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1)	//Capped to T2 miracles with paladin devotion.
	if(H.mind)
		SStreasury.give_money_account(ECONOMIC_LOWER_MIDDLE_CLASS, H, "Church Funding.", mint_new = TRUE, mint_label = "Church funding", income_acct = LEDGER_CITIZEN_ESTATE)

/datum/outfit/job/roguetown/templar/guardian/choose_loadout(mob/living/carbon/human/H)
	. = ..()
	// -- Start of section for god specific bonuses --
	if(H.patron?.type == /datum/patron/divine/undivided)
		H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/astrata)
		H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
		H.cmode_music = sound("sound/music/cmode/church/combat_astrata.ogg")
	if(H.patron?.type == /datum/patron/divine/dendor)
		H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/climbing, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/noc)
		H.adjust_skillrank(/datum/skill/misc/reading, SKILL_LEVEL_JOURNEYMAN, TRUE) // Really good at reading... does this really do anything? No. BUT it's soulful.
		H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/magic/arcane, SKILL_LEVEL_NOVICE, TRUE)
		ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC)
	if(H.patron?.type == /datum/patron/divine/abyssor)
		H.adjust_skillrank(/datum/skill/labor/fishing, SKILL_LEVEL_APPRENTICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/swimming, SKILL_LEVEL_NOVICE, TRUE)
		ADD_TRAIT(H, TRAIT_WATERBREATHING, TRAIT_GENERIC)
		H.grant_language(/datum/language/abyssal)
	if(H.patron?.type == /datum/patron/divine/necra)
		ADD_TRAIT(H, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
		H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE) //Enough to cure rot
		H.cmode_music = sound("sound/music/cmode/church/combat_necra.ogg")
	if(H.patron?.type == /datum/patron/divine/pestra)
		H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_NOVICE, TRUE)
		ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC)
		ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
	if(H.patron?.type == /datum/patron/divine/eora)
		ADD_TRAIT(H, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
		ADD_TRAIT(H, TRAIT_EMPATH, TRAIT_GENERIC)
		H.cmode_music = sound("sound/music/cmode/church/combat_eora.ogg")
		H.mind.special_items["Alt Tabard"] = /obj/item/clothing/cloak/templar/eoran/alt // TA EDIT
		H.mind.special_items["Helmet Morphing Elixer"] = /obj/item/enchantingkit/eoran_helm_resprite // TA EDIT
	if(H.patron?.type == /datum/patron/divine/malum)
		H.adjust_skillrank(/datum/skill/craft/blacksmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/armorsmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/weaponsmithing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/craft/smelting, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/labor/lumberjacking, SKILL_LEVEL_APPRENTICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/ravox)
		H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_NOVICE, TRUE)
	if(H.patron?.type == /datum/patron/divine/xylix)
		H.adjust_skillrank(/datum/skill/misc/climbing, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/lockpicking, SKILL_LEVEL_NOVICE, TRUE)
		H.adjust_skillrank(/datum/skill/misc/music, SKILL_LEVEL_NOVICE, TRUE)
	// -- End of section for god specific bonuses --

// TA EDIT START

/datum/class_choice/ta_guardian_undivided_cloak
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undivided, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undivided_alt, "patron" = /datum/patron/divine/undivided),
		"Clerical Cloak" = list("cloak" = /obj/item/clothing/cloak/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Clerical Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undividedcleric, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_guardian_undivided_helmet
	name = "Helmet"
	options = list(
		"Bucket Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/undivided_alt, "patron" = /datum/patron/divine/undivided),
		"Barbute" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/holyseebarbute, "patron" = /datum/patron/divine/undivided),
	)
// TA EDIT END

// TA EDIT START

/datum/class_choice/ta_templar_guardian_weapon
	name = "Weapon"
	options = list(
		"Arming Sword" = list("r_hand" = /obj/item/rogueweapon/sword/church, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Longsword" = list("r_hand" = /obj/item/rogueweapon/sword/long/church, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Flail" = list("r_hand" = /obj/item/rogueweapon/flail/sflail/holysee),
		"Mace" = list("r_hand" = /obj/item/rogueweapon/mace/steel/holyseemace),
		"Battle Axe" = list("r_hand" = /obj/item/rogueweapon/stoneaxe/battle/holyseeaxe),
		"Spear" = list("r_hand" = /obj/item/rogueweapon/spear/holysee, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)),
		"Crossbow + Shortsword" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass, "r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "l_hand" = /obj/item/rogueweapon/sword/short),
		"Solar Judgement" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/sword/long/exe/astrata, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Absolutio" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/sword/long/undivided/absolutio, "beltl" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)),
		"Sunburst" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/mace/steel/holyseemace/sunburst, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)),
		"Decaritterschwerte" = list("patron" = /datum/patron/divine/undivided, "r_hand" = /obj/item/rogueweapon/sword/undivided, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Decablade" = list("patron" = /datum/patron/divine/undivided, "r_hand" = /obj/item/rogueweapon/sword/long/undivided, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Moonlight Khopesh" = list("patron" = /datum/patron/divine/noc, "r_hand" = /obj/item/rogueweapon/sword/sabre/nockhopesh, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Moonlight Kriegmesser" = list("patron" = /datum/patron/divine/noc, "r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/noc, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Swift End" = list("patron" = /datum/patron/divine/necra, "r_hand" = /obj/item/rogueweapon/flail/sflail/necraflail),
		"The Equipoise" = list("patron" = /datum/patron/divine/necra, "r_hand" = /obj/item/rogueweapon/halberd/bardiche/twilight_necrascythe/preblessed, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = 4), "armor" = /obj/item/clothing/suit/roguetown/armor/plate/silver),
		"Plaguebringer Sickles" = list("patron" = /datum/patron/divine/pestra, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT)),
		"Lance of Boils" = list("patron" = /datum/patron/divine/pestra, "r_hand" = /obj/item/rogueweapon/halberd/pestran, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)),
		"Cleansing Edge" = list("patron" = /datum/patron/divine/pestra, "r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/pestran, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Forgefiend" = list("patron" = /datum/patron/divine/malum, "r_hand" = /obj/item/rogueweapon/greatsword/grenz/flamberge/malum, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Kargrund Maul" = list("patron" = /datum/patron/divine/malum, "r_hand" = /obj/item/rogueweapon/mace/maul/grand/malum, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Summer Scythe" = list("patron" = /datum/patron/divine/dendor, "r_hand" = /obj/item/rogueweapon/halberd/bardiche/scythe, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)),
		"Cackle Lash" = list("patron" = /datum/patron/divine/xylix, "r_hand" = /obj/item/rogueweapon/whip/xylix, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)),
		"Duel Settler" = list("patron" = /datum/patron/divine/ravox, "r_hand" = /obj/item/rogueweapon/mace/goden/steel/ravox, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)),
		"Censure" = list("patron" = /datum/patron/divine/ravox, "r_hand" = /obj/item/rogueweapon/greatsword/grenz/flamberge/ravox, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)),
		"The Heartstring" = list("patron" = /datum/patron/divine/eora, "r_hand" = /obj/item/rogueweapon/sword/rapier/eora, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT), "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Tidecleaver" = list("patron" = /datum/patron/divine/abyssor, "r_hand" = /obj/item/rogueweapon/stoneaxe/battle/abyssoraxe, "skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)),
	)

/datum/class_choice/ta_templar_guardian_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Arming Sword")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Longsword")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Flail")
			H.adjust_skillrank(/datum/skill/combat/whipsflails, SKILL_LEVEL_NOVICE, TRUE)
		if("Mace")
			H.adjust_skillrank(/datum/skill/combat/maces, SKILL_LEVEL_NOVICE, TRUE)
		if("Battle Axe")
			H.adjust_skillrank(/datum/skill/combat/axes, SKILL_LEVEL_NOVICE, TRUE)
		if("Crossbow + Shortsword")
			if(outfit.beltr)
				LAZYADD(outfit.backpack_contents, outfit.beltr)
			outfit.beltr = /obj/item/quiver/bolt/standard
			H.adjust_skillrank(/datum/skill/combat/crossbows, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/combat/maces, -SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/combat/axes, -SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/combat/whipsflails, -SKILL_LEVEL_NOVICE, TRUE)
		if("Solar Judgement")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Decaritterschwerte")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Decablade")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Moonlight Khopesh")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Moonlight Kriegmesser")
			H.adjust_skillrank(/datum/skill/combat/swords, 1, TRUE)
		if("Swift End")
			H.adjust_skillrank(/datum/skill/combat/whipsflails, SKILL_LEVEL_NOVICE, TRUE)
		if("Cleansing Edge")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Forgefiend")
			H.adjust_skillrank(/datum/skill/combat/swords, SKILL_LEVEL_NOVICE, TRUE)
		if("Kargrund Maul")
			H.adjust_skillrank(/datum/skill/combat/maces, SKILL_LEVEL_NOVICE, TRUE)
// TA EDIT END

// TA EDIT START
/datum/class_choice/ta_guardian_noc_helmet
	name = "Helm Visage"
	options = list(
		"Standard" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm, "patron" = /datum/patron/divine/noc),
		"Snouted" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/nochelm/snouted, "patron" = /datum/patron/divine/noc),
	)
// TA EDIT END
