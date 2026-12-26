/datum/advclass/cleric
	subclass_choices = list(/datum/class_choice/ta_cleric_monk_weapon, /datum/class_choice/ta_cleric_monk_cover) // TA EDIT
	name = "Monk"
	tutorial = "You are a wandering acolyte, versed in both miracles and martial arts. You forego the hauberk that paladins wear in favor of humbling your foes through bloodless strikes. Your satchel hangs heavy, too, with ample provisions for the pilgrimage you're upon."
	allowed_sexes = list(MALE, FEMALE)

	vampcompat = FALSE
	outfit = /datum/outfit/job/roguetown/adventurer/cleric
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	townie_contract_gate_exempt = TRUE
	townie_contract_gate_hide_in_list = TRUE
	class_select_category = CLASS_CAT_CLERIC
	traits_applied = list(TRAIT_CIVILIZEDBARBARIAN)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
	)
	// One of you is gonna look at me and act like I am stupid. It is a form of disguise.
	// Also because the alternative is not very clean codewise.
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass can choose from multiple disciplines. The further your chosen discipline strays from unarmed combat, however, the greater your skills in fistfighting and wrestling will atrophy. Taking a Quarterstaff provides a minor bonus to Perception, but removes the 'Dodge Expert' trait."

/datum/outfit/job/roguetown/adventurer/cleric
	allowed_patrons = ALL_PATRONS

/datum/outfit/job/roguetown/adventurer/cleric/pre_equip(mob/living/carbon/human/H)
	..()

	// Add druidic skill for Dendor followers
	if(istype(H.patron, /datum/patron/divine/dendor))
		H.adjust_skillrank(/datum/skill/magic/druidic, SKILL_LEVEL_JOURNEYMAN, TRUE)
		to_chat(H, span_notice("As a follower of Dendor, you have innate knowledge of druidic magic."))

	to_chat(H, span_warning("You are a wandering acolyte, versed in both miracles and martial arts. You forego the hauberk that paladins wear in favor of humbling your foes through bloodless strikes. Your satchel hangs heavy, too, with ample provisions for the pilgrimage you're upon."))
	head = /obj/item/clothing/head/roguetown/headband/monk
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/monk
	pants = /obj/item/clothing/under/roguetown/tights/black
	shoes = /obj/item/clothing/shoes/roguetown/footwraps/padded
	backl = /obj/item/storage/backpack/rogue/satchel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
	beltr = /obj/item/flashlight/flare/torch/lantern
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/reagent_containers/food/snacks/rogue/meat/salami = 1,
		/obj/item/reagent_containers/food/snacks/rogue/bread = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/beer = 1, //Plays into the classic stereotype of beer-loving monks and well-stocked pilgrims.
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_1)	//Capped to T1 miracles. Better passive regeneration.
	H.cmode_music = sound("sound/music/combat_holy.ogg") // left in bc i feel like monk players want their darktide TRAIT_DODGEEXPERT
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			cloak = /obj/item/clothing/cloak/tabard/psydontabard/black
			mask = /obj/item/clothing/head/roguetown/roguehood/psydon/black
		if(/datum/patron/divine/astrata)
			mask = /obj/item/clothing/head/roguetown/roguehood/astrata
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/astrata
		if(/datum/patron/divine/noc)
			mask =	/obj/item/clothing/head/roguetown/roguehood/nochood
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/noc
		if(/datum/patron/divine/abyssor)
			mask = /obj/item/clothing/head/roguetown/roguehood/abyssor_painter
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter
		if(/datum/patron/divine/dendor)
			mask = /obj/item/clothing/head/roguetown/dendormask
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/dendor
		if(/datum/patron/divine/necra)
			mask = /obj/item/clothing/head/roguetown/necrahood
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/necra
		if (/datum/patron/divine/malum)
			mask = /obj/item/clothing/head/roguetown/roguehood //placeholder
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/eora
			mask = /obj/item/clothing/head/roguetown/eoramask
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/undivided)
			mask = /obj/item/clothing/head/roguetown/roguehood/undividedcleric
		else
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe //placeholder, anyone who doesn't have cool patron drip sprites just gets generic robes
			mask = /obj/item/clothing/head/roguetown/roguehood
	neck = apply_cleric_pre_equip(H)

