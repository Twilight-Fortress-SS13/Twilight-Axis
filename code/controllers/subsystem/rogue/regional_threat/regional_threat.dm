GLOBAL_LIST_INIT(threat_region_templates, list(
	// Dunworld
	THREAT_REGION_AZURE_BASIN = /datum/threat_region/azure_basin,
	THREAT_REGION_AZURE_GROVE = /datum/threat_region/azure_grove,
	THREAT_REGION_TERRORBOG = /datum/threat_region/terrorbog,
	THREAT_REGION_AZUREAN_COAST = /datum/threat_region/azure_coast,
	THREAT_REGION_MOUNT_DECAP = /datum/threat_region/mount_decap,
	THREAT_REGION_UNDERDARK = /datum/threat_region/underdark,

	// Rockhill
	THREAT_REGION_ROCKHILL_BASIN = /datum/threat_region/rockhill_basin,
	THREAT_REGION_ROCKHILL_BOG_NORTH = /datum/threat_region/rockhill_bog_north,
	THREAT_REGION_ROCKHILL_BOG_WEST = /datum/threat_region/rockhill_bog_west,
	THREAT_REGION_ROCKHILL_BOG_SOUTH = /datum/threat_region/rockhill_bog_south,
	THREAT_REGION_ROCKHILL_BOG_SUNKMIRE = /datum/threat_region/rockhill_bog_sunkmire,
	THREAT_REGION_ROCKHILL_WOODS_NORTH = /datum/threat_region/rockhill_woods_north,
	THREAT_REGION_ROCKHILL_WOODS_SOUTH = /datum/threat_region/rockhill_woods_south,

	// Deserttown / Al-Ashur
	THREAT_REGION_DESERT_NEAR = /datum/threat_region/desert_near,
	THREAT_REGION_DESERT_DEEP = /datum/threat_region/desert_deep,
	THREAT_REGION_DESERT_DEEP_WEST = /datum/threat_region/desert_deep_west,
	THREAT_REGION_CRIMSON_DUNES = /datum/threat_region/crimson_dunes,
	THREAT_REGION_AL_ASHUR_OASIS = /datum/threat_region/al_ashur_oasis,
	THREAT_REGION_AL_ASHUR_CARAVAN_ROAD = /datum/threat_region/al_ashur_caravan_road,
	THREAT_REGION_AL_ASHUR_SPICE_DUNES = /datum/threat_region/al_ashur_spice_dunes,
	THREAT_REGION_AL_ASHUR_DEEP_DUNES = /datum/threat_region/al_ashur_deep_dunes,
	THREAT_REGION_AL_ASHUR_SUNKEN_RUINS = /datum/threat_region/al_ashur_sunken_ruins,
	THREAT_REGION_DESERTDARK = /datum/threat_region/desertdark,
	THREAT_REGION_DESERTDARK_DEEP = /datum/threat_region/desertdark_deep
))

// Subsystem meant to handle regional threat level

SUBSYSTEM_DEF(regionthreat)
	name = "Regional Threat"
	wait = 30 MINUTES
	flags = SS_KEEP_TIMING | SS_BACKGROUND
	runlevels = RUNLEVEL_GAME
	// Regions are loaded from the active map_adjustment template in on_map_ready().
	var/list/threat_regions = list() // TA EDIT

/datum/controller/subsystem/regionthreat/fire(resumed)
	var/player_count = (SSeconomy && SSeconomy.simulated_player_scalar > 0) ? SSeconomy.simulated_player_scalar : GLOB.player_list.len
	var/ishighpop = player_count >= LOWPOP_THRESHOLD
	var/growth_mult = get_threat_growth_pct() / 100
	for(var/T in threat_regions)
		var/datum/threat_region/TR = T
		if(ishighpop)
			TR.increase_latent_ambush(TR.highpop_tick * growth_mult)
		else
			TR.increase_latent_ambush(TR.lowpop_tick * growth_mult)

/datum/controller/subsystem/regionthreat/proc/get_threat_growth_pct()
	if(!SStreasury.find_jawbank_for_fund_id("crown"))
		return 100
	var/artifact_count = length(get_vault_artifacts("crown"))
	return max(THREAT_GROWTH_BASE_PCT - artifact_count * THREAT_GROWTH_ARTIFACT_CUT_PCT, THREAT_GROWTH_MIN_PCT)

/datum/controller/subsystem/regionthreat/proc/reduce_highest_threat(bands)
	var/datum/threat_region/highest
	for(var/datum/threat_region/region as anything in threat_regions)
		if(region.fixed_ambush || region.latent_ambush <= region.min_ambush)
			continue
		if(!highest || region.get_threat_weight() > highest.get_threat_weight())
			highest = region
	highest?.reduce_latent_ambush(bands * THREAT_POINTS_PER_BAND)

/datum/controller/subsystem/regionthreat/proc/get_region(region_name)
	for(var/T in threat_regions)
		var/datum/threat_region/TR = T
		if(TR.region_name == region_name)
			return TR

	return null

