/turf/open/floor/rogue/dunes
	name = "sand"
	desc = "Its course and rough, and it gets everywhere."
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	icon_state = "dune1"
	footstep = FOOTSTEP_SAND
	//barefootstep = FOOTSTEP_SAND
	//clawfootstep = FOOTSTEP_SAND
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/dirtland.wav'
	smooth = SMOOTH_TRUE
	canSmoothWith = list(
						/turf/open/floor/rogue/grass,
						/turf/open/floor/rogue/desert_grass,
						/turf/open/floor/rogue/dirt,
						/turf/open/floor/rogue/dirt/road,
						/turf/open/floor/rogue/dirt/desert,
						/turf/open/floor/rogue/dirt/road/desert,
						/turf/open/floor/rogue/citybrick,
						/turf/open/floor/rogue/cobble,
						/turf/open/floor/rogue/cobblerock,
						/turf/open/floor/rogue/cobble/mossy,
						/turf/open/floor/rogue/grassred,
						/turf/open/floor/rogue/grassyel,
						/turf/open/floor/rogue/grasscold,
						/turf/open/floor/rogue/grassgrey,
						/turf/open/floor/rogue/grasspurple,
						/turf/open/floor/rogue/snowpatchy,
						/turf/open/floor/rogue/snow,
						/turf/open/floor/rogue/snowrough,)
	// slowdown = 1
	// neighborlay = "duneedge"
	track_prob = 10

/turf/open/floor/rogue/dunes/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/dunes/Initialize(mapload)
	. = ..()
	dir = pick(GLOB.cardinals)
	icon_state = "dune[rand(1,16)]"

/obj/effect/decal/duneedge
	name = ""
	desc = ""
	icon = 'modular_deserttown/icons/duneedge.dmi'
	icon_state = "duneedge"
	mouse_opacity = 0
	bake_to_loc = TRUE

/turf/open/floor/rogue/sandbrick
	icon_state = "sand-brick1"
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	footstep = FOOTSTEP_STONE
	barefootstep = FOOTSTEP_HARD_BAREFOOT
	clawfootstep = FOOTSTEP_HARD_CLAW
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/stoneland.wav'
	smooth = SMOOTH_MORE
	canSmoothWith = list(/turf/closed/mineral/rogue, /turf/closed/mineral, /turf/closed/wall/mineral/rogue/stonebrick, /turf/closed/wall/mineral/rogue/wood, /turf/closed/wall/mineral/rogue/wooddark, /turf/closed/wall/mineral/rogue/stone, /turf/closed/wall/mineral/rogue/stone/moss, /turf/open/floor/rogue/cobble, /turf/open/floor/rogue/dirt, /turf/open/floor/rogue/grass)
	track_prob = 5

/turf/open/floor/rogue/sandbrick/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/sandbrick/Initialize(mapload)
	dir = pick(GLOB.cardinals)
	. = ..()
	icon_state = "sand-brick[rand(1,4)]"

/turf/open/floor/rogue/citybrick
	icon_state = "city-brick1"
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	footstep = FOOTSTEP_STONE
	barefootstep = FOOTSTEP_HARD_BAREFOOT
	clawfootstep = FOOTSTEP_HARD_CLAW
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/stoneland.wav'
	smooth = SMOOTH_MORE
	canSmoothWith = list(/turf/closed/mineral/rogue, /turf/closed/mineral, /turf/closed/wall/mineral/rogue/stonebrick, /turf/closed/wall/mineral/rogue/wood, /turf/closed/wall/mineral/rogue/wooddark, /turf/closed/wall/mineral/rogue/stone, /turf/closed/wall/mineral/rogue/stone/moss, /turf/open/floor/rogue/cobble, /turf/open/floor/rogue/dirt, /turf/open/floor/rogue/grass)
	abstract_type = /turf/open/floor/rogue/citybrick
	track_prob = 3

/turf/open/floor/rogue/citybrick/Initialize(mapload)
	dir = pick(GLOB.cardinals)
	. = ..()

