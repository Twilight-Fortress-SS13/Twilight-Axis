/proc/get_hotbar_slot_keybind_name(bar_num, slot_num)
	if(bar_num == 1 && slot_num >= 1 && slot_num <= 9)
		return "action_[slot_num]"
	return "hotbar_[bar_num]_slot_[slot_num]"

/proc/get_hotbar_keybind_name_for_index(action_index)
	if(action_index < 1 || action_index > MAX_DYNAMIC_HOTBARS * HOTBAR_SLOTS_PER_ROW)
		return null
	var/bar_num = round((action_index - 1) / HOTBAR_SLOTS_PER_ROW) + 1
	var/slot_num = (action_index - 1) % HOTBAR_SLOTS_PER_ROW + 1
	return get_hotbar_slot_keybind_name(bar_num, slot_num)

/proc/format_hotbar_key_label(key)
	if(!istext(key) || !length(key))
		return null
	var/prefix = ""
	if(copytext(key, 1, 4) == "Alt")
		prefix += "A"
		key = copytext(key, 4)
	if(copytext(key, 1, 5) == "Ctrl")
		prefix += "C"
		key = copytext(key, 5)
	if(copytext(key, 1, 6) == "Shift")
		prefix += "S"
		key = copytext(key, 6)
	if(copytext(key, 1, 7) == "Numpad")
		prefix += "N"
		key = copytext(key, 7)
	var/static/list/short_keys = list("SPACE" = "SP", "NORTH" = "UP", "SOUTH" = "DN", "WEST" = "LT", "EAST" = "RT", "BACKSPACE" = "BS", "RETURN" = "ENT", "ENTER" = "ENT", "DELETE" = "DEL", "INSERT" = "INS", "PAGEUP" = "PGU", "PAGEDOWN" = "PGD")
	key = uppertext(key)
	var/short_key = short_keys[key]
	if(!short_key)
		short_key = copytext(key, 1, 4)
	return "[prefix][short_key]"

/datum/preferences/proc/get_hotbar_key_labels()
	var/list/labels = list()
	for(var/key in key_bindings)
		for(var/kb_name in key_bindings[key])
			if(labels[kb_name] || !is_hotbar_keybinding(GLOB.keybindings_by_name[kb_name]))
				continue
			labels[kb_name] = format_hotbar_key_label(key)
	return labels

/mob/living/proc/trigger_hotbar_action(action_index)
	var/datum/hud/H = hud_used
	if(H?.rearrange_mode || H?.free_position_mode)
		H.rearrange_hint(src)
		return TRUE
	if(action_index < 1 || action_index > LAZYLEN(actions))
		return FALSE
	var/datum/action/A = actions[action_index]
	if(!A || A.owner != src)
		return FALSE
	A.Trigger()
	return TRUE

/mob/living/proc/get_bound_keys_for_hotbar_slot(bar_num, slot_num)
	var/kb_name = get_hotbar_slot_keybind_name(bar_num, slot_num)
	var/list/results = list()
	var/list/user_bindings = client?.prefs?.key_bindings
	if(islist(user_bindings))
		for(var/key in user_bindings)
			if(kb_name in user_bindings[key])
				results += key
		return results
	var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
	if(kb && LAZYLEN(kb.hotkey_keys))
		results += kb.hotkey_keys
	return results
