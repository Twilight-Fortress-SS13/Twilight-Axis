/datum/job/roguetown/wapprentice
	title = "Magicians Associate"
	flag = APPRENTICE
	department_flag = BURGHERS
	faction = "Station"
	total_positions = 4
	spawn_positions = 4

	forbidden_races = list(RACES_DESPISED)
	spells = list()
	advclass_cat_rolls = list(CTAG_WAPPRENTICE = 20)

	tutorial = "Yils of study have led you to the University of Azuria. The Divine heals and protects. \
	The arcyne arts, though useful, are far more suited to death and destruction. The Crown knows this, \
	and provides a stipend to fund your studies and just as much your complacency, to not turn your \
	magicks against the Crown. A comfortable tenure, a stipend, and a place to undergo your study. \
	What more could a Mage ask for?"

	outfit = /datum/outfit/job/roguetown/wapprentice

	display_order = JDO_APPRENTICE
	give_bank_account = TRUE
	same_job_respawn_delay = 20 MINUTES
	min_pq = 2
	max_pq = null
	round_contrib_points = 2
	quest_claim_barred = TRUE
	cmode_music = sound("sound/music/cmode/nobility/combat_courtmage.ogg")
	advjob_examine = TRUE // So that Court Magicians can know if they're teachin' a Apprentice or if someone's a bit more advanced of a player. Just makes the title show up as the advjob's name.

	job_traits = list(TRAIT_ALCHEMY_EXPERT)
	job_subclasses = list(
		/datum/advclass/wapprentice/associate,
		/datum/advclass/wapprentice/associate/apprentice,
		// /datum/advclass/wapprentice/spellblade
	)

/datum/outfit/job/roguetown/wapprentice
	// Base gear defaults moved to each subclass pre_equip to avoid
	// inheritance issues with adept's stoplag-based chant selection.

/datum/advclass/wapprentice
	tempo_capable = FALSE

/datum/advclass/wapprentice/associate
	name = "Magician's Associate"
	tutorial = "No one could truly master the entirety of the arcyne arts. But commanding the fundamentals \
	is quite achievable. Deemed competent by your peers and mentor, you have become an Associate, paid \
	a stipend to wield your power in the name of the Crown, or at least not against them. The Crown might \
	want a bolt of lightning turned against their enemies - after all, what else is the arcyne good for but war \
	and destruction? But as many mages know, wisdom and whimsy are the true calling of the Magos who has \
	mastered the arts. The choice is yours."
	outfit = /datum/outfit/job/roguetown/wapprentice/associate

	category_tags = list(CTAG_WAPPRENTICE)
	traits_applied = list(TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_PER = 2,
		STATKEY_SPD = 1
	)
	age_mod = /datum/class_age_mod/apprentice_associate
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 2, "utilities" = 8, "ward" = TRUE)
	subclass_skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT, // TA edit
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_MASTER,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)
	subclass_choices = list(
		/datum/class_choice/implement/saffira, // TA EDIT (Реворк магических имплементов)
		/datum/class_choice/wapprentice_specialty,
	)

/datum/outfit/job/roguetown/wapprentice/associate
	var/starting_tome = /obj/item/rogueweapon/spellbook/sapphire // TA EDIT (Реворк магических имплементов)

/datum/outfit/job/roguetown/wapprentice/associate/apprentice
	starting_tome = /obj/item/rogueweapon/spellbook // TA EDIT (Реворк магических имплементов)

/datum/outfit/job/roguetown/wapprentice/associate/pre_equip(mob/living/carbon/human/H)
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt
	pants = /obj/item/clothing/under/roguetown/tights/random
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/storage/magebag/associate
	backl = /obj/item/storage/backpack/rogue/satchel
	shoes = /obj/item/clothing/shoes/roguetown/gladiator
	armor = /obj/item/clothing/suit/roguetown/shirt/robe/mage
	head = /obj/item/clothing/head/roguetown/roguehood/mage
	backpack_contents = list(
		(starting_tome) = 1, // TA EDIT (Реворк магических имплементов)
		/obj/item/chalk = 1,
		)
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = sound("sound/music/combat_heretic.ogg")
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)
	if(SSmapping.config.map_name == "Rockhill") //TA_EDIT
		beltr = /obj/item/storage/keyring/apprenticeenigma
	else
		beltr = /obj/item/storage/keyring/apprentice

