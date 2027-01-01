/datum/advclass/mercenary/grenzelhoft
	name = "Doppelsoldner"
	tutorial = "You are a Doppelsoldner - \"Double-pay Mercenary\" - an experienced frontline swordsman trained by the Zenitstadt fencing guild."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/mercenary/grenzelhoft
	class_select_category = CLASS_CAT_GRENZELHOFT
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	subclass_choices = list(
		/datum/class_choice/doppelsoldner_weapon,
	)
	cmode_music = sound("sound/music/combat_grenzelhoft.ogg")
	subclass_languages = list(/datum/language/grenzelhoftian)
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_CON = 3,
		STATKEY_WIL = 1, //2
		STATKEY_STR = 2, //(4) Should give minimum required stats to use Zweihander
		STATKEY_PER = 1, //2
		//STATKEY_INT = 2(3)
		STATKEY_SPD = -1 //They get heavy armor now + sword option; so lower speed.
		//Added numbers from discipline as well, so it's easier to know what to balance if needed.
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_NOVICE,	//Won't be using normally with Zwiehander but useful.
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,		//Trust me, they'll need it due to stamina drain on their base-sword.
	)

/datum/outfit/job/roguetown/mercenary/grenzelhoft/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a Doppelsoldner - \"Double-pay Mercenary\" - an experienced frontline swordsman trained by the Zenitstadt fencing guild."))
	H?.mind.AddSpell(new /obj/effect/proc_holder/spell/self/grenzel_discipline)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/blacksteel
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/gorget
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/grenzelhoft //TA EDIT START
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/grenzelhoft
	pants = /obj/item/clothing/under/roguetown/chainlegs/grenzelhoft //TA EDIT END
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)
	H.merctype = 7

/datum/class_choice/doppelsoldner_weapon
	name = "Weapon"
	options = list(
		"Zweihander" = list(
			"r_hand" = /obj/item/rogueweapon/greatsword/grenz,
		),
		"Kriegsmesser & Buckler" = list( // Buckler cuz they have no shield skill.
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"r_hand" = /obj/item/rogueweapon/sword/long/kriegmesser,
			"l_hand" = /obj/item/rogueweapon/shield/buckler,
		),
	)

/datum/advclass/mercenary/grenzelhoft_halberdier
	name = "Halberdier"
	tutorial = "You're an experienced soldier skilled in the use of polearms and axes. Your equals make up the bulk of the mercenary guild's forces."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/mercenary/grenzelhoft_halberdier
	class_select_category = CLASS_CAT_GRENZELHOFT
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	subclass_choices = list(
		/datum/class_choice/halberdier_weapon,
	)
	cmode_music = sound("sound/music/combat_grenzelhoft.ogg")
	subclass_languages = list(/datum/language/grenzelhoftian)
	traits_applied = list(TRAIT_HEAVYARMOR)
	subclass_stats = list(
		STATKEY_STR = 2,//(4) same str, worse end, more speed - actually a good tradeoff, now.
		STATKEY_CON = 1,
		STATKEY_WIL = 1,//(2)
		STATKEY_PER = 1//(2)
		//STATKEY_INT = 2
		//Added numbers from discipline as well, so it's easier to know what to balance if needed.
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,//Now you actually get your fabled axe skill
		/datum/skill/combat/crossbows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,		// Foot soldier that carries the Big Fuckin Polearm around. Also polearm stam drain from the fact they gon' be catching swings all day.
	)

/datum/outfit/job/roguetown/mercenary/grenzelhoft_halberdier/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You're an experienced soldier skilled in the use of polearms and axes. Your equals make up the bulk of the mercenary guild's forces."))
	H?.mind.AddSpell(new /obj/effect/proc_holder/spell/self/grenzel_discipline)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/blacksteel
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/bevor //TA EDIT START
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/grenzelhoft
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/grenzelhoft
	pants = /obj/item/clothing/under/roguetown/chainlegs/grenzelhoft //TA EDIT END
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)
	H.merctype = 7

/datum/class_choice/halberdier_weapon
	name = "Weapon"
	slot = "r_hand"
	options = list(
		"Halberd" = /obj/item/rogueweapon/halberd,
		"Partizan" = /obj/item/rogueweapon/spear/partizan,
	)

