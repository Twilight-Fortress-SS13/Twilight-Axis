/atom/movable/screen/plane_master
	screen_loc = "CENTER"
	icon_state = "blank"
	appearance_flags = PLANE_MASTER|NO_CLIENT_COLOR
	blend_mode = BLEND_OVERLAY
	var/show_alpha = 255
	var/hide_alpha = 0

/atom/movable/screen/plane_master/proc/Show(override)
	alpha = override || show_alpha

/atom/movable/screen/plane_master/proc/Hide(override)
	alpha = override || hide_alpha

//Why do plane masters need a backdrop sometimes? Read https://secure.byond.com/forum/?post=2141928
//Trust me, you need one. Period. If you don't think you do, you're doing something extremely wrong.
/atom/movable/screen/plane_master/proc/backdrop(mob/mymob)

/atom/movable/screen/plane_master/openspace
	name = "open space plane master"
	plane = OPENSPACE_BACKDROP_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_MULTIPLY
	alpha = 255

/atom/movable/screen/plane_master/openspace/backdrop(mob/mymob)
	filters = list()
//	filters += GAUSSIAN_BLUR(3)
//	filters += filter(type = "drop_shadow", color = "#04080FAA", size = -10)
//	filters += filter(type = "drop_shadow", color = "#04080FAA", size = -15)
//	filters += filter(type = "drop_shadow", color = "#04080FAA", size = -20)

/atom/movable/screen/plane_master/osreal
	name = "open space plane master real"
	plane = OPENSPACE_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/osreal/backdrop(mob/mymob)
	filters = list()
	filters += GAUSSIAN_BLUR(1)

/atom/movable/screen/plane_master/proc/outline(_size, _color)
	filters += filter(type = "outline", size = _size, color = _color)

/atom/movable/screen/plane_master/proc/shadow(_size, _border, _offset = 0, _x = 0, _y = 0, _color = "#04080FAA")
	filters += filter(type = "drop_shadow", x = _x, y = _y, color = _color, size = _size, offset = _offset)

/atom/movable/screen/plane_master/floor
	name = "floor plane master"
//	screen_loc = "CENTER-2"
	plane = FLOOR_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/floor/backdrop(mob/mymob)
	filters = list()
	if(istype(mymob) && mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))

/atom/movable/screen/plane_master/game_world
	name = "game world plane master"
//	screen_loc = "CENTER-2"
	plane = GAME_PLANE
	appearance_flags = PLANE_MASTER //should use client color
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/game_world/backdrop(mob/mymob)
	clear_filters()
	if(istype(mymob) && mymob.client && mymob.client.prefs && mymob.client.prefs.ambientocclusion)
		filters += AMBIENT_OCCLUSION
	if(istype(mymob) && mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))
	if(istype(mymob))
		if(isliving(mymob))
			var/mob/living/L = mymob
			if(L.has_status_effect(/datum/status_effect/buff/druqks))
				add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0)))
			if(L.has_status_effect(/datum/status_effect/debuff/vampbite))
				add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0)))

/**
 * Things placed on this mask the lighting plane. Doesn't render directly.
 *
 * Gets masked by blocking plane. Use for things that you want blocked by
 * mobs, items, etc.
 */
/atom/movable/screen/plane_master/emissive
	name = "emissive plane master"
	plane = EMISSIVE_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = EMISSIVE_RENDER_TARGET

/atom/movable/screen/plane_master/emissive/Initialize(mapload)
	. = ..()
	add_filter("em_block_masking", 1, color_matrix_filter(EM_MASK_MATRIX))

/**
 * Things placed on this always mask the lighting plane. Doesn't render directly.
 *
 * Always masks the light plane, isn't blocked by anything. Use for on mob glows,
 * magic stuff, etc.
 */
/atom/movable/screen/plane_master/emissive_unblockable
	name = "unblockable emissive plane master"
	plane = EMISSIVE_UNBLOCKABLE_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = EMISSIVE_UNBLOCKABLE_RENDER_TARGET

/atom/movable/screen/plane_master/lighting
	name = "lighting plane master"
	plane = LIGHTING_PLANE
	blend_mode = BLEND_MULTIPLY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = "lighting"

/atom/movable/screen/plane_master/lighting/Initialize(mapload)
	. = ..()
	filters += filter(type="alpha", render_source = EMISSIVE_RENDER_TARGET, flags = MASK_INVERSE)
	filters += filter(type="alpha", render_source = EMISSIVE_UNBLOCKABLE_RENDER_TARGET, flags = MASK_INVERSE)
	filters += filter(type="alpha", render_source = O_LIGHTING_VISUAL_RENDER_TARGET, flags = MASK_INVERSE)

