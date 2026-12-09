#define VITAE_PER_DRINK 300

/datum/advclass/wretch/twilight_blood_raider
	name = "Blood Raider"
	tutorial = "Having harnessed Cain's GIFT, you came to be known as a dhampir. With mastery over your newfound abilities, you obtained the weapon through honest or not-so-honest means, you carry the consequences of your actions across the surface of Grimoria, showcasing the true might of drow craftsmanship."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	outfit = /datum/outfit/job/roguetown/wretch/twilight_blood_raider
	category_tags = list(CTAG_WRETCH)
	class_select_category = CLASS_CAT_RANGER
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_ARCYNE)
	maximum_possible_slots = 1

	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_bloodraider.ogg")
	subclass_stats = list(
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 2,
		STATKEY_INT = 2
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 4)
	subclass_skills = list(
		/datum/skill/combat/twilight_firearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/staves = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/wretch/twilight_blood_raider/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)

	if(istype(H.dna.species, /datum/species/elf/dark))
		H.set_blindness(0)
		backl = /obj/item/storage/backpack/rogue/satchel/black
		neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/bloodraider
		head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider
		armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/bloodraider
		pants = /obj/item/clothing/under/roguetown/platelegs/zizo/bloodraider
		gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/bloodraider
		r_hand = /obj/item/rogueweapon/sword/sabre/stalker
		belt = /obj/item/storage/belt/rogue/leather/double
		backpack_contents = list(
			/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
			/obj/item/rogueweapon/huntingknife/idagger/steel/stalker = 1,
			/obj/item/rope/chain = 1,
			/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
			/obj/item/chalk = 1,
			/obj/item/rogueweapon/spellbook = 1)
	else
		H.set_blindness(0)
		backl = /obj/item/storage/backpack/rogue/satchel
		neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
		head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/berserker
		armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light/handmade
		pants = /obj/item/clothing/under/roguetown/brigandinelegs
		gloves = /obj/item/clothing/gloves/roguetown/plate
		r_hand = /obj/item/rogueweapon/sword/sabre
		belt = /obj/item/storage/belt/rogue/leather
		backpack_contents = list(
			/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
			/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
			/obj/item/rope/chain = 1,
			/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
			/obj/item/chalk = 1,
			/obj/item/rogueweapon/spellbook = 1
			)
	if(H.mind)
		wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/blood_raider(H)
	H.set_patron(/datum/patron/inhumen/zizo)
	ADD_TRAIT(H, TRAIT_NOHUNGER, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOBREATH, "bloodraider")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "bloodraider")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "bloodraider")
	ADD_TRAIT(H, TRAIT_DARKVISION, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOSLEEP, "bloodraider")
	ADD_TRAIT(H, TRAIT_SILVER_BLESSED, "bloodraider")
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/bloodraider
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/bloodraider
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/bloodraider
	beltr = /obj/item/quiver/twilight_bullet/lead
	beltl = /obj/item/rogueweapon/scabbard/sword
	H.grant_language(/datum/language/undead)

	H.maxbloodpool = 3500
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool.set_fill_color("#510000")
	H.set_bloodpool(H.maxbloodpool)

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))

/datum/outfit/job/roguetown/wretch/twilight_blood_raider/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER

	drinker.adjust_bloodpool(VITAE_PER_DRINK)

#undef VITAE_PER_DRINK
