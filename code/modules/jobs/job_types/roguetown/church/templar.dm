//shield flail or longsword, tief can be this with red cross

/datum/job/roguetown/templar
	title = "Templar"
	flag = TEMPLAR
	department_flag = CHURCHMEN
	faction = "Station"
	tutorial = "A warrior of their patron, a Templar is a highly-skilled martial in service to the Church, tasked with settling all manner of disputes with a firm hand or blade. They guard the physical premises and police thought both within and without, and keep a watchful eye against the dangers of heresy and nite-creechers. They are necessarily well-read on their patron's teachings."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	allowed_patrons = ALL_DIVINE_PATRONS
	outfit = /datum/outfit/job/roguetown/templar
	min_pq = 6 //Deus vult, but only according to the proper escalation rules
	max_pq = null
	round_contrib_points = 2
	quest_claim_barred = TRUE
	total_positions = 4
	spawn_positions = 4
	advclass_cat_rolls = list(CTAG_TEMPLAR = 20)
	display_order = JDO_TEMPLAR
	same_job_respawn_delay = 30 MINUTES
	give_bank_account = TRUE
	job_traits = list(TRAIT_RITUALIST, TRAIT_STEELHEARTED, TRAIT_CLERGY)

	//No nobility for you, being a member of the clergy means you gave UP your nobility. It says this in many of the church tutorial texts.
	virtue_restrictions = list(/datum/virtue/utility/noble)
	quirk_restrictions = list(/datum/quirk/noble)
	vice_restrictions = list(/datum/charflaw/silverweakness, /datum/charflaw/wanted)
	job_subclasses = list(
		/datum/advclass/templar/monk,
	//	/datum/advclass/templar/crusader,
		/datum/advclass/templar/guardian,
		/datum/advclass/templar/maris
	)

/datum/job/roguetown/templar/after_spawn(mob/living/templar, mob/player, latejoin = TRUE)
	. = ..()
	if(ishuman(templar))
		var/mob/living/carbon/human/H = templar
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/honorary = "Brother"
		if(H.titles_pref == TITLES_F)
			honorary = "Sister"
		if(findtextEx(H.real_name, "[honorary] ") == 0)
			H.real_name = "[honorary] [prev_real_name]"
			H.name = "[honorary] [prev_name]"

		for(var/X in peopleknowme)
			for(var/datum/mind/MF in get_minds(X))
				if(MF.known_people)
					MF.known_people -= prev_real_name
					H.mind.person_knows_me(MF)

/datum/outfit/job/roguetown/templar
	job_bitflag = BITFLAG_HOLY_WARRIOR
	has_loadout = TRUE
	allowed_patrons = ALL_DIVINE_PATRONS
/*
/datum/advclass/templar/crusader
	name = "Templar"
	tutorial = "A warrior of their patron, a Templar is a highly-skilled martial in service to the Church, tasked with settling all manner of disputes with a firm hand or blade. They guard the physical premises and police thought both within and without, and keep a watchful eye against the dangers of heresy and nite-creechers. They are necessarily well-read on their patron's teachings."
	outfit = /datum/outfit/job/roguetown/templar/crusader
	subclass_choices = list(/datum/class_choice/ta_crusader_undivided_cloak, /datum/class_choice/ta_crusader_undivided_helmet, /datum/class_choice/ta_templar_crusader_noc_style, /datum/class_choice/ta_templar_crusader_weapon) // TA EDIT
	category_tags = list(CTAG_TEMPLAR)
	subclass_languages = list(/datum/language/grenzelhoftian)
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_WIL = 3,
		STATKEY_STR = 2,
		STATKEY_CON = 2,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,	//May tone down to 2; seems OK.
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
	extra_context = "This subclass gains Expert skill in their weapon of choice."

/datum/outfit/job/roguetown/templar/crusader/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/helmet/heavy/holysee
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	cloak = /obj/item/clothing/cloak/tabard/crusader/tief
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/holysee
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	gloves = /obj/item/clothing/gloves/roguetown/chain
	belt = /obj/item/storage/belt/rogue/leather/steel
	pants = /obj/item/clothing/under/roguetown/chainlegs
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
			head = snouthelm_pick(H, /obj/item/clothing/head/roguetown/helmet/heavy/nochelm, /obj/item/clothing/head/roguetown/helmet/heavy/nochelm/snouted)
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
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_2)	//Capped to T2 miracles.
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

/datum/outfit/job/roguetown/templar/crusader/choose_loadout(mob/living/carbon/human/H)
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
*/

// TA EDIT START

/datum/class_choice/ta_templar_crusader_weapon
	name = "Weapon"
	options = list(
		"Arming Sword" = list("r_hand" = /obj/item/rogueweapon/sword/church, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Longsword" = list("r_hand" = /obj/item/rogueweapon/sword/long/church, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Flail" = list("r_hand" = /obj/item/rogueweapon/flail/sflail/holysee),
		"Mace" = list("r_hand" = /obj/item/rogueweapon/mace/steel/holyseemace),
		"Battle Axe" = list("r_hand" = /obj/item/rogueweapon/stoneaxe/battle/holyseeaxe),
		"Spear" = list("r_hand" = /obj/item/rogueweapon/spear/holysee, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)),
		"Solar Judgement" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/sword/long/exe/astrata, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Absolutio" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/sword/long/undivided/absolutio, "beltl" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)),
		"Sunburst" = list("patron" = /datum/patron/divine/astrata, "r_hand" = /obj/item/rogueweapon/mace/steel/holyseemace/sunburst, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)),
		"Decaritterschwerte" = list("patron" = /datum/patron/divine/undivided, "r_hand" = /obj/item/rogueweapon/sword/undivided, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Decablade" = list("patron" = /datum/patron/divine/undivided, "r_hand" = /obj/item/rogueweapon/sword/long/undivided, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Moonlight Khopesh" = list("patron" = /datum/patron/divine/noc, "r_hand" = /obj/item/rogueweapon/sword/sabre/nockhopesh, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Moonlight Kriegmesser" = list("patron" = /datum/patron/divine/noc, "r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/noc, "beltl" = /obj/item/rogueweapon/scabbard/sword),
		"Swift End" = list("patron" = /datum/patron/divine/necra, "r_hand" = /obj/item/rogueweapon/flail/sflail/necraflail),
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

/datum/class_choice/ta_templar_crusader_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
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
/datum/class_choice/ta_crusader_undivided_cloak
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undivided, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undivided_alt, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_crusader_undivided_helmet
	name = "Helmet"
	options = list(
		"Sallet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/undivided, "patron" = /datum/patron/divine/undivided),
		"Barbute" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/holyseebarbute, "patron" = /datum/patron/divine/undivided),
	)
// TA EDIT END
