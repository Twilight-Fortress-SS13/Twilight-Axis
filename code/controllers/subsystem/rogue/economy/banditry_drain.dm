/datum/controller/subsystem/economy/proc/preview_banditry_drain()
	var/list/result = list("total" = 0, "rows" = list(), "debt" = SStreasury?.banditry_debt || 0, "by_region" = list(), "hoard_total" = 0, "skim_pct" = round(BANDITRY_DEBT_SKIM_RATE * 100))
	// Respects simulated_player_scalar so admin testing can drive it, matching get_effective_player_count().
	var/pop = (simulated_player_scalar > 0) ? simulated_player_scalar : get_active_player_count(alive_check = TRUE, afk_check = TRUE, human_check = TRUE)
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		result["hoard_total"] += TR.banditry_hoard
		var/level = TR.get_danger_level()
		var/base_cost = 0
		var/per_player = 0
		switch(level)
			if(DANGER_LEVEL_DANGEROUS)
				base_cost = BANDITRY_DRAIN_DANGEROUS_FLAT
				per_player = BANDITRY_DRAIN_DANGEROUS_PER_PLAYER
			if(DANGER_LEVEL_BLEAK)
				base_cost = BANDITRY_DRAIN_BLEAK_FLAT
				per_player = BANDITRY_DRAIN_BLEAK_PER_PLAYER
		var/cost = base_cost + (per_player * pop)
		if(cost <= 0)
			continue
		result["total"] += cost
		result["by_region"][TR.region_name] = cost
		result["rows"] += list(list(
			"region" = TR.region_name,
			"level" = level,
			"cost" = cost,
			"detail" = "[base_cost]m base, plus [per_player]m per active person for [pop] active people",
		))

	var/list/outpost_info = get_outpost_banditry_support() //TA EDIT START
	if(outpost_info["workers"] > 0)
		var/reduction = min(result["total"], ceil(outpost_info["weighted_workers"] * 7))
		if(reduction > 0)
			var/remaining_reduction = reduction
			for(var/list/row as anything in result["rows"])
				var/share = min(row["cost"], remaining_reduction)
				row["cost"] -= share
				row["detail"] += "; outpost relief: [share]m"
				result["by_region"][row["region"]] -= share
				remaining_reduction -= share
				if(remaining_reduction <= 0)
					break
			result["total"] -= reduction
			result["outpost_reduction"] = reduction
			result["outpost_manors"] = outpost_info["manors"] //TA EDIT END
	return result

/datum/controller/subsystem/economy/proc/total_banditry_hoard()
	var/total = 0
	for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
		total += TR.banditry_hoard
	return total

/datum/controller/subsystem/economy/proc/get_outpost_banditry_support() //TA EDIT START
	var/list/info = list("workers" = 0, "weighted_workers" = 0, "manors" = list(), "owners" = list(), "owner_names" = list())
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(!H || !H.mind)
			continue
		var/datum/manor/manor = H.mind.get_owned_manor()
		if(!manor)
			continue
		var/list/ws_info = manor.get_outpost_workers()
		if(ws_info["workers"] <= 0)
			continue
		info["weighted_workers"] += ws_info["workers"] * ws_info["production_modifier"]
		info["owners"] += H
		info["workers"] += ws_info["workers"]
		info["manors"] += list("[manor.manor_name]" = "[H.real_name]")
	return info //TA EDIT END

/datum/controller/subsystem/economy/proc/tick_banditry_drain()
	if(!SStreasury?.discretionary_fund)
		return
	var/list/preview = preview_banditry_drain()
	var/total_drain = preview["total"]
	if(total_drain <= 0)
		return
	var/balance = SStreasury.discretionary_fund.balance
	var/burnable = max(0, balance - BANDITRY_DEBT_FLOOR)
	var/burn_now = min(total_drain, burnable)
	var/shortfall = total_drain - burn_now
	if(burn_now > 0)
		SStreasury.burn(SStreasury.discretionary_fund, burn_now, "Brigand losses (untended regions)", LEDGER_CROWN_EXP_BANDITRY)
		record_treasury_expense(TREASURY_FLOW_BANDITRY, "Crown", burn_now)
		var/list/by_region = preview["by_region"]
		var/remaining = burn_now
		for(var/region_name in by_region)
			if(remaining <= 0)
				break
			var/datum/threat_region/TR = SSregionthreat.get_region(region_name)
			if(!TR)
				continue
			var/share = min(by_region[region_name], remaining)
			TR.banditry_hoard += share
			remaining -= share
	if(shortfall > 0)
		SStreasury.banditry_debt += shortfall
		SStreasury.post_ledger_entry("accrual", "Brigand losses unpaid (added to brigand debt)", list(
			list(LEDGER_CROWN_EXP_BANDITRY, shortfall, 0),
			list(LEDGER_CROWN_BANDITRY_DEBT, 0, shortfall),
		))
	ta_econ_record("banditry", "drain", list("assessed" = total_drain, "cash_burned" = burn_now, "debt_added" = shortfall)) // TA EDIT
	record_round_statistic(STATS_BANDITRY_LOSSES, total_drain)
	GLOB.azure_round_stats[STATS_BANDITRY_DEBT_OUTSTANDING] = SStreasury.banditry_debt
	GLOB.azure_round_stats[STATS_BANDITRY_HOARD_OUTSTANDING] = total_banditry_hoard()
	var/outpost_reduction = preview["outpost_reduction"] || 0
	for(var/mob/living/carbon/human/H in GLOB.human_list)
		if(!H || !H.mind)
			continue
		var/datum/manor/manor = H.mind.get_owned_manor()
		if(!manor)
			continue
		var/list/outpost_workers = manor.get_outpost_workers()
		if(outpost_workers["workers"] <= 0)
			continue
		if(H.client)
			if(outpost_reduction > 0)
				to_chat(H, span_notice("Ваши отряды на заставе помогли снизить потери от бандитизма на [outpost_reduction] маммон."))
			else
				to_chat(H, span_notice("Ваши отряды на заставе были мобилизованы, но сильный бандитский натиск не позволил немедленно уменьшить потери."))

	var/list/outpost_candidates = list()
	var/outpost_info = get_outpost_banditry_support()
	if(outpost_info["workers"] > 0)
		for(var/datum/threat_region/TR as anything in SSregionthreat.threat_regions)
			if(TR.get_danger_level() > DANGER_LEVEL_SAFE)
				outpost_candidates += TR
		if(length(outpost_candidates) && prob(10))
			var/datum/threat_region/TR = pick(outpost_candidates)
			var/reduction_amount = min(TR.latent_ambush - TR.min_ambush, 5 + floor(outpost_info["workers"] / 5))
			if(reduction_amount > 0)
				TR.reduce_latent_ambush(reduction_amount)
				for(var/mob/living/carbon/human/H in outpost_info["owners"])
					if(H.client)
						to_chat(H, span_notice("Ваши отряды на заставе помогли снизить опасность в регионе [TR.region_name].")) //TA EDIT END