//crossbow and axe class. Rearguard. Utility skills, no medium armor, no dodge expert. This is NOT a go-face-first-into-war class.
/datum/advclass/mercenary/grenzelhoft_crossbowman
	name = "Jäger" //TA EDIT START
	tutorial = "Trackers, Huntsmen, Marksmen. Those are the first words that describe a Jäger of the Freikorps. Usually drafted from recruits with hunting background, Jägers serve as support troops for the Imperial armies, scouting ahead of the main force, assassinating enemy officers, arranging crossings and foraging for much-needed supplies. As one of those elite soldiers, you are expected to provide the Guild with your expertise in tracking, and scouting. Alongside your marksmanship."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/mercenary/grenzelhoft_crossbowman
	traits_applied = list(TRAIT_SURVIVAL_EXPERT, TRAIT_DODGEEXPERT, TRAIT_PERFECT_TRACKER) //DE to be replaced with Concealment Expert //TA EDIT
	class_select_category = CLASS_CAT_GRENZELHOFT
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_MARKSMAN)
	subclass_choices = list(
		/datum/class_choice/armbrustschutze_armor,
		/datum/class_choice/armbrustschutze_weapon,
		/datum/class_choice/armbrustschutze_firearm, //TA EDIT
	)
	cmode_music = sound("modular_twilight_axis/sound/music/combat_grenzelhoft_mage.ogg") //TA EDIT
	subclass_languages = list(/datum/language/grenzelhoftian)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_WIL = 2,
		STATKEY_PER = 3,
//		STATKEY_CON = -1 //TA EDIT война за 9 статблок
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,		// gotta get to a vantage point
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,		// this is not only a tool!
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_NOVICE,
		/datum/skill/combat/swords = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,	// gotta be able to throw a knife if you run out of ammo //TA EDIT
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,		// Make your energy count, little silly individual
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN,		// meant to live off the land and set up camp.
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,		// learn 2 maintain your uniform.
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,		// Just so you don't suck at cooking
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/lumberjacking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,	// crafting for pallisades, lumberjacking for not fucking up wood
		/datum/skill/misc/tracking = SKILL_LEVEL_MASTER, // TA EDIT
		/datum/skill/misc/hunting = SKILL_LEVEL_EXPERT,
	)
	subclass_spells = list(/obj/effect/proc_holder/spell/invoked/takeapprentice) // TA EDIT
	extra_context = "Choose between Arquebus, Crossbow and Heavy Crossbow as your tool of the trade, gaining Mastery of selected weapon." //TA EDIT END

/datum/outfit/job/roguetown/mercenary/grenzelhoft_crossbowman/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("Trackers, Huntsmen, Marksmen. Those are the first words that describe a Jäger of the Freikorps. Usually drafted from recruits with hunting background, Jägers serve as support troops for the Imperial armies, scouting ahead of the main force, assassinating enemy officers, arranging crossings and foraging for much-needed supplies. As one of those elite soldiers, you are expected to provide the Guild with your expertise in tracking, and scouting. Alongside your marksmanship.")) //TA EDIT
	beltl = /obj/item/rogueweapon/stoneaxe/woodcut/wardenpick/jager //TA EDIT
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/clothing/neck/roguetown/gorget
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	head = /obj/item/clothing/head/roguetown/grenzelhofthat
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	backl = /obj/item/storage/backpack/rogue/backpack
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/flint = 1,
		/obj/item/bedroll = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
		)
	H.merctype = 7

/datum/class_choice/armbrustschutze_armor
	name = "Armor"
	slot = "armor"
	options = list(
		"Lightweight Brigandine" = /obj/item/clothing/suit/roguetown/armor/brigandine/light, // find a smithy to fix it
		"Studded Leather Armor" = /obj/item/clothing/suit/roguetown/armor/leather/studded, // or maintain it yourself!
	)

