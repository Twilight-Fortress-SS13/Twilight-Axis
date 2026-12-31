/datum/config_entry/flag/metrics_enabled

/datum/config_entry/string/metrics_endpoint
	protection = CONFIG_ENTRY_HIDDEN

/datum/config_entry/string/metrics_auth_token
	protection = CONFIG_ENTRY_HIDDEN

/datum/controller/subsystem
	/// times_fired at the last metrics send.
	var/metrics_last_times_fired = 0

/// POSTs server performance data as JSON to the site every 5 seconds.
/// The request itself runs off the main thread in rust_g.
SUBSYSTEM_DEF(metrics)
	name = "Metrics"
	wait = 1 SECONDS // Game time, which slows down under time dilation. See the real time check in fire().
	flags = SS_NO_TICK_CHECK
	runlevels = RUNLEVELS_DEFAULT

	/// The last request sent. While it's in flight we don't send, so a slow site can't make requests pile up.
	var/datum/http_request/pending_request
	var/last_send_realtime = 0
	var/last_send_world_time = 0
	var/sends_succeeded = 0
	var/sends_failed = 0
	var/sends_skipped = 0
	/// GLOB.total_runtimes at the last send. Starts at 0 so that runtimes from before the first send are reported too.
	var/last_total_runtimes = 0
	/// How many entries of GLOB.error_cache.errors were already handled.
	var/runtime_entries_handled = 0
	/// A burst of runtimes is sent over several payloads rather than making one huge request.
	var/const/max_runtimes_per_send = 50

/datum/controller/subsystem/metrics/Initialize(start_timeofday)
	if(!CONFIG_GET(flag/metrics_enabled))
		can_fire = FALSE
	else if(!CONFIG_GET(string/metrics_endpoint))
		can_fire = FALSE
		log_world("METRICS_ENABLED is set but METRICS_ENDPOINT is empty, metrics are disabled.")
	else
		reset_interval()
	return ..()

/datum/controller/subsystem/metrics/stat_entry(msg)
	msg += "OK:[sends_succeeded]|Fail:[sends_failed]|Skip:[sends_skipped]"
	return ..(msg)

/datum/controller/subsystem/metrics/fire(resumed)
	// Every 5 real seconds. 4.5 so that jitter on the fifth fire doesn't push a send back to the sixth.
	if(REALTIMEOFDAY - last_send_realtime < 4.5 SECONDS)
		return
	if(pending_request)
		// Totals keep accumulating, so the next payload simply covers a longer interval_ms.
		if(!pending_request.is_complete())
			sends_skipped++
			return
		var/datum/http_response/response = pending_request.into_response()
		if(response.errored || response.status_code >= 400)
			sends_failed++
		else
			sends_succeeded++
		pending_request = null

	var/datum/http_request/request = new()
	request.prepare(RUSTG_HTTP_METHOD_POST, CONFIG_GET(string/metrics_endpoint), json_encode(collect_data()), list(
		"Authorization" = "Bearer [CONFIG_GET(string/metrics_auth_token)]",
		"Content-Type" = "application/json",
	))
	request.begin_async()
	pending_request = request

/// Builds the payload and starts a new measuring interval.
/datum/controller/subsystem/metrics/proc/collect_data()
	var/real_elapsed = REALTIMEOFDAY - last_send_realtime
	var/world_elapsed = world.time - last_send_world_time

	// cost and tick_usage are the MC's moving averages of the latest runs, not totals for the interval.
	var/list/subsystem_data = list()
	for(var/datum/controller/subsystem/subsystem as anything in Master.subsystems)
		var/runs = subsystem.times_fired - subsystem.metrics_last_times_fired
		if(!runs)
			continue
		subsystem_data[subsystem.name] = list(
			"runs" = runs,
			"cost_ms" = round(subsystem.cost, 0.01),
			"tick_usage" = round(subsystem.tick_usage, 0.01),
			"tick_overrun" = round(subsystem.tick_overrun, 0.01),
		)

	var/list/data = list(
		"timestamp" = time2text(world.timeofday, "YYYY-MM-DDThh:mm:ss"),
		"round_name" = GLOB.rogue_round_id,
		"round_id" = GLOB.round_id,
		"map" = SSmapping.config?.map_name,
		"game_state" = SSticker.current_state,
		"players" = length(GLOB.clients),
		"interval_ms" = real_elapsed * 100,
		"cpu" = world.cpu,
		"map_cpu" = world.map_cpu,
		"time_dilation" = real_elapsed > 0 ? round(max(0, 1 - world_elapsed / real_elapsed) * 100, 0.01) : 0,
		"subsystems" = subsystem_data,
		"runtimes" = GLOB.total_runtimes - last_total_runtimes,
		"runtime_errors" = collect_new_runtimes(),
	)
	last_total_runtimes = GLOB.total_runtimes
	reset_interval()
	return data

/// The entries added to the View Runtimes list since the last send, without silenced runtimes or who triggered them.
/datum/controller/subsystem/metrics/proc/collect_new_runtimes()
	var/list/new_runtimes = list()
	var/list/entries = GLOB.error_cache?.errors
	if(!entries)
		return new_runtimes

	var/last_entry = min(length(entries), runtime_entries_handled + max_runtimes_per_send)
	for(var/i in runtime_entries_handled + 1 to last_entry)
		var/datum/error_viewer/error_entry/entry = entries[i]
		var/exception/error = entry.exc
		if(!error) // "Skipped N runtimes" entries have no exception
			continue
		var/list/stack = list()
		for(var/line in splittext(error.desc || "", "\n"))
			if(!findtext(line, "usr:") && !findtext(line, "usr.loc:"))
				stack += line
		new_runtimes += list(list(
			"file" = "[error.file]",
			"line" = error.line || 0,
			"message" = copytext_char("[error.name]", 1, 1001),
			"stack" = copytext_char(jointext(stack, "\n"), 1, 4001),
		))
	runtime_entries_handled = last_entry
	return new_runtimes

/datum/controller/subsystem/metrics/proc/reset_interval()
	last_send_realtime = REALTIMEOFDAY
	last_send_world_time = world.time
	for(var/datum/controller/subsystem/subsystem as anything in Master.subsystems)
		subsystem.metrics_last_times_fired = subsystem.times_fired