/atom/movable/screen/plane_master/lighting/backdrop(mob/mymob)
	mymob.overlay_fullscreen("lighting_backdrop_lit", /atom/movable/screen/fullscreen/lighting_backdrop/lit)
	mymob.overlay_fullscreen("lighting_backdrop_unlit", /atom/movable/screen/fullscreen/lighting_backdrop/unlit)
	mymob.overlay_fullscreen("sunlight_backdrop",	/atom/movable/screen/fullscreen/lighting_backdrop/sunlight)

/atom/movable/screen/plane_master/camera_static
	name = "camera static plane master"
	plane = CAMERA_STATIC_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/game_world_fov_hidden
	name = "game world fov hidden plane master"
	plane = GAME_PLANE_FOV_HIDDEN
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY
	var/backdrop_initialized = FALSE // TA EDIT START
	var/backdrop_ambient_occlusion
	var/backdrop_blur
	var/backdrop_druqks // TA EDIT END

/atom/movable/screen/plane_master/game_world_fov_hidden/backdrop(mob/mymob, skip_unchanged = FALSE) // TA EDIT START
	var/use_ambient_occlusion = !!(istype(mymob) && mymob.client && mymob.client.prefs && mymob.client.prefs.ambientocclusion)
	var/blur = (istype(mymob) && mymob.eye_blurry) ? CLAMP(mymob.eye_blurry*0.1,0.6,3) : 0
	var/use_druqks = FALSE
	if(isliving(mymob))
		var/mob/living/L = mymob
		use_druqks = !!L.has_status_effect(/datum/status_effect/buff/druqks)
	if(skip_unchanged && backdrop_initialized && length(filters) && backdrop_ambient_occlusion == use_ambient_occlusion && backdrop_blur == blur && backdrop_druqks == use_druqks)
		return
	backdrop_initialized = TRUE
	backdrop_ambient_occlusion = use_ambient_occlusion
	backdrop_blur = blur
	backdrop_druqks = use_druqks // TA EDIT END
	clear_filters()
	if(use_ambient_occlusion) // TA EDIT
		filters += AMBIENT_OCCLUSION
	if(blur) // TA EDIT START
		filters += GAUSSIAN_BLUR(blur)
	if(use_druqks)
		add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0))) // TA EDIT END
	filters += filter(type = "alpha", render_source = FIELD_OF_VISION_BLOCKER_RENDER_TARGET, flags = MASK_INVERSE)

/atom/movable/screen/plane_master/game_world_above
	name = "above game world plane master"
	plane = GAME_PLANE_UPPER
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/game_world_above/backdrop(mob/mymob)
	clear_filters()
	if(istype(mymob) && mymob.client && mymob.client.prefs && mymob.client.prefs.ambientocclusion)
		filters += AMBIENT_OCCLUSION
	if(istype(mymob) && mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))
	if(istype(mymob))
		if(isliving(mymob))
			var/mob/living/L = mymob
			if(L.has_status_effect(/datum/status_effect/buff/druqks))
				add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0)))

/atom/movable/screen/plane_master/canopy
	name = "canopy plane master"
	plane = CANOPY_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/canopy/backdrop(mob/mymob)
	clear_filters()
	mouse_opacity = initial(mouse_opacity)
	if(!istype(mymob))
		return
	if(mymob.client?.prefs?.ambientocclusion)
		filters += AMBIENT_OCCLUSION
	if(mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))
	if(isliving(mymob))
		var/mob/living/L = mymob
		if(L.has_status_effect(/datum/status_effect/buff/druqks))
			filters += filter(type = "color", color = list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0))
	if(mymob.cmode)
		filters += filter(type = "alpha", render_source = CANOPY_CUTOUT_RENDER_TARGET, flags = MASK_INVERSE)
		mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/atom/movable/screen/plane_master/seethrough
	name = "seethrough plane master"
	plane = SEETHROUGH_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/atom/movable/screen/plane_master/canopy_cutout
	name = "canopy cutout plane master"
	plane = CANOPY_CUTOUT_PLANE
	render_target = CANOPY_CUTOUT_RENDER_TARGET
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/canopy_cutout/Initialize(mapload)
	. = ..()
	filters += filter(type = "alpha", render_source = FIELD_OF_VISION_BLOCKER_RENDER_TARGET, flags = MASK_INVERSE)

