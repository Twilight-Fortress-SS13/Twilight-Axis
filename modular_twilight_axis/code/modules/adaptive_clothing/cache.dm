/proc/ta_clothing_resource_id(source_icon)
	if(isnull(source_icon))
		return 0
	var/static/list/resource_ids = list()
	var/id = resource_ids[source_icon]
	if(!id)
		id = length(resource_ids) + 1
		resource_ids[source_icon] = id
	return id

/proc/ta_clothing_dismemberment_key(source_icon, state, sleeveindex, sleeve_type)
	return "[ta_clothing_resource_id(source_icon)]|[state]|[sleeveindex]|[sleeve_type]"

/proc/ta_clothing_blood_key(source_icon, state, sleeveindex, sleeve_type, cut_sleeves, boobed_overlay, blood_icon, blood_state, blood_color)
	return "[ta_clothing_dismemberment_key(source_icon, state, sleeveindex, sleeve_type)]|[cut_sleeves]|[boobed_overlay]|[ta_clothing_resource_id(blood_icon)]|[blood_state]|[blood_color]"
