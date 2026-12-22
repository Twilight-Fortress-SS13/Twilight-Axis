/datum/job/roguetown/knight_enigma
	title = "Royal Knight"
	flag = ROYALKNIGHT
	department_flag = RETINUE
	faction = "Station"
	total_positions = 2
	spawn_positions = 2
	forbidden_races = list(RACES_DESPISED)
	allowed_sexes = list(MALE, FEMALE)
	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED, AGE_OLD)
	tutorial = "Вы - воин с экспертной подготовкой; рожденный в мелком дворянстве и с юных лет воспитанный как оруженосец. \
	Ваша доблесть и воинские умения были замечены еще давно короной и теперь вы удостоены величайшей чести - быть подле Короля. \
	Уже как 12 лет вы защищаете его в этом проклятом баронстве. Вам не на кого положиться, кроме как на себя, Короля и маршала, \
	а также королевскую гвардию, ведь за стенами замка лишь гнилозубые крестьяне и глупцы, что слепо отрицают смерть Барона."
	display_order = JDO_ROYALKNIGHT
	whitelist_req = TRUE
	outfit = /datum/outfit/job/roguetown/knight_enigma
	advclass_cat_rolls = list(CTAG_ROYALKNIGHT = 20)
	job_traits = list(TRAIT_NOBLE, TRAIT_STEELHEARTED, TRAIT_EXPERT_HUNTER)
	give_bank_account = TRUE
	min_pq = 10
	max_pq = null
	round_contrib_points = 2
	same_job_respawn_delay = 30 MINUTES

	cmode_music = sound("modular_twilight_axis/sound/music/combat/combat_retinue.ogg")

	job_subclasses = list(
		/datum/advclass/knight_enigma/heavy
		)

/datum/outfit/job/roguetown/knight_enigma
	job_bitflag = BITFLAG_GARRISON

/datum/job/roguetown/knight_enigma/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(ishuman(L))
		var/mob/living/carbon/human/H = L
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/honorary = "Ser"
		if(should_wear_femme_clothes(H))
			honorary = "Dame"
		// check if they already have it to avoid stacking titles
		if(findtextEx(H.real_name, "[honorary] ") == 0)
			H.real_name = "[honorary] [prev_real_name]"
			H.name = "[honorary] [prev_name]"

		for(var/X in peopleknowme)
			for(var/datum/mind/MF in get_minds(X))
				if(MF.known_people)
					MF.known_people -= prev_real_name
					H.mind.person_knows_me(MF)


/datum/outfit/job/roguetown/knight_enigma
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel
	backr = /obj/item/storage/backpack/rogue/satchel
	id = /obj/item/scomstone/bad/garrison
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full
	pants = /obj/item/clothing/under/roguetown/platelegs

/datum/advclass/knight_enigma/heavy
	subclass_choices = list(/datum/class_choice/garrison_cloak/royal_knight, /datum/class_choice/ta_knight_enigma_heavy_weapon, /datum/class_choice/ta_knight_enigma_heavy_helmet, /datum/class_choice/ta_helm_decor/knight)
	name = "Royal Knight"
	tutorial = "Вы - воин с экспертной подготовкой; рожденный в мелком дворянстве и с юных лет воспитанный как оруженосец. \
	Ваша доблесть и воинские умения были замечены еще давно короной и теперь вы удостоены величайшей чести - быть подле Короля. \
	Уже как 12 лет вы защищаете его в этом проклятом баронстве. Вам не на кого положиться, кроме как на себя, Короля и маршала, \
	а также королевскую гвардию, ведь за стенами замка лишь гнилозубые крестьяне и глупцы, что слепо отрицают смерть Барона."
	outfit = /datum/outfit/job/roguetown/knight_enigma/heavy

	category_tags = list(CTAG_ROYALKNIGHT)
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_STR = 4,
		STATKEY_INT = 2,
		STATKEY_CON = 3,
		STATKEY_PER = 1,
		STATKEY_WIL = 2,
		STATKEY_SPD = -2,
	)

	tempo_capable = FALSE

	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_MASTER,
		/datum/skill/combat/swords = SKILL_LEVEL_MASTER,
		/datum/skill/combat/axes = SKILL_LEVEL_MASTER,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_MASTER,
		/datum/skill/combat/maces = SKILL_LEVEL_MASTER,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)
	subclass_virtues = list(
		/datum/virtue/utility/riding
	)
/datum/outfit/job/roguetown/knight_enigma/heavy/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = new /datum/voicepack/male/knight()
	H.verbs |= /mob/proc/haltyell

	if(H.mind)


		backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/storage/keyring/knightenigma = 1,
		)
	if(H.mind)
		SStreasury.give_money_account(ECONOMIC_UPPER_CLASS, H, "Savings.")
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)

/datum/class_choice/garrison_cloak/royal_knight
	parent_type = /datum/class_choice/garrison_cloak/knight
	owner_label = "royal knight"


/datum/class_choice/ta_knight_enigma_heavy_weapon
	name = "Weapon"
	options = list(
		"Zweihander" = list("r_hand" = /obj/item/rogueweapon/greatsword/grenz, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Great Mace" = list("r_hand" = /obj/item/rogueweapon/mace/goden/steel),
		"Battle Axe & Shield" = list("r_hand" = /obj/item/rogueweapon/stoneaxe/battle, "backl" = /obj/item/rogueweapon/shield/tower/metal),
		"Poleaxe" = list("r_hand" = /obj/item/rogueweapon/greataxe/steel/knight, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Estoc" = list("r_hand" = /obj/item/rogueweapon/estoc, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Lucerne" = list("r_hand" = /obj/item/rogueweapon/eaglebeak/lucerne, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Partizan" = list("r_hand" = /obj/item/rogueweapon/spear/partizan, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Longsword & Shield" = list("beltl" = /obj/item/rogueweapon/scabbard/sword/noble, "r_hand" = /obj/item/rogueweapon/sword/long, "backl" = /obj/item/rogueweapon/shield/tower/metal),
		"Flail & Shield" = list("beltr" = /obj/item/rogueweapon/flail/sflail, "backl" = /obj/item/rogueweapon/shield/tower/metal),
		"Warhammer & Shield" = list("beltr" = /obj/item/rogueweapon/mace/warhammer/steel, "backl" = /obj/item/rogueweapon/shield/tower/metal),
		"Sabre & Shield" = list("beltl" = /obj/item/rogueweapon/scabbard/sword/noble, "r_hand" = /obj/item/rogueweapon/sword/sabre, "backl" = /obj/item/rogueweapon/shield/tower/metal),
	)

/datum/class_choice/ta_knight_enigma_heavy_helmet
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
