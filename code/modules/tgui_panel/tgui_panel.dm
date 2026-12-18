/*!
 * Copyright (c) 2020 Aleksej Komarov
 * SPDX-License-Identifier: MIT
 */

/**
 * tgui_panel datum
 * Hosts tgchat and other nice features.
 */
/datum/tgui_panel
	var/client/client
	var/datum/tgui_window/window
	var/broken = FALSE
	var/initialized_at
	/// Debounces the protected-playback notice so a failing track doesn't spam the player.
	var/protected_playback_warned = FALSE

/datum/tgui_panel/New(client/client, id)
	src.client = client
	window = new(client, id)
	window.subscribe(src, PROC_REF(on_message))

/datum/tgui_panel/Destroy() // TA EDIT START
	var/datum/tgui_window/old_window = window
	window = null
	if(client && client.tgui_panel == src)
		client.tgui_panel = null
	client = null
	telemetry_connections = null
	if(!QDELETED(old_window))
		if(old_window.subscriber_object == src)
			old_window.unsubscribe(src)
		if(!QDELETED(old_window.client) && (old_window.client in GLOB.clients) && old_window.client.tgui_windows && old_window.client.tgui_windows[old_window.id] == old_window)
			old_window.close(can_be_suspended = FALSE)
		if(!QDELETED(old_window))
			qdel(old_window)
	return ..() // TA EDIT END

/**
 * public
 *
 * TRUE if panel is initialized and ready to receive messages.
 */
/datum/tgui_panel/proc/is_ready()
	return !QDELETED(src) && !QDELETED(client) && !broken && !QDELETED(window) && window.is_ready() // TA EDIT

/**
 * public
 *
 * Initializes tgui panel.
 */
/datum/tgui_panel/proc/initialize(force = FALSE)
	set waitfor = FALSE

	// Minimal sleep to defer initialization to after client constructor
	sleep(1 TICKS)

	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return

	initialized_at = world.time

	// Perform a clean initialization
	var/datum/asset/panel_asset = get_asset_datum(/datum/asset/simple/tgui_panel) // TA EDIT START
	if(QDELETED(src) || QDELETED(client) || QDELETED(window))
		return
	window.initialize(
		strict_mode = TRUE,
		assets = list(panel_asset)
	) // TA EDIT END

	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return

	var/static/list/panel_asset_types = list( // TA EDIT START
		/datum/asset/simple/namespaced/fontawesome,
		/datum/asset/simple/namespaced/tgfont,
		/datum/asset/simple/roguefonts)
	for(var/asset_type in panel_asset_types)
		var/datum/asset/asset = get_asset_datum(asset_type)
		if(QDELETED(src) || QDELETED(client) || QDELETED(window))
			return
		window.send_asset(asset)
		if(QDELETED(src) || QDELETED(client) || QDELETED(window))
			return // TA EDIT END
	// window.send_asset(get_asset_datum(/datum/asset/spritesheet_batched/chat))

	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return

	// Other setup
	request_telemetry()

	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return

	addtimer(CALLBACK(src, PROC_REF(on_initialize_timed_out)), 5 SECONDS)
	window.send_message("testTelemetryCommand")

/datum/tgui_panel/proc/on_initialize_timed_out()
	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return

	if(is_ready())
		return

	// Currently does nothing but sending a message to old chat.
	SEND_TEXT(client, span_userdanger("Failed to load fancy chat, click HERE to attempt to reload it."))

/**
 * private
 *
 * Callback for handling incoming tgui messages.
 */
/datum/tgui_panel/proc/on_message(type, payload)
	if(QDELETED(src) || QDELETED(client) || QDELETED(window)) // TA EDIT
		return TRUE // TA EDIT
	if(type == "ready")
		broken = FALSE
		window.send_message("update", list(
			"config" = list(
				"client" = list(
					"ckey" = client.ckey,
					"address" = client.address,
					"computer_id" = client.computer_id,
				),
				"window" = list(
					"locked" = FALSE,
				),
			),
		))
		if(client?.prefs)
			set_chat_theme(client.prefs.statbrowser_theme)
		return TRUE

	if(type == "audio/setAdminMusicVolume")
		client.admin_music_volume = payload["volume"]
		return TRUE

	if(type == "audio/protected")
		if(!protected_playback_warned)
			to_chat(client, span_warning("The music track could not be played - it returned a protected playback error, likely due to being copyrighted."))
			protected_playback_warned = TRUE
			addtimer(VARSET_CALLBACK(src, protected_playback_warned, FALSE), 10 SECONDS)
		return TRUE

	if(type == "telemetry")
		analyze_telemetry(payload)
		return TRUE

/**
 * public
 *
 * Sends a round restart notification.
 */
/datum/tgui_panel/proc/send_roundrestart()
	if(!QDELETED(window)) // TA EDIT
		window.send_message("roundrestart") // TA EDIT

/datum/tgui_panel/proc/set_chat_theme(statbrowser_theme)
	if(!QDELETED(window)) // TA EDIT
		window.send_message("set_chat_theme", statbrowser_theme == "light" ? "leatherbound" : "dark") // TA EDIT