/turf/open/floor/rogue/citybrick/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/citybrick/citybrick1
	icon_state = "city-brick1-1"

/turf/open/floor/rogue/citybrick/citybrick1/Initialize(mapload)
	. = ..()
	icon_state = "city-brick1-[rand(1,4)]"


/turf/open/floor/rogue/citybrick/citybrick2
	icon_state = "city-brick2-1"

/turf/open/floor/rogue/citybrick/citybrick2/Initialize(mapload)
	. = ..()
	icon_state = "city-brick2-[rand(1,5)]"


/turf/open/floor/rogue/citybrick/citybrick3
	icon_state = "city-brick3-1" //this only has one variant


/turf/open/floor/rogue/citybrick/citybrick4
	icon_state = "city-brick4-1"

/turf/open/floor/rogue/citybrick/citybrick4/Initialize(mapload)
	. = ..()
	icon_state = "city-brick4-[rand(1,2)]"

/turf/open/floor/rogue/citybrick/citybrick5
	icon_state = "city-brick5-1"

/turf/open/floor/rogue/citybrick/citybrick5/Initialize(mapload)
	. = ..()
	icon_state = "city-brick5-[rand(1,2)]"


/turf/open/floor/rogue/citybrick/citybrick6
	icon_state = "city-brick6-1"

/turf/open/floor/rogue/citybrick/citybrick6/Initialize(mapload)
	. = ..()
	icon_state = "city-brick6-[rand(1,2)]"

/turf/open/floor/rogue/lightpath
	icon_state = "light-path1"
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	canSmoothWith = list(/turf/open/floor/rogue, /turf/closed/mineral, /turf/closed/wall/mineral)
	// slowdown = 0 //Could be due tweaking but turning it off for now for practical reasons
	footstep = FOOTSTEP_SAND
	//barefootstep = FOOTSTEP_SAND
	//clawfootstep = FOOTSTEP_SAND
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	smooth = SMOOTH_TRUE
	track_prob = 10

/turf/open/floor/rogue/lightpath/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/lightpath/Initialize(mapload)
	dir = pick(GLOB.cardinals)
	. = ..()
	icon_state = "light-path[rand(1,8)]"


/turf/open/floor/rogue/darkpath
	icon_state = "dark-path1"
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	canSmoothWith = list(/turf/open/floor/rogue, /turf/closed/mineral, /turf/closed/wall/mineral)
	slowdown = 0
	footstep = FOOTSTEP_SAND
	//barefootstep = FOOTSTEP_SAND
	//clawfootstep = FOOTSTEP_SAND
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	smooth = SMOOTH_TRUE
	track_prob = 10

/turf/open/floor/rogue/darkpath/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/darkpath/Initialize(mapload)
	dir = pick(GLOB.cardinals)
	. = ..()
	icon_state = "dark-path[rand(1,8)]"

/obj/effect/decal/desertgrassedge
	name = ""
	desc = ""
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	icon_state = "desertgrassedge"
	mouse_opacity = 0
	bake_to_loc = TRUE

/turf/open/floor/rogue/desert_grass
	parent_type = /turf/open/floor/rogue/grass
	name = "desert grass"
	desc = "Grass, barely."
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	icon_state = "desertgrass"
	layer = MID_TURF_LAYER
	footstep = FOOTSTEP_GRASS
	barefootstep = FOOTSTEP_SOFT_BAREFOOT
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	tiled_dirt = FALSE
	landsound = 'sound/foley/jumpland/grassland.wav'
	slowdown = 0
	smooth = SMOOTH_TRUE
	smooth_diag = TRUE
	canSmoothWith = list(
						/turf/open/floor/rogue/grass,
						/turf/open/floor/rogue/dunes,
						/turf/open/floor/rogue/dirt,
						/turf/open/floor/rogue/lightpath,
						/turf/open/floor/rogue/dirt/road,
						/turf/open/floor/rogue/dirt/desert,
						/turf/open/floor/rogue/dirt/road/desert,
						/turf/open/floor/rogue/citybrick,
						/turf/open/floor/rogue/grassred,
						/turf/open/floor/rogue/grassyel,
						/turf/open/floor/rogue/grasscold,
						/turf/open/floor/rogue/grassgrey,
						/turf/open/floor/rogue/grasspurple,
						/turf/open/floor/rogue/snowpatchy,
						/turf/open/floor/rogue/snow,
						/turf/open/floor/rogue/snowrough,
						/turf/open/floor/rogue/cobble,
						/turf/open/floor/rogue/cobblerock,
						/turf/open/floor/rogue/cobble/mossy,)
	neighborlay = "desertgrassedge"
	spread_chance = 15
	burn_power = 6
	track_prob = 15