/atom/movable/screen/plane_master/game_world_below // TA EDIT START
	name = "lowest game world plane master"
	plane = GAME_PLANE_LOWER
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/game_world_below/backdrop(mob/mymob)
	clear_filters()
	if(istype(mymob) && mymob.client && mymob.client.prefs && mymob.client.prefs.ambientocclusion)
		filters += AMBIENT_OCCLUSION
	if(istype(mymob) && mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))
	if(istype(mymob))
		if(isliving(mymob))
			var/mob/living/L = mymob
			if(L.has_status_effect(/datum/status_effect/buff/druqks))
				add_filter("druqks_ripple", 1, ripple_filter(0, 50, 1, x = 80))
				var/filter = get_filter("druqks_ripple")
				add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0)))
				animate(filter, 1 SECONDS, -1, radius=480, size=50, flags=ANIMATION_PARALLEL)


/atom/movable/screen/plane_master/game_world_walls
	name = "game world walls"
	plane = WALL_PLANE
	appearance_flags = PLANE_MASTER
	blend_mode = BLEND_OVERLAY

/atom/movable/screen/plane_master/game_world_walls/backdrop(mob/mymob)
	clear_filters()
	if(istype(mymob) && mymob.client && mymob.client.prefs && mymob.client.prefs.ambientocclusion)
		filters += AMBIENT_OCCLUSION_WALLS
	if(istype(mymob) && mymob.eye_blurry)
		filters += GAUSSIAN_BLUR(CLAMP(mymob.eye_blurry*0.1,0.6,3))
	if(istype(mymob))
		if(isliving(mymob))
			var/mob/living/L = mymob
			if(L.has_status_effect(/datum/status_effect/buff/druqks))
				add_filter("druqks_ripple", 1, ripple_filter(0, 50, 1, x = 80))
				var/filter = get_filter("druqks_ripple")
				add_filter("druqks_color", 2, color_matrix_filter(list(0,0,1,0, 0,1,0,0, 1,0,0,0, 0,0,0,1, 0,0,0,0)))
				animate(filter, 1 SECONDS, -1, radius=480, size=50, flags=ANIMATION_PARALLEL) // TA EDIT END

/atom/movable/screen/plane_master/field_of_vision_blocker
	name = "field of vision blocker plane master"
	plane = FIELD_OF_VISION_BLOCKER_PLANE
	render_target = FIELD_OF_VISION_BLOCKER_RENDER_TARGET
	mouse_opacity = 0
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/o_light_visual
	name = "overlight light visual plane master"
	layer = O_LIGHTING_VISUAL_LAYER
	plane = O_LIGHTING_VISUAL_PLANE
	render_target = O_LIGHTING_VISUAL_RENDER_TARGET
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	blend_mode = BLEND_MULTIPLY

/atom/movable/screen/plane_master/fog_cutter
	name = "fog cutting plane master"
	plane = PLANE_FOG_CUTTER
	render_target = FOG_RENDER_TARGET
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	blend_mode = BLEND_MULTIPLY

//Contains all weather overlays
/atom/movable/screen/plane_master/weather_overlay
	name = "weather overlay master"
	plane = WEATHER_OVERLAY_PLANE
	layer = WEATHER_OVERLAY_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = WEATHER_RENDER_TARGET
	blend_mode = BLEND_MULTIPLY
	//render_relay_plane = null //Used as alpha filter for weather_effect fullscreen

/atom/movable/screen/plane_master/weather_overlay/Initialize(mapload) // TA EDIT START
	. = ..()
	// Pure converter stage - nothing is drawn on this plane anymore: it grabs the packed
	// sunlight mask and turns its G channel (weather gate) into the alpha mask the
	// weather effect plane master filters its particles by.
	filters = list(
		filter(type="layer", render_source=SUNLIGHTING_RENDER_TARGET),
		filter(type="color", color=list(
			0, 0, 0, 0,
			0, 0, 0, 1,
			0, 0, 0, 0,
			0, 0, 0, 0)),
	) // TA EDIT END
//Contains the weather effect itself
/atom/movable/screen/plane_master/weather_effect
	name = "weather effect plane master"
	screen_loc = "WEST,SOUTH" // TA EDIT
	plane = WEATHER_EFFECT_PLANE
	blend_mode = BLEND_OVERLAY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT // TA EDIT
	//render_relay_plane = RENDER_PLANE_GAME

/atom/movable/screen/plane_master/weather_effect/Initialize(mapload)
	. = ..()
	//filters += filter(type="alpha", render_source=WEATHER_RENDER_TARGET)
	SSoutdoor_effects.weather_planes_need_vis |= src
	SSweather.weather_planes += src
	update_masks()

/atom/movable/screen/plane_master/weather_effect/Destroy()
	SSoutdoor_effects.weather_planes_need_vis -= src // TA EDIT START
	SSweather.weather_planes -= src
	return ..() // TA EDIT END

