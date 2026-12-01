/datum/preferences/proc/ui_data_character_creator_politics(mob/user)
	return list(
		// TA EDIT START
		"have_manor" = have_manor,
		"manor_name" = manor_name,
		"manor_type" = get_manor_type_display_name(),
		// TA EDIT END
		"political_faction" = political_faction,
		"estate_region" = estate_region,
		"psydonite" = istype(selected_patron, /datum/patron/old_god),
	)
