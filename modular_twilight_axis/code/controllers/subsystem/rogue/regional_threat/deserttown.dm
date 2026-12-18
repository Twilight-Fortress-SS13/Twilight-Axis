/proc/setup_deserttown_economy()
	var/list/desert_regions = build_deserttown_economic_regions()
	if(!GLOB.economic_regions)
		GLOB.economic_regions = list()
	GLOB.economic_regions.Cut()
	for(var/region_id in desert_regions)
		GLOB.economic_regions[region_id] = desert_regions[region_id]
	log_world("DesertTown economy: Loaded [GLOB.economic_regions.len] Al-Ashur economic regions.")

/proc/build_deserttown_economic_regions()
	var/list/regions = list()
	var/datum/economic_region/oasis = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_OASIS,
		"Al-Ashur Oasis",
		"The inner oasis feeds the court, the bazaar and the bathhouses. It exports staples, poultry and civic luxuries, but it constantly hungers for worked metal, cloth, lumber, fish and temple-grade reagents.",
		/datum/trade_subroute/al_ashur_oasis,
		/datum/region_type/al_ashur_oasis,
		list(TRADE_GOOD_GRAIN, TRADE_GOOD_RICE),
		list(
			TRADE_GOOD_GRAIN = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_RICE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_POULTRY = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_EGG = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_CHEESE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_BUTTER = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_RABBIT = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_ONION = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/perfume/jasmine,
			/obj/item/soap/citrus,
			/obj/item/reagent_containers/food/snacks/rogue/tangerinebiscuit,
		)
	)
	regions[oasis.region_id] = oasis

	var/datum/economic_region/caravan = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_CARAVAN_ROAD,
		"Al-Ashur Caravan Road",
		"The road between the oasis, the western sea lanes and Zybantian hinterlands lives on guarded caravans. It exports salt, hides, pack goods and rough food, but blockades here bite the whole city.",
		/datum/trade_subroute/al_ashur_caravan,
		/datum/region_type/al_ashur_caravan,
		list(TRADE_GOOD_SALT, TRADE_GOOD_HIDE),
		list(
			TRADE_GOOD_SALT = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_HIDE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_CURED_LEATHER = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_MEAT = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_FUR = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_FIBERS = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_WOOD = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/reagent_containers/glass/bottle/rogue/spicedwine,
			/obj/item/perfume/frankincense,
			/obj/item/soap/coffee,
		)
	)
	regions[caravan.region_id] = caravan

	var/datum/economic_region/spice = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_SPICE_DUNES,
		"Spice Dunes",
		"The spice dunes are the prize that set the Sultan against the sheikhs. Their plantations, drying tents and guarded wells send herbs, silk and glass into the bazaar, but demand food, armed protection and refined tools.",
		/datum/trade_subroute/al_ashur_spice,
		/datum/region_type/al_ashur_spice,
		list(TRADE_GOOD_SILK, TRADE_GOOD_GLASS_BATCH),
		list(
			TRADE_GOOD_SILK = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_GLASS_BATCH = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_CALENDULA = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_POPPY = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_DENDOR_ESSENCE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_CLAY = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/perfume/cinnamon,
			/obj/item/perfume/sandalwood,
			/obj/item/perfume/myrrh,
		)
	)
	regions[spice.region_id] = spice

	var/datum/economic_region/giza = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_GIZA_ROUTE,
		"Giza Route",
		"The southern road binds Al-Ashur to Giza, the Zybantian fields and the imperial coast. It keeps the city fed, but relies on Ashurian salt, leather, glass and escorts.",
		/datum/trade_subroute/al_ashur_giza,
		/datum/region_type/al_ashur_giza,
		list(TRADE_GOOD_CLOTH, TRADE_GOOD_GRAIN),
		list(
			TRADE_GOOD_CLOTH = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_GRAIN = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_RICE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_FIBERS = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_CABBAGE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_CARROT = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_TURNIP = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/reagent_containers/glass/bottle/rogue/beer/aavnrrice,
			/obj/item/reagent_containers/food/snacks/rogue/biscuit,
			/obj/item/soap/rosa,
		)
	)
	regions[giza.region_id] = giza

	var/datum/economic_region/ruins = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_SUNKEN_RUINS,
		"Sunken Ashurian Ruins",
		"Old Ashurian ruins and desert mines yield stone, ores, coal, clay and relic metals. Their camps consume food, cloth and medicine, and their roads are easiest for raiders and dead things to sever.",
		/datum/trade_subroute/al_ashur_ruins,
		/datum/region_type/al_ashur_ruins,
		list(TRADE_GOOD_IRON_ORE, TRADE_GOOD_COAL),
		list(
			TRADE_GOOD_IRON_ORE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_COAL = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_CINNABAR = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_GOLD_ORE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_SILVER_ORE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_GLASS_BATCH = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/candle/gold,
			/obj/item/candle/silver,
			/obj/item/perfume/myrrh,
		)
	)
	regions[ruins.region_id] = ruins

	var/datum/economic_region/deep_west = deserttown_make_economic_region(
		TRADE_REGION_AL_ASHUR_DEEP_WEST,
		"Deep Western Dunes",
		"The deep western reaches of the desert are battered by sandstorms and prowled by raiders. Mineral wealth hides beneath the sands, but the route demands armed escorts, food and medicine.",
		/datum/trade_subroute/al_ashur_deep_west,
		/datum/region_type/al_ashur_deep_west,
		list(TRADE_GOOD_COPPER_ORE, TRADE_GOOD_TIN_ORE),
		list(
			TRADE_GOOD_COPPER_ORE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_TIN_ORE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_STONE = ESTATE_GOOD_REGULAR,
			TRADE_GOOD_GOLD_ORE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_SILVER_ORE = ESTATE_GOOD_OCCASIONAL,
			TRADE_GOOD_HIDE = ESTATE_GOOD_OCCASIONAL,
		),
		list(
			/obj/item/perfume/frankincense,
			/obj/item/reagent_containers/food/snacks/rogue/meat/coppiette,
			/obj/item/candle/skull,
		)
	)
	regions[deep_west.region_id] = deep_west

	return regions

