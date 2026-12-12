/datum/advclass/gnoll/knight
	name = "Gnoll Knight"
	tutorial = "You were forged in the fires of the volcano, burn marks have long since healed, but the armor hammered against your muscle isn't so fleeting."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/gnoll/knight
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_UNCONVERTIBLE) // Flavoring

	reset_stats = FALSE // TAEDIT - ORIGINAL: reset_stats = TRUE
	subclass_stats = list(
		STATKEY_WIL = 4, // TA EDIT
		STATKEY_CON = 4, // TA EDIT
		STATKEY_SPD = 2,
		STATKEY_INT = 1, // TA EDIT
		STATKEY_STR = 3 // TA EDIT
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)
	cmode_music = sound("sound/music/cmode/antag/combat_thewall.ogg") // TA EDIT

/datum/outfit/job/roguetown/gnoll/knight
	vamp_armor_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/knight
	max_fury_stacks = 100
	shard_threshold = 44
	shard_repair_value = 20
	gnoll_claw = /obj/effect/proc_holder/spell/self/claws/gnoll/light // TA ADDITION

/datum/outfit/job/roguetown/gnoll/knight/pre_equip(mob/living/carbon/human/H)
	if(H.mind)
		H.set_species(/datum/species/gnoll)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/knight(H) // TA EDIT - ORIGINAL: new vamp_armor_type(H)
		// TA REMOVAL: H.AddComponent(/datum/component/vampiric_striker, shard_threshold, shard_repair_value, max_fury_stacks)
		neck = /obj/item/storage/belt/rogue/pouch/healing
		backr = /obj/item/storage/backpack/rogue/satchel/gnoll
		H.mind?.AddSpell(new /obj/effect/proc_holder/spell/self/claws/gnoll/axe) // TA EDIT
		don_pelt(H)
