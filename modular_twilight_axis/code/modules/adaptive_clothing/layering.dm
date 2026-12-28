/mob/living/carbon/human/proc/ta_adaptive_slot_layer(obj/item/garment)
	var/default_layer = ta_adaptive_slot_default_layer(garment)
	if(isnull(default_layer))
		return null
	return garment.alternate_worn_layer ? garment.alternate_worn_layer : default_layer

/mob/living/carbon/human/proc/ta_adaptive_is_covered(obj/item/current, current_layer, size)
	for(var/obj/item/upper in list(wear_shirt, wear_armor, cloak))
		if(!upper || upper == current || upper.get_taur_sprite_wearer() != src)
			continue
		var/upper_layer = ta_adaptive_slot_layer(upper)
		if(isnull(upper_layer) || upper_layer >= current_layer || upper_layer == CLOAK_BEHIND_LAYER)
			continue
		var/datum/ta_adaptive_clothing/definition = upper.get_ta_adaptive_definition(upper.mob_overlay_icon || 'icons/mob/clothing/feet.dmi')
		if(definition && definition.resolve_worn_state(src, upper, ta_adaptive_original_state(upper), size, ta_adaptive_slot_default_layer(upper)))
			if(definition.closed_chest)
				return TRUE
			continue
		if(upper.flags_inv & (HIDEBOOB | HIDEJUMPSUIT))
			return TRUE
	return FALSE