/proc/deserttown_make_economic_region(region_id, name, description, subroute, region_type, list/tribute_goods, list/estate_goods, list/gifts)
	var/datum/economic_region/region = new /datum/economic_region()
	region.region_id = region_id
	region.name = name
	region.description = description
	region.subroute = subroute
	region.threat_region_id = get_subroute_threat_region(subroute)
	region.associated_marker_id = "[region_id]_blockade"
	region.region_types = list()
	region.region_types[region_type] = REGION_SIZE_MEDIUM
	if(length(tribute_goods))
		region.tribute_goods = tribute_goods
	if(length(estate_goods))
		region.estate_goods = estate_goods
	if(length(gifts))
		region.gifts = gifts
	region.build_trade_lists()
	return region

/datum/trade_route/al_ashur_near
	name = "Al-Ashur Dunes"
	threat_region_id = THREAT_REGION_DESERT_NEAR

/datum/trade_route/al_ashur_deep
	name = "The Deep Dunes"
	threat_region_id = THREAT_REGION_DESERT_DEEP

/datum/trade_route/al_ashur_deep_west
	name = "Deep Western Dunes"
	threat_region_id = THREAT_REGION_DESERT_DEEP_WEST

/datum/trade_subroute/al_ashur_oasis
	name = "Al-Ashur Oasis"
	route = /datum/trade_route/al_ashur_near

