#define VITAE_PER_DRINK 300

/datum/advclass/wretch/twilight_bloodraider
	name = "\"Bloodlock\" Raider"
	tutorial = "Not every loyal daughter of the Spider Queen is sent to the surface for coin. Some are sent with a gift. Her blessing runs in your veins, thirsting, and in your hands lies a bloodlock rifle, a weapon forged in the deep forges of the Underdark that will not fire without the vitae you feed it. You hunt for Her above the sun-drenched lands, and the surface-dwellers call you a monster. For now, that is a fair price. Let your sworn blade cut that thread, and the blood it spills will come back to you."
	forbidden_races = list(RACES_ANTHRAX)
	outfit = /datum/outfit/job/roguetown/wretch/twilight_bloodraider
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_bloodraider.ogg")
	maximum_possible_slots = 1
	class_select_category = CLASS_CAT_RACIAL
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_ARCYNE, TRAIT_DARKVISION, TRAIT_NOHUNGER, TRAIT_NOBREATH, TRAIT_NASTY_EATER, TRAIT_NOSLEEP, TRAIT_UNLYCKERABLE, TRAIT_VAMPBITE, TRAIT_BLOODRAIDER)
	subclass_stats = list(
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 2,
		STATKEY_INT = 2
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 4)
	subclass_languages = list(/datum/language/undercommon, /datum/language/undead)
	subclass_skills = list(
		/datum/skill/combat/twilight_firearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/staves = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "This subclass is race-restricted to the Dark Elf species."

/datum/outfit/job/roguetown/wretch/twilight_bloodraider/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	backl = /obj/item/storage/backpack/rogue/satchel/black
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/darksteel
	head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/darksteel
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/darksteel/light
	pants = /obj/item/clothing/under/roguetown/platelegs/zizo/darksteel/light
	gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/darksteel
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker/darksteel
	belt = /obj/item/storage/belt/rogue/leather/black
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/darksteel/light
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/darksteel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/darksteel
	beltr = /obj/item/quiver/twilight_bullet/lead
	beltl = /obj/item/rogueweapon/scabbard/sword
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/stalker/darksteel = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/chalk = 1,
		/obj/item/rogueweapon/spellbook = 1)

	if(H.mind)
		H.set_patron(/datum/patron/inhumen/zizo)
		wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/blood_raider(H)

	H.maxbloodpool = 3500
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool.set_fill_color("#510000")
	H.set_bloodpool(H.maxbloodpool)

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))

/datum/outfit/job/roguetown/wretch/twilight_bloodraider/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER
	drinker.adjust_bloodpool(VITAE_PER_DRINK)

/datum/advclass/wretch/twilight_bloodraider_paladin
	name = "\"Webbound\" Baneblade"
	tutorial = "Where common Baneblades swear by coin, you swore by blood. The Queen's priestesses bound a gift into your veins and a great spider to your saddle, and in exchange you march wherever Her will points. The surface knows you as a warrior who will not tire and does not bleed as it should. Her enemies know you as the web they cannot cut. Your blade drinks, and the raider who marked it feeds on what you spill."
	forbidden_races = list(RACES_ANTHRAX)
	outfit = /datum/outfit/job/roguetown/wretch/twilight_bloodraider_paladin
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_bloodraider.ogg")
	maximum_possible_slots = 1
	class_select_category = CLASS_CAT_RACIAL
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_ALCHEMY_EXPERT, TRAIT_DARKVISION, TRAIT_BLOODRAIDER)
	subclass_stats = list(
		STATKEY_CON = 3,
		STATKEY_WIL = 3,
		STATKEY_STR = 2,
		STATKEY_PER = 1,
	)
	subclass_languages = list(/datum/language/undercommon, /datum/language/undead)
	subclass_skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/riding = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN,
	)
	subclass_choices = list(/datum/class_choice/bloodraider_travelboon)
	extra_context = "This subclass is race-restricted to the Dark Elf species, and can pick between two bonuses; an extra level to Athletics, or a rideable mount."

/datum/outfit/job/roguetown/wretch/twilight_bloodraider_paladin/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/darksteel
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/darksteel
	belt = /obj/item/storage/belt/rogue/leather/black
	pants = /obj/item/clothing/under/roguetown/platelegs/zizo/darksteel
	backr = /obj/item/storage/backpack/rogue/satchel/black
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/darksteel
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/darksteel
	gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/darksteel
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/darksteel
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/darksteel
	l_hand = /obj/item/rogueweapon/greatsword/grenz/flamberge/darksteel
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/stalker/darksteel
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/rogueweapon/scabbard/sheath)

	if(H.mind)
		H.set_patron(/datum/patron/inhumen/zizo)
		wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/blood_raider_paladin(H)

	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T2, passive_gain = CLERIC_REGEN_MINOR, devotion_limit = CLERIC_REQ_2)	//Capped to T2 miracles.

/datum/class_choice/bloodraider_travelboon
	name = "Travelboon"
	desc = "THE ROAD ABOVE IS LONG. CHOOSE HOW THE WEB CARRIES YOU."
	options = list(
		"Webbound Saddle" = list(
			"virtues" = list(/datum/virtue/utility/riding),
			"desc" = "A tameable spider mount, bound to your saddle by the priestesses",
		),
		"Deeproad Stride" = list(
			"skills" = list(/datum/skill/misc/athletics = SKILL_LEVEL_MASTER),
			"desc" = "No mount, only legs that learned to run in the dark",
		),
	)

#undef VITAE_PER_DRINK
