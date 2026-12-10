/obj/item/clothing/head/roguetown/duelhat/pretzel/skelet
	name = "old rebel's hat"
	desc = "Старая фаретровая шляпа, пожёванная временем, идеально подходит какому-нибудь бунтовщику против этого общество, позади которого ничего не осталось кроме кучки костей."
	max_integrity = 100
	armor = ARMOR_LEATHER
	body_parts_covered = HEAD|HAIR|EARS

/datum/advclass/wretch/thehero
	name = "Undead Warrior"
	tutorial = "You're a shkeleton! You already forgot how you got all these bones, but people fears you, they want to dig you down. Do it first."
	outfit = /datum/outfit/job/roguetown/wretch/hero
	subclass_choices = list(/datum/class_choice/ta_undead_warrior_archetype, /datum/class_choice/ta_undead_warrior_ranged, /datum/class_choice/ta_undead_warrior_melee)
	allowed_sexes = list(MALE, FEMALE)
	category_tags = list(CTAG_WRETCH)
	class_select_category = CLASS_CAT_ACCURSED
	cmode_music = "modular_twilight_axis/sound/music/combat_skeleton.ogg"
	min_pq = 40
	maximum_possible_slots = 2
	extra_context = "You're a SKELETON, be ready to shackle your bones. Minimum PQ Required: 40"
	traits_applied = list(
		TRAIT_NOHUNGER,
		TRAIT_NOBREATH,
		TRAIT_NOPAIN,
		TRAIT_TOXIMMUNE,
		TRAIT_SHOCKIMMUNE,
		TRAIT_SILVER_WEAK,
		TRAIT_BREADY,
	)

	subclass_skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT
	)
	forbidden_races = list(RACES_DESPISED RACES_OOZE)