/datum/advclass/cleric/paladin
	subclass_choices = list(/datum/class_choice/ta_cleric_paladin_armor, /datum/class_choice/ta_cleric_paladin_helmet, /datum/class_choice/ta_cleric_paladin_weapon, /datum/class_choice/ta_cleric_paladin_oath, /datum/class_choice/ta_cleric_paladin_anointed) // TA EDIT
	name = "Paladin"
	tutorial = "You are a holy knight, clad in maille and armed with steel. Where others of the clergy may have spent their free time studying scriptures, you devoted yourself towards fighting Psydonia's evils - a longsword in one hand, and a clenched psycross in the other."
	outfit = /datum/outfit/job/roguetown/adventurer/paladin
	traits_applied = list(TRAIT_MEDIUMARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass can choose to take one of two bonus kits to take along: a potion of lifeblood, unique needle, and Novice skills in Medicine; or a blessed longsword that gives Journeyman skills in Swordsmanship."

/datum/outfit/job/roguetown/adventurer/paladin/pre_equip(mob/living/carbon/human/H)

	to_chat(H, span_warning("You are a holy knight, clad in maille and armed with steel. Where others of the clergy may have spent their free time studying scriptures, you devoted yourself towards fighting Psydonia's evils - a longsword in one hand, and a clenched psycross in the other."))
	belt = /obj/item/storage/belt/rogue/leather
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogueweapon/shield/iron
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/chain
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/metal = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		)
	H.cmode_music = sound("sound/music/cmode/church/combat_reckoning.ogg")

	//Armor varients here
	if(H.patron?.type != /datum/patron/old_god)
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	if(H.patron?.type == /datum/patron/old_god)
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq/cleric


	//helmets and cloaks here
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			cloak = /obj/item/clothing/cloak/tabard/psydontabard/black
		if(/datum/patron/divine/astrata)
			cloak = /obj/item/clothing/cloak/templar/astratancleric
		if(/datum/patron/divine/noc)
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
		if(/datum/patron/divine/abyssor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/abyssor
		if(/datum/patron/divine/dendor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
		if(/datum/patron/divine/necra)
			cloak = /obj/item/clothing/cloak/templar/necrancleric
		if (/datum/patron/divine/malum)
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/cloak/tabard/devotee/eora
		if (/datum/patron/divine/ravox)
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/pestra)
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
		else
			cloak = /obj/item/clothing/cloak/tabard/stabard/crusader/undivided
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)	//Capped to T1 miracles.

	H.set_blindness(0)
	wrists = apply_cleric_pre_equip(H)