/turf/open/floor/rogue/desert_grass/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/desert_grass/turf_destruction(damage_flag)
	. = ..()
	src.ChangeTurf(/turf/open/floor/rogue/dirt/desert, flags = CHANGETURF_INHERIT_AIR)

// Не участвует в сезонной смене травы (на случай других карт, кроме Desert Town)
/turf/open/floor/rogue/desert_grass/is_seasonally_exposed()
	return FALSE

// Мотыга, плуг и деревья ставят обычную dirt - подменяем на пустынную
/turf/open/floor/rogue/desert_grass/ChangeTurf(path, list/new_baseturfs, flags)
	if(path == /turf/open/floor/rogue/dirt)
		path = /turf/open/floor/rogue/dirt/desert
	return ..()

/turf/open/floor/rogue/desert_grass/nospawn

/turf/open/floor/rogue/dirt/desert
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	track_prob = 15

/turf/open/floor/rogue/dirt/desert/nospawn

/turf/open/floor/rogue/dirt/road/desert
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	track_prob = 15

/turf/open/floor/rogue/grass/desert
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	track_prob = 15

///.

/turf/open/floor/rogue/deserttile
	icon_state = "tiledrab"
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	footstep = FOOTSTEP_STONE
	barefootstep = FOOTSTEP_HARD_BAREFOOT
	clawfootstep = FOOTSTEP_HARD_CLAW
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/stoneland.wav'
	smooth = SMOOTH_MORE
	canSmoothWith = list(/turf/closed/mineral/rogue, /turf/closed/mineral, /turf/closed/wall/mineral/rogue/stonebrick, /turf/closed/wall/mineral/rogue/wood, /turf/closed/wall/mineral/rogue/wooddark, /turf/closed/wall/mineral/rogue/stone, /turf/closed/wall/mineral/rogue/stone/moss, /turf/open/floor/rogue/cobble, /turf/open/floor/rogue/dirt, /turf/open/floor/rogue/grass)
	abstract_type = /turf/open/floor/rogue/deserttile
	track_prob = 3

// FIX: Added explicit 'cardinal_smooth' override so SMOOTH_MORE logic does not break the icon
/turf/open/floor/rogue/deserttile/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/naturalstone/sandstone
	name = "rough sandstone ground"
	desc = "Rough sandstone that's been exposed to the air either through erosion or the swing of a pickaxe. Dust wisps through the cracks."
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	smooth = SMOOTH_MORE
	canSmoothWith = list(/turf/open/floor/rogue,
						/turf/closed/mineral,
						/turf/closed/wall/mineral)
	track_prob = 10

/turf/open/floor/rogue/deserttempletile
	icon_state = "temple_floor"
	icon = 'modular_deserttown/icons/temple.dmi'
	footstep = FOOTSTEP_STONE
	barefootstep = FOOTSTEP_HARD_BAREFOOT
	clawfootstep = FOOTSTEP_HARD_CLAW
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/stoneland.wav'
	smooth = SMOOTH_MORE
	canSmoothWith = list(/turf/closed/mineral/rogue, /turf/closed/mineral, /turf/closed/wall/mineral/rogue/stonebrick, /turf/closed/wall/mineral/rogue/wood, /turf/closed/wall/mineral/rogue/wooddark, /turf/closed/wall/mineral/rogue/stone, /turf/closed/wall/mineral/rogue/stone/moss, /turf/open/floor/rogue/cobble, /turf/open/floor/rogue/dirt, /turf/open/floor/rogue/grass)
	damage_deflection = 10
	max_integrity = 1000
	break_sound = 'sound/combat/hits/onstone/stonedeath.ogg'
	attacked_sound = list('sound/combat/hits/onstone/wallhit.ogg', 'sound/combat/hits/onstone/wallhit2.ogg', 'sound/combat/hits/onstone/wallhit3.ogg')
	abstract_type = /turf/open/floor/rogue/deserttempletile
	track_prob = 10

