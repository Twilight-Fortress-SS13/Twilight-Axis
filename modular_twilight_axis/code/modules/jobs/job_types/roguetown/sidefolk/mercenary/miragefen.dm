/datum/advclass/mercenary/twilight_miragefen_rogue
	name = "Miragefen Rogue"
	tutorial = "With their eloquence and thieving skills, some Tabaxi from Miragefen began offering their services to obtain necessary items or assist in combat due to their agility."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/mercenary/twilight_miragefen_rogue
	subclass_choices = list(/datum/class_choice/ta_twilight_miragefen_rogue_weapon)
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	class_select_category = CLASS_CAT_RACIAL
	maximum_possible_slots = 3
	cmode_music = sound("modular_twilight_axis/sound/music/combat_tabaxi.ogg")
	subclass_languages = list(/datum/language/raneshi)
	traits_applied = list(TRAIT_DODGEEXPERT)
	subclass_stats = list(
		STATKEY_SPD = 3,
		STATKEY_INT = 1,
		STATKEY_PER = 2,
		STATKEY_WIL = 2,
		STATKEY_STR = -1
	)

	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/stealing = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE
	)
	extra_context = "This subclass is race-limited to: Tabaxi Only."

/datum/advclass/mercenary/twilight_miragefen_rogue/New()
	..()
	forbidden_races = ALL_RACES_TYPES - /datum/species/tabaxi

/datum/outfit/job/roguetown/mercenary/twilight_miragefen_rogue/pre_equip(mob/living/carbon/human/H) //Без защиты рук и лап, хех, кошки в сапожках...
	..()
	to_chat(H, span_warning("With their eloquence and thieving skills, some Tabaxi from Miragefen began offering their services to obtain necessary items or assist in combat due to their agility."))
	pants = /obj/item/clothing/under/roguetown/trou/leather/pontifex/raneshen
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/raneshen/new_coat
	cloak = /obj/item/clothing/cloak/twilight_desert
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen
	gloves = /obj/item/clothing/gloves/roguetown/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	belt = /obj/item/storage/belt/rogue/leather/shalal
	neck = 	/obj/item/clothing/neck/roguetown/leather
	mask = /obj/item/clothing/mask/rogue/facemask/steel/miragefen_rogue
	backpack_contents = list(
		/obj/item/roguekey/mercenary,
		/obj/item/flashlight/flare/torch,
		/obj/item/lockpickring/mundane = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor
		)
	H.merctype = 4


/datum/class_choice/ta_twilight_miragefen_rogue_weapon
	name = "Weapon"
	options = list(
		"Shamshir and Sling" = list("skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT, /datum/skill/combat/slings = SKILL_LEVEL_JOURNEYMAN), "stats" = list(STATKEY_SPD = -1, STATKEY_STR = 2), "r_hand" = /obj/item/rogueweapon/sword/sabre/shamshir, "backr" = /obj/item/rogueweapon/scabbard/sword, "beltr" = /obj/item/quiver/sling/iron, "beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling),
		"Dual Daggers" = list("skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT), "beltl" = /obj/item/rogueweapon/scabbard/sheath, "beltr" = /obj/item/rogueweapon/scabbard/sheath, "r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/curved_dagger, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/curved_dagger),
		"Trident" = list("skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT, /datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN), "stats" = list(STATKEY_SPD = -1, STATKEY_STR = 2), "backr" = /obj/item/rogueweapon/scabbard/gwstrap, "r_hand" = /obj/item/rogueweapon/spear/trident, "l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/curved_dagger, "beltl" = /obj/item/quiver/bolt/light, "beltr" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow, "wrists" = /obj/item/rogueweapon/scabbard/sheath),
	)

/datum/class_choice/ta_twilight_miragefen_rogue_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Dual Daggers")
			ADD_TRAIT(H, TRAIT_DUALWIELDER, TRAIT_GENERIC)
