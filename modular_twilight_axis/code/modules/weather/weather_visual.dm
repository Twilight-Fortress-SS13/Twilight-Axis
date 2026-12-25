/datum/weather
	var/weather_icon = 'icons/effects/weather_screen.dmi'
	var/weather_icon_state
	var/weather_visual_color = "#ccffff"
	var/weather_scroll_x = 0
	var/weather_scroll_y = -256
	var/weather_scroll_time = 10
	var/weather_alpha_min = 90
	var/weather_alpha_max = 230
	var/weather_fade_time = WEATHER_TILE_FADE_OUT_TIME
	var/ta_climate_fog_masks = FALSE

/atom/movable/ta_climate_weather_layer
	name = ""
	plane = WEATHER_EFFECT_PLANE
	vis_flags = VIS_INHERIT_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	alpha = 0

/atom/movable/ta_climate_weather_layer/proc/configure(datum/weather/W, effect_color)
	color = effect_color
	var/tile_size = 512
	var/list/view_size = getviewsize(world.view)
	var/width = view_size[1] * world.icon_size
	var/height = view_size[2] * world.icon_size
	var/list/tiles = list()
	// Extend the tiled field by the full animation travel in both axes.
	for(var/x = -tile_size; x < width + tile_size; x += tile_size)
		for(var/y = -tile_size; y < height + tile_size; y += tile_size)
			var/mutable_appearance/tile = mutable_appearance(W.weather_icon, W.weather_icon_state)
			tile.pixel_x = x
			tile.pixel_y = y
			tiles += tile
	overlays = tiles
	if(!W.weather_scroll_x && !W.weather_scroll_y)
		return
	var/matrix/shifted = matrix()
	shifted.Translate(W.weather_scroll_x, W.weather_scroll_y)
	animate(src, transform = shifted, time = max(1, W.weather_scroll_time), loop = -1, tag = "ta_climate_scroll")
	if(W.weather_scroll_x % tile_size || W.weather_scroll_y % tile_size)
		animate(transform = null, time = max(1, W.weather_scroll_time))
	else
		animate(transform = null, time = 0)

/atom/movable/ta_climate_weather_layer/proc/update_intensity(datum/weather/W)
	var/modifier = clamp(W.severityMod(), 0, 1)
	var/new_alpha = modifier > 0 ? round(LERP(W.weather_alpha_min, W.weather_alpha_max, modifier)) : 0
	animate(src, alpha = new_alpha, time = 5, tag = "ta_climate_alpha")

/atom/movable/weather_visual
	var/atom/movable/ta_climate_weather_layer/ta_climate_layer

/datum/controller/subsystem/weather/proc/ta_show_climate_visual(datum/weather/W, effect_color)
	var/atom/movable/weather_visual/visual = get_weather_visual()
	visual.ta_climate_layer = new
	visual.ta_climate_layer.configure(W, effect_color)
	visual.vis_contents = list(visual.ta_climate_layer)
	visual.alpha = 255
	visual.active = TRUE
	update_weather_masks()

/datum/controller/subsystem/weather/proc/ta_set_climate_visual_severity(datum/weather/W)
	weather_visual?.ta_climate_layer?.update_intensity(W)

/datum/controller/subsystem/weather/proc/ta_fade_climate_visual(fade_time)
	if(weather_visual?.ta_climate_layer)
		animate(weather_visual, alpha = 0, time = fade_time)

/datum/controller/subsystem/weather/proc/ta_clear_climate_visual()
	if(!weather_visual?.ta_climate_layer)
		return
	weather_visual.vis_contents -= weather_visual.ta_climate_layer
	QDEL_NULL(weather_visual.ta_climate_layer)
