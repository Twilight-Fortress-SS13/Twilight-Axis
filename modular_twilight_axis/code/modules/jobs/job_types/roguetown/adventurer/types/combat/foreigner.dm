/datum/advclass/foreigner/gronnadv
	name = "Norsian Griddar"
	tutorial = "You leaved your community, by your hand or by other's decision, but it not matter now. You are trying to find new home or die like a true warrior of your land."
	outfit = /datum/outfit/job/roguetown/adventurer/gronnadv
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT, CTAG_LICKER_WRETCH)
	cmode_music = sound("sound/music/combat_vagarian.ogg")
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_STEELHEARTED)
	subclass_languages = list(/datum/language/gronnic)
	subclass_stats = list(
		STATKEY_CON = 1,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2
	)

	subclass_skills = list(

		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/fishing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE		//all nomads have it

	)

/datum/outfit/job/roguetown/adventurer/gronnadv
	allowed_patrons = ALL_GRONNIC_PATRONS

/datum/outfit/job/roguetown/adventurer/gronnadv/pre_equip(mob/living/carbon/human/H)
	..()

	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/atgervi
	gloves = /obj/item/clothing/gloves/roguetown/angle/gronn
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/gronn
	shirt = /obj/item/clothing/suit/roguetown/shirt/tunic/random
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather/gronn
	neck = /obj/item/clothing/neck/roguetown/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogueweapon/scabbard/sheath
	belt = /obj/item/storage/belt/rogue/leather
	beltr = /obj/item/rogueweapon/stoneaxe/handaxe/copper
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife/stoneknife = 1,
		/obj/item/recipe_book/survival = 1
		)

	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			if(H.get_gronn_amulet()) // TA EDIT START
				id = H.get_gronn_amulet() // TA EDIT END
			else if(H.mind)
				var/talismans = list("The Wolf, Plotting", "The Spider, Rising")
				var/talismanschoice = input(H, "Choose your path", "Beasts of the North") as anything in talismans
				switch(talismanschoice)
					if("The Wolf, Plotting")
						id = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn
					if("The Spider, Rising")
						id = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/spider
			else
				id = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn
		if(/datum/patron/inhumen/graggar)
			id = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn
		if(/datum/patron/inhumen/matthios)
			id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn
		if(/datum/patron/inhumen/baotha)
			id = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn
		if(/datum/patron/divine/abyssor)
			id = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn
		if(/datum/patron/divine/dendor)
			id = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn
		else
			id = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/special

	H.dna.species.soundpack_m = new /datum/voicepack/male/evil()

/datum/advclass/foreigner/ronin
	name = "Ronin"
	tutorial = "An adventurer hailing from the distant land of Kazengun, left without a home and without a master."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_SMALL)
	outfit = /datum/outfit/job/roguetown/adventurer/ronin
	class_select_category = CLASS_CAT_NOMAD
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_PARRYEXPERT)
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	subclass_languages = list(/datum/language/kazengunese)
	cmode_music = sound("sound/music/combat_kazengite.ogg")
	subclass_stats = list(
		STATKEY_SPD = 3,
		STATKEY_INT = 2,
		STATKEY_PER = 1,
		STATKEY_STR = -2,
		STATKEY_CON = -2
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
	)
	origin_limits = list(/datum/virtue/origin/kazengun, /datum/virtue/origin/lingyue)

/datum/outfit/job/roguetown/adventurer/ronin/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("A warrior hailing from the distant land of Kazengun, far across the eastern sea."))
	head = /obj/item/clothing/head/roguetown/gasa/ronin
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves1
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1
	shirt = /obj/item/clothing/suit/roguetown/shirt/kamishimo/ronin
	shoes = /obj/item/clothing/shoes/roguetown/boots
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/rogueweapon/sword/sabre/mulyeog
	beltr = /obj/item/rogueweapon/scabbard/sword/kazengun
	armor = /obj/item/clothing/suit/roguetown/armor/basiceast
	backpack_contents = list(
		/obj/item/recipe_book/survival = 1,
		/obj/item/flashlight/flare/torch/lantern,
		)
	H.set_blindness(0)
	if(H.mind)
		H.AddComponent(/datum/component/combo_core/ronin, RONIN_GATE_DURATION, RONIN_MAX_HISTORY)

/datum/advclass/foreigner/marinero
	name = "Etruscan Marinero"
	tutorial = "You once served in the Etruscan navy \"Nauticon\", but now that the company in Lirvas has ended for you and your earned gold has come to an end, you are on the path of fortune. Perhaps you will be lucky enough to meet one of your old commanders. But something remains with you - the memory of colonization..."
	allowed_sexes = list(MALE, FEMALE)
	subclass_languages = list(/datum/language/etruscan)
	outfit = /datum/outfit/job/roguetown/adventurer/marinero
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_conquistador.ogg")
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_MEDIUMARMOR)
	class_select_category = CLASS_CAT_NOMAD
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT, CTAG_LICKER_WRETCH)
	subclass_stats = list(
		STATKEY_WIL = 1,
		STATKEY_CON = 2,
		STATKEY_PER = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/adventurer/marinero/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You once served in the Etruscan navy \"Nauticon\", but now that the company in Lirvas has ended for you and your earned gold has come to an end, you are on the path of fortune. Perhaps you will be lucky enough to meet one of your old commanders. But something remains with you - the memory of colonization..."))
	H.set_blindness(0)
	if(H.mind)
		var/weapons = list("Falchion & Buckler","Axe & Shield")
		var/weapon_choice = input(H, "Choose your weapon.", "TAKE UP ARMS") as anything in weapons
		switch(weapon_choice)
			if("Falchion & Buckler")
				H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_EXPERT, TRUE)
				backr = /obj/item/rogueweapon/shield/buckler
				beltr = /obj/item/rogueweapon/scabbard/sword
				r_hand = /obj/item/rogueweapon/sword/short/falchion
				H.change_stat(STATKEY_SPD, 2)
			if("Axe & Shield")
				H.adjust_skillrank_up_to(/datum/skill/combat/axes, SKILL_LEVEL_EXPERT, TRUE)
				H.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_APPRENTICE, TRUE)
				backr = /obj/item/rogueweapon/shield/iron
				r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel
				H.change_stat(STATKEY_STR, 2)

		armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
		pants = /obj/item/clothing/under/roguetown/splintlegs
		neck = /obj/item/clothing/neck/roguetown/gorget
		gloves = /obj/item/clothing/gloves/roguetown/fingerless/shadowgloves
		head = /obj/item/clothing/head/roguetown/headband/monk/barbarian
		mask = /obj/item/clothing/mask/rogue/ragmask/red
		belt = /obj/item/storage/belt/rogue/leather
		backl = /obj/item/storage/backpack/rogue/satchel
		beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
		wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
		shoes = /obj/item/clothing/shoes/roguetown/boots
		cloak = /obj/item/clothing/cloak/duelcape
		backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife/idagger/navaja = 1,
		/obj/item/recipe_book/survival = 1,
		/obj/item/needle/thorn,
		)
