/datum/advclass/mercenary/vaquero
	name = "Vaquero"
	tutorial = "Originating in the vibrant Kingdom of Etrusca, a 'vaquero' - the best minstrel of the kingdome, which uses music not only for playing taverns.. His song is the last thing you’ll hear in your life."
	outfit = /datum/outfit/job/roguetown/mercenary/vaquero
	class_select_category = CLASS_CAT_ETRUSCA
	cmode_music = sound("sound/music/combat_vaquero.ogg")
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BRAVO)
	subclass_languages = list(/datum/language/etruscan)
	maximum_possible_slots = 1
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_VAQUERO, TRAIT_NOBLE, TRAIT_GOODLOVER)
	subclass_virtues = list(
		/datum/virtue/combat/guarded
	)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_INT = 2,
		STATKEY_WIL = 3
	)
	subclass_stashed_items = list(
		"Sewing kit" = /obj/item/repair_kit,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/stealing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/riding = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/music = SKILL_LEVEL_LEGENDARY,
	)

/datum/outfit/job/roguetown/mercenary/vaquero/pre_equip(mob/living/carbon/human/H)
	..()
	head = /obj/item/clothing/head/roguetown/duelhat/etrusca/padded
	mouth = /obj/item/alch/rosa
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	neck = /obj/item/clothing/neck/roguetown/gorget
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shirt = /obj/item/clothing/suit/roguetown/shirt/padedetrshirt
	belt = /obj/item/storage/belt/rogue/leather
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	cloak = /obj/item/clothing/cloak/duelcape
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogue/instrument/guitar/rosa_silveredguitar
	beltl = /obj/item/rogueweapon/scabbard/sword
	l_hand = /obj/item/rogueweapon/sword/rapier/vaquero
	beltr = /obj/item/rogueweapon/scabbard/sheath
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	backpack_contents = list(
					/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
					/obj/item/rogueweapon/huntingknife/idagger/navaja = 1,
					/obj/item/lockpick = 1,
					/obj/item/flashlight/flare/torch/lantern = 1,
					/obj/item/roguekey/mercenary = 1,
					/obj/item/rogueweapon/scabbard/sheath = 1,
					/obj/item/leash = 1, // TA EDIT
					)
	H.set_blindness(0)
	H.mind?.AddSpell(new /obj/effect/proc_holder/spell/self/choose_riding_virtue_mount/vaquero)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/song/pestilent_piedpiper)
	H.merctype = 13
	var/datum/inspiration/I = new /datum/inspiration(H)
	I.grant_inspiration(H, bard_tier = BARD_T2)

/obj/effect/proc_holder/spell/self/choose_riding_virtue_mount/vaquero
	desc = "Recall the form of your treasured Vaquero's mount."
	vaquero = TRUE

/obj/effect/proc_holder/spell/self/saddleborn/whistle/vaquero
	recharge_time = 30 MINUTES

/obj/item/clothing/head/roguetown/duelhat/etrusca/padded
	max_integrity = 300
	armor = ARMOR_LEATHER
	body_parts_covered = HEAD|HAIR|EARS
	sewrepair = TRUE
	resistance_flags = FIRE_PROOF
