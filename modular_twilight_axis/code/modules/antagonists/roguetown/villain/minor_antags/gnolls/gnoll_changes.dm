/datum/job/roguetown/gnoll
	job_subclasses = list(
		/datum/advclass/gnoll/hound,
	)
	has_subprefs = FALSE

/datum/advclass/gnoll/hound
	name = "Gnoll Hound"
	tutorial = "Вы - Гнолл. Тяжёлая жизнь, глупость или желание быть сильнее, привела вас к служению Граггару, и он назначил вас своей гончей. \
		Выполняйте поручения Чёрной Кометы и собирайте награду за каждое пройденное его испытание, или погибните с позором."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/gnoll
	cmode_music = sound("sound/music/combat_graggar.ogg")
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_UNCONVERTIBLE)
	reset_stats = TRUE
	// 9 stat-balance
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 4,
		STATKEY_SPD = 2,
		STATKEY_INT = -3,
		STATKEY_PER = -2,
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_MASTER,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/outfit/job/roguetown/gnoll/pre_equip(mob/living/carbon/human/H)
	if(H.mind)
		H.set_species(/datum/species/gnoll)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor(H)
		neck = /obj/item/storage/belt/rogue/pouch/healing
		backr = /obj/item/storage/backpack/rogue/satchel/gnoll
		r_hand = /obj/item/ritechalk
		don_pelt(H)

/datum/outfit/job/roguetown/gnoll
	gnoll_claw = /obj/effect/proc_holder/spell/self/claws/gnoll/light

/datum/outfit/job/roguetown/gnoll/don_pelt(mob/living/carbon/human/H)
	if(H.mind)
		H.set_blindness(0)
		H.AddSpell(new gnoll_claw)
		H.AddSpell(new /obj/effect/proc_holder/spell/self/howl/gnoll)
		H.mind.AddSpell(new /datum/action/cooldown/spell/gnoll/consume)
		H.AddComponent(/datum/component/gnoll_combat_tracker)

		var/obj/effect/proc_holder/spell/invoked/gnoll_sniff/F = new()

		var/obj/effect/proc_holder/spell/invoked/abduct/S = new /obj/effect/proc_holder/spell/invoked/abduct()
		S.destination_turf = get_turf(H) // Set the anchor to where they spawn/don the outfit
		H.AddSpell(S)
		H.AddSpell(F)

		var/mode = SSgnoll_scaling.get_gnoll_scaling()
		if(mode == GNOLL_SCALING_DYNAMIC)
			to_chat(H, span_bignotice("I can expect to be joined by my pack this week. I should wait for them and group up."))
		else
			to_chat(H, span_bignotice("Isolated from my pack, I am likely a lone soul this week. I should especially avoid getting killed, and look for my pack next week."))
		to_chat(H, span_bignotice("Graggar is patient, and values good strategy. I mustn't be hasty, especially if my marks prove difficult to isolate.\n Perhaps there is merit in forging alliances, or setting up camp."))

/datum/species/gnoll
	inherent_traits = list(
		TRAIT_LONGSTRIDER,
		TRAIT_NO_VOICEPACK_OVERRIDE,
		TRAIT_IGNORESLOWDOWN,
		TRAIT_IGNOREDAMAGESLOWDOWN,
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
		TRAIT_HERESIARCH,
		TRAIT_ZURCH,
		TRAIT_UNLYCKERABLE,
		TRAIT_NOWW,
		TRAIT_MASTERFUL_HUNTER,
		TRAIT_TOUGH_COOKIE,
		TRAIT_HARDSOLE,
		TRAIT_BREADY,
		TRAIT_HALLOWED,
		TRAIT_NOSHIELDS,
	)

/proc/message_gnolls(message)
	for(var/mob/living/carbon/human/H as anything in GLOB.human_list)
		if(!H || !H.mind)
			continue
		if(H.stat == DEAD)
			continue
		if(!isgnoll(H))
			continue
		to_chat(H, span_graggar("[message]"))

/datum/advclass/gnoll_impure
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_INT = -3,
		STATKEY_PER = 2,
	)
