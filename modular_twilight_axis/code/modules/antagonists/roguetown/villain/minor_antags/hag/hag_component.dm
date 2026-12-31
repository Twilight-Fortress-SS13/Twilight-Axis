GLOBAL_LIST_EMPTY(boon_registry)
GLOBAL_LIST_EMPTY(prepared_boons)

/datum/component/hag_curio_tracker/New(list/raw_args)
	. = ..()
	boon_registry = GLOB.boon_registry
	prepared_boons = GLOB.prepared_boons

// Misc things and component changes
/obj/effect/spawner/lootdrop/hag/mothers_cache
	loot = list(
		/obj/effect/spawner/lootdrop/hag/enchanted_moss = 100
	)

/datum/advclass/hag
	traits_applied = list(TRAIT_RITUALIST, TRAIT_ALCHEMY_EXPERT,
							TRAIT_ANCIENT_HAG, TRAIT_EDIT_DESCRIPTORS,
							TRAIT_HOMESTEAD_EXPERT, TRAIT_SEWING_EXPERT,
							TRAIT_ZOMBIE_IMMUNE, TRAIT_NOMOOD,
							TRAIT_UNLYCKERABLE, TRAIT_BOGWALKER,
							TRAIT_NITEVISION, TRAIT_NOHUNGER,
							TRAIT_TECHNOPHOBE, TRAIT_NOPVE, TRAIT_UNCONVERTIBLE,
							TRAIT_NOWW, TRAIT_NODISMEMBER, TRAIT_DEATHSIGHT, TRAIT_SOUL_EXAMINE,
							TRAIT_NASTY_EATER, TRAIT_ANTISCRYING, TRAIT_WATERBREATHING,
							TRAIT_TOXIMMUNE, TRAIT_ZOMBIE_IMMUNE, TRAIT_LIGHT_STEP,
							TRAIT_HARDSOLE, TRAIT_BREADY, TRAIT_LONGSTRIDER,
							TRAIT_ZURCH, TRAIT_COMBAT_NONEWSKILLS, TRAIT_SEEPRICES,
							TRAIT_EXTEROCEPTION, TRAIT_EMPATH, TRAIT_HERETIC_SEER,
							TRAIT_INTELLECTUAL)

	subclass_languages = list(
		/datum/language/oldazurian,
		/datum/language/elvish,
		/datum/language/dwarvish,
		/datum/language/celestial,
		/datum/language/raneshi,
		/datum/language/hellspeak,
		/datum/language/orcish,
		/datum/language/grenzelhoftian,
		/datum/language/otavan,
		/datum/language/etruscan,
		/datum/language/gronnic,
		/datum/language/kazengunese,
		/datum/language/lingyuese,
		/datum/language/draconic,
		/datum/language/undercommon,
		/datum/language/aavnic,
		/datum/language/gyedzenese,
		/datum/language/valorian,
		/datum/language/beast,
		/datum/language/abyssal
	)

	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 6, "ward" = FALSE)

	subclass_skills = list(
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/sneaking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_MASTER,
		/datum/skill/craft/traps = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/medicine = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/alchemy = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/sewing = SKILL_LEVEL_MASTER,
		/datum/skill/craft/cooking = SKILL_LEVEL_MASTER,
		/datum/skill/magic/holy = SKILL_LEVEL_MASTER,
		/datum/skill/magic/arcane = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/farming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/fishing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/storyteller/gamemode
	hag_slots = 2

/obj/effect/proc_holder/spell/self/wildshape/hag_true_form
	recharge_time = 3 MINUTES
	ignore_cockblock = TRUE

/datum/species/hag_true_form
	inherent_traits = list(
		TRAIT_STEELHEARTED,
		TRAIT_ORGAN_EATER,
		TRAIT_HARDDISMEMBER,
		TRAIT_PIERCEIMMUNE,
		TRAIT_LONGSTRIDER,
		TRAIT_BOGWALKER,
		TRAIT_ANCIENT_HAG,
		TRAIT_NITEVISION,
		TRAIT_WOODSMAN,
		TRAIT_NOPVE,
		TRAIT_NOHUNGER,
		TRAIT_NOMOOD,
		TRAIT_TOXIMMUNE,
		TRAIT_UNLYCKERABLE,
		TRAIT_BOGWALKER,
		TRAIT_NOWW,
		TRAIT_UNCONVERTIBLE,
		TRAIT_INFINITE_ENERGY,
		TRAIT_CRITICAL_RESISTANCE,
		TRAIT_NOPAIN,
		TRAIT_NOBREATH
	)

/datum/status_effect/debuff/hag_bog_tether/wildshape/tick()
	var/mob/living/carbon/human/species/wildshape/hag/H = owner
	if(!istype(H))
		return

	var/area/A = get_area(H)
	if(!istype(A, /area/rogue/outdoors/bog) && !istype(A, /area/rogue/indoors/shelter/bog) && !istype(A, /area/rogue/indoors/shelter/bog_hag) && !istype(A, /area/rogue/outdoors/bograt) && !istype(A, /area/rogue/under/cavewet) && !istype(A, /area/rogue/outdoors/mountains) && !istype(A, /area/rogue/outdoors/desert) && !istype(A, /area/rogue/outdoors/desertdeep) && !istype(A, /area/rogue/outdoors/desertdeepwest) && !istype(A, /area/rogue/outdoors/desertzoomerzone) && !istype(A, /area/rogue/indoors/cave))
		to_chat(H, span_userdanger("The purity of the air shatters my form!"))

		// Grab the human inside before we untransform
		var/mob/living/carbon/human/original = H.stored_mob
		if(original)
			COOLDOWN_START(original, hag_transform_lockout, 3 MINUTES)

		H.wildshape_untransform(TRUE)
		H.remove_status_effect(/datum/status_effect/debuff/hag_bog_tether/wildshape)

/obj/structure/roguemachine/mossmother/travel
	var/hag_hut_root = FALSE

/obj/structure/roguemachine/mossmother/travel/Initialize(mapload)
	. = ..()
	var/area/A = get_area(src)
	if(istype(A, /area/rogue/indoors/shelter/bog_hag) && !hag_hut_root)
		qdel(src)
		return FALSE

/obj/structure/roguemachine/mossmother/travel/hag_hut_root
	hag_hut_root = TRUE

/obj/structure/roguemachine/hag_heart
	var/hag_hut = FALSE

/obj/structure/roguemachine/hag_heart/Initialize(mapload)
	. = ..()
	var/area/A = get_area(src)
	if(istype(A, /area/rogue/indoors/shelter/bog_hag) && !hag_hut)
		qdel(src)
		return FALSE

/obj/structure/roguemachine/hag_heart/hag_hut
	hag_hut = TRUE

/obj/effect/landmark/start/hag
	name = "noname"
	icon_state = "arrow"
	jobspawn_override = null

/obj/effect/landmark/start/haglate
	name = "noname"
	icon_state = "arrow"
	delete_after_roundstart = FALSE
	jobspawn_override = null

/obj/effect/landmark/start/hag/Initialize(mapload)
	. = ..()
	qdel(src)

/obj/effect/landmark/start/haglate/Initialize(mapload)
	. = ..()
	qdel(src)

/obj/effect/landmark/start/TAhag
	name = "hag"
	icon_state = "arrow"
	jobspawn_override = list("Hag")

/obj/effect/landmark/start/TAhaglate
	name = "hag"
	icon_state = "arrow"
	delete_after_roundstart = FALSE
	jobspawn_override = list("Hag")