/datum/advclass/cleric/cantor
	subclass_choices = list(/datum/class_choice/ta_cleric_cantor_calling, /datum/class_choice/ta_cleric_cantor_psydon_cover, /datum/class_choice/ta_cleric_cantor_undivided_cover, /datum/class_choice/ta_cleric_cantor_instrument) // TA EDIT
	name = "Cantor"
	tutorial = "You were a bard once - but you've found a new calling. Your eyes have been opened to the divine, now you wander from city to city singing songs and telling tales of your patron's greatness."
	outfit = /datum/outfit/job/roguetown/adventurer/cantor
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_EMPATH)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_WIL = 1,
		STATKEY_SPD = 2,
	)
	subclass_skills = list(
		/datum/skill/misc/music = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass has two choice: You can choose T2 miracles or Bardic Inspirations. Taking songs lower your miracles to T1."

/datum/outfit/job/roguetown/adventurer/cantor/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You were a bard once - but you've found a new calling. Your eyes have been opened to the divine, now you wander from city to city singing songs and telling tales of your patron's greatness."))
	head = /obj/item/clothing/head/roguetown/bardhat
	armor = /obj/item/clothing/suit/roguetown/armor/leather/vest
	backl = /obj/item/storage/backpack/rogue/satchel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/fingerless_leather
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/iron
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	backpack_contents = list(
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)
	H.cmode_music = sound("sound/music/cmode/church/combat_reckoning.ogg")
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			cloak = null
		if(/datum/patron/divine/astrata)
			cloak = /obj/item/clothing/cloak/templar/astratancleric
		if(/datum/patron/divine/noc)
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
		if(/datum/patron/divine/abyssor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/abyssor
		if(/datum/patron/divine/dendor)
			cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
		if(/datum/patron/divine/necra)
			cloak = /obj/item/clothing/cloak/templar/necrancleric
		if (/datum/patron/divine/malum)
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
		if (/datum/patron/divine/eora)
			cloak = /obj/item/clothing/cloak/tabard/devotee/eora
		if (/datum/patron/divine/ravox)
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
		if (/datum/patron/divine/xylix)
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
		if (/datum/patron/divine/pestra)
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
		if (/datum/patron/divine/undivided)
			cloak = null
		else
			cloak = /obj/item/clothing/cloak/cape/crusader
	H.set_blindness(0)
	neck = apply_cleric_pre_equip(H)

/datum/advclass/cleric/missionary
	subclass_choices = list(/datum/class_choice/ta_cleric_missionary_psydon_cover, /datum/class_choice/ta_cleric_missionary_undivided_cover, /datum/class_choice/ta_cleric_missionary_dendor_helm, /datum/class_choice/ta_cleric_missionary_necra_tool, /datum/class_choice/ta_cleric_missionary_eora_robe, /datum/class_choice/ta_cleric_missionary_xylix_instrument, /datum/class_choice/ta_cleric_missionary_graggar_helm, /datum/class_choice/ta_cleric_missionary_weapon) // TA EDIT
	name = "Missionary"
	tutorial = "You are a devout worshipper of the divine with a strong connection to your patron god. You've spent years studying scriptures and serving your deity - now you wander into foreign lands, spreading the word of your faith."
	outfit = /datum/outfit/job/roguetown/adventurer/missionary
	traits_applied = list(TRAIT_HOMESTEAD_EXPERT)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_PER = 2,
		STATKEY_WIL = 1,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN, //always better than cleric oathed paladin
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
		"The Book" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "This subclass has access to T3 miracles, but is weak in martial combat."

/datum/outfit/job/roguetown/adventurer/missionary/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a devout worshipper of the divine with a strong connection to your patron god. You've spent years studying scriptures and serving your deity - now you wander into foreign lands, spreading the word of your faith."))
	backl = /obj/item/storage/backpack/rogue/satchel
	pants = /obj/item/clothing/under/roguetown/trou/leather
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/needle/thorn/cleric = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		)
	beltl = /obj/item/rogueweapon/huntingknife
	H.cmode_music = 'sound/music/cmode/church/combat_acolyte.ogg' // our cleric pre_equip handles cmode music
	switch(H.patron?.type)
		if(/datum/patron/old_god)
			head = /obj/item/clothing/head/roguetown/roguehood/psydon/black
			shoes = /obj/item/clothing/shoes/roguetown/sandals/toga
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
		if(/datum/patron/divine/undivided)
			head = /obj/item/clothing/head/roguetown/roguehood/undividedcleric
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric //Only exclusion cause it looks bad without the cloak over it
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
		if(/datum/patron/divine/astrata)
			head = /obj/item/clothing/head/roguetown/roguehood/astrata
			cloak = /obj/item/clothing/cloak/templar/astratancleric
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
		if(/datum/patron/divine/noc)
			head = /obj/item/clothing/head/roguetown/roguehood/white
			mask = /obj/item/clothing/mask/rogue/facemask/steel/visor/cleric //trust the plan, see the reference, know the vision.
			cloak = /obj/item/clothing/cloak/tabard/devotee/noc
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/lunar
			wrists = /obj/item/clothing/wrists/roguetown/nocwrappings
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/misc/reading, SKILL_LEVEL_JOURNEYMAN, TRUE) // Really good at reading... does this really do anything? No. BUT it's soulful.
			H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_APPRENTICE, TRUE)
			ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC) // we keep this one since adventuring cleric doesnt get it like the regular acolyte.
			H.adjust_skillrank(/datum/skill/magic/arcane, SKILL_LEVEL_APPRENTICE, TRUE) // for their arcane spells, very little CDR and cast speed.
			if(H.mind)
				H.mind.AddSpell(new /datum/action/cooldown/spell/touch/prestidigitation)
			ADD_TRAIT(H, TRAIT_ARCYNE, TRAIT_GENERIC) // So that they can take arcyne potential and not break.
		if(/datum/patron/divine/abyssor)
			head = /obj/item/clothing/head/roguetown/roguehood/abyssor_painter
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			l_hand = /obj/item/abyssal_marker/tidal
			H.adjust_skillrank(/datum/skill/labor/fishing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/swimming, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_WATERBREATHING, TRAIT_GENERIC)
			H.grant_language(/datum/language/abyssal)
		if(/datum/patron/divine/dendor)
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/dendor
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			shoes = /obj/item/clothing/shoes/roguetown/sandals //So you can't grief them with shards at spawn
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/hunting, SKILL_LEVEL_NOVICE, TRUE)
			ADD_TRAIT(H, TRAIT_EXPERT_HUNTER, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_OUTDOORSMAN, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_SEEDKNOW, TRAIT_GENERIC) //no free woodwalker, no.


		if(/datum/patron/divine/necra)
			head = /obj/item/clothing/head/roguetown/necrahood
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/necra
			cloak = /obj/item/clothing/cloak/raincloak/mortus //cheaper look than the flowy cloak and robes of the See's Necrans
			shoes = /obj/item/clothing/shoes/roguetown/boots
			shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light/dark //looks better
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_SOUL_EXAMINE, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_APPRENTICE, TRUE) // digging graves and carrying bodies builds muscles probably.
			H.adjust_skillrank(/datum/skill/combat/polearms, SKILL_LEVEL_JOURNEYMAN, TRUE) //TA EDIT
			backpack_contents += list(
		/obj/item/burial_shroud = 1,
		)
		if (/datum/patron/divine/malum)
			head = /obj/item/clothing/head/roguetown/roguehood //placeholder
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			cloak = /obj/item/clothing/cloak/tabard/devotee/malum
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			ADD_TRAIT(H, TRAIT_SMITHING_EXPERT, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/craft/blacksmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/armorsmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/weaponsmithing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/smelting, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/labor/lumberjacking, SKILL_LEVEL_APPRENTICE, TRUE)
		if (/datum/patron/divine/eora)
			backpack_contents[/obj/item/clothing/head/roguetown/eoramask] = 1
			backpack_contents[/obj/item/reagent_containers/eoran_seed] = 1
			l_hand = /obj/item/rogueweapon/huntingknife/scissors
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			ADD_TRAIT(H, TRAIT_BEAUTIFUL, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_EMPATH, TRAIT_GENERIC)
			// 90% of eorans i see are farming to tend to their tree and/or cooking. they also get sewing -- arts and crafts.
			H.adjust_skillrank(/datum/skill/craft/sewing, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/labor/farming, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/craft/cooking, SKILL_LEVEL_APPRENTICE, TRUE)
		if (/datum/patron/divine/xylix) //we need more Xylix stuff for advs, this fit is horrible
			head = /obj/item/clothing/head/roguetown/roguehood/white
			mask = /obj/item/clothing/mask/rogue/xylixmask
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/white
			wrists = /obj/item/clothing/wrists/roguetown/wrappings
			cloak = /obj/item/clothing/cloak/tabard/devotee/xylix
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank(/datum/skill/misc/lockpicking, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/music, SKILL_LEVEL_EXPERT, TRUE)
			H.cmode_music = sound("sound/music/combat_jester.ogg")
			var/datum/inspiration/I = new /datum/inspiration(H)
			I.grant_inspiration(H, bard_tier = BARD_T2) //(NGL Xylix needs better high-end miracles vs clutching off this system, until then, untouched)
			if(H.mind)
				H.set_blindness(0)
		if (/datum/patron/divine/pestra)
			head = /obj/item/clothing/head/roguetown/roguehood/black
			cloak = /obj/item/clothing/cloak/tabard/devotee/pestra
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/phys
			gloves = /obj/item/clothing/gloves/roguetown/angle/phys/cleric
			shoes = /obj/item/clothing/shoes/roguetown/boots
			belt = /obj/item/storage/belt/rogue/leather/black
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_JOURNEYMAN, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
		if (/datum/patron/divine/ravox)
			head = /obj/item/clothing/head/roguetown/roguehood/ravox
			cloak = /obj/item/clothing/cloak/templar/ravoxcleric
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shoes = /obj/item/clothing/shoes/roguetown/gladiator //ARE YOU NOT ENTERTAINED?!!
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_JOURNEYMAN, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)
		if(/datum/patron/inhumen/zizo)
			armor = /obj/item/clothing/suit/roguetown/shirt/robe/black //evil ass cultist mage look
			head = /obj/item/clothing/head/roguetown/roguehood/black
			shoes = /obj/item/clothing/shoes/roguetown/boots
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			H.mind?.AddSpell(new /datum/action/cooldown/spell/minion_order)
			H.mind?.AddSpell(new /datum/action/cooldown/spell/minion_mark)
			H.adjust_skillrank(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE) // TA EDIT
		if(/datum/patron/inhumen/baotha) // TA EDIT
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe // TA EDIT
			head = /obj/item/clothing/head/roguetown/roguehood // TA EDIT
			H.adjust_skillrank(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE) // TA EDIT
			H.adjust_skillrank(/datum/skill/craft/cooking, SKILL_LEVEL_APPRENTICE, TRUE) // TA EDIT
			H.adjust_skillrank(/datum/skill/craft/alchemy, SKILL_LEVEL_NOVICE, TRUE) // TA EDIT
		if(/datum/patron/inhumen/graggar)
			shoes = /obj/item/clothing/shoes/roguetown/boots/furlinedboots //tribal-esc shaman look
			gloves = /obj/item/clothing/gloves/roguetown/angle/gronnfur/cleric //role-unique
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
			cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
			H.adjust_skillrank(/datum/skill/combat/whipsflails, SKILL_LEVEL_NOVICE, TRUE)
			H.adjust_skillrank(/datum/skill/combat/wrestling, SKILL_LEVEL_APPRENTICE, TRUE)
			ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC)

		if	(/datum/patron/inhumen/matthios)
			cloak = /obj/item/clothing/suit/roguetown/shirt/robe
			head = /obj/item/clothing/head/roguetown/roguehood
			H.adjust_skillrank(/datum/skill/misc/stealing, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/sneaking, SKILL_LEVEL_APPRENTICE, TRUE)
			H.adjust_skillrank(/datum/skill/misc/lockpicking, SKILL_LEVEL_NOVICE, TRUE)
		// TA ADDITION END - ADDS SKILLRANK BONUSES TO OTHER PATRONS
		else
			belt = /obj/item/storage/belt/rogue/leather/rope/upgraded
			shoes = /obj/item/clothing/shoes/roguetown/sandals
			armor = /obj/item/clothing/suit/roguetown/shirt/robe //placeholder, anyone who doesn't have cool patron drip sprites just gets generic robes
			head = /obj/item/clothing/head/roguetown/roguehood
			shirt = /obj/item/clothing/suit/roguetown/armor/vestments_padded
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T3, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_3)	//Minor regen, capped to T3, parity with other Holy and/or Arcyne caster - no others spend 15 minutes idling only to unlock their entire potencial.
	// TA EDIT - ORIGINAL
	/*
	if(istype(H.patron, /datum/patron/divine))
		if(HAS_TRAIT(H, TRAIT_INK_AFFINITY))
			H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt/painter)
		else
			H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt)
	if(istype(H.patron, /datum/patron/inhumen))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt/inhumen)
	if(istype(H.patron, /datum/patron/old_god))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //99% rock chance, 1% boulder, hilarious.
	*/
	// ORIGINAL END
	if(istype(H.patron, /datum/patron/divine))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
	if(istype(H.patron, /datum/patron/inhumen))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
	if(istype(H.patron, /datum/patron/old_god))
		H.mind?.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //99% rock chance, 1% boulder, hilarious.
	// TA EDIT END
	neck = apply_cleric_pre_equip(H)
	if(istype(H.patron, /datum/patron/divine/dendor)) // ONLY missionary gets this, its meant to be a limited language.
		H.grant_language (/datum/language/beast)

	beltr = /obj/item/flashlight/flare/torch/lantern //post-belt application we put this onto your hip