/datum/region_type/al_ashur_oasis
	name = "Al-Ashur Oasis"
	description = "Sultan's granaries, city baths and palm-fed wards"
	produces = list(
		TRADE_GOOD_GRAIN = TG_VOLUME_MASS,
		TRADE_GOOD_RICE = TG_VOLUME_STANDARD,
		TRADE_GOOD_OATS = TG_VOLUME_STANDARD,
		TRADE_GOOD_POULTRY = TG_VOLUME_STANDARD,
		TRADE_GOOD_RABBIT = TG_VOLUME_STANDARD,
		TRADE_GOOD_EGG = TG_VOLUME_BULK,
		TRADE_GOOD_BUTTER = TG_VOLUME_STANDARD,
		TRADE_GOOD_CHEESE = TG_VOLUME_STANDARD,
		TRADE_GOOD_ONION = TG_VOLUME_STANDARD,
		TRADE_GOOD_CARROT = TG_VOLUME_STANDARD,
		TRADE_GOOD_TURNIP = TG_VOLUME_STANDARD,
	)
	demands = list(
		TRADE_GOOD_STEEL_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_IRON_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_CLOTH = TG_VOLUME_BULK,
		TRADE_GOOD_SILK = TG_VOLUME_MODEST,
		TRADE_GOOD_WOOD = TG_VOLUME_MASS,
		TRADE_GOOD_FISH_FILET = TG_VOLUME_HEAVY,
		TRADE_GOOD_SALT = TG_VOLUME_STANDARD,
		TRADE_GOOD_GLASS_BATCH = TG_VOLUME_LOW,
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
		TRADE_GOOD_POPPY = TG_VOLUME_MODEST,
	)
	request_kinds = list(
		/datum/request_kind/potions,
		/datum/request_kind/arms,
		/datum/request_kind/light_armor,
		/datum/request_kind/finery,
		/datum/request_kind/jewelry,
		/datum/request_kind/enchantment_scrolls,
	)

/datum/trade_subroute/al_ashur_caravan
	name = "Al-Ashur Caravan Road"
	route = /datum/trade_route/al_ashur_near

/datum/region_type/al_ashur_caravan
	name = "Al-Ashur Caravan Road"
	description = "Taxed wells, caravanserais and guarded trade roads"
	produces = list(
		TRADE_GOOD_SALT = TG_VOLUME_BULK,
		TRADE_GOOD_HIDE = TG_VOLUME_STANDARD,
		TRADE_GOOD_FUR = TG_VOLUME_STANDARD,
		TRADE_GOOD_CURED_LEATHER = TG_VOLUME_STANDARD,
		TRADE_GOOD_FIBERS = TG_VOLUME_HEAVY,
		TRADE_GOOD_WOOD = TG_VOLUME_STAPLE,
		TRADE_GOOD_MEAT = TG_VOLUME_BULK,
		TRADE_GOOD_RABBIT = TG_VOLUME_STANDARD,
	)
	demands = list(
		TRADE_GOOD_IRON_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_STEEL_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_CLOTH = TG_VOLUME_BULK,
		TRADE_GOOD_GRAIN = TG_VOLUME_BULK,
		TRADE_GOOD_RICE = TG_VOLUME_BULK,
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
		TRADE_GOOD_FISH_FILET = TG_VOLUME_HEAVY,
		TRADE_GOOD_GLASS_BATCH = TG_VOLUME_LOW,
	)
	request_kinds = list(
		/datum/request_kind/potions,
		/datum/request_kind/arms,
		/datum/request_kind/light_armor,
	)

/datum/trade_subroute/al_ashur_spice
	name = "Spice Dunes"
	route = /datum/trade_route/al_ashur_near

/datum/region_type/al_ashur_spice
	name = "Spice Dunes"
	description = "Sheikh-held spice pans and perfumed desert estates"
	produces = list(
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
		TRADE_GOOD_POPPY = TG_VOLUME_MODEST,
		TRADE_GOOD_DENDOR_ESSENCE = TG_VOLUME_MODEST,
		TRADE_GOOD_VISCERA = TG_VOLUME_MODEST,
		TRADE_GOOD_SILK = TG_VOLUME_MODEST,
		TRADE_GOOD_GLASS_BATCH = TG_VOLUME_MODEST,
		TRADE_GOOD_CLAY = TG_VOLUME_STAPLE,
	)
	demands = list(
		TRADE_GOOD_GRAIN = TG_VOLUME_BULK,
		TRADE_GOOD_RICE = TG_VOLUME_BULK,
		TRADE_GOOD_MEAT = TG_VOLUME_BULK,
		TRADE_GOOD_CLOTH = TG_VOLUME_BULK,
		TRADE_GOOD_IRON_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_STEEL_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_CURED_LEATHER = TG_VOLUME_MODEST,
		TRADE_GOOD_WOOD = TG_VOLUME_MASS,
	)
	request_kinds = list(
		/datum/request_kind/potions,
		/datum/request_kind/finery,
		/datum/request_kind/jewelry,
		/datum/request_kind/artificery,
		/datum/request_kind/enchantment_scrolls,
	)