/datum/outfit/job/roguetown/wretch/hero/proc/skelet(mob/living/carbon/human/H)
	REMOVE_TRAITS_IN(H, SPECIES_TRAIT)
	H.hairstyle = "Bald"
	H.facial_hairstyle = "Shaved"
	ADD_TRAIT(H, TRAIT_LIMBATTACHMENT, TRAIT_GENERIC)
	ADD_TRAIT(H, TRAIT_NOLIMBDISABLE, TRAIT_GENERIC)
	ADD_TRAIT(H, TRAIT_ZOMBIE_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(H, TRAIT_FACELESS_KNOWN, TRAIT_GENERIC)
	ADD_TRAIT(H, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(H, TRAIT_DEATHLESS, TRAIT_GENERIC)
	H.dna.species.species_traits |= NOBLOOD
	H.mob_biotypes = MOB_UNDEAD
	for(var/obj/item/bodypart/B in H.bodyparts)
		B.skeletonize(FALSE)
	var/obj/item/organ/eyes/eyes = H.getorganslot(ORGAN_SLOT_EYES)
	if (eyes)
		eyes.Remove(H, TRUE)
		QDEL_NULL(eyes)
	eyes = new /obj/item/organ/eyes/night_vision/zombie
	eyes.Insert(H)
	H.update_body()
	H.rebuild_obscured_flags()
	H.update_body_parts(redraw = TRUE)
	for(var/datum/charflaw/cf in H.charflaws)
		H.charflaws.Remove(cf)
		QDEL_NULL(cf)
	H.dna.species.soundpack_m = new /datum/voicepack/skeleton()
	H.dna.species.soundpack_f = new /datum/voicepack/skeleton()

/datum/outfit/job/roguetown/wretch/hero/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	H.STAINT = 5			//Clever shkelet
	skelet(H)
	backpack_contents = list(
		/obj/item/recipe_book/survival = 1,
		/obj/item/repair_kit/metal/bad = 2,
		/obj/item/rogueweapon/huntingknife/idagger = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
	)

	H.select_skeleton_features()

/datum/class_choice/ta_undead_warrior_archetype
	name = "Archetype"
	options = list(
		"Krieger" = list("head" = /obj/item/clothing/head/roguetown/roguehood/red, "backl" = /obj/item/storage/backpack/rogue/satchel, "cloak" = /obj/item/clothing/cloak/tabard, "armor" = /obj/item/clothing/suit/roguetown/armor/plate/full/iron, "shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy, "wrists" = /obj/item/clothing/wrists/roguetown/bracers/iron, "gloves" = /obj/item/clothing/gloves/roguetown/plate/iron, "pants" = /obj/item/clothing/under/roguetown/chainlegs/iron/kilt, "shoes" = /obj/item/clothing/shoes/roguetown/boots/armor/iron, "belt" = /obj/item/storage/belt/rogue/leather/battleskirt/black, "beltl" = /obj/item/storage/belt/rogue/pouch/coins/poor, "id" = /obj/item/clothing/ring/aalloy),
		"Armbrustschütze" = list("backl" = /obj/item/storage/backpack/rogue/satchel, "neck" = /obj/item/clothing/neck/roguetown/leather, "shirt" = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/aalloy, "armor" = /obj/item/clothing/suit/roguetown/armor/plate/bronze, "cloak" = /obj/item/clothing/cloak/tabard/stabard/surcoat, "wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather, "gloves" = /obj/item/clothing/gloves/roguetown/angle, "pants" = /obj/item/clothing/under/roguetown/trou/leather, "shoes" = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced, "belt" = /obj/item/storage/belt/rogue/leather, "beltr" = /obj/item/rogueweapon/mace/cudgel),
		"Toter Aufrührer" = list("head" = /obj/item/clothing/head/roguetown/duelhat/pretzel/skelet, "backl" = /obj/item/storage/backpack/rogue/satchel, "neck" = /obj/item/quiver/twilight_bullet/lead_ten, "shirt" = /obj/item/clothing/suit/roguetown/shirt/freifechter, "cloak" = /obj/item/clothing/suit/roguetown/armor/longcoat, "wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather, "gloves" = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves, "pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants, "shoes" = /obj/item/clothing/shoes/roguetown/grenzelhoft, "belt" = /obj/item/storage/belt/rogue/leather/double, "beltl" = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol),
	)

/datum/class_choice/ta_undead_warrior_archetype/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Krieger")
			ADD_TRAIT(H, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
		if("Armbrustschütze")
			ADD_TRAIT(H, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/combat/maces, 3, TRUE)
		if("Toter Aufrührer")
			ADD_TRAIT(H, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/combat/twilight_firearms, 3, TRUE)
			H.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE)
			outfit.backpack_contents = list(
				/obj/item/recipe_book/survival = 1,
				/obj/item/rogueweapon/huntingknife/idagger = 1,
				/obj/item/rogueweapon/scabbard/sheath = 1,
				/obj/item/twilight_powderflask = 1,
				/obj/item/clothing/gloves/roguetown/knuckles/ancient = 1
			)

/datum/class_choice/ta_undead_warrior_ranged
	name = "Ranged weapon"
	requires = list("Archetype" = "Armbrustschütze")
	options = list(
		"Crossbow" = list("backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow, "beltl" = /obj/item/quiver/bolt/standard),
		"Bow" = list("backr" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve, "beltl" = /obj/item/quiver/arrows),
	)

/datum/class_choice/ta_undead_warrior_ranged/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Crossbow")
			H.adjust_skillrank(/datum/skill/combat/crossbows, 4, TRUE)
		if("Bow")
			H.adjust_skillrank(/datum/skill/combat/bows, 4, TRUE)

/datum/class_choice/ta_undead_warrior_melee
	name = "Melee weapon"
	requires = list("Archetype" = "Krieger")
	options = list(
		"Flameberge" = list("r_hand" = /obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy, "backr" = /obj/item/rogueweapon/scabbard/gwstrap),
		"Flail and Shield" = list("backr" = /obj/item/rogueweapon/shield/iron/bone, "beltr" = /obj/item/rogueweapon/flail/sflail/paflail),
		"Mace" = list("r_hand" = /obj/item/rogueweapon/mace/goden/aalloy, "backr" = /obj/item/rogueweapon/scabbard/gwstrap),
	)

/datum/class_choice/ta_undead_warrior_melee/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	switch(option)
		if("Flameberge")
			H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
		if("Flail and Shield")
			H.adjust_skillrank(/datum/skill/combat/shields, 3, TRUE)
			H.adjust_skillrank(/datum/skill/combat/whipsflails, 3, TRUE)
		if("Mace")
			H.adjust_skillrank(/datum/skill/combat/maces, 3, TRUE)
