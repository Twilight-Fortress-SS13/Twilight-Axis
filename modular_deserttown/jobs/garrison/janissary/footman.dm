/datum/advclass/janissary/footman
	name = "Janissary Footman"
	tutorial = "Ты — член свиты Султана. Обеспечивай безопасность Султана и его подданных, защищай власть предержащих от ужасов внешнего мира и делай всё возможное, чтобы Султанат продолжал жить."
	outfit = /datum/outfit/job/roguetown/janissary/footman
	subclass_choices = list(/datum/class_choice/ta_dt_footman_weapon)

	category_tags = list(CTAG_JANISSARY)
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 3,
		STATKEY_WIL = 2
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/slings = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/janissary/footman
	parent_type = /datum/outfit/job/roguetown/janissary/armed

/datum/outfit/job/roguetown/janissary/footman/pre_equip(mob/living/carbon/human/H)
	..()

	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/janissary
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/zyb
	head = /obj/item/clothing/head/roguetown/helmet/janissaryhelm
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs/kilt
	beltl = /obj/item/rogueweapon/whip

	H.adjust_blindness(-3)
	if(H.mind)
		H.set_blindness(0)
	H.verbs |= /mob/proc/haltyell


/datum/class_choice/ta_dt_footman_weapon
	name = "Weapon"
	options = list(
		"Scimitar & Shield" = list("r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/zybantine, "beltr" = /obj/item/rogueweapon/scabbard/sword, "backl" = /obj/item/rogueweapon/shield/iron/zybantine),
		"Warhammer & Shield" = list("r_hand" = /obj/item/rogueweapon/mace/warhammer, "backl" = /obj/item/rogueweapon/shield/iron/zybantine),
		"Bardiche" = list("r_hand" = /obj/item/rogueweapon/halberd/bardiche, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Maul - +STR/CON, -SPD/PER/INT" = list("r_hand" = /obj/item/rogueweapon/mace/maul, "l_hand" = /obj/item/reagent_containers/glass/bottle/rogue/beer, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "stats" = list(STATKEY_STR = 1, STATKEY_CON = 1, STATKEY_SPD = -1, STATKEY_PER = -1, STATKEY_INT = -1)),
	)
