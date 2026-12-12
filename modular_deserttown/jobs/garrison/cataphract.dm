/datum/job/roguetown/cataphract
	title = "Cataphract"
	flag = CATAPHRACT
	department_flag = GARRISON
	faction = "Station"
	total_positions = 3
	spawn_positions = 3
	allowed_sexes = list(MALE, FEMALE)
	allowed_ages = list(AGE_ADULT, AGE_MIDDLEAGED)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	tutorial = "Ты — Фарис, катафрактарий высочайшей выучки. \
        Ты был рожден в семье мелкой хассы и с малых лет воспитывался как радиф, ныне же ты стоишь в страже у трона Султанской династии, внимая их приказам и являясь последним оплотом рыцарской чести в эти темные времена. \
        Твой взор устремлен лишь на правящего Султана, а твоя жизнь принадлежит его безопасности. Не подведи."
	display_order = JDO_KNIGHT
	whitelist_req = TRUE
	outfit = /datum/outfit/job/roguetown/cataphract
	advclass_cat_rolls = list(CTAG_CATAPHRACT = 20)
	job_traits = list(TRAIT_NOBLE, TRAIT_STEELHEARTED, TRAIT_GUARDSMAN)
	give_bank_account = 22
	min_pq = 10
	max_pq = null
	round_contrib_points = 2

	cmode_music = sound("sound/music/combat_desert2.ogg")
	job_subclasses = list(
		/datum/advclass/cataphract/greatweapon,
		/datum/advclass/cataphract/shieldmaster,
		/datum/advclass/cataphract/dervish,
		/datum/advclass/cataphract/rais_cataphract,
		)
	same_job_respawn_delay = 30 MINUTES

/datum/outfit/job/roguetown/cataphract
	job_bitflag = BITFLAG_GARRISON
	belt = /obj/item/storage/belt/rogue/leather/steel
	backr = /obj/item/storage/backpack/rogue/satchel
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	head = /obj/item/clothing/head/roguetown/helmet/heavy/cataphract
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/shalal
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath/noble = 1,
		/obj/item/storage/keyring/cataphract = 1
	)

/datum/job/roguetown/cataphract/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	..()
	if(ishuman(L))
		var/mob/living/carbon/human/H = L
		if(H.mind)
			H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
		var/prev_real_name = H.real_name
		var/prev_name = H.name
		var/honorary = "Faris"
		if(should_wear_femme_clothes(H))
			honorary = "Farisah"
		H.real_name = "[honorary] [prev_real_name]"
		H.name = "[honorary] [prev_name]"

		for(var/X in peopleknowme)
			for(var/datum/mind/MF in get_minds(X))
				if(MF.known_people)
					MF.known_people -= prev_real_name
					H.mind.person_knows_me(MF)
	if(ishuman(L))
		var/mob/living/carbon/human/H = L
		var/client/player = H.client
		if(!player && M)
			player = M.client
		if(player?.prefs)
			if(SSmapping.config.map_name == "Desert Town")
				if(!istype(player.prefs.virtue_origin, /datum/virtue/origin/raneshen) && !istype(player.prefs.virtue_origin, /datum/virtue/origin/naledi) && !istype(player.prefs.virtue_origin, /datum/virtue/origin/zybantian))
					var/list/new_origins = list("Raneshen" = /datum/virtue/origin/raneshen,
					"Naledi" = /datum/virtue/origin/naledi,
					"Zybantu" = /datum/virtue/origin/zybantian)
					var/new_origin
					var/choice = input(player, "Your origins are not compatible with the Sultanate. Where do you hail from?", "ANCESTRY") as anything in new_origins
					if(choice)
						new_origin = new_origins[choice]
					else
						to_chat(player, span_notice("No choice detected. Picking a random compatible origin."))
						new_origin = pick(/datum/virtue/origin/raneshen, /datum/virtue/origin/naledi, /datum/virtue/origin/zybantian)
					var/datum/virtue/origin/applied_origin = new new_origin()
					player.prefs.virtue_origin = applied_origin

/datum/advclass/cataphract/greatweapon
	name = "Greatweapon Warrior"
	tutorial = "Твои тренировки были суровы, а удары твои сокрушают врагов с силой самой пустынной бури. \
    Ты довел до совершенства владение тяжелыми мечами, боевыми топорами, булавами и алебардами, что подобает истинному Фарису."
	outfit = /datum/outfit/job/roguetown/cataphract/greatweapon
	subclass_choices = list(/datum/class_choice/ta_dt_greatweapon_weapon)

	subclass_virtues = list(/datum/virtue/utility/riding)

	category_tags = list(CTAG_CATAPHRACT)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_GOODTRAINER)
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_INT = 1,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = -1,
	)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/cataphract/greatweapon
	backpack_contents = null

/datum/outfit/job/roguetown/cataphract/greatweapon/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = new /datum/voicepack/male/knight()
	H.verbs |= /mob/proc/haltyell

	H.adjust_blindness(-3)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
		H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	pants = /obj/item/clothing/under/roguetown/chainlegs/kilt
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cataphract
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	cloak = /obj/item/clothing/cloak/catcloak
	id = /obj/item/scomstone/bad/garrison