/datum/trade_subroute/al_ashur_giza
	name = "Giza Route"
	route = /datum/trade_route/al_ashur_near

/datum/region_type/al_ashur_giza
	name = "Giza Route"
	description = "Southern grain roads and Zybantian caravan tolls"
	produces = list(
		TRADE_GOOD_GRAIN = TG_VOLUME_MASS,
		TRADE_GOOD_RICE = TG_VOLUME_STANDARD,
		TRADE_GOOD_OATS = TG_VOLUME_STANDARD,
		TRADE_GOOD_CABBAGE = TG_VOLUME_STANDARD,
		TRADE_GOOD_ONION = TG_VOLUME_STANDARD,
		TRADE_GOOD_CARROT = TG_VOLUME_STANDARD,
		TRADE_GOOD_TURNIP = TG_VOLUME_STANDARD,
		TRADE_GOOD_CLOTH = TG_VOLUME_HEAVY,
		TRADE_GOOD_FIBERS = TG_VOLUME_HEAVY,
	)
	demands = list(
		TRADE_GOOD_SALT = TG_VOLUME_STANDARD,
		TRADE_GOOD_HIDE = TG_VOLUME_MODEST,
		TRADE_GOOD_CURED_LEATHER = TG_VOLUME_MODEST,
		TRADE_GOOD_IRON_INGOT = TG_VOLUME_STANDARD,
		TRADE_GOOD_GLASS_BATCH = TG_VOLUME_LOW,
		TRADE_GOOD_FISH_FILET = TG_VOLUME_HEAVY,
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
	)
	request_kinds = list(
		/datum/request_kind/arms,
		/datum/request_kind/light_armor,
		/datum/request_kind/finery,
		/datum/request_kind/potions,
	)

/datum/trade_subroute/al_ashur_ruins
	name = "Sunken Ashurian Ruins"
	route = /datum/trade_route/al_ashur_deep

/datum/region_type/al_ashur_ruins
	name = "Sunken Ashurian Ruins"
	description = "Buried quarries, dead cities and cursed dig sites"
	produces = list(
		TRADE_GOOD_IRON_ORE = TG_VOLUME_HEAVY,
		TRADE_GOOD_COPPER_ORE = TG_VOLUME_BULK,
		TRADE_GOOD_TIN_ORE = TG_VOLUME_BULK,
		TRADE_GOOD_COAL = TG_VOLUME_HEAVY,
		TRADE_GOOD_STONE = TG_VOLUME_STAPLE,
		TRADE_GOOD_CLAY = TG_VOLUME_STAPLE,
		TRADE_GOOD_CINNABAR = TG_VOLUME_STANDARD,
		TRADE_GOOD_GOLD_ORE = TG_VOLUME_STANDARD,
		TRADE_GOOD_SILVER_ORE = TG_VOLUME_STANDARD,
		TRADE_GOOD_GLASS_BATCH = TG_VOLUME_MODEST,
	)
	demands = list(
		TRADE_GOOD_GRAIN = TG_VOLUME_BULK,
		TRADE_GOOD_RICE = TG_VOLUME_BULK,
		TRADE_GOOD_MEAT = TG_VOLUME_BULK,
		TRADE_GOOD_CLOTH = TG_VOLUME_BULK,
		TRADE_GOOD_CURED_LEATHER = TG_VOLUME_MODEST,
		TRADE_GOOD_SALT = TG_VOLUME_STANDARD,
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
		TRADE_GOOD_POPPY = TG_VOLUME_MODEST,
	)
	request_kinds = list(
		/datum/request_kind/artificery,
		/datum/request_kind/artificed_panoply,
		/datum/request_kind/prosthetics,
		/datum/request_kind/hunt_trophies,
		/datum/request_kind/enchantment_scrolls,
	)

