/mob/living/carbon/human/proc/ta_adaptive_body_supported()
	if(!dna?.species?.sexes || dna.species.custom_base_icon || is_bulky_body() || get_taur_tail())
		return FALSE
	return !!get_bodypart(BODY_ZONE_CHEST)

/mob/living/carbon/human/proc/ta_adaptive_breast_size()
	var/obj/item/organ/breasts/breasts = getorganslot(ORGAN_SLOT_BREASTS)
	return breasts ? clamp(round(breasts.breast_size), MIN_BREASTS_SIZE, MAX_BREASTS_SIZE) : BREAST_SIZE_FLAT

/mob/living/carbon/human/proc/ta_adaptive_original_state(obj/item/garment)
	var/custom_tag = dna.species.custom_clothes ? dna.species.clothes_id : null
	return "[garment.icon_state]_f[custom_tag ? "_[custom_tag]" : ""]"

/mob/living/carbon/human/proc/ta_adaptive_slot_default_layer(obj/item/garment)
	if(!garment)
		return null
	if(garment == wear_shirt)
		return SHIRT_LAYER
	if(garment == wear_armor)
		return ARMOR_LAYER
	if(garment == cloak)
		return CLOAK_LAYER
	return null

/mob/living/carbon/human/proc/ta_adaptive_slot_offset(default_layer)
	var/masculine = is_bulky_offset()
	var/slot_offset_key
	switch(default_layer)
		if(SHIRT_LAYER)
			slot_offset_key = masculine ? OFFSET_SHIRT : OFFSET_SHIRT_F
		if(ARMOR_LAYER)
			slot_offset_key = masculine ? OFFSET_ARMOR : OFFSET_ARMOR_F
		if(CLOAK_LAYER)
			slot_offset_key = masculine ? OFFSET_CLOAK : OFFSET_CLOAK_F
		else
			return null
	return get_offset_features()[slot_offset_key]

/mob/living/carbon/human/proc/ta_adaptive_alignment_suffix(obj/item/garment, original_state, default_layer)
	var/list/offsets = get_offset_features()
	var/list/underwear_offset = offsets[is_bulky_offset() ? OFFSET_UNDIES : OFFSET_UNDIES_F]
	var/list/slot_offset = ta_adaptive_slot_offset(default_layer)
	var/list/item_offset = garment.worn_offsets
	var/x_delta = (slot_offset?[1] || 0) + (item_offset?["x"] || 0) - (underwear_offset?[1] || 0)
	var/y_delta = (slot_offset?[2] || 0) + (item_offset?["y"] || 0) - (underwear_offset?[2] || 0)
	if(x_delta || garment.worn_x_dimension != 32 || garment.worn_y_dimension != 32)
		return null
	return ta_adaptive_alignment_variant(original_state, y_delta)

/proc/ta_adaptive_alignment_variant(original_state, y_delta)
	if(copytext(original_state, max(1, length(original_state) - 7)) == "_f_dwarf")
		return y_delta == 4 ? "" : null
	if(copytext(original_state, max(1, length(original_state) - 1)) != "_f")
		return null
	if(y_delta == 1)
		return ""
	if(y_delta == 0)
		return "_y0"
	return null

/datum/ta_adaptive_clothing/proc/resolve_worn_state(mob/living/carbon/human/wearer, obj/item/garment, original_state, size, default_layer)
	var/alignment_suffix = ""
	if(underwear_aligned)
		alignment_suffix = wearer.ta_adaptive_alignment_suffix(garment, original_state, default_layer)
		if(isnull(alignment_suffix))
			return null
	return resolve_state(garment, original_state, size, alignment_suffix)
