/obj/item/clothing/under/roguetown/gambeson
	name = "gamboised cuisses"
	desc = "A heavy fabric trousers, stuffed with padding. Protect the legs from blows and weather. Worn under armor or alone."
	icon_state = "gambeson"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/pants.dmi'
	body_parts_covered = GROIN|LEGS|FEET
	slot_flags = ITEM_SLOT_PANTS
	armor = ARMOR_PADDED
	blocksound = SOFTUNDERHIT
	blade_dulling = DULLING_BASHCHOP
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	sewrepair = TRUE
	color = "#ad977d"
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	chunkcolor = "#978151"
	material_category = ARMOR_MAT_LEATHER
	cold_protection = 10

/obj/item/clothing/under/roguetown/gambeson/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/negative, TRAIT_HONORBOUND)

/obj/item/clothing/under/roguetown/gambeson/heavy
	name = "padded gamboised cuisses"
	desc = "A thick, padded cloth trousers, worn beneath armor. A warriors first defense - simple, humble, but vital against bruises and cold."
	icon_state = "gambesonp"
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	color = "#976E6B"

/obj/item/clothing/under/roguetown/trou/leather/etrpants
	name = "wanderer's pants"
	desc = "A pair of comfortable black trousers, a style often found in Etrusca."
	icon_state = "etrpants"
	item_state = "etrpants"
	salvage_result = /obj/item/natural/hide/cured
	icon = 'modular_twilight_axis/icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/pants.dmi'
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_LEATHER
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/trou/leather/etrpants/donat
	armor_class = null

/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/overseer
	name = "heavy trousers"
	desc = "Пара застиранных тяжелых брюк серого цвета."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/overseer.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/onmob/overseer_onmob.dmi'
	sleeved = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/onmob/overseer_onmob.dmi'
	icon_state = "overseerpants"
	item_state = "overseerpants"
	color = null

/obj/item/clothing/under/roguetown/heavy_leather_pants/hrtpants
	name = "heartfelt pants"
	desc = "A pair of comfortable black trousers, a style often found in Heartfelt."
	icon_state = "hrtpants"
	item_state = "hrtpants"
	salvage_result = /obj/item/natural/hide/cured
	icon = 'modular_twilight_axis/icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/pants.dmi'
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_LEATHER
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/under/roguetown/manticore
	name = "manticore trousers"
	desc = "Fitted brown riding trousers with dark quilted leather thigh panels and heavy harness straps."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/pants.dmi'
	icon_state = "manticore_pants"
	item_state = "manticore_pants"
	allowed_race = NON_DWARVEN_RACE_TYPES
	body_parts_covered = GROIN | LEGS
	slot_flags = ITEM_SLOT_PANTS
	armor = ARMOR_LEATHER_NPC
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	sewrepair = TRUE

/obj/item/clothing/under/roguetown/manticore/grandmaster
	name = "grandmaster manticore trousers"
	desc = "Reinforced dark riding trousers fitted with quilted leather panels and strapped steel knee cops."
	icon_state = "manticore_gm_pants"
	item_state = "manticore_gm_pants"
	armor = ARMOR_MAILLE
	blocksound = PLATEHIT
	max_integrity = ARMOR_INT_LEG_STEEL_CHAIN
	armor_class = ARMOR_CLASS_MEDIUM
