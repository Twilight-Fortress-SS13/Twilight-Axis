GLOBAL_LIST_EMPTY(ta_econ_metrics)
GLOBAL_VAR_INIT(ta_econ_next_population_sample, 0)
GLOBAL_VAR_INIT(ta_econ_population_samples, 0)
GLOBAL_VAR_INIT(ta_econ_population_sum, 0)
GLOBAL_VAR_INIT(ta_econ_population_min, null)
GLOBAL_VAR_INIT(ta_econ_population_max, 0)

/proc/ta_econ_row(list/store, section, key)
	var/list/group = store[section]
	if(!group)
		group = list()
		store[section] = group
	var/list/row = group[key]
	if(!row)
		row = list()
		group[key] = row
	return row

/proc/ta_econ_accumulate(list/store, section, key, list/deltas)
	var/list/row = ta_econ_row(store, section, key)
	for(var/metric in deltas)
		row[metric] = (row[metric] || 0) + deltas[metric]

/proc/ta_econ_record(section, key, list/deltas)
	ta_econ_accumulate(GLOB.ta_econ_metrics, section, "[key]", deltas)

/proc/ta_econ_sample_population()
	if(SSticker.current_state != GAME_STATE_PLAYING || world.time < GLOB.ta_econ_next_population_sample)
		return
	GLOB.ta_econ_next_population_sample = world.time + 1 MINUTES
	var/pop = get_active_player_count(alive_check = TRUE, afk_check = TRUE, human_check = TRUE)
	GLOB.ta_econ_population_samples++
	GLOB.ta_econ_population_sum += pop
	GLOB.ta_econ_population_min = isnull(GLOB.ta_econ_population_min) ? pop : min(GLOB.ta_econ_population_min, pop)
	GLOB.ta_econ_population_max = max(GLOB.ta_econ_population_max, pop)

/proc/ta_econ_population_snapshot()
	var/samples = GLOB.ta_econ_population_samples
	return list(
		"sample_interval_seconds" = 60,
		"samples" = samples,
		"mean_active" = samples ? round(GLOB.ta_econ_population_sum / samples, 0.01) : null,
		"min_active" = GLOB.ta_econ_population_min,
		"max_active" = samples ? GLOB.ta_econ_population_max : null,
	)

/proc/ta_econ_distribution(list/balances)
	balances = sortTim(balances.Copy(), GLOBAL_PROC_REF(cmp_numeric_asc))
	var/n = length(balances)
	var/total = 0
	var/top = 0
	var/top_count = ceil(n / 10)
	var/list/bands = list("under_50" = 0, "50_to_249" = 0, "250_to_999" = 0, "1000_plus" = 0)
	for(var/i = 1, i <= n, i++)
		var/value = balances[i]
		total += value
		if(i > n - top_count)
			top += value
		var/band = value < 50 ? "under_50" : (value < 250 ? "50_to_249" : (value < 1000 ? "250_to_999" : "1000_plus"))
		bands[band]++
	var/median = null
	if(n)
		var/mid = floor((n + 1) / 2)
		median = n % 2 ? balances[mid] : (balances[mid] + balances[mid + 1]) / 2
	return list("accounts" = n, "total" = total, "median" = median, "top_10_count" = top_count, "top_10_balance" = top, "top_10_percent" = total > 0 ? round(top * 100 / total, 0.01) : null, "bands" = bands)

/proc/ta_econ_bank_snapshot()
	var/list/balances = list()
	for(var/key in SStreasury.bank_accounts)
		var/datum/fund/F = SStreasury.bank_accounts[key]
		if(F && F.currency == CURRENCY_MAMMON)
			balances += F.balance
	return ta_econ_distribution(balances)

/proc/ta_econ_reconcile(starting, ordinary_in, ordinary_out, other_net, ledger_cash, actual)
	var/expected = starting + ordinary_in - ordinary_out + other_net
	return list(
		"starting" = starting,
		"ordinary_in" = ordinary_in,
		"ordinary_out" = ordinary_out,
		"nonopening_nonordinary_net" = other_net,
		"expected" = round(expected, 0.01),
		"ledger_cash" = round(ledger_cash, 0.01),
		"actual" = actual,
		"ordinary_only_difference" = round(actual - (starting + ordinary_in - ordinary_out), 0.01),
		"remaining_difference" = round(actual - expected, 0.01),
		"ledger_difference" = round(actual - ledger_cash, 0.01),
	)

/proc/ta_econ_treasury_snapshot()
	var/actual = SStreasury.discretionary_fund.balance
	var/datum/ledger_account/cash = SStreasury.chart_of_accounts[LEDGER_CROWN_CASH]
	var/other_net = 0
	var/list/flows = GLOB.ta_econ_metrics["crown_cash_by_kind"]
	for(var/kind in flows)
		if(kind in list("opening", "mint", "burn", "transfer"))
			continue
		var/list/row = flows[kind]
		other_net += (row["in"] || 0) - (row["out"] || 0)
	var/list/result = ta_econ_reconcile(GLOB.azure_round_stats[STATS_STARTING_TREASURY] || 0, SStreasury.purse_inflow_total, SStreasury.purse_outflow_total, other_net, cash ? cash.debits - cash.credits : 0, actual)
	result["cash_by_kind"] = flows
	var/list/opening = flows?["opening"]
	result["opening_ledger_net"] = opening ? ((opening["in"] || 0) - (opening["out"] || 0)) : null
	return result

