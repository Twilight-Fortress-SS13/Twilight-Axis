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
	var/weather_tile_size = 512
	var/weather_tile_count = 3
	var/weather_parallax_speed = 32
	var/parallax_weather = FALSE
	var/blend_type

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

/datum/controller/subsystem/weather
	var/current_effect_color

/datum/controller/subsystem/weather/proc/ta_show_climate_visual(datum/weather/W, effect_color)
	var/atom/movable/weather_visual/visual = get_weather_visual()
	if(W.parallax_weather)
		current_effect_color = effect_color
		visual.active = TRUE
		update_weather_masks()
		for(var/client/C as anything in GLOB.clients)
			C.update_particle_weather_parallax(TRUE)
		addtimer(CALLBACK(W, TYPE_PROC_REF(/datum/weather, ta_update_parallax_clients)), 5)
		return
	visual.ta_climate_layer = new
	visual.ta_climate_layer.configure(W, effect_color)
	visual.vis_contents = list(visual.ta_climate_layer)
	visual.alpha = 255
	visual.active = TRUE
	update_weather_masks()

/datum/weather/proc/ta_update_parallax_clients()
	if(!running || SSweather.runningWeather != src || !parallax_weather)
		return
	for(var/client/C as anything in GLOB.clients)
		if(C.mob && (isobserver(C.mob) || isliving(C.mob)))
			C.update_particle_weather_parallax()
	addtimer(CALLBACK(src, PROC_REF(ta_update_parallax_clients)), 5)

/datum/controller/subsystem/weather/proc/ta_set_climate_visual_severity(datum/weather/W)
	if(W.parallax_weather)
		var/modifier = W.severityMod()
		for(var/client/C as anything in GLOB.clients)
			C.set_particle_weather_parallax_alpha(modifier, 5)
		return
	weather_visual?.ta_climate_layer?.update_intensity(W)

/datum/controller/subsystem/weather/proc/ta_fade_climate_visual(fade_time)
	if(runningWeather?.parallax_weather)
		for(var/client/C as anything in GLOB.clients)
			C.set_particle_weather_parallax_alpha(0, fade_time)
		return
	if(weather_visual?.ta_climate_layer)
		animate(weather_visual, alpha = 0, time = fade_time)

/datum/controller/subsystem/weather/proc/ta_clear_climate_visual()
	if(runningWeather?.parallax_weather)
		for(var/client/C as anything in GLOB.clients)
			C.clear_particle_weather_parallax()
		current_effect_color = null
		return
	if(!weather_visual?.ta_climate_layer)
		return
	weather_visual.vis_contents -= weather_visual.ta_climate_layer
	QDEL_NULL(weather_visual.ta_climate_layer)

/obj/weather_effect
	icon = 'icons/effects/weather_screen.dmi'
	icon_state = null
	pixel_x = -768
	pixel_y = -768
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	vis_flags = VIS_INHERIT_PLANE
	alpha = 0
	var/weather_tile_size = 512

/obj/weather_effect/fog_parallax_detail
	icon = 'icons/effects/weather_fog_detail.dmi'
	icon_state = "fog"
	pixel_x = 0
	pixel_y = 0
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	vis_flags = VIS_INHERIT_PLANE
	alpha = 0
	appearance_flags = KEEP_TOGETHER

/obj/weather_effect/fog_parallax_detail/proc/configure_detail(datum/weather/W, effect_color, effect_alpha, tile_size, tile_count)
	animate(src)
	transform = null
	cut_overlays()
	filters = list()
	icon = 'icons/effects/weather_fog_detail.dmi'
	icon_state = W.weather_icon_state
	color = effect_color
	alpha = max(0, round(effect_alpha * 0.48))
	blend_mode = W.blend_type ? W.blend_type : BLEND_DEFAULT
	pixel_x = 0
	pixel_y = 0
	pixel_w = 0
	pixel_z = 0
	for(var/tile_x in 0 to tile_count - 1)
		for(var/tile_y in 0 to tile_count - 1)
			if(tile_x == 0 && tile_y == 0)
				continue
			var/mutable_appearance/texture_overlay = mutable_appearance(icon, icon_state)
			texture_overlay.pixel_x = tile_x * tile_size
			texture_overlay.pixel_y = tile_y * tile_size
			texture_overlay.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
			add_overlay(texture_overlay)
	var/drift_time = max(360, round(max(1, W.weather_scroll_time) * 0.96))
	animate(src, pixel_w = round(tile_size * 0.25), pixel_z = round(tile_size * -0.09375), time = drift_time, loop = -1, easing = SINE_EASING)
	animate(pixel_w = round(tile_size * 0.15625), pixel_z = round(tile_size * 0.140625), time = max(330, round(drift_time * 1.0)), easing = SINE_EASING)
	animate(pixel_w = round(tile_size * -0.1875), pixel_z = round(tile_size * 0.078125), time = max(390, round(drift_time * 1.15)), easing = SINE_EASING)
	animate(pixel_w = 0, pixel_z = 0, time = max(360, round(drift_time * 1.05)), easing = SINE_EASING)

