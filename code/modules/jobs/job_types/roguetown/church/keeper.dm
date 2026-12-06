/datum/job/roguetown/keeper
	title = "Keeper"
	tutorial = "The Cult of the Keepers is a distinct branch of Pestra's fanatics who have dedicated their lives to caring for the Chimera Hearts. They believe that these monstrous creatures are Pestra's creations, designed to preserve knowledge of all the world's ailments, both physical and mental. The mysterious magic of the Chimera Hearts affects the bodies and minds of the Keepers, causing strange changes and mutations. Although the Keepers' fanatical devotion to the Hearts and their often twisted moral compass cause serious discontent among the Holy Sees, the Church tolerates their presence within its walls in light of the undeniable benefits the Hearts provide. As part of the Cult, it is your duty to not only please your Patron's great creation, but also appease the Bishop, as it is they who decide whether you are useful enough to keep around." //TA EDIT
	flag = KEEPER
	department_flag = CHURCHMEN //TA EDIT
	faction = "Station"
	total_positions = 2
	spawn_positions = 2
	allowed_ages = ALL_AGES_LIST
	allowed_patrons = list(/datum/patron/divine/pestra)
	forbidden_races = list(RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/keeper
	display_order = JDO_KEEPER
	give_bank_account = TRUE
	min_pq = 5
	max_pq = null
	round_contrib_points = 3
	same_job_respawn_delay = 20 MINUTES

	job_traits = list(TRAIT_MEDICINE_EXPERT, TRAIT_HOMESTEAD_EXPERT,
							TRAIT_ALCHEMY_EXPERT, TRAIT_SEWING_EXPERT,
							TRAIT_SURVIVAL_EXPERT, TRAIT_NOSTINK,
							TRAIT_GRABIMMUNE, TRAIT_STEELHEARTED)

	advclass_cat_rolls = list(CTAG_KEEPER = 2)
	job_subclasses = list(
		/datum/advclass/keeper
	)
	has_subprefs = FALSE // only one subclass

/datum/advclass/keeper
	name = "Keeper"
	tutorial = "The Cult of the Keepers is a distinct branch of Pestra's fanatics who have dedicated their lives to caring for the Chimera Hearts. They believe that these monstrous creatures are Pestra's creations, designed to preserve knowledge of all the world's ailments, both physical and mental. The mysterious magic of the Chimera Hearts affects the bodies and minds of the Keepers, causing strange changes and mutations. Although the Keepers' fanatical devotion to the Hearts and their often twisted moral compass cause serious discontent among the Holy Sees, the Church tolerates their presence within its walls in light of the undeniable benefits the Hearts provide. As part of the Cult, it is your duty to not only please your Patron's great creation, but also appease the Bishop, as it is they who decide whether you are useful enough to keep around." //TA EDIT
	outfit = /datum/outfit/job/roguetown/keeper/basic
	category_tags = list(CTAG_KEEPER)
	// No perception as to dissuade picking statpacks to negate the strength penalty.
	// Positive stat delta of 3. It's lower than a towner (5) & Acolyte (7), but you have outlier stats and master skills, so less stats for you.
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_WIL = 5,
		STATKEY_CON = 3,
		STATKEY_STR = -5,
		STATKEY_PER = 2
	)
	subclass_skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/masonry = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/tanning = SKILL_LEVEL_NOVICE,
		/datum/skill/labor/farming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/butchering = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_MASTER,
	)
	adv_stat_ceiling = list(STAT_STRENGTH = 6)

/datum/outfit/job/roguetown/keeper/basic/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/psicross/pestra
	cloak = /obj/item/clothing/cloak/templar/pestran
	gloves = /obj/item/clothing/gloves/roguetown/angle/phys //unique to keepers, they get the armored varient
	head = /obj/item/clothing/head/roguetown/helmet/heavy/pestran/keeper
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/phys
	shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/courtphysician/female/keeper //aurafarming, you can always swap these out with loadout items [unique varient that only keepers get]
	belt = /obj/item/storage/belt/rogue/leather/black
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle/keeper
	beltl = /obj/item/flashlight/flare/torch/lantern
	backl = /obj/item/storage/backpack/rogue/backpack
	l_hand = /obj/item/storage/belt/rogue/surgery_bag/full/physician
	backpack_contents = list(/obj/item/rogueweapon/huntingknife/idagger/steel/parrying = 1,
								/obj/item/rogueweapon/scabbard/sheath = 1,
								/obj/item/storage/belt/rogue/pouch/coins/mid = 1,
								/obj/item/heart_canister = 2,
								/obj/item/heart_blood_vial/filled = 2,
								/obj/item/heart_blood_canister/filled = 1,
								/obj/item/heart_blood_vial = 5,
								/obj/item/heart_blood_canister = 1,
								/obj/item/storage/keyring/keeper = 1)
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T3, passive_gain = CLERIC_REGEN_MINOR, start_maxed = TRUE)
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_MIDDLE_CLASS, H)
