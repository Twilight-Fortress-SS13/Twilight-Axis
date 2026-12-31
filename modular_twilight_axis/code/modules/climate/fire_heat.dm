GLOBAL_LIST_EMPTY(ta_climate_heat_buckets)

/proc/ta_climate_heat_bucket_key(x, y, z)
	return "[x],[y],[z]"

/proc/ta_climate_near_ordinary_heat(turf/T)
	if(!T)
		return FALSE
	var/bucket_x = round((T.x - 1) / 8)
	var/bucket_y = round((T.y - 1) / 8)
	for(var/bucket_column in (bucket_x - 1) to (bucket_x + 1))
		for(var/bucket_row in (bucket_y - 1) to (bucket_y + 1))
			var/list/sources = GLOB.ta_climate_heat_buckets[ta_climate_heat_bucket_key(bucket_column, bucket_row, T.z)]
			for(var/obj/machinery/light/rogue/F as anything in sources)
				if(!QDELETED(F) && F.on && F.heat_level > 0 && isturf(F.loc) && F.z == T.z && get_dist(F, T) <= min(6, F.heat_level))
					return TRUE
	return FALSE

/obj/machinery/light/rogue
	var/heat_level = 0
	var/ta_climate_heat_bucket

/obj/machinery/light/rogue/proc/ta_climate_remove_heat_index()
	if(!ta_climate_heat_bucket)
		return
	var/list/sources = GLOB.ta_climate_heat_buckets[ta_climate_heat_bucket]
	if(sources)
		sources -= src
		if(!length(sources))
			GLOB.ta_climate_heat_buckets -= ta_climate_heat_bucket
	ta_climate_heat_bucket = null

/obj/machinery/light/rogue/proc/ta_climate_refresh_heat_index()
	var/new_bucket
	if(!QDELETED(src) && on && heat_level > 0 && isturf(loc))
		new_bucket = ta_climate_heat_bucket_key(round((x - 1) / 8), round((y - 1) / 8), z)
	if(new_bucket == ta_climate_heat_bucket)
		return
	ta_climate_remove_heat_index()
	if(!new_bucket)
		return
	var/list/sources = GLOB.ta_climate_heat_buckets[new_bucket]
	if(!sources)
		sources = list()
		GLOB.ta_climate_heat_buckets[new_bucket] = sources
	sources |= src
	ta_climate_heat_bucket = new_bucket

/obj/machinery/light/rogue/proc/update_turf_heat()
	ta_climate_refresh_heat_index()
	if(!heat_level)
		return
	var/turf/open/floor/T = loc
	if(!isfloorturf(T))
		return
	if(on)
		T.add_heat_source(src, heat_level)
	else
		T.remove_heat_source(src)

/obj/machinery/light/rogue/proc/ta_climate_clear_turf_heat()
	ta_climate_remove_heat_index()
	if(!heat_level || !isfloorturf(loc))
		return
	var/turf/open/floor/T = loc
	T.remove_heat_source(src)

/obj/machinery/light/rogue/Moved(atom/OldLoc, Dir, Forced = FALSE)
	. = ..()
	if(!heat_level)
		return
	if(isfloorturf(OldLoc))
		var/turf/open/floor/T = OldLoc
		T.remove_heat_source(src)
	update_turf_heat()

/obj/machinery/light/rogue/firebowl
	heat_level = 4

/obj/machinery/light/rogue/firebowl/standing
	heat_level = 3

/obj/machinery/light/rogue/campfire/fireplace
	heat_level = 6

/obj/machinery/light/rogue/hearth
	heat_level = 3

/obj/machinery/light/rogue/campfire
	heat_level = 5

/obj/machinery/light/rogue/campfire/densefire
	heat_level = 5

/obj/machinery/light/rogue/campfire/pyre
	heat_level = 5