/obj/weather_effect/fog_parallax
	icon = 'modular_twilight_axis/icons/effects/weather_fog.dmi'
	icon_state = "fog"
	pixel_x = -768
	pixel_y = -768
	alpha = 0
	var/speed = 32
	var/offset_x = 0
	var/offset_y = 0
	var/camera_offset_x = 0
	var/camera_offset_y = 0
	var/obj/weather_effect/fog_parallax_detail/detail_layer

/obj/weather_effect/fog_parallax/proc/set_effect_alpha(effect_alpha, animate_time = 0)
	var/detail_alpha = max(0, round(effect_alpha * 0.48))
	if(animate_time > 0)
		animate(src, alpha = effect_alpha, time = animate_time, tag = "weather_alpha")
		if(detail_layer)
			animate(detail_layer, alpha = detail_alpha, time = animate_time, tag = "weather_alpha")
	else
		animate(src, tag = "weather_alpha")
		alpha = effect_alpha
		if(detail_layer)
			animate(detail_layer, tag = "weather_alpha")
			detail_layer.alpha = detail_alpha

/obj/weather_effect/fog_parallax/proc/configure_parallax(datum/weather/W, effect_color, effect_alpha)
	if(!W)
		return
	animate(src)
	transform = null
	cut_overlays()
	filters = list()
	icon = W.weather_icon
	icon_state = W.weather_icon_state
	color = effect_color
	blend_mode = W.blend_type ? W.blend_type : BLEND_DEFAULT
	speed = W.weather_parallax_speed
	weather_tile_size = max(world.icon_size, W.weather_tile_size)
	var/tile_count = max(3, W.weather_tile_count)
	var/offset = -round((weather_tile_size * tile_count) / 2)
	pixel_x = offset
	pixel_y = offset
	pixel_w = 0
	pixel_z = 0
	for(var/tile_x in 0 to tile_count - 1)
		for(var/tile_y in 0 to tile_count - 1)
			if(tile_x == 0 && tile_y == 0)
				continue
			var/mutable_appearance/texture_overlay = mutable_appearance(icon, icon_state)
			texture_overlay.pixel_x = tile_x * weather_tile_size
			texture_overlay.pixel_y = tile_y * weather_tile_size
			texture_overlay.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
			add_overlay(texture_overlay)
	if(istype(W, /datum/weather/fireflies))
		set_effect_alpha(effect_alpha)
		return
	if(!detail_layer)
		detail_layer = new
	if(!(detail_layer in vis_contents))
		vis_contents += detail_layer
	detail_layer.configure_detail(W, effect_color, effect_alpha, weather_tile_size, tile_count)
	set_effect_alpha(effect_alpha)
	ta_climate_start_parallax_scroll(W)

/obj/weather_effect/fog_parallax/proc/apply_parallax_position(transition_time = 0, easing_mode = 0)
	var/target_x = round(offset_x - camera_offset_x, 1)
	var/target_y = round(offset_y - camera_offset_y, 1)
	if(transition_time > 0)
		animate(src, pixel_w = target_x, pixel_z = target_y, time = transition_time, easing = easing_mode, tag = "weather_parallax_position")
	else
		animate(src, tag = "weather_parallax_position")
		pixel_w = target_x
		pixel_z = target_y

/obj/weather_effect/fog_parallax/proc/set_absolute_position(turf/T)
	if(!T)
		return
	var/world_pixel_x = (T.x - 1) * speed
	var/world_pixel_y = (T.y - 1) * speed
	offset_x = -(world_pixel_x % weather_tile_size)
	offset_y = -(world_pixel_y % weather_tile_size)
	var/half_tile = weather_tile_size * 0.5
	if(offset_x > half_tile)
		offset_x -= weather_tile_size
	else if(offset_x < -half_tile)
		offset_x += weather_tile_size
	if(offset_y > half_tile)
		offset_y -= weather_tile_size
	else if(offset_y < -half_tile)
		offset_y += weather_tile_size
	apply_parallax_position()

