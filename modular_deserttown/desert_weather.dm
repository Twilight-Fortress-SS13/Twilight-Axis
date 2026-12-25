/datum/controller/subsystem/weather/run_weather(datum/weather/weather_datum_type, force = 0, color)
	if(!force && SSmapping && SSmapping.config && SSmapping.config.map_name == "Desert Town")
		var/path_to_check = weather_datum_type
		
		if(istext(weather_datum_type))
			for(var/V in subtypesof(/datum/weather))
				var/datum/weather/W = V
				if(initial(W.name) == weather_datum_type)
					path_to_check = V
					break
		
		if(ispath(path_to_check) && !SSta_climate_weather.ta_climate_desert_weather_allowed(path_to_check))
			return

	return ..()

// ----------------------------------------------------
// DUST STORM SOUNDS (PLACEHOLDERS)
// ----------------------------------------------------

/datum/looping_sound/dust_storm
	mid_sounds = 'sound/weather/dust_storm/dust_storm.ogg'
	mid_length = 100 SECONDS
	volume = 200
	direct = TRUE

/datum/looping_sound/indoor_dust_storm
	mid_sounds = 'sound/weather/dust_storm/dust_storm_indoors.ogg'
	mid_length = 8 SECONDS
	volume = 500
	direct = TRUE


// ----------------------------------------------------
// DUST STORM WEATHER DATUM
// ----------------------------------------------------

/datum/weather/dust_storm
	name = "Dust Storm"
	desc = "A fierce dust storm sweeps across the desert."
	weather_icon_state = "fog"
	weather_visual_color = "#d3bf8c"
	weather_scroll_x = -512
	weather_scroll_y = 0
	weather_scroll_time = 200
	weather_alpha_min = 155
	weather_alpha_max = 245

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/dust_storm)
	indoor_weather_sounds = list(/datum/looping_sound/indoor_dust_storm)
	weather_messages = null

	weather_duration_lower = 5 MINUTES
	weather_duration_upper = 15 MINUTES
	
	minSeverity = 5
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 30
	target_trait = WEATHER_RAIN // Acts like rain to wash away blood and dirt from objects and turfs

	ta_climate_fog_masks = TRUE
	weather_fade_time = 10

/datum/weather/dust_storm/end()
	if(SSweather?.runningWeather != src)
		return
	ta_climate_stop_all_weather_sounds()
	return ..()

// Washes away blood and dirt from the mob itself.
/datum/weather/dust_storm/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		return
	wash_atom(L, CLEAN_WEAK)