// TA EDIT START

/datum/class_choice/ta_cleric_monk_weapon
	name = "Discipline"
	options = list(
		"Penance - Unarmored" = list("desc" = "Enduring, +1 Constitution, expert unarmed and wrestling."),
		"Pugilist" = list("gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted, "traits" = list(TRAIT_DODGEEXPERT), "skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT, /datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT)),
		"Katar" = list("beltl" = /obj/item/rogueweapon/katar/bronze, "gloves" = /obj/item/clothing/gloves/roguetown/bandages, "traits" = list(TRAIT_DODGEEXPERT)),
		"Knuckledusters" = list("desc" = "Dodge Expert; weapon depends on Psydonic Grit."),
		"Quarterstaff" = list("r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/iron, "l_hand" = /obj/item/rogueweapon/scabbard/gwstrap, "wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy, "gloves" = /obj/item/clothing/gloves/roguetown/bandages, "skills" = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN), "traits" = list(TRAIT_DODGEEXPERT)),
	)

/datum/class_choice/ta_cleric_monk_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Penance - Unarmored")
			ADD_TRAIT(H, TRAIT_NOPAINSTUN, JOB_TRAIT)
			H.change_stat(STATKEY_CON, 1)
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				outfit.armor = /obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest/monke //a leather armor. Sewing repair.
				outfit.shirt = /obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body/monke //a gambeson.
				H.adjust_skillrank_up_to(/datum/skill/craft/sewing, SKILL_LEVEL_NOVICE, TRUE) //since enduring makes psydonic willpower redundant.
				H.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)
			else
				outfit.armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/monk //a leather armor. Meditation repair.
				outfit.shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/monk //a gambeson.
			H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_EXPERT, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_EXPERT, TRUE)
			outfit.gloves = /obj/item/clothing/gloves/roguetown/bandages/weighted
		if("Knuckledusters")
			ADD_TRAIT(H, TRAIT_DODGEEXPERT, JOB_TRAIT)
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				outfit.r_hand = /obj/item/clothing/gloves/roguetown/knuckles/silver/psy/old
			else
				outfit.r_hand = /obj/item/clothing/gloves/roguetown/knuckles/bronze

