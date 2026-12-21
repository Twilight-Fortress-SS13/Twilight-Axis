/datum/advclass/gnoll/berserker
	name = "Gnoll Berserker"
	tutorial = "You are a warrior feared for your brutality, dedicated to using your might for your own gain. Might equals right, and you are the reminder of such a saying."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/gnoll/berserker
	cmode_music = sound("sound/music/combat_graggar.ogg")
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_UNCONVERTIBLE, TRAIT_CRITICAL_RESISTANCE) // TA EDIT - ORIGINAL: traits_applied = list(TRAIT_UNCONVERTIBLE)
	reset_stats = FALSE // TAEDIT - ORIGINAL: reset_stats = TRUE
	subclass_stats = list(
		STATKEY_STR = 5, // TA EDIT
		STATKEY_CON = 4, // TA EDIT
		STATKEY_WIL = 3,
		STATKEY_SPD = 2, // TA EDIT
		STATKEY_INT = -3,
		STATKEY_PER = -1
	)
	// Messy butchers, alright hunters
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_MASTER,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/gnoll/berserker/pre_equip(mob/living/carbon/human/H)
	if(H.mind)
		H.set_species(/datum/species/gnoll)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor(H) // TA EDIT - ORIGINAL: new vamp_armor_type(H)
		// TA REMOVAL: H.AddComponent(/datum/component/vampiric_striker, shard_threshold, shard_repair_value, max_fury_stacks)
		neck = /obj/item/storage/belt/rogue/pouch/healing
		backr = /obj/item/storage/backpack/rogue/satchel/gnoll
		// TA EDIT START
		H.mind?.AddSpell(new /obj/effect/proc_holder/spell/self/claws/gnoll/mace)
		REMOVE_TRAIT(H, TRAIT_BLOOD_RESISTANCE, SPECIES_TRAIT)
		// TA EDIT END
		don_pelt(H)
