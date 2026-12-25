/datum/advclass/mujizat_musaid //Support Cleric, Heavy armor, unarmed, miracles.
	name = "Mujizat-Musaid"
	tutorial = "«... Среди них был пророк - тот, что предвещал Посланника, который освободит их народ от оков рабства ...»"
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_DESPISED)
	outfit = /datum/outfit/job/roguetown/freeman/mujizat_musaid
	category_tags = list(CTAG_FREEMAN)
	maximum_possible_slots = 1 // We only want one of these.
	subclass_choices = list(/datum/class_choice/ta_dt_mujizat_path)
	traits_applied = list(TRAIT_CIVILIZEDBARBARIAN, TRAIT_RITUALIST)
	subclass_stats = list(
		STATKEY_STR = 4,// LETS WRASSLE
		STATKEY_WIL = 4,// This is our Go Big stat, we want lots of stamina for miracles and WRASSLIN.
		STATKEY_LCK = 2,//We have a total of +12 in stats.
		STATKEY_CON = 1
	)
	subclass_skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_MASTER,
		/datum/skill/combat/wrestling = SKILL_LEVEL_MASTER,  // Unarmed if we want to kick ass for the lord(you do, this is what you SHOULD DO!!)
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
        /datum/skill/misc/tracking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN, // We can substitute for a sawbones, but aren't as good and dont have access to surgical tools
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER, //We are the True Mathlete
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
	)
	cmode_music = sound("sound/music/Iconoclast.ogg")

/datum/outfit/job/roguetown/freeman/mujizat_musaid/pre_equip(mob/living/carbon/human/H)
	..()
	if (!(istype(H.patron, /datum/patron/inhumen/matthios)))	//This is the only class that forces Matthios. Needed for miracles + limited slot.
		to_chat(H, span_warning("Matthios embraces me.. I must uphold his creed. I am his light in the darkness."))
		H.set_patron(/datum/patron/inhumen/matthios)
	belt = /obj/item/storage/belt/rogue/leather/cloth/sash/brown
	pants = /obj/item/clothing/under/roguetown/sirwal/brown
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
					/obj/item/needle/thorn = 1,
					/obj/item/natural/cloth = 1,
					/obj/item/flashlight/flare/torch = 1,
					/obj/item/ritechalk = 1,
					)
	id = /obj/item/mattcoin
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MAJOR, start_maxed = TRUE)	//Starts off maxed out.
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/matthios/raze)
		r_hand = /obj/item/rogueweapon/woodstaff
		head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/raneshi_hmamluk
		armor = /obj/item/clothing/suit/roguetown/armor/plate/full/raneshen_plated
		beltr = /obj/item/rogueweapon/katar
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah
		shoes = /obj/item/clothing/shoes/roguetown/shalal/reinforced
		cloak = /obj/item/clothing/cloak/dunestalker
		neck = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios

/datum/advclass/mujizat_musaid/post_equip(mob/living/carbon/human/human)
	. = ..()

	if(human.ta_is_golden_serpent)
		ADD_TRAIT(human, TRAIT_CYCLOPS_RIGHT, JOB_TRAIT)
		ADD_TRAIT(human, TRAIT_IGNOREDAMAGESLOWDOWN, JOB_TRAIT)
		ADD_TRAIT(human, TRAIT_NOPAINSTUN, JOB_TRAIT)
		human.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_LEGENDARY, TRUE)
		human.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_LEGENDARY, TRUE)
		human.change_stat(STATKEY_CON, 2)
		human.change_stat(STATKEY_LCK, -2)
		return
	else if(human.ta_is_oathbreaker)
		ADD_TRAIT(human, TRAIT_MEDIUMARMOR, JOB_TRAIT)
		ADD_TRAIT(human, TRAIT_OATHBREAKER, JOB_TRAIT)
		human.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_MASTER, TRUE)
		human.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_EXPERT, TRUE)
		human.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_JOURNEYMAN, TRUE)
		human.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_JOURNEYMAN, TRUE)
		return

	ADD_TRAIT(human, TRAIT_HEAVYARMOR, JOB_TRAIT)
	human.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_JOURNEYMAN, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/staves, SKILL_LEVEL_EXPERT, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_JOURNEYMAN, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_JOURNEYMAN, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/whipsflails, SKILL_LEVEL_EXPERT, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_MASTER, TRUE)
	human.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_MASTER, TRUE)

/datum/class_choice/ta_dt_mujizat_path
	name = "Path"
	options = list(
		"Chosen of Matthios" = list(
			"r_hand" = /obj/item/rogueweapon/woodstaff,
			"head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/raneshi_hmamluk,
			"armor" = /obj/item/clothing/suit/roguetown/armor/plate/full/raneshen_plated,
			"beltr" = /obj/item/rogueweapon/katar,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah,
			"shoes" = /obj/item/clothing/shoes/roguetown/shalal/reinforced,
			"cloak" = /obj/item/clothing/cloak/dunestalker,
		),
		"Oathbreaker" = list(
			"r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser/zybantine,
			"cloak" = /obj/item/clothing/cloak/dunestalker,
			"armor" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/janissary,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/chargah,
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"belt" = /obj/item/storage/belt/rogue/leather/steel,
			"pants" = /obj/item/clothing/under/roguetown/chainlegs/iron,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/armor/shalal,
			"backl" = /obj/item/rogueweapon/shield/iron/zybantine,
			"head" = /obj/item/clothing/head/roguetown/helmet/janissaryhelm,
			"gloves" = /obj/item/clothing/gloves/roguetown/chain/iron,
			"wrists" = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios,
			"neck" = /obj/item/clothing/neck/roguetown/gorget/steel,
		),
		"Golden Serpent" = list(
			"r_hand" = null,
			"head" = /obj/item/clothing/head/roguetown/headband/monk,
			"mask" = /obj/item/clothing/mask/rogue/eyepatch,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk,
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted,
			"armor" = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/iconoclast,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/robe/monk/holy,
			"shoes" = /obj/item/clothing/shoes/roguetown/sandals,
			"cloak" = null,
			"beltr" = null,
		),
	)

/datum/class_choice/ta_dt_mujizat_path/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	H.ta_is_golden_serpent = option == "Golden Serpent"
	H.ta_is_oathbreaker = option == "Oathbreaker"
	if(H.ta_is_golden_serpent)
		var/static/list/safe_bodyzones = list(
			BODY_ZONE_HEAD,
			BODY_ZONE_CHEST,
			BODY_ZONE_R_ARM,
			BODY_ZONE_L_LEG,
			BODY_ZONE_R_LEG,
		)
		for(var/obj/item/bodypart/limb in H.bodyparts)
			if(limb.body_zone in safe_bodyzones)
				continue
			limb.drop_limb()
			qdel(limb)
		var/obj/item/bodypart/l_arm/prosthetic/bronzeleft/left_arm = new()
		left_arm.attach_limb(H)