/datum/class_choice/ta_cleric_monk_cover
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Robes" = list("cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/undividedcleric, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_cleric_paladin_armor
	name = "Armor"
	options = list(
		"Hauberk" = list("armor" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk),
		"Cuirass" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted),
		"Psydonic Cuirass" = list("patron" = /datum/patron/old_god, "armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate),
	)

/datum/class_choice/ta_cleric_paladin_armor/option_allowed(mob/living/carbon/human/H, option)
	if(option == "Cuirass")
		return H.patron?.type != /datum/patron/old_god
	return ..()

/datum/class_choice/ta_cleric_paladin_helmet
	name = "Helmet"
	options = list(
		"Pigface Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface),
		"Guard Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/guard),
		"Barred Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff),
		"Bucket Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket),
		"Sugarloaf Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader),
		"Knight's Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight),
		"Knight's Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/old),
		"Knight's Greatplumed Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/greatplume),
		"Visored Sallet" = list("head" = /obj/item/clothing/head/roguetown/helmet/sallet/visored),
		"Snouted Visored Sallet" = list("head" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted),
		"Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet),
		"Snouted Armet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted),
		"Hounskull Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull),
		"Klappvisier Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan),
		"Slitted Kettle" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle),
		"Great Barbute" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/barbute/great),
		"Snouted Burgonet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/burgonet),
		"Volfskulle Bascinet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate),
		"None" = list("head" = null),
		"Psydonic Armet" = list("patron" = /datum/patron/old_god, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/armet),
		"Psydonic Bucket Helm" = list("patron" = /datum/patron/old_god, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/bucket),
		"Psydonic Volfskulle Bascinet" = list("patron" = /datum/patron/old_god, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/volfhelm),
		"Greatplumed Psydonic Armet" = list("patron" = /datum/patron/old_god, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/ornate/knight/greatplume),
		"Old Astratan Helm" = list("patron" = /datum/patron/divine/astrata, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm),
		"Astratan Plumed Helm" = list("patron" = /datum/patron/divine/astrata, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/astratahelm/cleric),
		"Old Necran Helm" = list("patron" = /datum/patron/divine/necra, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/necrahelm),
		"Old Eoran Sallet" = list("patron" = /datum/patron/divine/eora, "head" = /obj/item/clothing/head/roguetown/helmet/sallet/eoran),
		"Ravox Helmet" = list("patron" = /datum/patron/divine/ravox, "head" = /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/cleric),
		"Decorated Sugarloaf Helmet" = list("head" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/gold/cleric),
	)

