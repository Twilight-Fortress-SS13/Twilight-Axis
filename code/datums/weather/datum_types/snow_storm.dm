/datum/weather/snow_gentle
	name = "Snowfall" // TA EDIT
	desc = "Тихий снегопад. Снежинки медленно опускаются на землю." // TA EDIT
	sprite_motion = /datum/weather_motion/snow
	tile_color = "#ffffff"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/snow)

	minSeverity = 5
	maxSeverity = 20
	maxSeverityChange = 5
	severitySteps = 5
	immunity_type = TRAIT_SNOWSTORM_IMMUNE
	probability = 15
	target_trait = WEATHER_SNOW

//Makes you a little chilly
/datum/weather/snow_gentle/weather_act(mob/living/L)
	if(HAS_TRAIT(L, TRAIT_WEATHER_PROTECTED))
		L.add_stress(/datum/stressevent/parasol_snow)
		return

	L.ta_climate_weather_temperature(-rand(10, 15) / 10) // TA EDIT

/datum/weather/snow_storm
	name = "Snowstorm" // TA EDIT
	desc = "Сильный снегопад и порывистый ветер ухудшают видимость." // TA EDIT
	sprite_motion = /datum/weather_motion/snow
	tile_color = "#ffffff"

	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/snow)

	minSeverity = 40
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_SNOWSTORM_IMMUNE
	probability = 10
	target_trait = WEATHER_SNOW

/datum/weather/snow_storm/weather_act(mob/living/L) // TA EDIT
	L.ta_climate_weather_temperature(-rand(15, 25) / 10) // TA EDIT