/datum/trade_subroute/al_ashur_deep_west
	name = "Deep Western Dunes"
	route = /datum/trade_route/al_ashur_deep_west

/datum/region_type/al_ashur_deep_west
	name = "Deep Western Dunes"
	description = "Windswept dunes, raider camps and buried tombs"
	produces = list(
		TRADE_GOOD_IRON_ORE = TG_VOLUME_HEAVY,
		TRADE_GOOD_COPPER_ORE = TG_VOLUME_BULK,
		TRADE_GOOD_TIN_ORE = TG_VOLUME_BULK,
		TRADE_GOOD_COAL = TG_VOLUME_HEAVY,
		TRADE_GOOD_STONE = TG_VOLUME_STAPLE,
		TRADE_GOOD_CLAY = TG_VOLUME_STAPLE,
		TRADE_GOOD_GOLD_ORE = TG_VOLUME_STANDARD,
		TRADE_GOOD_SILVER_ORE = TG_VOLUME_STANDARD,
		TRADE_GOOD_HIDE = TG_VOLUME_STANDARD,
	)
	demands = list(
		TRADE_GOOD_GRAIN = TG_VOLUME_BULK,
		TRADE_GOOD_RICE = TG_VOLUME_BULK,
		TRADE_GOOD_MEAT = TG_VOLUME_BULK,
		TRADE_GOOD_CLOTH = TG_VOLUME_BULK,
		TRADE_GOOD_CURED_LEATHER = TG_VOLUME_MODEST,
		TRADE_GOOD_SALT = TG_VOLUME_STANDARD,
		TRADE_GOOD_CALENDULA = TG_VOLUME_MODEST,
		TRADE_GOOD_POPPY = TG_VOLUME_MODEST,
		TRADE_GOOD_WOOD = TG_VOLUME_MASS,
	)
	request_kinds = list(
		/datum/request_kind/arms,
		/datum/request_kind/light_armor,
		/datum/request_kind/artificery,
		/datum/request_kind/potions,
		/datum/request_kind/hunt_trophies,
	)

/datum/threat_region/al_ashur_oasis
	region_name = THREAT_REGION_AL_ASHUR_OASIS
	latent_ambush = 175
	min_ambush = 0
	max_ambush = 350
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_SAFE_REGION
	lowpop_tick = 350 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 350 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_HIGHWAYMAN = 35,
		QUEST_FACTION_WILD_BEAST = 25,
		QUEST_FACTION_MADMAN = 40,
	)
	tp_budget_multiplier = 0.75
	allowed_quest_types = list(QUEST_KILL_EASY, QUEST_CLEAR_OUT, QUEST_COURIER, QUEST_RETRIEVAL, QUEST_RECOVERY)
	kill_target_floor = 2
	evergreen_target = 2

/datum/threat_region/al_ashur_caravan_road
	region_name = THREAT_REGION_AL_ASHUR_CARAVAN_ROAD
	latent_ambush = 300
	min_ambush = 0
	max_ambush = 650
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 600 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 600 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_HIGHWAYMAN = 60,
		QUEST_FACTION_WILD_BEAST = 25,
		QUEST_FACTION_MADMAN = 15,
	)
	tp_budget_multiplier = 0.95
	allowed_quest_types = list(QUEST_KILL_EASY, QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_COURIER, QUEST_RETRIEVAL, QUEST_RECOVERY)
	kill_target_floor = 3
	evergreen_target = 2

/datum/threat_region/desert_near
	parent_type = /datum/threat_region/al_ashur_caravan_road
	region_name = THREAT_REGION_DESERT_NEAR