/obj/weather_effect/fog_parallax/proc/set_camera_offset(new_offset_x, new_offset_y, transition_time = 0, easing_mode = 0)
	camera_offset_x = new_offset_x
	camera_offset_y = new_offset_y
	apply_parallax_position(transition_time, easing_mode)

/obj/weather_effect/fog_parallax/proc/update_parallax(offset_tiles_x, offset_tiles_y, glide_rate, animate_parallax)
	var/change_x = offset_tiles_x * speed
	var/change_y = offset_tiles_y * speed
	var/old_x = offset_x
	var/old_y = offset_y
	var/half_tile = weather_tile_size * 0.5
	while(old_x - change_x > half_tile)
		offset_x -= weather_tile_size
		old_x -= weather_tile_size
		pixel_w = round(offset_x - camera_offset_x, 1)
	while(old_x - change_x < -half_tile)
		offset_x += weather_tile_size
		old_x += weather_tile_size
		pixel_w = round(offset_x - camera_offset_x, 1)
	while(old_y - change_y > half_tile)
		offset_y -= weather_tile_size
		old_y -= weather_tile_size
		pixel_z = round(offset_y - camera_offset_y, 1)
	while(old_y - change_y < -half_tile)
		offset_y += weather_tile_size
		old_y += weather_tile_size
		pixel_z = round(offset_y - camera_offset_y, 1)
	offset_x -= change_x
	offset_y -= change_y
	if(animate_parallax && max(abs(offset_tiles_x), abs(offset_tiles_y)) * speed > 1)
		apply_parallax_position(max(1, glide_rate))
	else
		apply_parallax_position()

/obj/weather_effect/fog_parallax/Destroy()
	if(detail_layer)
		vis_contents -= detail_layer
		QDEL_NULL(detail_layer)
	return ..()

/obj/weather_effect/fog_parallax/proc/ta_climate_start_parallax_scroll(datum/weather/W)
	if(!W || !W.ta_climate_weather || !W.parallax_weather)
		return
	if(detail_layer)
		vis_contents -= detail_layer
	if(!W.weather_scroll_x && !W.weather_scroll_y)
		return
	var/matrix/end_transform = matrix()
	end_transform.Translate(W.weather_scroll_x, W.weather_scroll_y)
	animate(src, transform = end_transform, time = max(1, W.weather_scroll_time), loop = -1, tag = "ta_climate_weather_drift")
	animate(transform = null, time = 0)

/client
	var/obj/weather_effect/fog_parallax/particle_weather_parallax
	var/turf/particle_weather_parallax_previous_turf
	var/atom/particle_weather_parallax_eye
	var/atom/movable/particle_weather_parallax_bound_movable
	var/mob/particle_weather_parallax_mob
	var/atom/movable/screen/plane_master/weather_effect/particle_weather_parallax_plane_master
	var/datum/weather/particle_weather_parallax_weather
	var/particle_weather_parallax_camera_offset_x = 0
	var/particle_weather_parallax_camera_offset_y = 0

/client/proc/cleanup_particle_weather_parallax_visuals(obj/weather_effect/fog_parallax/keep_visual)
	var/list/fog_visuals_to_delete = list()
	for(var/atom/movable/screen/plane_master/weather_effect/PM in screen)
		for(var/obj/weather_effect/fog_parallax/fog_visual in PM.vis_contents)
			if(fog_visual == keep_visual)
				continue
			fog_visuals_to_delete |= fog_visual
	for(var/obj/weather_effect/fog_parallax/fog_visual as anything in fog_visuals_to_delete)
		for(var/atom/movable/screen/plane_master/weather_effect/PM in screen)
			PM.vis_contents -= fog_visual
		if(!QDELETED(fog_visual))
			qdel(fog_visual)

