/datum/advclass/mercenary/twilight_desert_rider_cataphract
	name = "Desert Rider Cataphract"
	tutorial = "You once rode for the pretenders for the throne of Golden Empire. After the dust settled, you found yourself amongst the losing side of war, forced to either to die amongst other losers.. Or ride out once more, as mercenary for Desert rider brotherhood. Choice was probably, the easiest one in your life."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_SMALL)
	outfit = /datum/outfit/job/roguetown/mercenary/twilight_desert_rider_cataphract
	subclass_choices = list(/datum/class_choice/ta_desert_rider_weapon, /datum/class_choice/ta_desert_rider_helmet, /datum/class_choice/ta_desert_rider_style)
	subclass_languages = list(/datum/language/raneshi)
	origin_limits = list(/datum/virtue/origin/raneshen, /datum/virtue/origin/zybantian, /datum/virtue/origin/racial/crimson_lands)
	class_select_category = CLASS_CAT_RANESHENI
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_NOBLE)
	cmode_music = 'sound/music/combat_desertrider.ogg'
	subclass_stats = list(
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
		STATKEY_STR = 1,
		STATKEY_PER = 2,
		STATKEY_INT = -1,
		STATKEY_SPD = -1
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/mercenary/twilight_desert_rider_cataphract/pre_equip(mob/living/carbon/human/H)
	..()

	H.set_blindness(0)
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	belt = /obj/item/storage/belt/rogue/leather/shalal
	beltr = /obj/item/storage/belt/rogue/pouch/coins/poor
	neck = /obj/item/clothing/neck/roguetown/gorget
	cloak = /obj/item/clothing/cloak/catcloak
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/janissary
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	gloves = /obj/item/clothing/gloves/roguetown/chain/iron
	backr = /obj/item/storage/backpack/rogue/satchel
	backl = /obj/item/rogueweapon/shield/tower/metal
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/flashlight/flare/torch = 1,
		)
	H.merctype = 4


/datum/class_choice/ta_desert_rider_weapon
	name = "Weapon"
	options = list(
		"Shamshir" = list("skills" = list(/datum/skill/combat/swords = 4), "beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/sabre/shamshir),
		"Heavy scimitar" = list("skills" = list(/datum/skill/combat/swords = 4), "beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/zybantine),
		"Mace" = list("skills" = list(/datum/skill/combat/maces = 4), "beltl" = /obj/item/rogueweapon/mace/steel),
		"Flail" = list("skills" = list(/datum/skill/combat/whipsflails = 4), "beltl" = /obj/item/rogueweapon/flail/sflail),
		"Bardiche" = list("skills" = list(/datum/skill/combat/polearms = 4, /datum/skill/combat/swords = 3), "r_hand" = /obj/item/rogueweapon/halberd/bardiche, "l_hand" = /obj/item/rogueweapon/sword/sabre/shamshir),
	)

/datum/class_choice/ta_desert_rider_helmet
	name = "Helmet"
	options = list(
		"Cataphract helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/cataphract),
		"Jar Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet),
		"None" = list(),
	)

/datum/class_choice/ta_desert_rider_style
	name = "Archetype"
	options = list(
		"Body" = list("stats" = list(STATKEY_STR = 1, STATKEY_WIL = 1, STATKEY_CON = 1, STATKEY_INT = 1)),
		"Momentum" = list(),
	)

/datum/class_choice/ta_desert_rider_style/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Momentum")
			H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/zeybek_momentum/janissary)
