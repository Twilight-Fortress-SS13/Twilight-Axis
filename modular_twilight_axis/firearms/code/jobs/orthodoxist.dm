/datum/advclass/inq/blackpowder_legionnaire
	name = "Blackpowder Legionnaire"
	tutorial = "In the Blackpowder Order, every fourth soldier is a sharpshooter, armed with advanced Otavan firearms. These Legionnaires are the very essence of the everchanging face of warfare, and when the Final War begins, it is with their power that the evil will be driven back."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/blackpowder_legionnaire
	subclass_choices = list(
		/datum/class_choice/ta_blackpowder_legionnaire_discipline,
		/datum/class_choice/ta_blackpowder_legionnaire_armor,
		/datum/class_choice/ta_blackpowder_legionnaire_melee,
		/datum/class_choice/ta_blackpowder_legionnaire_firearm,
		/datum/class_choice/ta_blackpowder_legionnaire_ammunition,
		/datum/class_choice/ta_blackpowder_volf_weapon,
	)
	subclass_languages = list(/datum/language/otavan)
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_blackpowder.ogg")
	category_tags = list(CTAG_ORTHODOXIST)
	traits_applied = list(TRAIT_PSYDONITE, TRAIT_ARTILLERY_EXPERT)
	subclass_stats = list(
		STATKEY_PER = 3,
		STATKEY_WIL = 2,
		STATKEY_CON = 1,
		STATKEY_INT = 1,
		STATKEY_SPD = 1
	)
	subclass_skills = list(
		/datum/skill/combat/twilight_firearms = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/staves = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/holy = SKILL_LEVEL_APPRENTICE, //Using gunpowder in holy war brings me closer to Psydon.
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"Tome of Psydon" = /obj/item/book/rogue/bibble/psy
	)
	extra_context = "Legionnaires choose light or medium armor and heavy blackpowder weapons. Rune Volfs rely on stealth, lockpicking, runes and a silent Umbra pistol."

/datum/outfit/job/roguetown/blackpowder_legionnaire
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/blackpowder_legionnaire/pre_equip(mob/living/carbon/human/H, visualsOnly)
	..()
	if(H.mind)
		head = /obj/item/clothing/head/roguetown/helmet/kettle
		backpack_contents = list(
			/obj/item/roguekey/inquisitionmanor = 1,
			/obj/item/paper/inqslip/arrival/ortho = 1,
		)

	beltl =/obj/item/storage/belt/rogue/pouch/coins/mid
	backr = /obj/item/storage/backpack/rogue/satchel/otavan
	wrists = /obj/item/clothing/neck/roguetown/psicross/silver
	shoes = /obj/item/clothing/shoes/roguetown/boots/psydonboots
	cloak = /obj/item/clothing/cloak/bandolier/inq
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq
	neck = /obj/item/clothing/neck/roguetown/bevor/blackpowder
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	mask = /obj/item/clothing/mask/rogue/facemask/steel/confessor
	id = /obj/item/clothing/ring/signet/psy
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)

/datum/class_choice/ta_blackpowder_legionnaire_discipline
	name = "Discipline"
	desc = "TAKE UP PSYDON'S PATH."
	options = list(
		"Blackpowder Legionnaire - Heavy Firearms, Medium or Light Armor" = list(
			"skills" = list(/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT),
		),
		"Rune Volf - Infiltration, Runes and Silent Firearms" = list(
			"desc" = "A scout of the Order who relies on stealth and runes.",
			"head" = /obj/item/clothing/head/roguetown/roguehood/psydon/confessor,
			"mask" = /obj/item/clothing/mask/rogue/facemask/steel/confessor/volf,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan,
			"belt" = /obj/item/storage/belt/rogue/leather/twilight_holsterbelt/blackpowder/umbra,
			"beltr" = /obj/item/quiver/twilight_bullet/lead,
			"backpack_contents" = list(
				/obj/item/twilight_powderflask/volf = 1,
				/obj/item/lockpickring/mundane = 1,
				/obj/item/inqarticles/garrote = 1,
				/obj/item/clothing/head/inqarticles/blackbag = 1,
			),
			"skills" = list(
				/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
				/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
				/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
				/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
				/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
			),
			"stats" = list(
				STATKEY_CON = -1,
				STATKEY_INT = 1
			),
			"spells" = list(
				/datum/action/cooldown/spell/volf/sight,
				/datum/action/cooldown/spell/volf/step,
				/datum/action/cooldown/spell/volf/shroud,
			),
		),
	)