/client/proc/clear_particle_weather_parallax()
	if(particle_weather_parallax_mob)
		UnregisterSignal(particle_weather_parallax_mob, COMSIG_MOB_LOGOUT)
	if(particle_weather_parallax_bound_movable)
		UnregisterSignal(particle_weather_parallax_bound_movable, COMSIG_MOVABLE_MOVED)
		particle_weather_parallax_bound_movable = null
	var/obj/weather_effect/fog_parallax/tracked_parallax = particle_weather_parallax
	cleanup_particle_weather_parallax_visuals()
	if(tracked_parallax && !QDELETED(tracked_parallax))
		if(particle_weather_parallax_plane_master)
			particle_weather_parallax_plane_master.vis_contents -= tracked_parallax
		qdel(tracked_parallax)
	particle_weather_parallax = null
	particle_weather_parallax_previous_turf = null
	particle_weather_parallax_eye = null
	particle_weather_parallax_mob = null
	particle_weather_parallax_plane_master = null
	particle_weather_parallax_weather = null

/client/proc/has_particle_weather_parallax_visual()
	var/atom/movable/screen/plane_master/weather_effect/PM = locate(/atom/movable/screen/plane_master/weather_effect) in screen
	if(!PM)
		return FALSE
	for(var/obj/weather_effect/fog_parallax/fog_visual in PM.vis_contents)
		if(!QDELETED(fog_visual))
			return TRUE
	return FALSE

/client/proc/set_particle_weather_parallax_camera_offset(new_offset_x, new_offset_y, transition_time = 0, easing_mode = 0)
	particle_weather_parallax_camera_offset_x = new_offset_x
	particle_weather_parallax_camera_offset_y = new_offset_y
	if(particle_weather_parallax)
		particle_weather_parallax.set_camera_offset(new_offset_x, new_offset_y, transition_time, easing_mode)

/client/proc/get_particle_weather_parallax_alpha(datum/weather/W, severity_mod)
	if(!W || severity_mod <= 0)
		return 0
	var/clamped_severity = min(1, max(0, severity_mod))
	return round(W.weather_alpha_min + ((W.weather_alpha_max - W.weather_alpha_min) * clamped_severity))

/client/proc/ensure_particle_weather_parallax(force_reconfigure = FALSE)
	var/datum/weather/W = SSweather.runningWeather
	if(!mob || !W || !W.running || !W.parallax_weather || !W.weather_icon_state)
		if(particle_weather_parallax || particle_weather_parallax_weather || particle_weather_parallax_plane_master || particle_weather_parallax_bound_movable || has_particle_weather_parallax_visual())
			clear_particle_weather_parallax()
		return FALSE
	var/atom/current_eye = eye ? eye : mob
	var/atom/movable/current_movable_eye = istype(current_eye, /atom/movable) ? current_eye : null
	var/atom/movable/screen/plane_master/weather_effect/current_plane_master = locate(/atom/movable/screen/plane_master/weather_effect) in screen
	if(!current_plane_master)
		return FALSE
	if(particle_weather_parallax && QDELETED(particle_weather_parallax))
		particle_weather_parallax = null
	var/obj/weather_effect/fog_parallax/existing_parallax = locate(/obj/weather_effect/fog_parallax) in current_plane_master.vis_contents
	if(!force_reconfigure && particle_weather_parallax && existing_parallax == particle_weather_parallax && particle_weather_parallax_weather == W && particle_weather_parallax_bound_movable == current_movable_eye && particle_weather_parallax_eye == current_eye && particle_weather_parallax_mob == mob && particle_weather_parallax_plane_master == current_plane_master && !QDELETED(particle_weather_parallax_plane_master))
		return TRUE
	var/visual_adopted = FALSE
	if(!particle_weather_parallax && existing_parallax && !QDELETED(existing_parallax))
		particle_weather_parallax = existing_parallax
		visual_adopted = TRUE
	cleanup_particle_weather_parallax_visuals(particle_weather_parallax)
	var/turf/T = get_turf(current_eye)
	if(!T)
		return FALSE

	var/eye_changed = particle_weather_parallax_eye != current_eye
	var/mob_changed = particle_weather_parallax_mob != mob
	var/plane_changed = current_plane_master != particle_weather_parallax_plane_master
	var/weather_changed = particle_weather_parallax_weather != W
	var/visual_created = FALSE
	var/visual_missing_from_plane = FALSE

	if(particle_weather_parallax_bound_movable != current_movable_eye)
		if(particle_weather_parallax_bound_movable)
			UnregisterSignal(particle_weather_parallax_bound_movable, COMSIG_MOVABLE_MOVED)
		particle_weather_parallax_bound_movable = current_movable_eye
		if(particle_weather_parallax_bound_movable)
			RegisterSignal(particle_weather_parallax_bound_movable, COMSIG_MOVABLE_MOVED, PROC_REF(on_particle_weather_parallax_moved))

	if(!particle_weather_parallax)
		particle_weather_parallax = new
		visual_created = TRUE
	if(plane_changed)
		if(particle_weather_parallax_plane_master)
			particle_weather_parallax_plane_master.vis_contents -= particle_weather_parallax
		if(!(particle_weather_parallax in current_plane_master.vis_contents))
			current_plane_master.vis_contents += particle_weather_parallax
		particle_weather_parallax_plane_master = current_plane_master
	else if(!(particle_weather_parallax in current_plane_master.vis_contents))
		current_plane_master.vis_contents += particle_weather_parallax
		visual_missing_from_plane = TRUE

	var/full_reconfigure = force_reconfigure || weather_changed || visual_created || visual_adopted
	if(full_reconfigure || plane_changed)
		current_plane_master.update_masks()
	if(full_reconfigure)
		var/effect_color = SSweather.current_effect_color ? SSweather.current_effect_color : W.weather_visual_color
		particle_weather_parallax.configure_parallax(W, effect_color, get_particle_weather_parallax_alpha(W, W.severityMod()))
		particle_weather_parallax.set_camera_offset(particle_weather_parallax_camera_offset_x, particle_weather_parallax_camera_offset_y)

	if(full_reconfigure || eye_changed || mob_changed || plane_changed || visual_missing_from_plane)
		particle_weather_parallax.set_absolute_position(T)
		particle_weather_parallax_previous_turf = T

	if(mob_changed)
		if(particle_weather_parallax_mob)
			UnregisterSignal(particle_weather_parallax_mob, COMSIG_MOB_LOGOUT)
		RegisterSignal(mob, COMSIG_MOB_LOGOUT, PROC_REF(on_ta_parallax_logout))
	particle_weather_parallax_eye = current_eye
	particle_weather_parallax_mob = mob
	particle_weather_parallax_weather = W
	return TRUE