/datum/class_choice/armbrustschutze_weapon
	name = "Weapon"
	desc = "RENOCK AND REBOLT"
	options = list(
		"Crossbow & 16 Bolts" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER), // TA EDIT
			"beltr" = /obj/item/quiver/bolt/standard,
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow,
		),
		"Siegebow & 8 Heavy Bolts" = list(
			"skills" = list(/datum/skill/combat/crossbows = SKILL_LEVEL_MASTER), // TA EDIT
			"stats" = list(
				STATKEY_STR = 1, //Without any statpack or racial modifier, this meets the bare minimum for using the Siegebow as a melee weapon.
				STATKEY_SPD = -1,
			),
			"beltr" = /obj/item/quiver/bolt/heavy/standard, //Eight bolts. More than enough to kill anything that moves.
			"r_hand" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow/heavy,
		),
		"Arquebus Rifle & 30 Lead Spheres" = list( // TA EDIT START
			"l_hand" = /obj/item/twilight_powderflask,
			"beltr" = /obj/item/quiver/twilight_bullet/lead,
			"skills" = list(/datum/skill/combat/twilight_firearms = SKILL_LEVEL_MASTER, /datum/skill/combat/staves = SKILL_LEVEL_APPRENTICE),
			"traits" = list(TRAIT_FIREARMS_MARKSMAN),
		),
	)

/datum/class_choice/armbrustschutze_firearm
	name = "Firearm"
	slot = "r_hand"
	requires = list("Weapon" = "Arquebus Rifle & 30 Lead Spheres")
	options = list(
		"Axtgonne" = /obj/item/gun/ballistic/twilight_firearm/arquebus/axtgonne,
		"Arquebus" = /obj/item/gun/ballistic/twilight_firearm/arquebus,
	) // TA EDIT END

/datum/advclass/mercenary/grenzelhoft_mage
	name = "Gefechtsgelehrter"
	tutorial = "You are a Gefechtsgelehrter - \"Combat Scholar\" - A proud magos from the Imperial Academy of Arcyne, specializing in Siege Magic and Arcyne Physics for the good of the Emperate." //TA EDIT
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/mercenary/grenzelhoft_mage
	class_select_category = CLASS_CAT_GRENZELHOFT
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_WARMAGE)
	cmode_music = sound("modular_twilight_axis/sound/music/combat_grenzelhoft_mage.ogg") //TA EDIT
	subclass_languages = list(/datum/language/grenzelhoftian)
	traits_applied = list(TRAIT_INTELLECTUAL, TRAIT_STEELHEARTED, TRAIT_ALCHEMY_EXPERT)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 1, "minor" = 2, "utilities" = 8, "allowed_majors" = list(/datum/magic_aspect/pyromancy, /datum/magic_aspect/geomancy, /datum/magic_aspect/ferramancy, /datum/magic_aspect/conjuration), "variants" = list(/datum/magic_aspect/pyromancy = "gefechtsgelehrter", /datum/magic_aspect/geomancy = "gefechtsgelehrter", /datum/magic_aspect/ferramancy = "gefechtsgelehrter", /datum/magic_aspect/conjuration = "gefechtsgelehrter"), "post_aspect_spells" = list(/datum/action/cooldown/spell/message, /datum/action/cooldown/spell/aetherknife), "ward" = TRUE)
	subclass_stats = list(
		STATKEY_INT = 3,
		STATKEY_WIL = 3,
		STATKEY_STR = -1,
		STATKEY_PER = 3,
		STATKEY_SPD = 1
	)
	age_mod = /datum/class_age_mod/grenzel_mage
	subclass_skills = list(
		/datum/skill/magic/arcane = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/staves = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/reading = SKILL_LEVEL_MASTER,
		/datum/skill/misc/riding = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/mercenary/grenzelhoft_mage/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a Gefechtgelehrter - \"Combat Scholar\" - A proud magos from the Imperial Academy of Arcyne, specializing in Siege Magic and Arcyne Physics for the good of the Emperate.")) //TA EDIT
	belt = /obj/item/storage/belt/rogue/leather/battleskirt
	backl = /obj/item/rogueweapon/woodstaff/implement/greater/blacksteel
	cloak = /obj/item/clothing/cloak/tabard/stabard/grenzelmage
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	neck = /obj/item/clothing/neck/roguetown/gorget
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft
	head = /obj/item/clothing/head/roguetown/grenzelhofthat
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants
	shoes = /obj/item/clothing/shoes/roguetown/grenzelhoft
	gloves = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/flashlight/flare/torch = 1,
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/rogueweapon/spellbook/greater = 1,
		/obj/item/chalk = 1
		)
	ADD_TRAIT(H, TRAIT_ARCYNE, TRAIT_GENERIC)
	H.merctype = 7
