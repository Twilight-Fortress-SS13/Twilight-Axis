/datum/keybinding/living/hotbar_slot
	hotkey_keys = null
	classic_keys = null
	category = CATEGORY_HUMAN
	weight = WEIGHT_MOB
	var/action_index

/datum/keybinding/living/hotbar_slot/New(bar_index, slot_index)
	action_index = (bar_index - 1) * HOTBAR_SLOTS_PER_ROW + slot_index
	name = get_hotbar_slot_keybind_name(bar_index, slot_index)
	full_name = "Hotbar [bar_index] - Action [slot_index]"
	description = "Select action #[action_index]."
	hotkey_keys = list()
	if(slot_index <= 9)
		switch(bar_index)
			if(2)
				hotkey_keys = list("Ctrl[slot_index]")
			if(3)
				hotkey_keys = list("AltCtrl[slot_index]")
			if(4)
				hotkey_keys = list("AltCtrlShift[slot_index]")
	return ..()

/datum/keybinding/living/hotbar_slot/down(client/user)
	if(!isliving(user?.mob))
		return FALSE
	var/mob/living/L = user.mob
	return L.trigger_hotbar_action(action_index)

/proc/register_dynamic_hotbar_keybindings()
	for(var/bar_idx in 1 to MAX_DYNAMIC_HOTBARS)
		for(var/slot_idx in 1 to HOTBAR_SLOTS_PER_ROW)
			if(bar_idx == 1 && slot_idx <= 9)
				continue
			var/kb_name = get_hotbar_slot_keybind_name(bar_idx, slot_idx)
			if(!GLOB.keybindings_by_name[kb_name])
				add_keybinding(new /datum/keybinding/living/hotbar_slot(bar_idx, slot_idx))

/proc/is_hotbar_keybinding(datum/keybinding/kb)
	if(istype(kb, /datum/keybinding/living/hotbar_slot))
		return TRUE
	if(!istype(kb, /datum/keybinding/living/actions))
		return FALSE
	var/datum/keybinding/living/actions/A = kb
	return A.action_taken >= 1 && A.action_taken <= 9 && A.name == "action_[A.action_taken]"
