/datum/preferences
	var/current_tab = PREFERENCE_TAB_CHARACTER_CREATOR
	var/list/history_log = list()
	var/ta_preferences_opening = FALSE // TA EDIT

// kept for legacy reasons
/datum/preferences/proc/ShowChoices(mob/user, tabchoice = null)
	if(!user || !user.client)
		return

	if(tabchoice != null)
		current_tab = tabchoice

	ui_interact(user)

/datum/preferences/ui_interact(mob/user, datum/tgui/ui)
	if(ta_preferences_opening) // TA EDIT
		return // TA EDIT
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ta_preferences_opening = TRUE // TA EDIT START
		try
			QDEL_NULL(character_preview_view)
			character_preview_view = create_character_preview_view(user)
			ui = new(user, src, "PreferencesMenu", "Preferences")
			// Note: Because of this, ui_static_data is basically useless,
			// everything should just go in the non-autoupdating ui_data
			ui.set_autoupdate(FALSE)
			if(ui.open())
				character_preview_view?.display_to(user, ui.window)
			else
				if(!QDELETED(ui))
					qdel(ui)
				QDEL_NULL(character_preview_view)
		catch(var/exception/error)
			ta_preferences_opening = FALSE
			if(!QDELETED(ui))
				ui.close(can_be_suspended = FALSE)
			QDEL_NULL(character_preview_view)
			throw error
		ta_preferences_opening = FALSE // TA EDIT END

// bastardized version of update_static_data_for_all_viewers that skips the cooldown and ignores static data
/datum/preferences/proc/update_pref_data_for_all_viewers()
	for(var/datum/tgui/window as anything in open_uis)
		window.send_update()

/datum/preferences/ui_state(mob/user)
	return GLOB.tgui_always_state

// This makes sure that no one but our owner can interact or see us
/datum/preferences/ui_status(mob/user, datum/ui_state/state)
	return user.client == parent ? UI_INTERACTIVE : UI_CLOSE

/datum/preferences/ui_close(mob/user)
	. = ..()
	close_subwindows(user)
	QDEL_NULL(character_preview_view)

/datum/preferences/ui_assets(mob/user)
	. = ..()
	. += get_asset_datum(/datum/asset/json/preferences)
	. += get_asset_datum(/datum/asset/simple/webworkers)