/datum/class_choice/ta_cleric_paladin_helmet/option_allowed(mob/living/carbon/human/H, option)
	if(option == "Decorated Sugarloaf Helmet")
		return !(H.patron?.type in list(/datum/patron/old_god, /datum/patron/divine/astrata, /datum/patron/divine/noc, /datum/patron/divine/abyssor, /datum/patron/divine/dendor, /datum/patron/divine/necra, /datum/patron/divine/malum, /datum/patron/divine/eora, /datum/patron/divine/ravox, /datum/patron/divine/xylix, /datum/patron/divine/pestra))
	return ..()

/datum/class_choice/ta_cleric_paladin_weapon
	name = "Weapon"
	options = list(
		"Arming Sword" = list("beltr" = /obj/item/rogueweapon/sword, "r_hand" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN)),
		"Longsword" = list("skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "desc" = "Weapon depends on Psydonic Grit."),
		"Broadsword" = list("r_hand" = /obj/item/rogueweapon/scabbard/sword, "beltr" = /obj/item/rogueweapon/sword/long/broadsword, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN)),
		"Mace" = list("skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN), "desc" = "Weapon depends on Psydonic Grit."),
		"Flail" = list("beltr" = /obj/item/rogueweapon/flail, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN)),
		"Flail, Studded" = list("beltr" = /obj/item/rogueweapon/flail/alt, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN)),
		"Whip" = list("beltr" = /obj/item/rogueweapon/whip, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN)),
		"Spear" = list("skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN), "desc" = "Weapon depends on Psydonic Grit."),
		"Axe" = list("r_hand" = /obj/item/rogueweapon/stoneaxe/woodcut, "skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN)),
	)

/datum/class_choice/ta_cleric_paladin_weapon/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Longsword")
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				outfit.beltr = /obj/item/rogueweapon/sword/long/oldpsysword
			else
				outfit.beltr = /obj/item/rogueweapon/sword/long
			outfit.r_hand = /obj/item/rogueweapon/scabbard/sword
		if("Mace")
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				outfit.beltr = /obj/item/rogueweapon/mace/cudgel/psy/old
			else
				outfit.beltr = /obj/item/rogueweapon/mace
		if("Spear")
			outfit.backr = /obj/item/rogueweapon/scabbard/gwstrap
			if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
				outfit.r_hand = /obj/item/rogueweapon/spear/silver/psy/old
			else
				outfit.r_hand = /obj/item/rogueweapon/spear

/datum/class_choice/ta_cleric_paladin_oath
	name = "Oath"
	options = list(
		"Cleric - Medicine Training + Supplies" = list("l_hand" = /obj/item/needle/thorn/cleric, "beltl" = /obj/item/reagent_containers/glass/bottle/rogue/healthpot, "skills" = list(/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE)),
		"Crusader - Anointed Weapon" = list("desc" = "Choose an anointed weapon in the next question."),
		"None" = list("id" = /obj/item/clothing/ring/silver/cleric),
	)

/datum/class_choice/ta_cleric_paladin_anointed
	name = "Anointed Weapon"
	requires = list("Oath" = "Crusader - Anointed Weapon")
	options = list(
		"Anointed Dagger" = list("l_hand" = /obj/item/rogueweapon/huntingknife/idagger/cleric, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed Longsword" = list("l_hand" = /obj/item/rogueweapon/sword/long/cleric, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed Mace" = list("l_hand" = /obj/item/rogueweapon/mace/cleric, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed Morningstar" = list("l_hand" = /obj/item/rogueweapon/flail/cleric, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed Whip" = list("l_hand" = /obj/item/rogueweapon/whip/cleric, "skills" = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed War Axe" = list("l_hand" = /obj/item/rogueweapon/stoneaxe/woodcut/cleric, "skills" = list(/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN)),
		"Anointed Spear" = list("l_hand" = /obj/item/rogueweapon/spear/cleric, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN)),
	)

/datum/class_choice/ta_cleric_cantor_calling
	name = "Calling"
	options = list(
		"Devotion" = list("desc" = "Tier 2 miracles."),
		"Inspiration" = list("desc" = "Tier 1 miracles, tier 1 inspiration and Vicious Mockery."),
	)

/datum/class_choice/ta_cleric_cantor_calling/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	if(option == "Inspiration")
		C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)
		var/datum/inspiration/I = new /datum/inspiration(H)
		I.grant_inspiration(H, bard_tier = BARD_T1)
		H.mind?.AddSpell(new /datum/action/cooldown/spell/projectile/vicious_mockery)
	else
		C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_2)
		if (istype (H.patron, /datum/patron/inhumen/zizo))
			if(H.mind)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_order)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_mark)