/datum/advclass/cataphract/shieldmaster
	name = "Shieldmaster"
	tutorial = "Ты обучен традиционной пешей рати, мастерски владея мечами, кистенями или палицами. \
    Твоя стойкость и искусство сочетать надежный щит с клинком делают тебя противником, чью оборону почти невозможно сокрушить!"
	outfit = /datum/outfit/job/roguetown/cataphract/shieldmaster
	subclass_choices = list(/datum/class_choice/ta_dt_shieldmaster_weapon)

	subclass_virtues = list(/datum/virtue/utility/riding)

	category_tags = list(CTAG_CATAPHRACT)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_GOODTRAINER)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_INT = 1,
		STATKEY_CON = 3,
		STATKEY_WIL = 3,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,

		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/cataphract/shieldmaster
	backpack_contents = null

/datum/outfit/job/roguetown/cataphract/shieldmaster/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = new /datum/voicepack/male/knight()
	H.verbs |= /mob/proc/haltyell

	H.adjust_blindness(-3)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
		H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail
	pants = /obj/item/clothing/under/roguetown/chainlegs/kilt
	backl = /obj/item/rogueweapon/shield/iron/zybantine
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cataphract
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	cloak = /obj/item/clothing/cloak/catcloak
	id = /obj/item/scomstone/bad/garrison

/datum/advclass/cataphract/dervish
	name = "Royal Dervish"
	tutorial = "Твои боевые навыки необычны для Фариса. \
    Твои стремительные маневры и мастерское владение клинком приводят в восторг даже самую искушенную хассу, ведь ты отдаешь предпочтение быстрым и элегантным стальным клинкам. \
    Пусть ты вполне эффективен в средних доспехах, но твои навыки уклонения по-настоящему раскроются, лишь когда ты облачишься в более легкую защиту."
	outfit = /datum/outfit/job/roguetown/cataphract/dervish
	subclass_choices = list(/datum/class_choice/ta_dt_dervish_weapon, /datum/class_choice/ta_dt_dervish_armor)

	subclass_virtues = list(/datum/virtue/utility/riding)

	traits_applied = list(TRAIT_MEDIUMARMOR, TRAIT_DODGEEXPERT, TRAIT_GOODTRAINER)
	category_tags = list(CTAG_CATAPHRACT)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 1,
		STATKEY_WIL = 3,
		STATKEY_SPD = 4,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/crossbows = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/cataphract/dervish
	backpack_contents = null

/datum/outfit/job/roguetown/cataphract/dervish/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = new /datum/voicepack/male/knight()
	H.verbs |= /mob/proc/haltyell

	H.adjust_blindness(-3)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
		H.set_blindness(0)

	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	cloak = /obj/item/clothing/cloak/catcloak
	id = /obj/item/scomstone/bad/garrison

/datum/advclass/cataphract/rais_cataphract
	name = "Rais-Cataphract"
	tutorial = "Вы - глава и абсолютный авторитет среди катафрактов, стоящий на страже Султаната. \
    Вы так долго вели элитную тяжелую кавалерию сквозь вихри войн, что Вас отметил лично Султан своим вниманием и удостоил Вас честью вести его катафрактов в бой. \
    Пусть ни один враг во всей Гримории не забывает тяжесть вашей поступи. Вашей зибантийской сталью и сокрушительным натиском кавалерии вы растоптали больше жизней, \
    чем любой придворный интриган или палач-наместник когда-либо мог занести в свои тайные списки заговоров."
	outfit = /datum/outfit/job/roguetown/cataphract/rais_cataphract
	subclass_choices = list(/datum/class_choice/ta_dt_rais_cataphract_weapon, /datum/class_choice/ta_dt_rais_cataphract_secondary_weapon)
	maximum_possible_slots = 1
	category_tags = list(CTAG_CATAPHRACT)

	subclass_virtues = list(/datum/virtue/utility/riding)

	traits_applied = list(TRAIT_HEAVYARMOR)

	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_INT = 2,
		STATKEY_PER = 2,
		STATKEY_LCK = 2
	)

	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_MASTER,
		/datum/skill/combat/swords = SKILL_LEVEL_MASTER,
		/datum/skill/combat/axes = SKILL_LEVEL_MASTER,
		/datum/skill/combat/maces = SKILL_LEVEL_MASTER,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_MASTER,
		/datum/skill/combat/unarmed = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_MASTER,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/cataphract/rais_cataphract
	backpack_contents = null

/datum/outfit/job/roguetown/cataphract/rais_cataphract/pre_equip(mob/living/carbon/human/H)
	..()
	H.dna.species.soundpack_m = new /datum/voicepack/male/knight()
	H.verbs |= /mob/proc/haltyell

	H.adjust_blindness(-3)
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/takeprotege)
		H.set_blindness(0)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	pants = /obj/item/clothing/under/roguetown/chainlegs/kilt
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cataphract
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	cloak = /obj/item/clothing/cloak/catcloak/cataphract_rais
	id = /obj/item/scomstone/garrison


