/obj/item/proc/ta_adaptive_worn_state(mob/living/carbon/human/wearer, datum/ta_adaptive_clothing/definition, original_state, default_layer)
	if(!definition || !wearer?.ta_adaptive_body_supported() || !wearer.ta_adaptive_slot_key(src, default_layer))
		return null
	var/current_layer = wearer.ta_adaptive_slot_layer(src)
	if(isnull(current_layer) || current_layer == CLOAK_BEHIND_LAYER)
		return null
	var/size = wearer.ta_adaptive_breast_size()
	if(wearer.ta_adaptive_is_covered(src, current_layer, size))
		size = BREAST_SIZE_FLAT
	return definition.resolve_worn_state(wearer, src, original_state, size, default_layer)

/mob/living/carbon/human
	var/tmp/ta_adaptive_refreshing = FALSE
	var/tmp/list/ta_adaptive_render_keys

/mob/living/carbon/human/proc/ta_adaptive_slot_key(obj/item/garment, default_layer)
	if(!garment)
		return null
	if(garment == wear_shirt && default_layer == SHIRT_LAYER)
		return "shirt"
	if(garment == wear_armor && default_layer == ARMOR_LAYER)
		return "armor"
	if(garment == cloak && default_layer == CLOAK_LAYER)
		return "cloak"
	return null

/mob/living/carbon/human/proc/ta_adaptive_make_render_key(obj/item/garment, source_icon, state, default_layer)
	if(!state)
		return null
	var/list/slot_offset = ta_adaptive_slot_offset(default_layer)
	var/list/item_offset = garment.worn_offsets
	return "[REF(garment)]|[ta_clothing_resource_id(source_icon)]|[state]|[ta_adaptive_slot_layer(garment)]|[dna.species.type]|[get_body_build()]|[slot_offset?[1]]|[slot_offset?[2]]|[item_offset?["x"]]|[item_offset?["y"]]"

/mob/living/carbon/human/proc/ta_adaptive_record_render(obj/item/garment, default_layer, source_icon, state)
	var/slot_key = ta_adaptive_slot_key(garment, default_layer)
	if(!slot_key || (!state && !ta_adaptive_render_keys))
		return
	if(!ta_adaptive_render_keys)
		ta_adaptive_render_keys = list()
	ta_adaptive_render_keys[slot_key] = ta_adaptive_make_render_key(garment, source_icon, state, default_layer)

/mob/living/carbon/human/proc/ta_adaptive_render_key(obj/item/garment, default_layer)
	if(!garment || garment.get_taur_sprite_wearer() != src)
		return null
	var/datum/ta_adaptive_clothing/definition = garment.get_ta_adaptive_definition(garment.mob_overlay_icon || 'icons/mob/clothing/feet.dmi')
	if(!definition || !ta_adaptive_body_supported())
		return null
	var/state = garment.ta_adaptive_worn_state(src, definition, ta_adaptive_original_state(garment), default_layer)
	return ta_adaptive_make_render_key(garment, definition.adaptive_icon, state, default_layer)

/mob/living/carbon/human/proc/update_ta_adaptive_clothing()
	if(ta_adaptive_refreshing || !dna?.species || QDELETED(src))
		return
	var/shirt_key = ta_adaptive_render_key(wear_shirt, SHIRT_LAYER)
	var/armor_key = ta_adaptive_render_key(wear_armor, ARMOR_LAYER)
	var/cloak_key = ta_adaptive_render_key(cloak, CLOAK_LAYER)
	if(!ta_adaptive_render_keys && !shirt_key && !armor_key && !cloak_key)
		return
	var/shirt_changed = shirt_key != (ta_adaptive_render_keys ? ta_adaptive_render_keys["shirt"] : null)
	var/armor_changed = armor_key != (ta_adaptive_render_keys ? ta_adaptive_render_keys["armor"] : null)
	var/cloak_changed = cloak_key != (ta_adaptive_render_keys ? ta_adaptive_render_keys["cloak"] : null)
	if(!shirt_changed && !armor_changed && !cloak_changed)
		return
	ta_adaptive_refreshing = TRUE
	if(shirt_changed && wear_shirt)
		update_inv_shirt()
	if(armor_changed && wear_armor && !dna.species.custom_base_icon)
		update_inv_armor()
	if(cloak_changed && cloak)
		update_inv_cloak()
	if(ta_adaptive_render_keys)
		if(!wear_shirt)
			ta_adaptive_render_keys["shirt"] = null
		if(!wear_armor || dna.species.custom_base_icon)
			ta_adaptive_render_keys["armor"] = null
		if(!cloak)
			ta_adaptive_render_keys["cloak"] = null
		if(!ta_adaptive_render_keys["shirt"] && !ta_adaptive_render_keys["armor"] && !ta_adaptive_render_keys["cloak"])
			ta_adaptive_render_keys = null
	ta_adaptive_refreshing = FALSE