/datum/class_choice/ta_cleric_cantor_psydon_cover
	name = "Psydonic Covering"
	options = list(
		"Robe" = list("cloak" = /obj/item/clothing/cloak/absolutionistrobe/black, "patron" = /datum/patron/old_god),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/tabard/psydontabard/black, "patron" = /datum/patron/old_god),
	)

/datum/class_choice/ta_cleric_cantor_undivided_cover
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undividedcleric, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_cleric_cantor_instrument
	name = "Instrument"
	options = list(
		"Harp" = list("backr" = /obj/item/rogue/instrument/harp),
		"Lute" = list("backr" = /obj/item/rogue/instrument/lute),
		"Accordion" = list("backr" = /obj/item/rogue/instrument/accord),
		"Guitar" = list("backr" = /obj/item/rogue/instrument/guitar),
		"Hurdy-Gurdy" = list("backr" = /obj/item/rogue/instrument/hurdygurdy),
		"Viola" = list("backr" = /obj/item/rogue/instrument/viola),
		"Vocal Talisman" = list("backr" = /obj/item/rogue/instrument/vocals),
		"Psyaltery" = list("backr" = /obj/item/rogue/instrument/psyaltery),
		"Flute" = list("backr" = /obj/item/rogue/instrument/flute),
		"Drum" = list("backr" = /obj/item/rogue/instrument/drum),
		"Shamisen" = list("backr" = /obj/item/rogue/instrument/shamisen),
	)

/datum/class_choice/ta_cleric_missionary_psydon_cover
	name = "Psydonic Covering"
	options = list(
		"Robe + Tabard" = list("cloak" = /obj/item/clothing/cloak/absolutionistrobe/black, "armor" = /obj/item/clothing/cloak/tabard/psydontabard/black, "patron" = /datum/patron/old_god),
		"Robe" = list("cloak" = /obj/item/clothing/cloak/absolutionistrobe/black, "patron" = /datum/patron/old_god),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/tabard/psydontabard/black, "patron" = /datum/patron/old_god),
	)

/datum/class_choice/ta_cleric_missionary_undivided_cover
	name = "Covering"
	options = list(
		"Cloak" = list("cloak" = /obj/item/clothing/cloak/undividedcleric, "patron" = /datum/patron/divine/undivided),
		"Tabard" = list("cloak" = /obj/item/clothing/cloak/templar/undividedcleric, "patron" = /datum/patron/divine/undivided),
	)

