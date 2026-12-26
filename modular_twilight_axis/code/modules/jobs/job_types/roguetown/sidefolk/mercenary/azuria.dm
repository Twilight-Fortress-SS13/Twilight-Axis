/datum/advclass/mercenary/speardancer
	name = "Speardancer"
	tutorial = "From Kingsfield to Decapitated Mountain, your dance teaches your enemies that Azuria is a threat not only to its own citizens. Now you entertain the crowds in the pits, or send the unlucky wretches who fall under your spear into a state of shock."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/mercenary/speardancer
	forbidden_races = list(RACES_SMALL)
	origin_limits = list(/datum/virtue/origin/azuria)
	class_select_category = CLASS_CAT_AZURIA
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	cmode_music = 'sound/music/combat_blackoak.ogg'
	subclass_languages = list(/datum/language/oldazurian)
	traits_applied = list(TRAIT_OUTDOORSMAN, TRAIT_DUALWIELDER)
	subclass_spells = list(
		/datum/action/cooldown/spell/weapon_technique/spear_sweep,
		/datum/action/cooldown/spell/weapon_technique/spear_charge,
		/datum/action/cooldown/spell/weapon_technique/knife_feint,
		/datum/action/cooldown/spell/weapon_technique/dagger_boost
	)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_SPD = 1,
		STATKEY_WIL = 3,
		STATKEY_CON = 2,
		STATKEY_INT = -1
	)
	subclass_skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/mercenary/speardancer/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	head = /obj/item/clothing/head/roguetown/helmet/kettle/azure/cap
	neck = /obj/item/clothing/neck/roguetown/chaincoif
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/azure
	beltl = /obj/item/rogueweapon/scabbard/sheath
	beltr = /obj/item/rogueweapon/scabbard/sheath
	shoes = /obj/item/clothing/shoes/roguetown/boots/maille/azure
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	gloves = /obj/item/clothing/gloves/roguetown/angle/azure
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel/black
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/azure
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/azure
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/flashlight/flare/torch/lantern = 1,
		)
	H.merctype = 2

	if(H.mind)
		var/armors = list("Medium armor", "Dodge Expert")
		var/armor_choice = input(H, "Choose your DANCE.", "AZURIA DANCES.") as anything in armors
		switch(armor_choice)
			if("Medium armor")
				ADD_TRAIT(H, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
				armor = /obj/item/clothing/suit/roguetown/armor/plate
			if("Dodge Expert")
				ADD_TRAIT(H, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
				armor = /obj/item/clothing/suit/roguetown/armor/brigandine/azure

/datum/advclass/mercenary/blackbow
	name = "Blackbow"
	tutorial = "The old, wicked, and sullen elves, bound by your oath to your homeland, taught you the ways they used to slay the invaders of their lost home. Their burden has been placed upon you; do not forget who is the master of Azuria."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/mercenary/blackbow
	forbidden_races = list(RACES_SMALL)
	origin_limits = list(/datum/virtue/origin/azuria)
	class_select_category = CLASS_CAT_AZURIA
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_MARKSMAN)
	cmode_music = sound("sound/music/combat_blackoak.ogg")
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 2, "utilities" = 6, "ward" = TRUE)
	subclass_spells = list(
		/datum/action/cooldown/spell/arrowrain,
		/datum/action/cooldown/spell/arcane_quiver_fill,
		/datum/action/cooldown/spell/arcane_arrow_summon/piercing,
		/datum/action/cooldown/spell/arcane_arrow_summon/slowing
	)
	subclass_languages = list(/datum/language/oldazurian)
	traits_applied = list(TRAIT_OUTDOORSMAN, TRAIT_DODGEEXPERT)
	subclass_stats = list(
		STATKEY_SPD = 2,
		STATKEY_WIL = 1,
		STATKEY_PER = 3,
		STATKEY_INT = 1,
	)
	subclass_stashed_items = list(
		"Wax Putty" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/mercenary/blackbow/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	has_loadout = TRUE
	head = /obj/item/clothing/head/roguetown/helmet/kettle/azure
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/azure
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure
	beltr = /obj/item/quiver/arrows
	shoes = /obj/item/clothing/shoes/roguetown/boots/maille/azure
	wrists = /obj/item/rogueweapon/scabbard/sheath
	gloves = /obj/item/clothing/gloves/roguetown/angle/azure
	belt = /obj/item/storage/belt/rogue/leather/black
	backl = /obj/item/storage/backpack/rogue/satchel/black
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/azure
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/azure
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/azure
	backpack_contents = list(
		/obj/item/roguekey/mercenary = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/flashlight/flare/torch/lantern = 1,
		)
	H.merctype = 2

//вещи
/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/azure
	name = "\"Peak\""
	desc = "A dagger meant purely for defense against oncoming blows - don't expect to deflect an oncoming mace though."
	icon_state = "peak"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/32.dmi'
	sheathe_icon = "spdagger"
	force = 18
	max_integrity = 250

/obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure
	name = "\"Azure\""
	desc = "This is the traditional sidearm of a knight: a lightweight dagger of solid steel, well-balanced for delivering rapid thrusts that can shuck grapplers like oysters."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/32.dmi'
	icon_state = "azure"
	sheathe_icon = "dagger_trainer"
	wdefense = 5
	smeltresult = /obj/item/ingot/steel

/obj/item/rogueweapon/spear/partizan/azurepick
	name = "\"Azure Peak\""
	desc = "A folding spear made from two daggers, capable of piercing not only steel but even a mountain."
	force = 25
	force_wielded = 30
	possible_item_intents = list(/datum/intent/sword/thrust/long, /datum/intent/sword/cut/long, /datum/intent/sword/strike, /datum/intent/sword/thrust/heavy)
	gripped_intents = list(SPEAR_THRUST, /datum/intent/spear/cut, PARTIZAN_REND, /datum/intent/spear/cut/glaive/sweep)
	icon_state = "azurepeek"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/64.dmi'
	parrysound = list(
	'sound/combat/parry/bladed/bladedmedium (1).ogg',
	'sound/combat/parry/bladed/bladedmedium (2).ogg',
	'sound/combat/parry/bladed/bladedmedium (3).ogg',
	)
	pickup_sound = 'sound/foley/equip/swordlarge1.ogg'
	minstr = 4
	thrown_bclass = BCLASS_PIERCE
	max_blade_int = 300
	max_integrity = 300
	throwforce = 45
	wdefense = 4
	wdefense_wbonus = 4
	slot_flags = ITEM_SLOT_BACK
	equip_delay_self = 2 SECONDS
	unequip_delay_self = 2 SECONDS
	inv_storage_delay = 1 SECONDS
	icon_angle_wielded = null

/obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/azure))
		azure_combine(user, src, I)
		return
	return ..()

