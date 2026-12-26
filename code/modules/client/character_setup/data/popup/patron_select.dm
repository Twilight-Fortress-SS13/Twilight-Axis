/datum/preferences/proc/ui_data_popup_patron_select(mob/user)
	validate_regional_patron() // TA EDIT
	var/list/data = list(
		"selected_patron" = get_display_patron()?.type, // TA EDIT
		"available_patrons" = get_available_patron_types(), // TA EDIT
	)

	return data


