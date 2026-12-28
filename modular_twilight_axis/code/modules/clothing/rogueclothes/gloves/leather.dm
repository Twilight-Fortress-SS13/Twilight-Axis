// Elven reinforced clothes
/obj/item/clothing/gloves/roguetown/angle/twilight_elven
	name = "elven rider gloves"
	desc = "Comfortable leather gloves, reinforced with metal plates for extra protection. Crafted by elven masters, based on a design lost to ages."
	icon_state = "elven_gloves"
	item_state = "elven_gloves"
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon = 'modular_twilight_axis/icons/roguetown/clothing/gloves.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/gloves.dmi'
	color = null

/obj/item/clothing/gloves/roguetown/otavan/psygloves/overseer
	name = "confessor gloves"
	desc = "Перчатки из черной кожи, украшенные яркими полосами."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/overseer.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/onmob/overseer_onmob.dmi'
	icon_state = "overseergloves"
	item_state = "overseergloves"
	color = null

/obj/item/clothing/gloves/roguetown/otavan/inqgloves/overseer
	name = "silver-trimmed confessor gloves"
	desc = "Перчатки из черной кожи, украшенные яркими полосами."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/overseer.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/inquisition_overseer/onmob/overseer_onmob.dmi'
	icon_state = "viceseergloves"
	item_state = "viceseergloves"
	color = null

/obj/item/clothing/gloves/roguetown/elven_gloves/druidic
	allowed_race = null
	name = "blessed druid gloves"
	desc = "Living-wood gloves hallowed by the Treefather."
	armor = ARMOR_BLACKOAK

/obj/item/clothing/gloves/roguetown/elven_gloves/druidic/Initialize(mapload)
	. = ..()
	set_light(1, 1, 2, l_color = "#58C86A")
	add_filter("druid_blessed_glow", 2, list("type" = "outline", "color" = "#58C86A", "alpha" = 95, "size" = 1))

/obj/item/clothing/gloves/roguetown/elven_gloves/druidic/pickup(mob/user)
	. = ..()
	if(!istype(user, /mob/living/carbon/human))
		return
	var/mob/living/carbon/human/H = user
	if(H.patron?.type == /datum/patron/divine/dendor)
		return
	H.electrocute_act(30, src)
	H.mob_timers["kneestinger"] = world.time
	to_chat(H, span_warning("[name] rejects my grasp — only the Treefather's faithful may bear such a gift!"))
