/datum/advclass/janissary/zephyr
	name = "Janissary Zephyr"
	tutorial = "Ты — профессиональный солдат Султанского воинства, мастер дальнего боя. \
        Твой взор остер, а рука тверда: ты выслеживаешь уязвимости в доспехах врага, \
        неся погибель любому, кто осмелится бросить вызов порядку Султаната."
	outfit = /datum/outfit/job/roguetown/janissary/zephyr
	subclass_choices = list(/datum/class_choice/ta_dt_zephyr_weapon, /datum/class_choice/ta_dt_zephyr_sidearm, /datum/class_choice/ta_dt_zephyr_armor)

	category_tags = list(CTAG_JANISSARY)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_PER = 3,
		STATKEY_WIL = 2
	)
	traits_applied = list(TRAIT_DODGEEXPERT)

	subclass_skills = list(
		/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/slings = SKILL_LEVEL_MASTER,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/riding = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/crafting = SKILL_LEVEL_NOVICE,
	)
	extra_context = "Can set traps."

/datum/outfit/job/roguetown/janissary/zephyr
	parent_type = /datum/outfit/job/roguetown/janissary/armed

/datum/outfit/job/roguetown/janissary/zephyr/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	pants = /obj/item/clothing/under/roguetown/splintlegs
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/zyb
	head = /obj/item/clothing/head/roguetown/helmet/janissaryhelm

	H.adjust_blindness(-3)
	if(H.mind)
		H.set_blindness(0)
		H.verbs |= /mob/proc/haltyell


/datum/class_choice/ta_dt_zephyr_weapon
	name = "Weapon"
	options = list(
		"Crossbow" = list("beltr" = /obj/item/quiver/bolt/standard, "r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow),
		"Bow" = list("beltr" = /obj/item/quiver/arrows, "r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve),
		"Sling" = list("beltr" = /obj/item/quiver/sling/iron, "r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling),
	)

/datum/class_choice/ta_dt_zephyr_sidearm
	name = "Sidearm"
	options = list(
		"Sabre" = list("beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/sabre),
		"Whip" = list("beltl" = /obj/item/rogueweapon/whip),
		"Club" = list("beltl" = /obj/item/rogueweapon/mace/cudgel),
	)

/datum/class_choice/ta_dt_zephyr_armor
	name = "Armor"
	options = list(
		"Light Armor" = list("armor" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen),
		"Medium Armor" = list("armor" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/janissary),
	)

/datum/class_choice/ta_dt_zephyr_armor/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Light Armor")
			ADD_TRAIT(H, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
		if("Medium Armor")
			ADD_TRAIT(H, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
