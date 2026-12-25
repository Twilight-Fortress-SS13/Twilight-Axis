#define SKY_BLOCKED 0
#define SKY_VISIBLE 1
#define SKY_VISIBLE_BORDER 2

#define WEATHER_RAIN "weather_rain"
#define WEATHER_SNOW "weather_snow"
#define WEATHER_BLOODRAIN "weather_blood"
#define WEATHER_LEAVES "weather_leaves"
#define WEATHER_SAKURA "weather_sakura"

GLOBAL_LIST_EMPTY(weather_act_upon_list)

/// Weather immunities, also protect mobs inside them.
#define TRAIT_SNOWSTORM_IMMUNE "snowstorm_immune"
#define TRAIT_WEATHER_IMMUNE "weather_immune" //Immune to ALL weather effects.
#define TRAIT_RAINSTORM_IMMUNE "rainstorm_immune"

#define SUNLIGHT_DARK_MATRIX \
	list						\
	(						\
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 1			\
	)

/// Blur radius (px) on the sunlight plane master - the GPU-side sun falloff.
#define SUNLIGHT_MASK_BLUR_SIZE 8 // TA EDIT