/// Weighted pick of a region that allows the given quest type, weighted by fill ratio.
/// Regions with more relative threat are picked more often, so as adventurers clear a
/// region its quest share naturally drops. Returns null if no region allows the type.
/datum/controller/subsystem/regionthreat/proc/pick_region_for_quest(quest_type)
	var/list/weights = list()

	for(var/T in threat_regions)
		var/datum/threat_region/TR = T
		if(!TR.allows_quest_type(quest_type))
			continue
		// Threat level is 0 to 1, but pickweight only works with whole numbers, so scale it to 0 to 100.
		var/weight = round(TR.get_threat_weight() * 100)
		if(weight <= 0)
			continue

		weights[TR] = weight

	if(!length(weights))
		// No allowed region has any threat right now, so pick between them evenly.
		for(var/T in threat_regions)
			var/datum/threat_region/TR = T
			if(TR.allows_quest_type(quest_type))
				weights[TR] = 1

		if(!length(weights))
			return null

	return pickweight(weights)

/datum/threat_region_display
	var/region_name
	var/danger_level
	var/danger_color
	var/list/ic_description = list()
	var/can_be_cleared = FALSE // TA EDIT

/datum/controller/subsystem/regionthreat/proc/get_threat_regions_for_display()
	var/list/threat_region_displays = list()

	for(var/T in threat_regions)
		var/datum/threat_region/TR = T
		var/datum/threat_region_display/TRS = new /datum/threat_region_display

		TRS.region_name = TR.region_name
		TRS.danger_level = TR.get_danger_level()
		TRS.danger_color = TR.get_danger_color()
		TRS.ic_description = TR.get_ic_description()

		if(TR.min_ambush == 0) // TA EDIT
			TRS.can_be_cleared = TRUE // TA EDIT

		threat_region_displays += TRS

	return threat_region_displays

/datum/controller/subsystem/regionthreat/proc/build_scout_region_rows()
	var/list/rows = list()
	for(var/datum/threat_region/TR as anything in threat_regions)
		var/list/row = list()
		row["region_name"] = TR.region_name
		row["danger_level"] = TR.get_danger_level()
		row["danger_color"] = TR.get_danger_color()
		row["ic_descriptions"] = TR.get_ic_description()
		var/list/blockades = list()
		for(var/datum/blockade/B as anything in GLOB.active_blockades)
			if(B.threat_region_name != TR.region_name)
				continue
			var/datum/quest_faction/F = B.get_faction()
			blockades += list(list(
				"gathering" = FALSE,
				"writ_out" = B.has_active_scroll() ? TRUE : FALSE,
				"faction_label" = F ? "[F.group_word] of [F.name_plural]" : (B.faction_id || ""),
				"region_label" = B.get_region_names(),
				"days_active" = max(0, ECONOMY_DAY - B.day_started),
			))
		for(var/subroute in SSeconomy?.gathering_blockades)
			if(get_subroute_threat_region(subroute) != TR.region_name)
				continue
			var/faction_id = SSeconomy.gathering_blockades[subroute]
			var/datum/quest_faction/F = get_quest_faction(faction_id)
			blockades += list(list(
				"gathering" = TRUE,
				"writ_out" = FALSE,
				"faction_label" = F ? "[F.group_word] of [F.name_plural]" : (faction_id || ""),
				"region_label" = get_subroute_region_names(subroute),
				"days_active" = 0,
			))
		row["blockaded"] = length(blockades) ? TRUE : FALSE
		row["blockades"] = blockades
		rows += list(row)
	return rows

/datum/controller/subsystem/regionthreat/proc/on_map_ready()
	threat_regions = list()

	var/datum/map_adjustment/template/map = SSmapping.map_adjustment
	if(!map)
		stack_trace("RegionThreat: map_adjustment missing in on_map_ready()")
		return

	if(!map.threat_regions)
		log_world("RegionThreat: No threat regions defined for [map.map_file_name]")
		return

	for(var/region_name in map.threat_regions)
		var/path = GLOB.threat_region_templates[region_name]
		if(!path)
			stack_trace("RegionThreat: Missing threat template for [region_name]")
			continue

		var/datum/threat_region/new_region = new path() // TA EDIT START
		switch(region_name)
			if(THREAT_REGION_AZURE_BASIN)
				new_region.kill_target_floor = max(new_region.kill_target_floor, 8)
				new_region.evergreen_target = max(new_region.evergreen_target, 6)
			if(THREAT_REGION_AZURE_GROVE)
				new_region.kill_target_floor = max(new_region.kill_target_floor, 10)
				new_region.evergreen_target = max(new_region.evergreen_target, 6)
			if(THREAT_REGION_TERRORBOG)
				new_region.kill_target_floor = max(new_region.kill_target_floor, 8)
			if(THREAT_REGION_AZUREAN_COAST, THREAT_REGION_MOUNT_DECAP)
				new_region.kill_target_floor = max(new_region.kill_target_floor, 8)
			if(THREAT_REGION_UNDERDARK)
				new_region.kill_target_floor = max(new_region.kill_target_floor, 6)
		threat_regions += new_region // TA EDIT END

	log_world("RegionThreat: Loaded [threat_regions.len] threat regions for [map.realm_name]")
