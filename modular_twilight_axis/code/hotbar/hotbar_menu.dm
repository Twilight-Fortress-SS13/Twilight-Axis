/datum/preferences
	var/datum/hotbar_edit_menu/hotbar_edit_menu

/datum/preferences/Destroy()
	QDEL_NULL(hotbar_edit_menu)
	return ..()

/datum/preferences/proc/load_hotbar_keybindings(savefile/S)
	normalize_hotbar_keybindings()
	var/initialized
	S["hotbar_keybindings_migrated"] >> initialized
	if(initialized)
		return
	var/list/legacy_initialized
	S["hotbar_keybindings_initialized"] >> legacy_initialized
	var/list/bound_names = list()
	for(var/key in key_bindings)
		for(var/kb_name in key_bindings[key])
			bound_names[kb_name] = TRUE
	for(var/kb_name in GLOB.keybindings_by_name)
		var/datum/keybinding/living/hotbar_slot/kb = GLOB.keybindings_by_name[kb_name]
		if(!istype(kb) || bound_names[kb_name] || (islist(legacy_initialized) && (kb_name in legacy_initialized)))
			continue
		for(var/key in kb.hotkey_keys)
			if(!LAZYLEN(key_bindings[key]))
				key_bindings[key] = list(kb_name)

/datum/preferences/proc/normalize_hotbar_keybindings()
	for(var/key in key_bindings)
		var/list/bound_names = key_bindings[key]
		if(length(bound_names) < 2)
			continue
		var/list/cleaned = list()
		var/hotbar_seen = FALSE
		for(var/kb_name in bound_names)
			if(is_hotbar_keybinding(GLOB.keybindings_by_name[kb_name]))
				if(hotbar_seen)
					continue
				hotbar_seen = TRUE
			cleaned += kb_name
		if(length(cleaned) != length(bound_names))
			key_bindings[key] = cleaned

/datum/preferences/proc/save_hotbar_keybindings(savefile/S)
	WRITE_FILE(S["hotbar_keybindings_migrated"], TRUE)
	S.dir.Remove("hotbar_key_bindings", "hotbar_keybindings_initialized")

/datum/preferences/proc/open_hotbar_edit(mob/user)
	if(!user?.client || user.client != parent)
		return
	if(!hotbar_edit_menu)
		hotbar_edit_menu = new(src)
	hotbar_edit_menu.ui_interact(user)

/datum/preferences/proc/reset_keybindings_group(hotbar_only)
	for(var/key in key_bindings.Copy())
		var/list/bound_names = key_bindings[key]
		for(var/kb_name in bound_names.Copy())
			var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
			if(is_hotbar_keybinding(kb) == hotbar_only)
				bound_names -= kb_name
		if(!length(bound_names))
			key_bindings -= key
	for(var/key in GLOB.hotkey_keybinding_list_by_key)
		for(var/kb_name in GLOB.hotkey_keybinding_list_by_key[key])
			var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
			if(is_hotbar_keybinding(kb) != hotbar_only)
				continue
			LAZYINITLIST(key_bindings[key])
			key_bindings[key] |= kb_name
		if(LAZYLEN(key_bindings[key]))
			key_bindings[key] = sortList(key_bindings[key])
	normalize_hotbar_keybindings()
	parent?.ensure_keys_set(src)
	parent?.update_movement_keys()
	parent?.mob?.update_action_buttons()
	save_preferences()
	if(hotbar_edit_menu)
		SStgui.update_uis(hotbar_edit_menu)

/datum/preferences/proc/set_hotbar_keybinding(mob/user, kb_name, clear_key, old_key, new_key, alt_mod, ctrl_mod, shift_mod, numpad)
	if(!user?.client || user.client != parent)
		return
	user << browse(null, "window=capturekeypress")
	var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
	if(!is_hotbar_keybinding(kb))
		return
	if(old_key && !istext(old_key))
		return
	if(old_key == "Unbound")
		old_key = null
	if(old_key && !(kb_name in key_bindings[old_key]))
		return
	if(clear_key)
		if(!old_key)
			return
	else
		if(!istext(new_key) || !length(new_key) || length(new_key) > MAX_KEYPRESS_COMMANDLENGTH)
			return
		var/static/list/shifted_digits = list("!" = "1", "@" = "2", "#" = "3", "$" = "4", "%" = "5", "^" = "6", "&" = "7", "*" = "8", "(" = "9", ")" = "0")
		new_key = uppertext(new_key)
		if(shift_mod && shifted_digits[new_key])
			new_key = shifted_digits[new_key]
		else if(GLOB._kbMap[new_key])
			new_key = GLOB._kbMap[new_key]
		var/AltMod = alt_mod ? "Alt" : ""
		var/CtrlMod = ctrl_mod ? "Ctrl" : ""
		var/ShiftMod = shift_mod ? "Shift" : ""
		var/NPad = numpad ? "Numpad" : ""
		var/full_key
		switch(uppertext(new_key))
			if("ALT")
				full_key = "Alt[CtrlMod][ShiftMod]"
			if("CTRL", "CONTROL")
				full_key = "[AltMod]Ctrl[ShiftMod]"
			if("SHIFT")
				full_key = "[AltMod][CtrlMod]Shift"
			else
				full_key = "[AltMod][CtrlMod][ShiftMod][NPad][new_key]"
		if(full_key == old_key || !length(full_key) || length(full_key) > MAX_KEYPRESS_COMMANDLENGTH)
			return
		for(var/other_name in key_bindings[full_key])
			if(other_name == kb_name)
				continue
			var/datum/keybinding/other = GLOB.keybindings_by_name[other_name]
			if(is_hotbar_keybinding(other))
				to_chat(user, span_warning("[full_key] is already assigned to [other.full_name]. Clear that binding first."))
				return
		var/bind_count = 0
		for(var/key in key_bindings)
			if(key != old_key && (kb_name in key_bindings[key]))
				bind_count++
		if(!(kb_name in key_bindings[full_key]) && bind_count >= MAX_KEYS_PER_KEYBIND)
			to_chat(user, span_warning("You cannot bind more than [MAX_KEYS_PER_KEYBIND] keys to an action."))
			return
		LAZYINITLIST(key_bindings[full_key])
		key_bindings[full_key] |= kb_name
		key_bindings[full_key] = sortList(key_bindings[full_key])
	if(old_key)
		key_bindings[old_key] -= kb_name
		if(!length(key_bindings[old_key]))
			key_bindings -= old_key
	parent?.update_movement_keys()
	parent?.mob?.update_action_buttons()
	save_preferences()
	if(hotbar_edit_menu)
		SStgui.update_uis(hotbar_edit_menu)

