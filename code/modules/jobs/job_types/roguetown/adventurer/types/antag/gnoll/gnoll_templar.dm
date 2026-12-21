/datum/advclass/gnoll/templar
	name = "Gnoll Templar"
	tutorial = "None are as valued to protect graggarite worship as his gnoll champions themselves."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/gnoll/templar
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_UNCONVERTIBLE, TRAIT_HALLOWED)
	reset_stats = FALSE // TAEDIT - ORIGINAL: reset_stats = TRUE
	subclass_stats = list(
		STATKEY_CON = 4, // TA EDIT - ORIGINAL: 3
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 2, // TA EDIT
		STATKEY_STR = 2 // TA EDIT
	)
	subclass_skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_NOVICE,
	)
	cmode_music = sound("sound/music/combat_graggar.ogg")

/datum/outfit/job/roguetown/gnoll/templar
	vamp_armor_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/templar
	max_fury_stacks = 100
	shard_threshold = 44
	shard_repair_value = 20

/datum/outfit/job/roguetown/gnoll/templar/pre_equip(mob/living/carbon/human/H)
	if(H.mind)
		H.set_species(/datum/species/gnoll)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/templar(H) // TA EDIT - ORIGINAL: new vamp_armor_type(H)
		// TA REMOVAL: H.AddComponent(/datum/component/vampiric_striker, shard_threshold, shard_repair_value, max_fury_stacks)
		neck = /obj/item/storage/belt/rogue/pouch/healing
		backr = /obj/item/storage/backpack/rogue/satchel/gnoll
		don_pelt(H)
		var/datum/devotion/C = new /datum/devotion(H, H.patron)
		C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, start_maxed = FALSE)
		H.mind?.AddSpell(new /datum/action/cooldown/spell/convert_heretic)
		H.mind?.AddSpell(new /obj/effect/proc_holder/spell/self/claws/gnoll/longsword) // TA EDIT
		// TA REMOVAL: H.mind?.RemoveSpell(/datum/action/cooldown/spell/miracle/heal)