// small bonus picks to get you into your field of study - also a good character-building tool. Not impactful enough to
// be their own subclasses, by design; your choice will not lock you into anything it just gives you a headstart
/datum/class_choice/wapprentice_specialty
	name = "Specialty"
	desc = "Which path have your studies followed thus far?"
	options = list(
		"Arcyne Mastery" = list(
			"traits" = list(TRAIT_LEYLINE_EXPERTISE),
			"desc" = "Grants additional summoning charges, allowing you to fuel your various experiments more quickly.",
		),
		"Alchemical Artistry" = list(
			"skills" = list(/datum/skill/craft/alchemy = SKILL_LEVEL_EXPERT),
			"desc" = "Grants an extra level in alchemy skill, giving you a small head-start in such pursuits. Does not affect skill caps.",
		),
		// "Artificed Luxury" disabled until mgl3pt2 brings artificing to mage proper - also needs a better name
	)

/datum/advclass/wapprentice/associate/apprentice // this has been maid less impactful on purpose - you lose a lot of combat power, but not skills/stats, so that you can actually be trained in the new gameplay loops
	name = "Magician's Apprentice"
	outfit = /datum/outfit/job/roguetown/wapprentice/associate/apprentice
	tutorial = "The road to arcyne mastery is long and treacherous. Books, scrolls, gems, studies, \
	singed hair, and summoning gone wrong. Expenses and death abound; it is not a path for the pauper \
	or the coward. You, however, were given a place as an apprentice in the University of Azuria. \
	Under the watchful gaze of the Court Magician and their associates, you may yet live \
	to become a master of the arcyne arts. And even in the most rote of chores, there is knowledge to be found..."
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 1, "utilities" = 8, "ward" = TRUE) // lose arcyne power...
	traits_applied = list(TRAIT_ARCYNE, TRAIT_SELF_RELIANCE) // ...but the rote tasks you've been doing add to your mundane skills, or at least your potential
	subclass_choices = list(
		/datum/class_choice/implement,
		/datum/class_choice/wapprentice_specialty,
	)

// Here lies the grave of Azurcaephon Associate, removed because a good portion of mage players are using it as a validhunting class
// And unlike adventurer, the University being technically keep aligned means they can jump in and gank antags and there's less admins can do about it.
// If the University becomes independent one day, we can restore it. Until then, it will remain commented out.


/datum/advclass/wapprentice/spellblade
	// TA EDIT START
	subclass_choices = list(
		/datum/class_choice/ta_wapprentice_blade_weapon,
		/datum/class_choice/ta_wapprentice_phalangite_weapon,
		/datum/class_choice/ta_wapprentice_macebearer_weapon,
	)
	// TA EDIT END
	name = "Magician's Practice"
	maximum_possible_slots = 2
	tutorial = "You are an Magician Practice — a Spellblade, carrier of the five hundred yils tradition \
		originating in Azurea. You are employed under the University \
		as a fellow Magos. The arcyne arts are dangerous, \
		and you are to protect your peers from their own recklessness. \
		You are not a member of the retinue - though the Crown may pay you a salary. \
		It is not your job to wield your power in the Crown's name. \
		Further your mastery, your camaraderie, and the safety of your fellow mages."
	outfit = /datum/outfit/job/roguetown/wapprentice/spellblade
	category_tags = list(CTAG_WAPPRENTICE)
	traits_applied = list(TRAIT_ARCYNE)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_PER = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 5)
	subclass_skills = list(
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/wapprentice/spellblade
	// Type-level defaults — equipped initially before chant selection
	head = /obj/item/clothing/head/roguetown/bucklehat
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/angle
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/magebag/associate
	beltr = null
	backr = null
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather

/datum/outfit/job/roguetown/wapprentice/spellblade/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE) // TA EDIT
	head = /obj/item/clothing/head/roguetown/bucklehat
	shoes = /obj/item/clothing/shoes/roguetown/boots
	pants = /obj/item/clothing/under/roguetown/trou/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	gloves = /obj/item/clothing/gloves/roguetown/angle
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/magebag/associate
	beltr = null
	backr = /obj/item/rogueweapon/shield/wood
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	backpack_contents = list(
		/obj/item/storage/keyring/apprentice = 1,
		/obj/item/chalk = 1,)

	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))

	// TA EDIT START
	if(!visualsOnly)
		var/spellblade_chant_selected = H.client ? prompt_spellblade_choice(H, get_spellblade_chant_html(src, H, "conventional")) : "blade"
		if(!(spellblade_chant_selected in list("blade", "phalangite", "macebearer")))
			spellblade_chant_selected = "blade"
		equip_spellblade_chant(H, spellblade_chant_selected)
	// TA EDIT END

