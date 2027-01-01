/datum/species/gnoll
	inherent_traits = list(
		TRAIT_LONGSTRIDER,
		TRAIT_NO_VOICEPACK_OVERRIDE, //They have voicepack lines.
		TRAIT_IGNORESLOWDOWN,
		TRAIT_NOFALLDAMAGE1,
		TRAIT_STRENGTH_UNCAPPED,
		TRAIT_HARDDISMEMBER,
		TRAIT_NOSTINK,
		TRAIT_NASTY_EATER,
		TRAIT_ORGAN_EATER,
		TRAIT_STEELHEARTED,
		TRAIT_BASHDOORS,
		TRAIT_STRONGBITE,
		TRAIT_GNARLYDIGITS,
		TRAIT_NUDIST,
		TRAIT_HERESIARCH, //Just because I'm putting their spawns here, that's all.
		TRAIT_ZURCH,
		TRAIT_UNLYCKERABLE, //Just stop
		TRAIT_NOWW,
		TRAIT_MASTERFUL_HUNTER,
		TRAIT_TOUGH_COOKIE,
		TRAIT_HARDSOLE,
		TRAIT_BREADY,
		TRAIT_NOPAIN,
		TRAIT_BLOOD_RESISTANCE,
		TRAIT_HALLOWED,
		TRAIT_GRAVEROBBER,
	)

/datum/advclass/gnoll/generic
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_UNCONVERTIBLE, TRAIT_CRITICAL_RESISTANCE)
	reset_stats = FALSE
	maximum_possible_slots = -1
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 3,
		STATKEY_WIL = 3,
		STATKEY_SPD = 2,
		STATKEY_INT = -2,
		STATKEY_PER = -1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_MASTER,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/gnoll/generic/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.set_blindness(-3)
	REMOVE_TRAIT(H, TRAIT_BLOOD_RESISTANCE, SPECIES_TRAIT)

/datum/advclass/gnoll/champion
	reset_stats = FALSE
	maximum_possible_slots = -1
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/gnoll/champion/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.set_blindness(-3)
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, start_maxed = TRUE)

/datum/advclass/gnoll/shaman
	reset_stats = FALSE
	maximum_possible_slots = -1
	subclass_stats = list(
		STATKEY_PER = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 3,
		STATKEY_CON = 1,
		STATKEY_INT = 2
	)
	subclass_skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_MASTER,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_MASTER,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/hunting = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_EXPERT,
	)
	subclass_spells = list(
		/datum/action/cooldown/spell/gnoll/claws/light,
		/datum/action/cooldown/spell/gnoll/howl,
		/datum/action/cooldown/spell/gnoll/consume,
		/datum/action/cooldown/spell/gnoll/abduct/shaman,
		/datum/action/cooldown/spell/gnoll/track,
		/datum/action/cooldown/spell/gnoll/death_sense,
		/datum/action/cooldown/spell/gnoll/pack_tactics,
		/datum/action/cooldown/spell/convert_heretic,
	)


/datum/outfit/job/roguetown/gnoll/champion
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/head/champion
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/torso/champion
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/arms/champion
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/legs/champion
	underhide_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/underhide/champion

/datum/outfit/job/roguetown/gnoll/generic
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/head/generic
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/torso/generic
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/arms/generic
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/legs/generic
	underhide_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/underhide/generic

/datum/outfit/job/roguetown/gnoll_impure
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/head/impure
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/torso/impure
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/arms/impure
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/legs/impure
	underhide_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/underhide/impure

/datum/outfit/job/roguetown/gnoll/shaman
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/head/shaman
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/torso/shaman
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/arms/shaman
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/legs/shaman
	underhide_type = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll/underhide/shaman

// dagger
/datum/action/cooldown/spell/gnoll/claws/light
	left_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/generic/dagger/left
	right_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/generic/dagger/right

/datum/intent/dagger/thrust/gnoll_claw
	name = "claw thrust"
	miss_text = "thrusts the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("pierces", "stabs")

/datum/intent/dagger/cut/gnoll_claw
	name = "claw cut"
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("cuts", "slashes")
	damfactor = 1.1

/obj/item/rogueweapon/werewolf_claw/gnoll/generic/dagger
	name = "Gnoll Piercing Claw"
	desc = "A short, wicked claw built for rapid thrusts. Lightweight and well-balanced for shucking grapplers like oysters."
	possible_item_intents = list(/datum/intent/dagger/thrust/gnoll_claw, /datum/intent/dagger/thrust/pick, /datum/intent/dagger/cut/gnoll_claw, /datum/intent/dagger/sucker_punch)
	wbalance = WBALANCE_SWIFT
	wdefense = 3
	force = 22
	associated_skill = /datum/skill/combat/unarmed
	special = /datum/special_intent/dagger_dash

/obj/item/rogueweapon/werewolf_claw/gnoll/generic/dagger/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/generic/dagger/left
	icon_state = "claw_l"
