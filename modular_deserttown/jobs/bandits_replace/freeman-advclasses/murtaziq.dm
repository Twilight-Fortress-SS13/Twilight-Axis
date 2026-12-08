/datum/advclass/murtaziq
	name = "Murtaziq"
	tutorial = "«... Закалённые в набегах на караваны наёмники, оставившие позади честь и страх. С верным клинком и братьями по оружию ты возьмёшь своё кровью или золотом ...»"
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/freeman/murtaziq
	category_tags = list(CTAG_FREEMAN)
	cmode_music = sound("sound/music/cmode/antag/combat_cutpurse.ogg")
	subclass_choices = list(
		/datum/class_choice/ta_dt_murtaziq_weapon,
		/datum/class_choice/ta_dt_murtaziq_helm,
	)
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_CON = 1,
		STATKEY_LCK = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/outfit/job/roguetown/freeman/murtaziq/pre_equip(mob/living/carbon/human/H)
	..()
	if(!(istype(H.patron, /datum/patron/inhumen/matthios)))
		to_chat(H, span_warning("Аль-Маттиос ведёт меня в бой... Я должен нести его волю."))
		H.set_patron(/datum/patron/inhumen/matthios)
	neck = /obj/item/clothing/neck/roguetown/bevor/iron
	cloak = /obj/item/clothing/cloak/dunestalker
	armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/janissary
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
	belt = /obj/item/storage/belt/rogue/leather/cloth/sash/brown
	pants = /obj/item/clothing/under/roguetown/sirwal/brown
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/needle/thorn = 1,
		/obj/item/natural/cloth = 1,
		/obj/item/flashlight/flare/torch = 1,
	)
	id = /obj/item/mattcoin
	H.adjust_blindness(-3)
	H.set_blindness(0)

/datum/class_choice/ta_dt_murtaziq_weapon
	name = "Weapon"
	options = list(
		"Sabre & Buckler" = list(
			"r_hand" = /obj/item/rogueweapon/sword/sabre,
			"backl" = /obj/item/rogueweapon/shield/buckler,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Falchion & Kite Shield" = list(
			"r_hand" = /obj/item/rogueweapon/sword/short/falchion,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Sword & Crossbow" = list(
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"beltr" = /obj/item/quiver/bolt/standard,
			"r_hand" = /obj/item/rogueweapon/sword,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
		),
	)

/datum/class_choice/ta_dt_murtaziq_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Janissary Helm" = /obj/item/clothing/head/roguetown/helmet/janissaryhelm,
		"Raneshen Jar Helmet" = /obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet,
	)