/datum/class_choice/ta_blackpowder_legionnaire_discipline/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(option == "Rune Volf - Infiltration, Runes and Silent Firearms")
		H.mind?.RemoveSpell(H.mind.get_spell(/datum/action/cooldown/spell/touch/prestidigitation))

/datum/class_choice/ta_blackpowder_legionnaire_armor
	name = "Armor"
	requires = list("Discipline" = "Blackpowder Legionnaire - Heavy Firearms, Medium or Light Armor")
	options = list(
		"Medium Armor - Maille Training, Psydonic Cuirass" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate, "pants" = /obj/item/clothing/under/roguetown/chainlegs),
		"Light Armor - Dodge Expert, Psydonic Chestplate" = list("armor" = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/ornate, "pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan),
	)

/datum/class_choice/ta_blackpowder_legionnaire_armor/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Medium Armor - Maille Training, Psydonic Cuirass")
			ADD_TRAIT(H, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
		if("Light Armor - Dodge Expert, Psydonic Chestplate")
			ADD_TRAIT(H, TRAIT_DODGEEXPERT, TRAIT_GENERIC)

/datum/class_choice/ta_blackpowder_legionnaire_melee
	name = "Weapon"
	requires = list("Discipline" = "Blackpowder Legionnaire - Heavy Firearms, Medium or Light Armor")
	options = list(
		"Psydonic Shortsword" = list("l_hand" = /obj/item/rogueweapon/sword/short/silver/psy, "r_hand" = /obj/item/rogueweapon/scabbard/sword, "skills" = list(/datum/skill/combat/swords = 4)),
		"Psydonic Cudgel" = list("l_hand" = /obj/item/rogueweapon/mace/cudgel/psy, "skills" = list(/datum/skill/combat/maces = 4)),
		"Psydonic Flanged Mace" = list("l_hand" = /obj/item/rogueweapon/mace/cudgel/flanged/silver/psy, "skills" = list(/datum/skill/combat/maces = 4)),
	)

/datum/class_choice/ta_blackpowder_legionnaire_firearm
	name = "Firearm"
	requires = list("Discipline" = "Blackpowder Legionnaire - Heavy Firearms, Medium or Light Armor")
	options = list(
		"Purgatory - Massive Damage, Grapeshot or Cannonballs" = list(
			"belt" = /obj/item/storage/belt/rogue/leather/black,
			"backl" = /obj/item/gun/ballistic/twilight_firearm/handgonne/purgatory,
			"backpack_contents" = list( /obj/item/twilight_powderflask/holyfyre = 1, /obj/item/natural/bundle/fibers/full = 1),
		),
		"Runelock Pistol - Rapid Reload, Runic Ammunition" = list("belt" = /obj/item/storage/belt/rogue/leather/twilight_holsterbelt/blackpowder/runelock, "beltr" = /obj/item/quiver/twilight_bullet/runicbag/runed),
	)

/datum/class_choice/ta_blackpowder_legionnaire_ammunition
	name = "Ammunition"
	requires = list(
		"Discipline" = "Blackpowder Legionnaire - Heavy Firearms, Medium or Light Armor",
		"Firearm" = "Purgatory - Massive Damage, Grapeshot or Cannonballs",
	)
	options = list(
		"Grapeshot - Wide Spread, Multiple Pellets" = list("beltr" = /obj/item/quiver/twilight_bullet/cannonball/grapeshot),
		"Cannonballs - Maximum Damage, Single Projectile" = list("beltr" = /obj/item/quiver/twilight_bullet/cannonball/lead),
	)

/datum/class_choice/ta_blackpowder_volf_weapon
	name = "Melee Weapon"
	desc = "TAKE UP PSYDON'S ARMS."
	requires = list("Discipline" = "Rune Volf - Infiltration, Runes and Silent Firearms")
	options = list(
		"Psydonic Parrying Dagger" = list(
			"l_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/silver/psy/parrying,
			"r_hand" = /obj/item/rogueweapon/scabbard/sheath,
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
		),
		"Psydonic Smallsword" = list(
			"l_hand" = /obj/item/rogueweapon/sword/rapier/silver/psy/smallsword,
			"r_hand" = /obj/item/rogueweapon/scabbard/sword,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
		),
		"Psydonic Claws" = list(
			"r_hand" = /obj/item/rogueweapon/handclaw/gronn/silver/psy,
			"skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT),
		),
	)