/atom/movable/screen/plane_master/weather_effect/proc/update_masks()
	screen_loc = (SSweather.weather_visual?.active && SSweather.runningWeather?.parallax_weather) ? "CENTER-2:-16, CENTER" : initial(screen_loc) // TA EDIT
	if(SSweather.fog_visual?.active || (SSweather.weather_visual?.active && SSweather.runningWeather?.ta_climate_fog_masks)) // TA EDIT
		filters = list(
			filter(type = "alpha", render_source = WEATHER_RENDER_TARGET),
			filter(type = "alpha", render_source = O_LIGHTING_VISUAL_RENDER_TARGET, flags = MASK_INVERSE),
			filter(type = "alpha", render_source = FOG_RENDER_TARGET, flags = MASK_INVERSE),
		)
	else if(SSweather.weather_visual?.active)
		filters = list(filter(type = "alpha", render_source = WEATHER_RENDER_TARGET))
	else
		filters = list()

/* Our sunlight planemaster mashes all of our sunlight overlays together into one				*/
/* The fullscreen then grabs the plane_master with a layer filter, and colours it				*/
/* We do this so the sunlight fullscreen acts as a big lighting object, in our lighting plane */
/atom/movable/screen/fullscreen/lighting_backdrop/sunlight
	icon_state	= ""
	screen_loc = "CENTER-2:-16, CENTER"
	transform = null
	plane = LIGHTING_PLANE
	blend_mode = BLEND_ADD
	show_when_dead = TRUE

/atom/movable/screen/fullscreen/lighting_backdrop/sunlight/Initialize(mapload)
	. = ..()
	filters += filter(type="layer", render_source=SUNLIGHT_WHITENED_RENDER_TARGET) // TA EDIT
	filters += GAUSSIAN_BLUR(SUNLIGHT_MASK_BLUR_SIZE) // TA EDIT
	SSoutdoor_effects.sunlighting_planes |= src
	color = SSoutdoor_effects.last_color
	SSoutdoor_effects.transition_sunlight_color(src)

/atom/movable/screen/fullscreen/lighting_backdrop/sunlight/Destroy()
	. = ..()
	SSoutdoor_effects.sunlighting_planes -= src

//Contains all sunlight overlays
/atom/movable/screen/plane_master/sunlight
	name = "sunlight plane master"
	plane = SUNLIGHTING_PLANE
	blend_mode = BLEND_MULTIPLY
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = SUNLIGHTING_RENDER_TARGET

/atom/movable/screen/plane_master/sunlight/Initialize(mapload) // TA EDIT START
	. = ..()

//Whitening stage: flattens the packed mask (yellow/red = sun) into a plain white mask.
/atom/movable/screen/plane_master/sunlight_whitened
	name = "sunlight white mask plane master"
	plane = SUNLIGHT_WHITENED_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	render_target = SUNLIGHT_WHITENED_RENDER_TARGET

/atom/movable/screen/plane_master/sunlight_whitened/Initialize(mapload)
	. = ..()
	filters = list(
		filter(type="layer", render_source=SUNLIGHTING_RENDER_TARGET),
		filter(type="color", color=list(
			1, 1, 1, 0,
			0, 0, 0, 0,
			0, 0, 0, 0,
			0, 0, 0, 1)),
	)

/atom/movable/screen/plane_master/space_backdrop
	name = "space backdrop plane master"
	plane = PLANE_SPACE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/hud
	name = "hud plane master"
	plane = HUD_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/clickcatcher
	name = "clickcatcher plane master"
	plane = CLICKCATCHER_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/game_world_highest
	name = "highest game world plane master"
	plane = GAME_PLANE_HIGHEST
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/blackness
	name = "blackness plane master"
	plane = BLACKNESS_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/emissive
	name = "emissive plane master"
	plane = EMISSIVE_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/above_lighting
	name = "above lighting plane master"
	plane = ABOVE_LIGHTING_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/fullscreen
	name = "fullscreen plane master"
	plane = FULLSCREEN_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/above_hud
	name = "above hud plane master"
	plane = ABOVE_HUD_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/splashscreen
	name = "splashscreen plane master"
	plane = SPLASHSCREEN_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/balloon_chat
	name = "balloon chat plane master"
	plane = BALLOON_CHAT_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/point
	name = "point plane master"
	plane = POINT_PLANE
	appearance_flags = PLANE_MASTER

/atom/movable/screen/plane_master/lobby_menu
	name = "lobby menu plane master"
	plane = LOBBY_MENU_PLANE
	appearance_flags = PLANE_MASTER // TA EDIT END
