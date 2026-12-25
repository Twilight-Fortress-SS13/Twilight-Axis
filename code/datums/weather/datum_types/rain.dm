/datum/weather/rain_gentle
	name = "Rain"
	desc = "Gentle Rain, la la description."
	weather_icon_state = "rain" // TA EDIT START
	weather_visual_color = "#ccffff"
	weather_scroll_y = -512
	weather_scroll_time = 20
	weather_alpha_min = 75
	weather_alpha_max = 165
	weather_tile_count = 4
	weather_duration_lower = 5 MINUTES
	weather_duration_upper = 10 MINUTES // TA EDIT END

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/rain)
	indoor_weather_sounds = list(/datum/looping_sound/indoor_rain)

	minSeverity = 1
	maxSeverity = 15
	maxSeverityChange = 2
	severitySteps = 5
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 70
	target_trait = WEATHER_RAIN

//Makes you a little chilly
/datum/weather/rain_gentle/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		L.add_stress(/datum/stressevent/parasol_rain)
		return

	// Abyssorites like to be in the rain! They still get wet without a parasol, though.
	if(HAS_TRAIT(L, TRAIT_ABYSSOR_SWIM))
		L.add_stress(/datum/stressevent/abyssor_rain)

	if(L.bodytemperature > BODYTEMP_COLD_LEVEL_ONE_MAX + 3) // TA EDIT
		L.ta_climate_weather_temperature(-rand(1, 3)) // TA EDIT
	L.adjust_fire_stacks(-100)
	L.SoakMob(FULL_BODY)
	wash_atom(L, CLEAN_WEAK)

/datum/weather/rain_storm
	name = "Rain"
	desc = "Gentle Rain, la la description."
	weather_icon_state = "rain_storm" // TA EDIT START
	weather_visual_color = "#ccffff"
	weather_scroll_y = -512
	weather_scroll_time = 12
	weather_alpha_min = 95
	weather_alpha_max = 190
	weather_tile_count = 4
	weather_duration_lower = 5 MINUTES
	weather_duration_upper = 10 MINUTES // TA EDIT END

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/storm)
	indoor_weather_sounds = list(/datum/looping_sound/indoor_rain)

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 40
	target_trait = WEATHER_RAIN

//Makes you a bit chilly
/datum/weather/rain_storm/weather_act(mob/living/L)
	// Abyssorites like storms even more than they like rain!
	if(HAS_TRAIT(L, TRAIT_ABYSSOR_SWIM))
		L.add_stress(/datum/stressevent/abyssor_storm)

	if(L.bodytemperature > BODYTEMP_COLD_LEVEL_ONE_MAX + 5) // TA EDIT
		L.ta_climate_weather_temperature(-rand(3, 5)) // TA EDIT
	L.adjust_fire_stacks(-100)
	L.SoakMob(FULL_BODY)
	wash_atom(L,CLEAN_STRONG)
