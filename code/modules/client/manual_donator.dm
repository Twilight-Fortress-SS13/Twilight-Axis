// Copypasta of bordercontrol system
GLOBAL_LIST_EMPTY(donatorCkeys)
GLOBAL_VAR_INIT(donatorCkeysSaveFile, new /savefile("data/donators.db"))
GLOBAL_VAR_INIT(donatorLoaded, 0)

/proc/is_donator(key)
	key = ckey(key)
	if(!key)
		return FALSE
	if(check_patreon_lvl(key) > 0)
		return TRUE
	if(!GLOB.donatorLoaded)
		load_donators()
	return LAZYISIN(GLOB.donatorCkeys, key)

/proc/donator_addkey(key)
	var/keyAsCkey = ckey(key)
	if(!keyAsCkey)
		return FALSE
	var/added_by = null
	if(usr && usr.ckey)
		added_by = usr.ckey
	if(db_set_donator_tier(keyAsCkey, 1, "legacy_admin", added_by, "Added through old donator verb"))
		GLOB.PatreonsLoaded = FALSE
		load_patreons(TRUE)
		refresh_online_donator_cache(keyAsCkey)
		return TRUE
	if(!GLOB.donatorLoaded)
		load_donators()
	if(LAZYISIN(GLOB.donatorCkeys, keyAsCkey))
		return FALSE
	LAZYINITLIST(GLOB.donatorCkeys)
	ADD_SORTED(GLOB.donatorCkeys, keyAsCkey, /proc/cmp_text_asc)
	save_donators()
	return TRUE

/proc/donator_removekey(key)
	key = ckey(key)
	if(!key)
		return FALSE
	var/removed_by = null
	if(usr && usr.ckey)
		removed_by = usr.ckey
	if(db_remove_donator(key, removed_by, "legacy_admin_removed"))
		GLOB.PatreonsLoaded = FALSE
		load_patreons(TRUE)
		refresh_online_donator_cache(key)
		return TRUE
	if(!LAZYISIN(GLOB.donatorCkeys, key))
		return TRUE
	if(GLOB.donatorCkeys)
		LAZYREMOVE(GLOB.donatorCkeys, key)
	save_donators()
	return TRUE

/proc/load_donators()
	LAZYCLEARLIST(GLOB.donatorCkeys)
	LAZYINITLIST(GLOB.donatorCkeys)
	if(!GLOB.donatorCkeysSaveFile)
		return FALSE
	GLOB.donatorCkeysSaveFile["donatorCkeys"] >> GLOB.donatorCkeys
	GLOB.donatorLoaded = TRUE

/proc/save_donators()
	if(!GLOB.donatorCkeys)
		return FALSE
	if(!GLOB.donatorCkeysSaveFile)
		return FALSE
	GLOB.donatorCkeysSaveFile["donatorCkeys"] << GLOB.donatorCkeys

// Procs goes here
/datum/admins/proc/admin_add_donator_verb()
	set name = "BC - Add Donator Ckey"
	set category = "Server"

	var/key = input(usr, "CKey to Add", "Add Donator CKey") as null|text
	if(key)
		var/confirm = alert(usr, "Add [key] to the donator list as tier 1?", , "Yes", "No")
		if(confirm == "Yes")
			message_admins("[key_name(usr)] added [key] to the donator list as tier 1.")
			log_admin("[key_name(usr)] added [key] to the donator list as tier 1.")
			donator_addkey(key)

/datum/admins/proc/admin_remove_donator_verb()
	set name = "BC - Remove Donator Ckey"
	set category = "Server"

	if(!GLOB.PatreonsLoaded)
		load_patreons()
	if(!GLOB.donatorLoaded)
		load_donators()
	var/list/current_donators = GLOB.allpatreons.Copy()
	for(var/donator_key in GLOB.donatorCkeys)
		current_donators |= donator_key
	var/key = input(usr, "CKey to Remove", "Remove Donator CKey") as null|anything in current_donators
	if(key)
		var/confirm = alert(usr, "Remove [key] from the donator list?", , "Yes", "No")
		if(confirm == "Yes")
			message_admins("[key_name(usr)] removed [key] from the donator list.")
			log_admin("[key_name(usr)] removed [key] from the donator list.")
			donator_removekey(key)