/turf/open/floor/rogue/deserttempletile/stair
	icon_state = "temple_stairs"

/turf/open/floor/rogue/deserttempletile/stairinside
	icon_state = "temple_stairs_inner"

/turf/open/floor/rogue/deserttempletile/stairoutside
	icon_state = "temple_stairs_outer"

/turf/open/floor/rogue/deserttempletile/stairend
	icon_state = "temple_stairs_end"

/turf/open/floor/rogue/deserttempletile/stairendflipped
	icon_state = "temple_stairs_end_flipped"

/turf/open/floor/rogue/deserttempletile/border
	icon_state = "temple_border"

/obj/effect/decal/deserttemplehole
	icon = 'modular_deserttown/icons/temple.dmi'
	icon_state = "temp_floor_hole"
	anchored = TRUE

/obj/effect/decal/deserttempleedge
	icon = 'modular_deserttown/icons/temple.dmi'
	icon_state = "temp_floor_edge"
	anchored = TRUE

/turf/open/floor/rogue/crimsondunes
	name = "sand"
	desc = "Its course and rough, and it gets everywhere."
	icon = 'modular_deserttown/icons/desertfloor.dmi'
	icon_state = "crimsondune1"
	footstep = FOOTSTEP_SAND
	//barefootstep = FOOTSTEP_SAND
	//clawfootstep = FOOTSTEP_SAND
	heavyfootstep = FOOTSTEP_GENERIC_HEAVY
	landsound = 'sound/foley/jumpland/dirtland.wav'
	smooth = SMOOTH_TRUE
	canSmoothWith = list(
						/turf/open/floor/rogue/grass,
						/turf/open/floor/rogue/desert_grass,
						/turf/open/floor/rogue/dirt,
						/turf/open/floor/rogue/dirt/road,
						/turf/open/floor/rogue/dirt/desert,
						/turf/open/floor/rogue/dirt/road/desert,
						/turf/open/floor/rogue/citybrick,
						/turf/open/floor/rogue/cobble,
						/turf/open/floor/rogue/cobblerock,
						/turf/open/floor/rogue/cobble/mossy,
						/turf/open/floor/rogue/grassred,
						/turf/open/floor/rogue/grassyel,
						/turf/open/floor/rogue/grasscold,
						/turf/open/floor/rogue/grassgrey,
						/turf/open/floor/rogue/grasspurple,
						/turf/open/floor/rogue/snowpatchy,
						/turf/open/floor/rogue/snow,
						/turf/open/floor/rogue/snowrough,)
	// slowdown = 1
	// neighborlay = "duneedge"
	track_prob = 10

/turf/open/floor/rogue/crimsondunes/cardinal_smooth(adjacencies)
	roguesmooth(adjacencies)

/turf/open/floor/rogue/crimsondunes/Initialize(mapload)
	. = ..()
	dir = pick(GLOB.cardinals)
	icon_state = "crimsondune[rand(1,16)]"

/turf/open/water/swamp/crimson
	name = "crimson water"
	desc = "The water has a red tint, how strange."
	water_color = "#7c1c1c"
	freeze_type = null


/turf/open/water/swamp/crimson/Initialize(mapload)
	icon_state = "dirt"
	dir = pick(GLOB.cardinals)
	water_color = pick("#7c1c1c")
	.	= ..()

/turf/open/water/swamp/crimson/nofish
	fishing_datum = null