/client/proc/on_particle_weather_parallax_moved(atom/movable/source, atom/oldloc, direction)
	SIGNAL_HANDLER
	update_particle_weather_parallax()

/client/proc/update_particle_weather_parallax(force = FALSE)
	if(!ensure_particle_weather_parallax(force))
		return
	var/atom/current_eye = eye ? eye : mob
	var/atom/movable/moving_eye = istype(current_eye, /atom/movable) ? current_eye : null
	var/turf/posobj = get_turf(current_eye)
	if(!posobj)
		return
	if(!particle_weather_parallax_previous_turf || particle_weather_parallax_previous_turf.z != posobj.z)
		particle_weather_parallax_previous_turf = posobj
		particle_weather_parallax.set_absolute_position(posobj)
		return
	var/offset_x = posobj.x - particle_weather_parallax_previous_turf.x
	var/offset_y = posobj.y - particle_weather_parallax_previous_turf.y
	var/glide_rate = 0
	if(moving_eye?.glide_size > 0)
		glide_rate = round(world.icon_size / moving_eye.glide_size * world.tick_lag, world.tick_lag)
	particle_weather_parallax_previous_turf = posobj
	if(!offset_x && !offset_y)
		return
	var/largest_change = max(abs(offset_x), abs(offset_y))
	var/teleport_threshold = glide_rate ? max(12, round((glide_rate / world.tick_lag) * 3) + 1) : 12
	var/run_parallax = glide_rate && largest_change <= teleport_threshold
	if(force || largest_change > teleport_threshold)
		particle_weather_parallax.set_absolute_position(posobj)
		return
	particle_weather_parallax.update_parallax(offset_x, offset_y, glide_rate, run_parallax)

/client/proc/set_particle_weather_parallax_alpha(severity_mod, transition_time = 5)
	var/datum/weather/W = SSweather.runningWeather
	if(!W || !W.parallax_weather || !particle_weather_parallax)
		return
	var/new_alpha = get_particle_weather_parallax_alpha(W, severity_mod)
	particle_weather_parallax.set_effect_alpha(new_alpha, transition_time)

/client/proc/on_ta_parallax_logout(mob/source)
	SIGNAL_HANDLER
	clear_particle_weather_parallax()
