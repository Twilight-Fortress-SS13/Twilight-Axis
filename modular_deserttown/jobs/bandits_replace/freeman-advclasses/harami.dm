/datum/advclass/harami
	name = "Harāmi"
	tutorial = "«... Не все дети песков берут своё силой открытого боя. Воры, браконьеры и лазутчики дюн растворяются в миражах быстрее, чем стража Султана успевает заметить пропажу ...»"
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/freeman/harami
	category_tags = list(CTAG_FREEMAN)
	cmode_music = sound("sound/music/cmode/antag/combat_cutpurse.ogg")
	subclass_choices = list(
		/datum/class_choice/ta_dt_harami_path,
	)
	traits_applied = list(TRAIT_DODGEEXPERT)
	subclass_stats = list(
		STATKEY_SPD = 3,
		STATKEY_PER = 2,
		STATKEY_LCK = 2,
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_CON = 1,
	)
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
		"Wax Putty III" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/stealing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
	)

/datum/outfit/job/roguetown/freeman/harami/pre_equip(mob/living/carbon/human/H)
	..()
	if(!(istype(H.patron, /datum/patron/inhumen/matthios)))
		to_chat(H, span_warning("Аль-Маттиос укрывает меня тенью... Я должен нести его волю."))
		H.set_patron(/datum/patron/inhumen/matthios)
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel
	pants = /obj/item/clothing/under/roguetown/sirwal/brown
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/random
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	mask = /obj/item/clothing/mask/rogue/ragmask/red
	neck = /obj/item/clothing/neck/roguetown/coif
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	id = /obj/item/mattcoin
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/needle/thorn = 1,
		/obj/item/natural/cloth = 1,
		/obj/item/flashlight/flare/torch = 1,
	)
	H.adjust_blindness(-3)
	H.set_blindness(0)

/datum/class_choice/ta_dt_harami_path
	name = "Path"
	options = list(
		"Rogue" = list(
			"skills" = list(
				/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER,
				/datum/skill/misc/sneaking = SKILL_LEVEL_MASTER,
				/datum/skill/misc/stealing = SKILL_LEVEL_MASTER,
				/datum/skill/misc/lockpicking = SKILL_LEVEL_MASTER,
			),
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
			"beltr" = /obj/item/quiver/bolt/standard,
			"cloak" = /obj/item/clothing/cloak/dunestalker,
			"l_hand" = /obj/item/rogueweapon/sword/sabre,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
			"backpack_contents" = list(
				/obj/item/lockpickring/mundane = 1,
				/obj/item/rogueweapon/scabbard/sheath = 1,
			),
		),
		"Poacher" = list(
			"skills" = list(/datum/skill/combat/bows = SKILL_LEVEL_LEGENDARY),
			"stats" = list(STATKEY_PER = 2, STATKEY_SPD = -1),
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve,
			"beltr" = /obj/item/quiver/arrows,
			"head" = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab/raneshen,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel,
			"backpack_contents" = list(
				/obj/item/restraints/legcuffs/beartrap = 2,
			),
		),
	)