/obj/item/rogueweapon/huntingknife/idagger/steel/parrying/azure/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure))
		azure_combine(user, src, I)
		return
	return ..()

/proc/azure_combine(mob/living/user, obj/item/a, obj/item/b)
	if(!do_after(user, 0.8 SECONDS, target = a))
		return
	if(QDELETED(a) || QDELETED(b))
		return
	var/obj/item/rogueweapon/spear/partizan/azurepick/spear = new(get_turf(user))
	var/ratio = (a.obj_integrity / a.max_integrity + b.obj_integrity / b.max_integrity) / 2
	spear.obj_integrity = max(1, round(spear.max_integrity * ratio))
	if(a.obj_broken || b.obj_broken)
		spear.obj_break()
	a.forceMove(spear)
	b.forceMove(spear)
	user.put_in_hands(spear)

/obj/item/rogueweapon/spear/partizan/azurepick/attack_right(mob/living/user)
	if(!do_after(user, 0.8 SECONDS, target = src))
		return
	if(QDELETED(src))
		return
	var/turf/T = get_turf(user)
	user.temporarilyRemoveItemFromInventory(src, TRUE)
	for(var/obj/item/I in contents)
		I.obj_integrity = max(1, round(I.max_integrity * obj_integrity / max_integrity))
		I.forceMove(T)
		user.put_in_hands(I)
	qdel(src)

/obj/item/rogueweapon/spear/partizan/azurepick/obj_break(damage_flag)
	. = ..()
	for(var/obj/item/I in contents)
		I.obj_break(damage_flag)

/obj/item/rogueweapon/spear/partizan/azurepick/obj_fix(mob/user, full_repair = TRUE)
	. = ..()
	for(var/obj/item/I in contents)
		if(I.obj_broken)
			I.obj_fix(user, full_repair)

/obj/item/clothing/head/roguetown/helmet/kettle/azure
	name = "azure hat"
	desc = "A wonderful helmet that doesn't obstruct view, topped with an even more fashionable hat"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/head.dmi'
	icon_state = "bowcape"
	item_state = "bowcape"
	worn_x_dimension = 32
	worn_y_dimension = 32

/obj/item/clothing/suit/roguetown/armor/brigandine/azure
	name = "azure coat"
	desc = "A coat with built-in plates that provide protection for the brigantine."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = 'modular_twilight_axis/icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	armor_class = ARMOR_CLASS_LIGHT
	icon_state = "bowcoat"
	item_state = "bowcoat"

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/azure
	name = "azure mantle"
	desc = ""
	icon = 'modular_twilight_axis/icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/armor.dmi'
	sleeved = 'modular_twilight_axis/icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	icon_state = "mantle"
	item_state = "mantle"
	shiftable = FALSE

/obj/item/clothing/gloves/roguetown/angle/azure
	name = "azure gloves"
	desc = ""
	icon = 'modular_twilight_axis/icons/roguetown/clothing/gloves.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/gloves.dmi'
	icon_state = "glow"
	item_state = "glow"

/obj/item/clothing/under/roguetown/heavy_leather_pants/azure
	name = "azure pants"
	desc = ""
	icon = 'modular_twilight_axis/icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/pants.dmi'
	icon_state = "shaggypants"
	item_state = "shaggypants"

/obj/item/clothing/shoes/roguetown/boots/maille/azure
	name = "azure boots"
	desc = "Warm, chainmail boots that provide protection from the elements and unexpected obstacles."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	icon_state = "bowboots"
	item_state = "bowboots"

/obj/item/clothing/head/roguetown/helmet/kettle/azure/cap
	name = "azure cap"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/head.dmi'
	icon_state = "azurecap"
	item_state = "azurecap"