/datum/class_choice/ta_cleric_missionary_dendor_helm
	name = "Headwear"
	options = list(
		"Briar Mask (Classic)" = list("head" = /obj/item/clothing/head/roguetown/dendormask, "patron" = /datum/patron/divine/dendor),
		"Saiga Skull" = list("head" = /obj/item/clothing/head/roguetown/helmet/leather/saiga/druid, "patron" = /datum/patron/divine/dendor),
		"Antler Hood" = list("head" = /obj/item/clothing/head/roguetown/antlerhood, "patron" = /datum/patron/divine/dendor),
	)

/datum/class_choice/ta_cleric_missionary_necra_tool
	name = "Burial Tool"
	options = list(
		"Shovel" = list("l_hand" = /obj/item/rogueweapon/shovel, "patron" = /datum/patron/divine/necra),
		"Scythe" = list("backr" = /obj/item/rogueweapon/scabbard/gwstrap, "l_hand" = /obj/item/rogueweapon/scythe, "patron" = /datum/patron/divine/necra),
	)

/datum/class_choice/ta_cleric_missionary_eora_robe
	name = "Robes"
	options = list(
		"Modest" = list("cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/eora, "patron" = /datum/patron/divine/eora),
		"Exposed" = list("cloak" = /obj/item/clothing/suit/roguetown/shirt/robe/eora/alt, "patron" = /datum/patron/divine/eora),
	)

/datum/class_choice/ta_cleric_missionary_xylix_instrument
	name = "Instrument"
	options = list(
		"Harp" = list("l_hand" = /obj/item/rogue/instrument/harp, "patron" = /datum/patron/divine/xylix),
		"Lute" = list("l_hand" = /obj/item/rogue/instrument/lute, "patron" = /datum/patron/divine/xylix),
		"Accordion" = list("l_hand" = /obj/item/rogue/instrument/accord, "patron" = /datum/patron/divine/xylix),
		"Guitar" = list("l_hand" = /obj/item/rogue/instrument/guitar, "patron" = /datum/patron/divine/xylix),
		"Hurdy-Gurdy" = list("l_hand" = /obj/item/rogue/instrument/hurdygurdy, "patron" = /datum/patron/divine/xylix),
		"Viola" = list("l_hand" = /obj/item/rogue/instrument/viola, "patron" = /datum/patron/divine/xylix),
		"Vocal Talisman" = list("l_hand" = /obj/item/rogue/instrument/vocals, "patron" = /datum/patron/divine/xylix),
		"Psyaltery" = list("l_hand" = /obj/item/rogue/instrument/psyaltery, "patron" = /datum/patron/divine/xylix),
		"Flute" = list("l_hand" = /obj/item/rogue/instrument/flute, "patron" = /datum/patron/divine/xylix),
		"Drum" = list("l_hand" = /obj/item/rogue/instrument/drum, "patron" = /datum/patron/divine/xylix),
		"Shamisen" = list("l_hand" = /obj/item/rogue/instrument/shamisen, "patron" = /datum/patron/divine/xylix),
	)

/datum/class_choice/ta_cleric_missionary_graggar_helm
	name = "Trophy"
	options = list(
		"Skull Mask + Hood (Classic)" = list("head" = /obj/item/clothing/head/roguetown/roguehood/black, "mask" = /obj/item/clothing/mask/rogue/skullmask, "patron" = /datum/patron/inhumen/graggar),
		"Saiga Skull" = list("head" = /obj/item/clothing/head/roguetown/helmet/leather/saiga/druid, "patron" = /datum/patron/inhumen/graggar),
		"Antler Hood" = list("head" = /obj/item/clothing/head/roguetown/antlerhood, "patron" = /datum/patron/inhumen/graggar),
	)

/datum/class_choice/ta_cleric_missionary_weapon
	name = "Weapon"
	options = list(
		"Woodstaff" = list("r_hand" = /obj/item/rogueweapon/woodstaff),
		"Quarterstaff" = list("r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/iron),
		"Healing Paintbrush" = list("r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/paint_heal, "desc" = "Requires Paint Affinity."),
		"Offensive Paintbrush" = list("r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/paint, "desc" = "Requires Paint Affinity."),
	)

/datum/class_choice/ta_cleric_missionary_weapon/option_allowed(mob/living/carbon/human/H, option)
	if(!..())
		return FALSE
	if(option == "Healing Paintbrush" || option == "Offensive Paintbrush")
		return HAS_TRAIT(H, TRAIT_INK_AFFINITY)
	return TRUE

// TA EDIT END