/proc/ta_econ_caravan_subroutes(datum/caravan_trip/trip, request_revenue, offer_revenue, tribute_revenue)
	var/list/by_subroute = list()
	var/list/components = list(
		list(trip.ta_econ_request_region, request_revenue),
		list(trip.ta_econ_offer_region, offer_revenue),
		list(trip.tribute_region_id, tribute_revenue),
	)
	for(var/list/component as anything in components)
		var/region_id = component[1]
		if(!region_id)
			continue
		var/datum/economic_region/region = GLOB.economic_regions[region_id]
		if(!region || !region.subroute)
			continue
		var/key = "[region.subroute]"
		by_subroute[key] = (by_subroute[key] || 0) + component[2]
	for(var/key in by_subroute)
		ta_econ_record("caravan_subroutes", key, list("caravans_returned" = 1, "gross_revenue" = by_subroute[key]))

/proc/ta_econ_subroute_snapshot()
	var/list/rows = list()
	var/list/metrics = GLOB.ta_econ_metrics["caravan_subroutes"]
	for(var/key in metrics)
		var/list/row = metrics[key]
		var/list/result = row.Copy()
		result["route"] = key
		result["name"] = get_subroute_name(text2path(key))
		rows += list(result)
	return rows

/proc/ta_econ_caravan_snapshot()
	var/list/routes = list()
	var/list/metrics = GLOB.ta_econ_metrics["caravan_routes"]
	for(var/key in metrics)
		var/list/row = metrics[key]
		var/list/result = row.Copy()
		result["route"] = key
		result["name"] = get_route_name(text2path(key))
		result["not_returned"] = (row["sent"] || 0) - (row["returned"] || 0)
		result["cash_net"] = round((row["cash_received"] || 0) - (row["fill_cost"] || 0) - (row["offer_cost"] || 0), 0.01)
		routes += list(result)
	return routes

/proc/ta_econ_blockade_snapshot()
	var/list/rows = list()
	var/list/metrics = GLOB.ta_econ_metrics["blockades"]
	for(var/key in metrics)
		var/list/row = metrics[key]
		var/list/result = row.Copy()
		var/path = text2path(key)
		result["route"] = key
		result["name"] = get_subroute_name(path)
		var/datum/blockade/B = SSeconomy.find_blockade_for_subroute(path)
		result["active"] = !!B
		result["gathering"] = !!SSeconomy.gathering_blockades[path]
		result["active_duration_seconds"] = B ? round(max(0, world.time - B.ta_econ_started_at) / 10, 0.1) : 0
		result["matthios_active"] = B ? B.matthios_ordered : FALSE
		rows += list(result)
	return rows

/datum/blockade
	var/ta_econ_started_at = 0

/proc/ta_econ_metric_total(section, metric)
	var/total = 0
	var/list/group = GLOB.ta_econ_metrics[section]
	for(var/key in group)
		var/list/row = group[key]
		total += row[metric] || 0
	return total

/proc/ta_econ_matthios_snapshot()
	var/list/credits = list()
	for(var/datum/mind/M as anything in SSticker.minds)
		if(!QDELETED(M) && M.matthios_credit > 0)
			credits += M.matthios_credit
	var/list/operations = list()
	var/list/metrics = GLOB.ta_econ_metrics["free_toll"]
	for(var/key in metrics)
		var/list/row = metrics[key]
		var/list/result = row.Copy()
		var/net_invested = (row["contributed"] || 0) - (row["refunded"] || 0)
		result["id"] = key
		result["net_invested"] = net_invested
		result["cash_net"] = (row["paid"] || 0) - net_invested
		result["recovery_percent"] = net_invested > 0 ? round((row["paid"] || 0) * 100 / net_invested, 0.01) : null
		operations += list(result)
	var/list/tasks = list()
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		tasks[key] = list("name" = R.name, "active" = !!R.owner, "completed" = R.completed)
	var/list/distribution = ta_econ_distribution(credits)
	var/points_earned = ta_econ_metric_total("brotherhood", "points_earned")
	var/points_spent = ta_econ_metric_total("brotherhood", "points_spent")
	var/credit_in = ta_econ_metric_total("idol_credit", "in")
	var/credit_out = ta_econ_metric_total("idol_credit", "out")
	return list(
		"favor_end" = GLOB.matthios_favor,
		"favor_earned" = ta_econ_metric_total("brotherhood", "favor_earned"),
		"points_earned" = points_earned,
		"points_spent" = points_spent,
		"points_difference" = GLOB.matthios_points - (points_earned - points_spent),
		"credit_in" = credit_in,
		"credit_out" = credit_out,
		"tracked_credit_difference" = distribution["total"] - (credit_in - credit_out),
		"brotherhood_points_end" = GLOB.matthios_points,
		"personal_credit_positive_accounts" = distribution,
		"blockades_ordered" = GLOB.matthios_blockades_ordered,
		"free_toll" = operations,
		"revolution_tasks_end" = tasks,
	)