/datum/outfit/job/roguetown/wapprentice/spellblade/equip_spellblade_chant(mob/living/carbon/human/H, spellblade_chant_selected = "blade")
	H << browse(null, "window=spellblade_chant")
	var/datum/status_effect/buff/arcyne_momentum/momentum = H.apply_status_effect(/datum/status_effect/buff/arcyne_momentum)
	if(momentum)
		momentum.chant = spellblade_chant_selected

	if(H.mind)
		var/datum/spellblade_chant/chant = GLOB.spellblade_chants[spellblade_chant_selected]
		chant.add_spells(H.mind)

		H.mind.AddSpell(new /datum/action/cooldown/spell/touch/prestidigitation)

	given_class_answers = list("Chant" = spellblade_chant_selected) // TA EDIT

	H.cmode_music = sound("sound/music/cmode/nobility/combat_courtmage.ogg")
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LOWER_MIDDLE_CLASS, H)

// TA EDIT START

/datum/class_choice/ta_wapprentice_blade_weapon
	name = "Blade Weapon"
	requires = list("Chant" = "blade")
	options = list(
		"Longsword" = list("r_hand" = /obj/item/rogueweapon/sword/long, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
		"Rapier" = list("r_hand" = /obj/item/rogueweapon/sword/rapier, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
		"Sabre" = list("r_hand" = /obj/item/rogueweapon/sword/sabre, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
		"Arming Sword" = list("r_hand" = /obj/item/rogueweapon/sword, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
		"Shortsword" = list("r_hand" = /obj/item/rogueweapon/sword/short, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
		"Hwando" = list("r_hand" = /obj/item/rogueweapon/sword/sabre/mulyeog, "skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword, "armor" = /obj/item/clothing/suit/roguetown/armor/basiceast),
		"Steel Dagger" = list("r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel, "skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN), "beltr" = /obj/item/rogueweapon/scabbard/sword),
	)

/datum/class_choice/ta_wapprentice_phalangite_weapon
	name = "Phalangite Weapon"
	requires = list("Chant" = "phalangite")
	options = list(
		"Spear" = list("r_hand" = /obj/item/rogueweapon/spear, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN)),
		"Dory" = list("r_hand" = /obj/item/rogueweapon/spear/spellblade, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN)),
		"Naginata" = list("r_hand" = /obj/item/rogueweapon/spear/naginata, "skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN), "armor" = /obj/item/clothing/suit/roguetown/armor/basiceast, "backr" = /obj/item/rogueweapon/scabbard/gwstrap),
	)

/datum/class_choice/ta_wapprentice_macebearer_weapon
	name = "Macebearer Weapon"
	requires = list("Chant" = "macebearer")
	options = list(
		"Mace" = list("r_hand" = /obj/item/rogueweapon/mace, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN)),
		"Warhammer" = list("r_hand" = /obj/item/rogueweapon/mace/warhammer, "skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN)),
	)

// TA EDIT END