/datum/threat_region/al_ashur_spice_dunes
	region_name = THREAT_REGION_AL_ASHUR_SPICE_DUNES
	latent_ambush = 375
	min_ambush = 0
	max_ambush = 800
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 750 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 750 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_HIGHWAYMAN = 55,
		QUEST_FACTION_WILD_BEAST = 20,
		QUEST_FACTION_TARICHEA_DEADITE = 15,
		QUEST_FACTION_MADMAN = 10,
	)
	tp_budget_multiplier = 1.05
	allowed_quest_types = list(QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_COURIER, QUEST_RETRIEVAL, QUEST_RECOVERY)
	kill_target_floor = 3
	evergreen_target = 2

/datum/threat_region/al_ashur_deep_dunes
	region_name = THREAT_REGION_AL_ASHUR_DEEP_DUNES
	latent_ambush = 450
	min_ambush = 0
	max_ambush = 1000
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 950 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 950 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_HIGHWAYMAN = 30,
		QUEST_FACTION_WILD_BEAST = 25,
		QUEST_FACTION_TARICHEA_DEADITE = 25,
		QUEST_FACTION_GREAT_BEAST = 20,
	)
	tp_budget_multiplier = 1.20
	allowed_quest_types = list(QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_COURIER, QUEST_RETRIEVAL, QUEST_RECOVERY)
	kill_target_floor = 3
	evergreen_target = 2

/datum/threat_region/desert_deep
	parent_type = /datum/threat_region/al_ashur_deep_dunes
	region_name = THREAT_REGION_DESERT_DEEP

/datum/threat_region/desert_deep_west
	parent_type = /datum/threat_region/al_ashur_deep_dunes
	region_name = THREAT_REGION_DESERT_DEEP_WEST

/datum/threat_region/crimson_dunes
	parent_type = /datum/threat_region/al_ashur_deep_dunes
	region_name = THREAT_REGION_CRIMSON_DUNES

/datum/threat_region/al_ashur_sunken_ruins
	region_name = THREAT_REGION_AL_ASHUR_SUNKEN_RUINS
	latent_ambush = 400
	min_ambush = 0
	max_ambush = 900
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 850 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 850 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_TARICHEA_DEADITE = 45,
		QUEST_FACTION_HIGHWAYMAN = 20,
		QUEST_FACTION_GREAT_BEAST = 20,
		QUEST_FACTION_MADMAN = 15,
	)
	tp_budget_multiplier = 1.15
	allowed_quest_types = list(QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_COURIER, QUEST_RETRIEVAL, QUEST_RECOVERY)
	kill_target_floor = 3
	evergreen_target = 2

/datum/threat_region/desertdark
	region_name = THREAT_REGION_DESERTDARK
	latent_ambush = 600
	min_ambush = 400
	max_ambush = 1200
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 1200 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 1200 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_MIRESPIDER = 30,
		QUEST_FACTION_TARICHEA_DEADITE = 25,
		QUEST_FACTION_GREAT_BEAST = 25,
		QUEST_FACTION_DROW = 20,
	)
	tp_budget_multiplier = 1.5
	allowed_quest_types = list(QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_RECOVERY)
	kill_target_floor = 2

/datum/threat_region/desertdark_deep
	region_name = THREAT_REGION_DESERTDARK_DEEP
	latent_ambush = 800
	min_ambush = 600
	max_ambush = 1500
	fixed_ambush = FALSE
	ambush_budget_pct = AMBUSH_BUDGET_PCT_REGULAR
	lowpop_tick = 1500 * THREAT_LOWPOP_TICK_RATE
	highpop_tick = 1500 * THREAT_HIGHPOP_TICK_RATE
	faction_weights = list(
		QUEST_FACTION_MIRESPIDER = 20,
		QUEST_FACTION_TARICHEA_DEADITE = 30,
		QUEST_FACTION_GREAT_BEAST = 20,
		QUEST_FACTION_DROW = 30,
	)
	tp_budget_multiplier = 1.75
	allowed_quest_types = list(QUEST_CLEAR_OUT, QUEST_RAID, QUEST_BOUNTY, QUEST_RECOVERY)
	kill_target_floor = 3

