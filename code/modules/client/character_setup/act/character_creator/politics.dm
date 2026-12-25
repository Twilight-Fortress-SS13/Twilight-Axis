/datum/preferences/proc/ui_act_character_creator_politics(action, list/params, datum/tgui/ui, datum/ui_state/state)
	var/mob/user = ui.user

	switch(action)
		// TA EDIT START
		if("toggle_manor")
			var/old_have_manor = have_manor
			have_manor = !have_manor
			verbose_pref_log_change(user, "notice", "Estate", old_have_manor ? "Enabled" : "Disabled", have_manor ? "Enabled" : "Disabled")
			if(have_manor)
				to_chat(user, span_notice("При наличии дворянства, вы сможете управлять имением, которое будет приносить вам доход и предоставлять различные бонусы. Для того, чтобы связаться с имением, используйте ГЕРМЕС."))
			else
				to_chat(user, span_notice("При наличии дворянства ваш персонаж будет считаться безземельным дворянином, не получая доступ к имению."))
			return CHARACTER_ACT_DATA_UPDATE

		if("set_manor_name")
			if(!have_manor)
				return CHARACTER_ACT_DATA_UPDATE
			var/new_name = tgui_input_text(user, "Choose a name for your manor:", "MANOR NAME", manor_name, encode = FALSE)
			if(new_name)
				new_name = reject_bad_name(new_name)
				if(new_name)
					verbose_pref_log_change(user, "notice", "Estate Name", manor_name, new_name)
					manor_name = new_name
				else
					to_chat(user, "<font color='red'>Invalid manor name. It should be at least 2 and at most [MAX_NAME_LEN] characters long. It may only contain the characters A-Z, a-z, -, ', . and ,.</font>")
			return CHARACTER_ACT_DATA_UPDATE

		if("set_manor_type")
			if(!have_manor)
				return CHARACTER_ACT_DATA_UPDATE
			var/list/manor_type_choices = list(
				"Manor" = "manor",
				"Hunter Mansion" = "hunter_mansion",
				"Village" = "village",
				"Fisher Hamlet" = "fisher_hamlet",
				"Mining Settlement" = "mining_settlement",
			)
			var/new_manor_type = tgui_input_list(user, "Choose the type of manor you'd like to manage:", "MANOR TYPE", manor_type_choices, get_manor_type_display_name())
			if(new_manor_type in manor_type_choices)
				var/old_manor_type = manor_type
				manor_type = manor_type_choices[new_manor_type]
				verbose_pref_log_change(user, "notice", "Estate Type", old_manor_type, manor_type)
			return CHARACTER_ACT_DATA_UPDATE
		// TA EDIT END

		if("set_estate_region")
			var/new_id = params["region_id"]
			var/new_name = estate_choice_name(new_id)
			if(!new_name)
				return CHARACTER_ACT_DATA_UPDATE
			verbose_pref_log_change(user, "notice", "Estate", estate_choice_name(estate_region), new_name)
			estate_region = new_id
			return CHARACTER_ACT_DATA_UPDATE

		if("set_political_faction")
			var/datum/political_faction/faction = get_active_political_faction(params["faction_id"]) // TA EDIT
			if(!faction || !faction.allows_patron(selected_patron))
				return CHARACTER_ACT_DATA_UPDATE
			var/datum/political_faction/current = GLOB.political_factions[political_faction]
			verbose_pref_log_change(user, "notice", "Political Faction", current?.name, faction.name)
			political_faction = faction.id
			return CHARACTER_ACT_DATA_UPDATE

		if("open_faction_wiki")
			var/datum/political_faction/faction = get_active_political_faction(params["faction_id"]) // TA EDIT
			if(faction?.wiki_url)
				user << link(faction.wiki_url)
			return CHARACTER_ACT_DATA_UPDATE
