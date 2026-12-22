/datum/job/roguetown/royal_sergeant
	title = "Royal Guard Sergeant"
	flag = ROYALSERGEANT
	department_flag = GARRISON
	faction = "Station"
	total_positions = 1
	spawn_positions = 1
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	allowed_ages = list(AGE_MIDDLEAGED, AGE_OLD)
	tutorial = "Большую часть своей жизни ты прослужил в лейб-гвардии Его Величества и тебе была удостоина величайшая честь вести твоих товарищей в бой во славу Короны, \
	хоть и первостепенной твоей целью является защита дворца, семьи монарха и его свиты на этом проклятом острове.  \
	Местные глупцы считают Барона еще ЖИВЫМ, когда ты прекрасно знаешь, что он МЕРТВ, иначе быть и не может. \
	Твой долг не дать Королевской династии пасть, во имя будущего Энигмы."
	display_order = JDO_ROYALSERGEANT
	selection_color = JCOLOR_GARRISON
	whitelist_req = TRUE
	round_contrib_points = 3

	advclass_cat_rolls = list(CTAG_ROYALSERGEANT = 20)

	give_bank_account = TRUE
	min_pq = 8
	max_pq = null
	cmode_music = sound("sound/music/combat_ManAtArms.ogg")
	job_traits = list(TRAIT_GUARDSMAN, TRAIT_STEELHEARTED, TRAIT_HEAVYARMOR)
	job_subclasses = list(
		/datum/advclass/sergeant/royal_sergeant
	)
	same_job_respawn_delay = 30 MINUTES

//All skills/traits are on the loadouts. All are identical. Welcome to the stupid way we have to make sub-classes...
/datum/outfit/job/roguetown/royal_sergeant
	job_bitflag = BITFLAG_GARRISON
	pants = /obj/item/clothing/under/roguetown/chainlegs
	neck = /obj/item/clothing/neck/roguetown/gorget
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes
	belt = /obj/item/storage/belt/rogue/leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/plate
	backr = /obj/item/storage/backpack/rogue/satchel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	id = /obj/item/scomstone/garrison
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/keyring/sergeant = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		)

//Rare-ish anti-armor two hander sword. Kinda alternative of a bastard sword type. Could be cool.
/datum/advclass/sergeant/royal_sergeant
	subclass_choices = list(/datum/class_choice/garrison_cloak/royal_sergeant, /datum/class_choice/ta_royal_sergeant_sergeant_weapon, /datum/class_choice/ta_royal_sergeant_sergeant_armor, /datum/class_choice/ta_royal_sergeant_sergeant_helmet)
	name = "Royal Guard Sergeant"
	tutorial = "You are a not just anybody but the Sergeant-at-Arms of the Duchy's garrison. While you may have started as some peasant or mercenary, you have advanced through the ranks to that of someone who commands respect and wields it. Take up arms, sergeant!"
	outfit = /datum/outfit/job/roguetown/royal_sergeant/sergeant

	category_tags = list(CTAG_ROYALSERGEANT)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_INT = 1,
		STATKEY_CON = 2,//Glorified footman
		STATKEY_PER = 1, //Gets bow-skills, so give a SMALL tad of perception to aid in bow draw.
		STATKEY_WIL = 2,
	)

	tempo_capable = FALSE

	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/crossbows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER,	// We are basically identical to a regular MAA, except having better athletics to help us manage our order usage better
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT, //John Athlete apparently
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,	//Decent tracking akin to Skirmisher.
	)

/datum/outfit/job/roguetown/royal_sergeant/sergeant/pre_equip(mob/living/carbon/human/H)
	..()
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/order/movemovemove)
		H.mind.AddSpell(new /datum/action/cooldown/spell/order/takeaim)
		H.mind.AddSpell(new /datum/action/cooldown/spell/order/onfeet)
		H.mind.AddSpell(new /datum/action/cooldown/spell/order/hold)
		H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/convertrole/guard) // We'll just use Watchmen as sorta conscripts yeag?
	add_verb(H, list(/mob/proc/haltyell, /mob/living/carbon/human/mind/proc/setorders))

	if(H.mind)
		SStreasury.give_money_account(ECONOMIC_UPPER_MIDDLE_CLASS, H, "Savings.")

/datum/class_choice/garrison_cloak/royal_sergeant
	parent_type = /datum/class_choice/garrison_cloak/sergeant
	owner_label = "royal guard sergeant"


/datum/class_choice/ta_royal_sergeant_sergeant_weapon
	name = "Weapon"
	options = list(
		"Flail & Kite Shield" = list("beltr" = /obj/item/rogueweapon/mace/cudgel, "beltl" = /obj/item/rogueweapon/flail/sflail, "backl" = /obj/item/rogueweapon/shield/tower/metal, "skills" = list(/datum/skill/combat/whipsflails = 5), "stats" = list(STATKEY_STR = 2)),
		"Axe & Kite Shield" = list("beltr" = /obj/item/rogueweapon/mace/cudgel, "beltl" = /obj/item/rogueweapon/stoneaxe/battle, "backl" = /obj/item/rogueweapon/shield/tower/metal, "skills" = list(/datum/skill/combat/axes = 5), "stats" = list(STATKEY_STR = 2)),
		"Halberd & Heater" = list("r_hand" = /obj/item/rogueweapon/halberd, "l_hand" = /obj/item/rogueweapon/sword, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "beltr" = /obj/item/rogueweapon/shield/heater, "beltl" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/polearms = 5), "stats" = list(STATKEY_STR = 1)),
		"Longsword & Crossbow" = list("beltl" = /obj/item/quiver/bolt/standard, "backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "r_hand" = /obj/item/rogueweapon/sword/long, "l_hand" = /obj/item/rogueweapon/scabbard/sword, "stats" = list(STATKEY_STR = 1, STATKEY_PER = 1), "skills" = list(/datum/skill/combat/crossbows = 4)),
		"Sabre & Kite Shield" = list("backl" = /obj/item/rogueweapon/shield/tower/metal, "r_hand" = /obj/item/rogueweapon/sword/sabre, "l_hand" = /obj/item/rogueweapon/scabbard/sword, "beltr" = /obj/item/rogueweapon/mace/cudgel, "skills" = list(/datum/skill/combat/swords = 5), "stats" = list(STATKEY_STR = 1, STATKEY_PER = 1)),
		"Sabre & Pistol" = list("backl" = /obj/item/rogueweapon/sword/sabre, "r_hand" = /obj/item/twilight_powderflask, "l_hand" = /obj/item/rogueweapon/scabbard/sword, "beltl" = /obj/item/quiver/twilight_bullet/lead, "beltr" = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol, "stats" = list(STATKEY_PER = 2), "skills" = list(/datum/skill/combat/twilight_firearms = 4)),
	)

/datum/class_choice/ta_royal_sergeant_sergeant_armor
	name = "Armor"
	options = list(
		"Brigandine" = list("armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/retinue),
		"Steel Cuirass" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass),
		"Scalemail" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/scale),
		"Half-plate" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate),
	)

/datum/class_choice/ta_royal_sergeant_sergeant_helmet
	name = "Helmet"
	options = list(
		"Pigface Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface),
		"Guard Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/guard),
		"Barred Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff),
		"Bucket Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket),
		"Knight's Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight),
		"Knight's Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old),
		"Visored Sallet" = list("head" = /obj/item/clothing/head/roguetown/helmet/sallet/visored),
		"Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet),
		"Hounskull Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull),
		"Klappvisier Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan),
		"Slitted Kettle" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle),
		"None" = list(),
	)