/* // TA EDIT START
GLOBAL_LIST_EMPTY(donatorTier2Ckeys)
/proc/donator_tier_list(tier)
	if(!GLOB.donatorLoaded)
		load_donators()
	if(tier == DONATOR_TIER_TWO)
		return GLOB.donatorTier2Ckeys
	return GLOB.donatorCkeys

/proc/donator_tier_name(tier)
	if(tier == DONATOR_TIER_TWO)
		return "Tier 2 Donator"
	return "Donator"

/proc/get_donator_tier(key)
	key = ckey(key)
	if(!key)
		return DONATOR_TIER_NONE
	if(key in donator_tier_list(DONATOR_TIER_TWO))
		return DONATOR_TIER_TWO
	if(key in donator_tier_list(DONATOR_TIER_ONE))
		return DONATOR_TIER_ONE
	return DONATOR_TIER_NONE
/proc/donator_loadout_bonus(tier)
	switch(tier)
		if(DONATOR_TIER_TWO)
			return DONATOR_LOADOUT_BONUS_T2
		if(DONATOR_TIER_ONE)
			return DONATOR_LOADOUT_BONUS_T1
	return 0

/proc/donator_triumph_discount(tier)
	switch(tier)
		if(DONATOR_TIER_TWO)
			return DONATOR_TRIUMPH_DISCOUNT_T2
		if(DONATOR_TIER_ONE)
			return DONATOR_TRIUMPH_DISCOUNT_T1
	return 0

/proc/donator_badge_hidden(key)
	var/datum/preferences/prefs = GLOB.preferences_datums[ckey(key)]
	return prefs && (prefs.toggles & DONATOR_BADGE_HIDDEN)

/proc/shows_donator_badge(key)
	return is_donator(key) && !donator_badge_hidden(key)

/proc/donator_chat_badge(key)
	if(get_donator_tier(key) < DONATOR_TIER_TWO || donator_badge_hidden(key))
		return ""
	return "<i class='fa-solid fa-crown' style='color:#DAA520' title='Donator'></i> "
/client/proc/refresh_donator_status()
	is_donator = is_donator(ckey)
	var/has_toggle = (/client/proc/toggle_donator_badge in verbs)
	if(is_donator && !has_toggle)
		add_verb(src, /client/proc/toggle_donator_badge)
	else if(!is_donator && has_toggle)
		remove_verb(src, /client/proc/toggle_donator_badge)

/client/proc/toggle_donator_badge()
	set name = "Toggle Donator Badge"
	set category = "OOC"
	set desc = "Show or hide your donator badge in OOC, LOOC and on your examine panel."
	if(!prefs)
		return
	prefs.toggles ^= DONATOR_BADGE_HIDDEN
	prefs.save_preferences()
	to_chat(src, span_notice("Your donator badge is now [(prefs.toggles & DONATOR_BADGE_HIDDEN) ? "hidden" : "shown"]."))

/proc/set_donator_tier(mob/user, key, tier)
	key = ckey(key)
	if(!key || (tier != DONATOR_TIER_ONE && tier != DONATOR_TIER_TWO))
		return FALSE
	var/other_tier = (tier == DONATOR_TIER_TWO) ? DONATOR_TIER_ONE : DONATOR_TIER_TWO
	var/had_other = (key in donator_tier_list(other_tier))
	var/added = donator_addkey(key, tier)
	if(had_other)
		donator_removekey(key, other_tier)
	var/list_name = LOWER_TEXT(donator_tier_name(tier))
	if(had_other)
		announce_donator_change(user, key, "moved [key] from the [LOWER_TEXT(donator_tier_name(other_tier))] list to the [list_name] list.")
	else if(added)
		announce_donator_change(user, key, "added [key] to the [list_name] list.")
	return added || had_other

/proc/remove_donator(mob/user, key)
	key = ckey(key)
	. = FALSE
	if(!key)
		return
	for(var/tier in list(DONATOR_TIER_ONE, DONATOR_TIER_TWO))
		if(!(key in donator_tier_list(tier)))
			continue
		donator_removekey(key, tier)
		announce_donator_change(user, key, "removed [key] from the [LOWER_TEXT(donator_tier_name(tier))] list.")
		. = TRUE

GLOBAL_DATUM_INIT(donator_manager, /datum/donator_manager, new)

/datum/admins/proc/manage_donators()
	set name = "Manage Donators"
	set category = "Server"
	if(!check_rights(R_SERVER))
		return
	GLOB.donator_manager.ui_interact(usr)

/datum/donator_manager

/datum/donator_manager/ui_state(mob/user)
	return ADMIN_STATE(R_SERVER)

/datum/donator_manager/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DonatorManager", "Manage Donators")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/donator_manager/ui_data(mob/user)
	return list(
		"tier_one" = donator_tier_list(DONATOR_TIER_ONE),
		"tier_two" = donator_tier_list(DONATOR_TIER_TWO),
	)

/datum/donator_manager/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/key = istext(params["ckey"]) ? ckey(params["ckey"]) : null
	if(!key)
		return
	switch(action)
		if("set_tier")
			var/tier = params["tier"]
			if(tier != DONATOR_TIER_ONE && tier != DONATOR_TIER_TWO)
				return
			set_donator_tier(ui.user, key, tier)
			return TRUE
		if("remove")
			remove_donator(ui.user, key)
			return TRUE

/proc/announce_donator_change(mob/user, key, action_text)
	message_admins("[key_name(user)] [action_text]")
	log_admin("[key_name(user)] [action_text]")
	if(CONFIG_GET(string/chat_announce_donator))
		send2chat(new /datum/tgs_message_content("[key_name(user)] [action_text]"), CONFIG_GET(string/chat_announce_donator))
	var/client/C = GLOB.directory[ckey(key)]
	C?.refresh_donator_status()
*/ // TA EDIT END