/client/verb/hotbar_edit()
	set name = "Hotbar Edit"
	set category = "Preferences.Options"
	set desc = "Configure keybindings for hotbar slots."
	if(prefs)
		prefs.open_hotbar_edit(usr)

/datum/hotbar_edit_menu
	var/datum/preferences/preferences

/datum/hotbar_edit_menu/New(datum/preferences/new_preferences)
	. = ..()
	preferences = new_preferences

/datum/hotbar_edit_menu/Destroy()
	if(preferences && preferences.hotbar_edit_menu == src)
		preferences.hotbar_edit_menu = null
	preferences = null
	return ..()

/datum/hotbar_edit_menu/ui_state(mob/user)
	return GLOB.always_state

/datum/hotbar_edit_menu/ui_status(mob/user, datum/ui_state/state)
	if(!preferences || !user?.client || user.client != preferences.parent)
		return UI_CLOSE
	return UI_INTERACTIVE

/datum/hotbar_edit_menu/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "HotbarEdit", "Hotbar edit")
		ui.open()

/datum/hotbar_edit_menu/ui_data(mob/user)
	var/list/data = list(
		"max_keys_per_keybind" = MAX_KEYS_PER_KEYBIND,
		"hotbars" = list(),
	)
	if(!preferences)
		return data
	var/list/user_binds = list()
	for(var/key in preferences.key_bindings)
		for(var/kb_name in preferences.key_bindings[key])
			user_binds[kb_name] += list(key)
	var/list/current_actions = isliving(user) ? user.actions : null
	var/list/hotbars = list()
	for(var/bar_idx in 1 to MAX_DYNAMIC_HOTBARS)
		var/list/group_keybindings = list()
		for(var/slot_idx in 1 to HOTBAR_SLOTS_PER_ROW)
			var/kb_name = get_hotbar_slot_keybind_name(bar_idx, slot_idx)
			var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
			if(!is_hotbar_keybinding(kb))
				continue
			var/list/conflicts = list()
			for(var/key in user_binds[kb_name])
				for(var/other_name in preferences.key_bindings[key])
					if(other_name == kb_name)
						continue
					var/datum/keybinding/other = GLOB.keybindings_by_name[other_name]
					if(other)
						conflicts |= "[key]: [other.full_name]"
			var/action_index = (bar_idx - 1) * HOTBAR_SLOTS_PER_ROW + slot_idx
			var/datum/action/A = action_index <= LAZYLEN(current_actions) ? current_actions[action_index] : null
			UNTYPED_LIST_ADD(group_keybindings, list(
				"full_name" = "Action [slot_idx]",
				"action_name" = A?.owner == user ? A.name : null,
				"name" = kb.name,
				"description" = kb.description,
				"default_keys" = kb.hotkey_keys,
				"user_binds" = user_binds[kb.name],
				"conflicts" = conflicts,
			))
		UNTYPED_LIST_ADD(hotbars, list(
			"hotbar_index" = bar_idx,
			"title" = "Hotbar [bar_idx]",
			"keybindings" = group_keybindings,
		))
	data["hotbars"] = hotbars
	return data

/datum/hotbar_edit_menu/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/user = ui.user
	if(!preferences || !user?.client || user.client != preferences.parent)
		return FALSE
	switch(action)
		if("keybindings_capture")
			var/kb_name = params["keybinding"]
			if(!istext(kb_name))
				return TRUE
			var/datum/keybinding/kb = GLOB.keybindings_by_name[kb_name]
			if(is_hotbar_keybinding(kb))
				preferences.CaptureKeybinding(user, kb, params["old_key"])
			return TRUE
		if("keybindings_reset")
			var/choice = tgalert(user, "Do you really want to reset your hotbar keybindings to default?", "Setup hotbar keybindings", "Do It", "Cancel")
			if(choice != "Do It" || QDELETED(preferences) || !user?.client || user.client != preferences.parent)
				return TRUE
			preferences.reset_keybindings_group(TRUE)
			return TRUE