/datum/class_choice/ta_dt_greatweapon_weapon
	name = "Weapon"
	options = list(
		"Claymore" = list("r_hand" = /obj/item/rogueweapon/greatsword/zwei, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Great Mace" = list("r_hand" = /obj/item/rogueweapon/mace/goden/steel, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_MASTER)),
		"Battle Axe" = list("r_hand" = /obj/item/rogueweapon/stoneaxe/battle, "skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_MASTER)),
		"Greataxe" = list("r_hand" = /obj/item/rogueweapon/greataxe/steel, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_MASTER)),
		"Estoc" = list("r_hand" = /obj/item/rogueweapon/estoc, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Lucerne" = list("r_hand" = /obj/item/rogueweapon/eaglebeak/lucerne, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_MASTER)),
		"Partizan" = list("r_hand" = /obj/item/rogueweapon/spear/partizan, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_MASTER)),
		"Lance + Scimitar" = list("r_hand" = /obj/item/rogueweapon/spear/lance, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "l_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/zybantine, "beltl" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_MASTER)),
	)

/datum/class_choice/ta_dt_shieldmaster_weapon
	name = "Weapon"
	options = list(
		"Shamshir" = list("beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/sabre/shamshir, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Whip" = list("l_hand" = /obj/item/rogueweapon/whip/antique, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_MASTER)),
		"Warhammer" = list("l_hand" = /obj/item/rogueweapon/mace/warhammer, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_MASTER)),
		"Sabre" = list("beltl" = /obj/item/rogueweapon/scabbard/sword, "l_hand" = /obj/item/rogueweapon/sword/sabre, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
	)

/datum/class_choice/ta_dt_dervish_weapon
	name = "Weapon"
	options = list(
		"Shamshir + Longbow" = list("r_hand" = /obj/item/rogueweapon/sword/sabre/shamshir, "beltl" = /obj/item/rogueweapon/scabbard/sword/noble, "backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow, "beltr" = /obj/item/quiver/arrows, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Estoc + Recurve Bow" = list("r_hand" = /obj/item/rogueweapon/estoc, "backl" = /obj/item/rogueweapon/scabbard/gwstrap, "beltr" = /obj/item/quiver/arrows, "beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Sabre + Shield" = list("beltl" = /obj/item/rogueweapon/scabbard/sword/noble, "r_hand" = /obj/item/rogueweapon/sword/sabre, "backl" = /obj/item/rogueweapon/shield/iron/zybantine, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_MASTER)),
		"Whip + Slurbow" = list("beltl" = /obj/item/rogueweapon/whip, "backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/slurbow, "beltr" = /obj/item/quiver/bolt/light, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_MASTER)),
	)

/datum/class_choice/ta_dt_dervish_armor
	name = "Armor"
	options = list(
		"Light Coat" = list("shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen, "pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants, "armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat),
		"Light Brigandine" = list("shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/raneshen, "pants" = /obj/item/clothing/under/roguetown/splintlegs, "armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue),
		"Scalemail" = list("shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail, "pants" = /obj/item/clothing/under/roguetown/chainlegs, "armor" = /obj/item/clothing/suit/roguetown/armor/plate/raneshen_scale),
	)

/datum/class_choice/ta_dt_rais_cataphract_weapon
	name = "Weapon"
	options = list(
		"Edict" = list("r_hand" = /obj/item/rogueweapon/sword/sabre/banneret, "beltl" = /obj/item/rogueweapon/scabbard/sword/royal),
		"Heavy Scimitar" = list("r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/zybantine, "beltl" = /obj/item/rogueweapon/scabbard/sword/royal),
		"Shamshir" = list("beltl" = /obj/item/rogueweapon/scabbard/sword/royal, "r_hand" = /obj/item/rogueweapon/sword/sabre/shamshir),
		"Warhammer" = list("r_hand" = /obj/item/rogueweapon/mace/warhammer/steel),
	)

/datum/class_choice/ta_dt_rais_cataphract_secondary_weapon
	name = "Secondary weapon"
	options = list(
		"Kite Shield & elvish dagger" = list("beltr" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/elvish, "l_hand" = /obj/item/rogueweapon/shield/tower/metal),
		"Crossbow & bolts" = list("l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "beltr" = /obj/item/quiver/bolt/standard),
		"Recurve Bow & arrows" = list("l_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve, "beltr" = /obj/item/quiver/bodkin),
		"Lance" = list("l_hand" = /obj/item/rogueweapon/spear/lance, "backl" = /obj/item/rogueweapon/scabbard/gwstrap),
	)

/datum/class_choice/ta_dt_rais_cataphract_secondary_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Kite Shield & elvish dagger")
			H.adjust_skillrank(/datum/skill/combat/shields, SKILL_LEVEL_MASTER, TRUE)
		if("Crossbow & bolts")
			H.adjust_skillrank(/datum/skill/combat/crossbows, SKILL_LEVEL_MASTER, TRUE)
		if("Recurve Bow & arrows")
			H.adjust_skillrank(/datum/skill/combat/bows, SKILL_LEVEL_MASTER, TRUE)
