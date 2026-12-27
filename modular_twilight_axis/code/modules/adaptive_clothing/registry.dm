/datum/ta_adaptive_clothing
	var/base_state
	var/source_icon
	var/adaptive_icon
	var/closed_chest = FALSE
	var/underwear_aligned = FALSE
	var/list/required_detail_tags
	var/max_sprite_size = BREAST_SIZE_ENORMOUS
	var/list/size_map
	var/list/available_states

/proc/ta_adaptive_clothing_registry()
	var/static/list/registry
	if(registry)
		return registry
	registry = list()
	for(var/definition_type in subtypesof(/datum/ta_adaptive_clothing))
		var/datum/ta_adaptive_clothing/definition = new definition_type
		if(!definition.base_state || !definition.source_icon || !definition.adaptive_icon)
			qdel(definition)
			continue
		var/list/bucket = registry[definition.base_state]
		if(!bucket)
			bucket = list()
			registry[definition.base_state] = bucket
		for(var/datum/ta_adaptive_clothing/existing as anything in bucket)
			if(existing.source_icon == definition.source_icon)
				CRASH("Duplicate adaptive clothing definition: [definition.source_icon] / [definition.base_state]")
		bucket += definition
	return registry

/obj/item/proc/get_ta_adaptive_definition(source_icon)
	var/list/registry = ta_adaptive_clothing_registry()
	var/list/bucket = registry[icon_state]
	if(!length(bucket))
		return null
	for(var/datum/ta_adaptive_clothing/definition as anything in bucket)
		if(definition.source_icon == source_icon)
			return definition
	return null

/datum/ta_adaptive_clothing/proc/has_state(state)
	if(!available_states)
		available_states = list()
		for(var/available_state in icon_states(adaptive_icon))
			available_states[available_state] = TRUE
	return !!available_states[state]

/datum/ta_adaptive_clothing/proc/variant_state(original_state, size, alignment_suffix = "")
	size = min(size, max_sprite_size)
	if(size_map)
		if(size < 0 || size + 1 > length(size_map))
			return null
		size = size_map[size + 1]
		if(isnull(size))
			return null
	return "[original_state]_size[size][alignment_suffix]"

/datum/ta_adaptive_clothing/proc/resolve_state(obj/item/garment, original_state, size, alignment_suffix = "")
	var/state = variant_state(original_state, size, alignment_suffix)
	if(!state || !has_state(state))
		return null
	for(var/tag in required_detail_tags)
		if(!has_state("[state][tag]"))
			return null
	var/original_detail = garment.get_detail_state(original_state)
	for(var/tag in list(garment.get_detail_tag(), garment.get_altdetail_tag()))
		if(tag && icon_exists(source_icon, "[original_detail][tag]") && !has_state("[state][tag]"))
			return null
	return state
