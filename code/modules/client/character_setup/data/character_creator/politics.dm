/datum/preferences/proc/ui_data_character_creator_politics(mob/user)
	var/datum/political_faction/faction = get_active_political_faction(political_faction) // TA EDIT
	return list(
		// TA EDIT START
		"have_manor" = have_manor,
		"manor_name" = manor_name,
		"manor_type" = get_manor_type_display_name(),
		// TA EDIT END
		"political_faction" = faction ? faction.id : POLITICAL_FACTION_NEUTRAL, // TA EDIT
		"estate_region" = estate_region,
		"psydonite" = istype(selected_patron, /datum/patron/old_god),
	)
