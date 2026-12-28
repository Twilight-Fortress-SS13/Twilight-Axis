/datum/mind
	var/datum/manor/owned_manor = null
	var/list/manor_packages = list()

/mob/living/carbon/human
	var/check_manor_pref = TRUE
	var/list/estate_levy_soldiers

/datum/mind/proc/get_owned_manor()
	return owned_manor

/datum/mind/proc/set_owned_manor(datum/manor/manor)
	owned_manor = manor
	return owned_manor

/datum/manor
	var/manor_name = "Неизвестное имение"
	var/manor_size = "small"
	var/manor_type = "manor"
	var/datum/virtue/origin/virtue_origin
	var/min_workers = 5
	var/total_workers = 5
	var/workers_limit = 5
	var/patron = /datum/patron/divine/astrata
	var/last_cycle_productivity = 0
	var/list/workstations = list()
	var/list/workstation_types = list(/datum/workstation/field)
	var/region_id = TRADE_REGION_KINGSFIELD
	var/list/pending_shipments = list()
	var/undelivered_dawn_cycles = 0
	var/undelivered_dusk_cycles = 0

/datum/manor/proc/get_economic_region(mob/living/carbon/human/owner)
	if(region_id == ESTATE_LANDLESS || is_foreign_estate(owner))
		return null
	return GLOB.economic_regions[region_id] || GLOB.economic_regions[TRADE_REGION_KINGSFIELD]

/datum/manor/proc/get_owner_display_name(mob/living/carbon/human/owner)
	if(owner?.client?.prefs?.manor_name && length(owner.client.prefs.manor_name))
		return owner.client.prefs.manor_name
	return "Неизвестное имение"

/datum/manor/proc/get_owner_manor_type(mob/living/carbon/human/owner)
	if(owner?.client?.prefs?.manor_type && length(owner.client.prefs.manor_type))
		return owner.client.prefs.manor_type
	return manor_type

/datum/manor/proc/is_foreign_estate(mob/living/carbon/human/owner)
	if(!owner)
		return FALSE
	return HAS_TRAIT(owner, TRAIT_NOBLE) && HAS_TRAIT(owner, TRAIT_OUTLANDER)

/datum/manor/proc/get_manor_size(mob/living/carbon/human/owner)
	if(owner)
		if(is_foreign_estate(owner))
			if(owner?.client?.prefs?.virtue_origin && !(istype(owner.client.prefs.virtue_origin, /datum/virtue/origin/racial/ancient)))
				virtue_origin = owner.client.prefs.virtue_origin
			else
				virtue_origin = new /datum/virtue/origin/unknown
			return "small"
		if(owner.advjob == "Knight Banneret" || (owner.mind?.assigned_role in list("Marshal", "Steward", "Hand")))
			return "big"
		if(owner.mind?.assigned_role in list("Councillor", "Knight", "Royal Knight"))
			return "medium"
	return "small"

/datum/manor/proc/set_up_patron_bonuses(max_workers)
	switch(patron)
		if(/datum/patron/old_god)
			var/datum/workstation/cathedral/new_cathedral = new /datum/workstation/cathedral()
			workstations += new_cathedral
			max_workers += new_cathedral.workstation_size
		if(/datum/patron/divine/xylix)
			var/has_trade_district = FALSE
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/trade))
					ws.workstation_size += 5
					max_workers += 5
					has_trade_district = TRUE
			if(!has_trade_district)
				var/datum/workstation/trade/new_trade = new /datum/workstation/trade()
				workstations += new_trade
				max_workers += new_trade.workstation_size
		if(/datum/patron/divine/dendor)
			var/has_hunt_district = FALSE
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/hunt))
					ws.workstation_size += 5
					max_workers += 5
					has_hunt_district = TRUE
			if(!has_hunt_district)
				var/datum/workstation/hunt/new_hunt = new /datum/workstation/hunt()
				workstations += new_hunt
				max_workers += new_hunt.workstation_size
		if(/datum/patron/divine/noc)
			for(var/datum/workstation/ws in workstations)
				ws.production_modifier = 1.1
				if(istype(ws, /datum/workstation/field) || istype(ws, /datum/workstation/fruit))
					ws.production_modifier = 0.8
				else if(istype(ws, /datum/workstation/hunt))
					ws.production_modifier = 1.3
			//var/datum/workstation/mage_tower/new_mage_tower = new /datum/workstation/mage_tower()
			//workstations += new_mage_tower
			//max_workers += new_mage_tower.workstation_size
		if(/datum/patron/inhumen/zizo)
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/trade))
					ws.production_modifier = 0.5
			//var/datum/workstation/mage_tower/new_mage_tower = new /datum/workstation/mage_tower()
			//workstations += new_mage_tower
			//max_workers += new_mage_tower.workstation_size
		if(/datum/patron/divine/malum)
			var/has_mine_district = FALSE
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/mining))
					ws.workstation_size += 5
					max_workers += 5
					has_mine_district = TRUE
			if(!has_mine_district)
				var/datum/workstation/mining/new_mining = new /datum/workstation/mining()
				workstations += new_mining
				max_workers += new_mining.workstation_size
		if(/datum/patron/divine/abyssor)
			var/has_fish_district = FALSE
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/fish))
					ws.workstation_size += 5
					max_workers += 5
					has_fish_district = TRUE
			if(!has_fish_district)
				var/datum/workstation/fish/new_fish = new /datum/workstation/fish()
				workstations += new_fish
				max_workers += new_fish.workstation_size
		if(/datum/patron/divine/eora, /datum/patron/divine/necra, /datum/patron/divine/pestra)
			var/datum/workstation/hospital/new_hospital = new /datum/workstation/hospital()
			workstations += new_hospital
			max_workers += new_hospital.workstation_size
		if(/datum/patron/divine/astrata, /datum/patron/divine/ravox, /datum/patron/divine/undivided)
			var/has_outpost = FALSE
			for(var/datum/workstation/ws in workstations)
				if(istype(ws, /datum/workstation/outpost))
					has_outpost = TRUE
			if(!has_outpost)
				var/datum/workstation/outpost/new_outpost = new /datum/workstation/outpost()
				workstations += new_outpost
				max_workers += new_outpost.workstation_size
	return max_workers

/datum/manor/proc/update_workstation_types(type = "manor", manor_size = "big")
	if(!type)
		type = manor_type
	switch(manor_size)
		if("big")
			switch(type)
				if("village")
					workstation_types = list(
						/datum/workstation/field/big,
						/datum/workstation/farm,
						/datum/workstation/trade
					)
				if("hunter_mansion")
					workstation_types = list(
						/datum/workstation/hunt/big,
						/datum/workstation/fruit,
						/datum/workstation/forest
					)
				if("fisher_hamlet")
					workstation_types = list(
						/datum/workstation/fish/medium,
						/datum/workstation/field/medium,
						/datum/workstation/trade/medium
					)
				if("mining_settlement")
					workstation_types = list(
						/datum/workstation/mining/big,
						/datum/workstation/field,
						/datum/workstation/trade
					)
				else
					workstation_types = list(
						/datum/workstation/field/medium,
						/datum/workstation/fruit/medium,
						/datum/workstation/hunt/medium,
					)
			min_workers = 15
		if("medium")
			switch(type)
				if("village")
					workstation_types = list(
						/datum/workstation/field/medium,
						/datum/workstation/trade,
						/datum/workstation/farm
					)
				if("hunter_mansion")
					workstation_types = list(
						/datum/workstation/hunt/medium,
						/datum/workstation/fruit,
						/datum/workstation/forest
					)
				if("fisher_hamlet")
					workstation_types = list(
						/datum/workstation/fish/medium,
						/datum/workstation/field,
						/datum/workstation/trade
					)
				if("mining_settlement")
					workstation_types = list(
						/datum/workstation/mining/medium,
						/datum/workstation/field,
						/datum/workstation/trade
					)
				else
					workstation_types = list(
						/datum/workstation/field/medium,
						/datum/workstation/fruit,
						/datum/workstation/hunt,
					)
			min_workers = 10
		else
			switch(type)
				if("village")
					workstation_types = list(
						/datum/workstation/field,
						/datum/workstation/farm
					)
				if("hunter_mansion")
					workstation_types = list(
						/datum/workstation/hunt,
						/datum/workstation/forest
					)
				if("fisher_hamlet")
					workstation_types = list(
						/datum/workstation/fish,
						/datum/workstation/field
					)
				if("mining_settlement")
					workstation_types = list(
						/datum/workstation/mining,
						/datum/workstation/trade
					)
				else
					workstation_types = list(
						/datum/workstation/field,
						/datum/workstation/fruit,
					)


/datum/manor/proc/get_owner_patron(mob/living/carbon/human/owner)
	if(!owner || !owner.mind)
		return null
	if(owner.patron)
		return owner.patron.type
	return null

/datum/manor/proc/on_creation(mob/living/carbon/human/owner)
	workers_limit = 0

	manor_name = get_owner_display_name(owner)
	manor_type = get_owner_manor_type(owner)
	manor_size = get_manor_size(owner)
	region_id = SSeconomy.estate_region_pref(owner, owner?.client)
	update_workstation_types(manor_type, manor_size)

	var/owner_patron = get_owner_patron(owner)
	if(owner_patron)
		patron = owner_patron

	workstations = list()
	for(var/workstation_type in workstation_types)
		var/datum/workstation/new_workstation = new workstation_type()
		workstations += new_workstation
		workers_limit += new_workstation.workstation_size

	workers_limit = set_up_patron_bonuses(workers_limit)
	grant_estate_levy_spell(owner)

	if(workers_limit < min_workers)
		workers_limit = min_workers
	if(patron == /datum/patron/inhumen/graggar)
		total_workers = min_workers
	else
		total_workers = rand(min_workers, workers_limit)

/datum/manor/proc/ensure_initialized(mob/living/carbon/human/owner)
	if(!length(workstations))
		on_creation(owner)
	if(total_workers < min_workers)
		total_workers = min_workers
	grant_estate_levy_spell(owner)
	return src

/datum/manor/proc/get_assigned_workers()
	. = 0
	for(var/datum/workstation/workstation in workstations)
		. += workstation.workers_employed

/datum/manor/proc/get_free_workers()
	return max(total_workers - get_assigned_workers(), 0)

/datum/manor/proc/get_outpost_workers()
	var/list/total = list("workers" = 0, "production_modifier" = 1)
	for(var/datum/workstation/ws in workstations)
		if(istype(ws, /datum/workstation/outpost))
			total["workers"] += ws.workers_employed
			total["production_modifier"] = ws.production_modifier
	return total

/datum/manor/proc/get_outpost_delivery_chance()
	var/list/outpost_data = get_outpost_workers()
	return min(outpost_data["workers"] * 10, 70)

/proc/get_blockaded_estate_patrol_data()
	var/list/patrol_data = list(
		"workers" = 0,
		"reduction" = 0,
		"estates" = list(),
	)
	for(var/mob/living/carbon/human/owner as anything in SSeconomy.get_manor_owners())
		if(QDELETED(owner) || !owner.mind)
			continue
		var/datum/manor/manor = owner.mind.get_owned_manor()
		if(!manor)
			continue
		var/datum/economic_region/region = manor.get_economic_region(owner)
		if(!region?.is_region_blockaded)
			continue
		manor.ensure_initialized(owner)
		var/list/outpost_data = manor.get_outpost_workers()
		var/workers = outpost_data["workers"]
		if(workers <= 0)
			continue
		patrol_data["workers"] += workers
		patrol_data["estates"] += list("[manor.manor_name] ([owner.real_name], [region.name]): [workers] soldiers")
	patrol_data["reduction"] = floor(patrol_data["workers"] / 3)
	return patrol_data

/datum/manor/proc/grant_estate_levy_spell(mob/living/carbon/human/owner)
	if(!owner?.mind)
		return
	for(var/datum/workstation/workstation in workstations)
		if(!istype(workstation, /datum/workstation/outpost))
			continue
		if(!locate(/datum/action/cooldown/spell/manor/estate_levy) in owner.mind.spell_list)
			owner.mind.AddSpell(new /datum/action/cooldown/spell/manor/estate_levy)
		return

/datum/manor/proc/get_stockpile_entry_for_good(good_path)
	if(!good_path)
		return null
	var/datum/roguestock/stockpile/stockpile = new good_path()
	if(!stockpile)
		return null
	var/trade_good_id = stockpile.trade_good_id
	qdel(stockpile)
	if(!trade_good_id)
		return null
	return SSeconomy.find_stockpile_by_trade_good(trade_good_id)

/datum/manor/proc/send_foreign_estate_income_mail(mob/living/carbon/human/owner, total_profit_money, estate_levy, import_tariff)
	if(!owner)
		return
	if(!SSroguemachine.hermailermaster)
		if(owner.client)
			to_chat(owner, span_warning("Ваш иностранный доход не может быть доставлен - почтовый терминал HERMES недоступен."))
		return

	var/obj/item/paper/P = new()
	P.mailer = manor_name
	P.mailedto = owner.real_name
	var/title_greeting = (owner.titles_pref == TITLES_F) ? "Миледи" : "Милорд"
	if(patron == /datum/patron/inhumen/matthios)
		title_greeting = "Лидер"
	P.info = "[title_greeting],<BR>"
	if(patron == /datum/patron/inhumen/matthios)
		P.info += "Направляем Вам долю от выручки, полученной нами от реализации произведенных за прошедший дае товаров."
	else
		P.info += "Направляем Вам средства, полученные от реализации товаров, произведённых Вашими крестьянами и рабочими за прошедший дае."
	P.info += "<BR>Чистая прибыль: [total_profit_money] маммон."
	if(estate_levy)
		P.info += "<BR>Крестьянский оброк: [estate_levy] маммон."
	if(import_tariff)
		P.info += "<BR>Импортный тариф: [import_tariff] маммон."
	P.update_icon()
	var/obj/item/manor_delivery/delivery = new()
	delivery.manor_note = P
	delivery.manor_income = total_profit_money

	if(owner.mind)
		owner.mind.manor_packages += delivery
	else
		qdel(delivery)

	if(owner.client)
		owner.apply_status_effect(/datum/status_effect/ugotmail)

/datum/manor/proc/get_readable_good_name(good_path, fallback = "Ресурс")
	if(!good_path)
		return fallback
	var/as_text = "[good_path]"
	var/last_slash = findlasttext(as_text, "/")
	if(last_slash)
		as_text = copytext(as_text, last_slash + 1)
	as_text = replacetext(as_text, "_", " ")
	if(!length(as_text))
		return fallback
	return uppertext(copytext(as_text, 1, 2)) + copytext(as_text, 2)

/datum/manor/proc/process_goods_sold_to_market(datum/roguestock/stockpile_entry, units_sold)
	stockpile_entry.refresh_auto_price()
	return stockpile_entry.market_bid(units_sold)

/datum/manor/proc/produce_resources(mob/living/carbon/human/owner, is_dawn = FALSE, is_dusk = FALSE)
	if(!owner || !owner.mind || owner.mind.get_owned_manor() != src)
		return null
	var/datum/economic_region/region = get_economic_region(owner)
	if(region?.is_region_blockaded)
		var/outpost_chance = get_outpost_delivery_chance()
		if(outpost_chance && prob(outpost_chance))
			if(owner.client)
				to_chat(owner, span_notice("Ополчение поместья успешно сопроводило доход через блокаду."))
			return produce_resources_cycle(owner, is_dawn, is_dusk)
		if(is_dawn)
			undelivered_dawn_cycles++
		else if(is_dusk)
			undelivered_dusk_cycles++
		if(owner.client)
			if(outpost_chance)
				to_chat(owner, span_warning("Ополчению поместья не удалось сопроводить доход через блокаду; поставка задержана."))
			else
				to_chat(owner, span_notice("Ваше имение не отчиталось о доходах - блокада региона не позволяет выполнить поставку."))
		return null
	process_blocked_production(owner)
	return produce_resources_cycle(owner, is_dawn, is_dusk)

/datum/manor/proc/process_blocked_production(mob/living/carbon/human/owner)
	if(!owner || !owner.mind || owner.mind.get_owned_manor() != src)
		return
	var/datum/economic_region/region = get_economic_region(owner)
	if(region?.is_region_blockaded)
		return
	var/dawn_cycles = undelivered_dawn_cycles
	var/dusk_cycles = undelivered_dusk_cycles
	undelivered_dawn_cycles = 0
	undelivered_dusk_cycles = 0
	for(var/i in 1 to dawn_cycles)
		produce_resources_cycle(owner, TRUE, FALSE)
	for(var/i in 1 to dusk_cycles)
		produce_resources_cycle(owner, FALSE, TRUE)

/datum/manor/proc/produce_resources_cycle(mob/living/carbon/human/owner, is_dawn = FALSE, is_dusk = FALSE)
	if(!owner || !owner.mind || owner.mind.get_owned_manor() != src)
		return null
	if(!length(workstations))
		return null

	var/list/produced_summary = list()
	var/total_units = 0
	var/total_profit_money = 0

	var/is_foreign = virtue_origin ? TRUE : FALSE
	for(var/datum/workstation/workstation in workstations)
		if(workstation.workers_employed <= 0 || !length(workstation.produce))
			continue
		if(is_dawn && !(patron == /datum/patron/divine/noc || patron == /datum/patron/inhumen/zizo))
			continue
		if(is_dusk && patron == /datum/patron/divine/noc)
			continue

		var/list/available_produce = workstation.produce.Copy()
		var/selected_count = min(length(available_produce), rand(2, 6))
		var/list/selected_produce = list()
		while(length(selected_produce) < selected_count)
			var/choice = pick(available_produce)
			selected_produce += choice
			available_produce -= choice

		var/this_workstation_units = 0
		for(var/i = 1; i <= workstation.workers_employed; i++)
			var/selected_good = pick(selected_produce)
			var/min_units = 0
			var/max_units = 2
			var/units = rand(min_units, max_units)
			if(units <= 0)
				continue

			units = ceil(units * workstation.production_modifier)

			var/datum/roguestock/stockpile_entry = get_stockpile_entry_for_good(selected_good)
			if(!stockpile_entry)
				continue

			/*if(patron == /datum/patron/inhumen/matthios)
				var/unsold_units = ceil(units * 0.3)
				units = units - unsold_units
				if(unsold_units > 0)
					total_profit_money += max(process_goods_sold_to_market(stockpile_entry, unsold_units), 1)*/ //До времен когда я сделаю привязку к экономическим регионам
			if(patron == /datum/patron/inhumen/baotha)
				var/resources_multiplier = pick(0.5, 1.0, 1.5)
				units = ceil(units * resources_multiplier)
			if(!is_foreign)
				stockpile_entry.royal_stock += units
				SStreasury.dirty_market_view(stockpile_entry)
				total_profit_money += max(process_goods_sold_to_market(stockpile_entry, units), 1)
			else
				total_profit_money += max(process_goods_sold_to_market(stockpile_entry, units), 1)

			produced_summary[selected_good] = produced_summary[selected_good] ? produced_summary[selected_good] + units : units
			this_workstation_units += units

		total_units += this_workstation_units
		if(workstation.type_of_produce == "Profit")
			total_profit_money += workstation.workers_employed * 2 * workstation.production_modifier

	last_cycle_productivity = max(total_units, 0)

	if(patron == /datum/patron/inhumen/graggar && total_workers <= workers_limit)
		var/new_slaves = rand(2, 5)
		total_workers = min(total_workers + new_slaves, workers_limit)
		if(owner.client)
			to_chat(owner, span_notice("Ваши рейдеры захватили [new_slaves] рабов. Всего рабочих: [total_workers]."))

	if(!total_units && !total_profit_money)
		return null

	var/estate_levy = 0
	var/import_tariff = 0
	if(patron == /datum/patron/inhumen/matthios && total_profit_money > 0)
		var/voluntary_multiplier = rand(50, 150) / 100
		total_profit_money *= voluntary_multiplier

	if(patron == /datum/patron/inhumen/baotha)
		if(prob(30))
			total_profit_money = 0
		if(prob(30))
			total_profit_money *= 2
	if(total_profit_money > 0)
		total_profit_money = ceil(total_profit_money)
		if(is_foreign)
			if(patron != /datum/patron/inhumen/matthios) //FREEDOM OF TRANSACTION
				var/datum/fund/foreign_estate_fund = new("Foreign Estate Income for [owner.real_name]", owner, total_profit_money, CURRENCY_MAMMON)
				estate_levy = SStreasury.apply_tax(foreign_estate_fund, total_profit_money, TAX_CATEGORY_ESTATE_LEVY, "Foreign estate levy income")
				import_tariff = SStreasury.apply_tax(foreign_estate_fund, foreign_estate_fund.balance, TAX_CATEGORY_IMPORT_TARIFF, "Foreign estate import tariff")
				total_profit_money = foreign_estate_fund.balance
				qdel(foreign_estate_fund)
			send_foreign_estate_income_mail(owner, total_profit_money, estate_levy, import_tariff)
		else
			var/datum/fund/owner_account = SStreasury.get_account(owner)
			if(owner_account)
				if(patron != /datum/patron/inhumen/matthios) //FREEDOM OF TRANSACTION
					estate_levy = SStreasury.apply_tax(owner_account, total_profit_money, TAX_CATEGORY_ESTATE_LEVY, "Estate levy income")
					total_profit_money = total_profit_money - estate_levy
				SStreasury.generate_money_account(total_profit_money, owner)

	var/message = "За этот дае ваше имение поставило Короне: "
	if(is_foreign)
		message = "За этот дае ваше имение реализовало на рынке: "
	for(var/good in produced_summary)
		message += "[produced_summary[good]]x [get_readable_good_name(good)]; "

	if(total_profit_money)
		if(patron == /datum/patron/inhumen/matthios)
			message += "ваши товарищи добровольно выслали вам [total_profit_money] маммон"
		else
			message += "чистая прибыль составила [total_profit_money] маммон"
		if(estate_levy)
			message += ", за вычетом крестьянского оброка в размере [estate_levy] маммон"
		if(import_tariff)
			message += (estate_levy ? " и " : ", за вычетом ") + "импортного тарифа в размере [import_tariff] маммон"
		if(is_foreign)
			message += ". Средства отправлены вам по почте HERMES"
		message += "."
	else
		if(patron == /datum/patron/inhumen/baotha)
			message += "ваш казначей, по-видимому, слишком увлечён праздным весельем, и прибыль от поместья не поступила."
		else if(patron == /datum/patron/inhumen/matthios)
			message += "ваши товарищи решили не высылать вам маммон в этот раз."
		else
			message += "чистая прибыль от поместья отсутствует."
	if(owner.client)
		to_chat(owner, span_notice(message))

	return list(
		"products" = produced_summary,
		"money" = total_profit_money
	)

/datum/targetting_datum/basic/estate_levy/can_attack(mob/living/living_mob, atom/the_target)
	if(!isliving(the_target))
		return FALSE
	var/mob/living/target = the_target
	if(QDELETED(target) || target.client || target.mind || target.key)
		return FALSE
	var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/levy = living_mob
	if(!istype(levy) || target == levy.levy_owner || target == living_mob)
		return FALSE
	if(target != levy.levy_defense_target && !(HAS_TRAIT(target, TRAIT_CONTRACT_HOSTILE) || istype(target, /mob/living/simple_animal/hostile) || (FACTION_BANDITS in target.faction) || (FACTION_HOSTILE in target.faction) || ("quest" in target.faction)))
		return FALSE
	return ..()

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy
	name = "Estate Levy"
	npc_archetype = /datum/npc_archetype/highwayman/light
	faction = list("estate_levy")
	ambushable = FALSE
	pet_passive = TRUE
	var/mob/living/carbon/human/levy_owner
	var/turf/levy_hold_position
	var/mob/living/levy_defense_target
	var/levy_ready = FALSE

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/after_creation()
	..()
	name = "Estate Levy"
	job = "Estate Levy"
	faction = list("estate_levy")
	pet_passive = TRUE
	if(ai_controller)
		var/datum/targetting_datum/basic/estate_levy/targetting = new
		ai_controller.set_blackboard_key(BB_TARGETTING_DATUM, targetting)
		ai_controller.set_blackboard_key(BB_PET_TARGETING_DATUM, targetting)
		ai_controller.remove_subtree(/datum/ai_planning_subtree/being_a_minion)
		ai_controller.add_subtree_at(/datum/ai_planning_subtree/estate_levy_guard)
		clear_levy_combat()
		if(!QDELETED(levy_owner))
			if(levy_owner.mind?.current)
				faction |= "[levy_owner.mind.current.real_name]_faction"
			ai_controller.set_blackboard_key(BB_FOLLOW_TARGET, levy_owner)
			ai_controller.wake_for_combat()
	AddElement(/datum/element/relay_attackers)
	RegisterSignal(src, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_levy_attacked))
	RegisterSignal(src, COMSIG_LIVING_DEATH, PROC_REF(on_levy_death))
	ADD_TRAIT(src, TRAIT_DUSTABLE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUST_DELETE_GEAR, TRAIT_GENERIC)
	levy_ready = TRUE
	QDEL_IN(src, 5 MINUTES)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/Destroy()
	unbind_levy_owner()
	return ..()

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/can_receive_levy_orders()
	return !QDELETED(src) && levy_ready && stat != DEAD && !client && !key && !mind?.key && ai_controller

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/bind_levy_owner(mob/living/carbon/human/new_owner)
	if(QDELETED(new_owner) || levy_owner == new_owner)
		return
	unbind_levy_owner()
	levy_owner = new_owner
	LAZYADD(levy_owner.estate_levy_soldiers, src)
	levy_owner.request_attack_relay()
	RegisterSignal(levy_owner, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_levy_owner_attacked))
	RegisterSignals(levy_owner, list(COMSIG_MOB_ITEM_BEING_ATTACKED, COMSIG_MOB_ITEM_POST_SWINGDELAY_ATTACKED), PROC_REF(on_levy_owner_weapon_attack))
	RegisterSignal(levy_owner, COMSIG_ATOM_ATTACK_ANIMAL, PROC_REF(on_levy_owner_animal_attack))
	RegisterSignal(levy_owner, COMSIG_MOB_ATTACKED_BY_HAND, PROC_REF(on_levy_owner_hand_attack))
	RegisterSignal(levy_owner, COMSIG_MOB_ATTACKED_BY_BITE, PROC_REF(on_levy_owner_bitten))
	RegisterSignal(levy_owner, COMSIG_PARENT_QDELETING, PROC_REF(on_levy_owner_deleted))
	if(ai_controller)
		ai_controller.set_blackboard_key(BB_FOLLOW_TARGET, levy_owner)
		ai_controller.wake_for_combat()

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/unbind_levy_owner()
	if(!levy_owner)
		return
	var/mob/living/carbon/human/old_owner = levy_owner
	levy_owner = null
	LAZYREMOVE(old_owner.estate_levy_soldiers, src)
	UnregisterSignal(old_owner, list(COMSIG_ATOM_WAS_ATTACKED, COMSIG_MOB_ITEM_BEING_ATTACKED, COMSIG_MOB_ITEM_POST_SWINGDELAY_ATTACKED, COMSIG_ATOM_ATTACK_ANIMAL, COMSIG_MOB_ATTACKED_BY_HAND, COMSIG_MOB_ATTACKED_BY_BITE, COMSIG_PARENT_QDELETING))
	if(!QDELETED(old_owner))
		old_owner.release_attack_relay()
	if(ai_controller?.blackboard[BB_FOLLOW_TARGET] == old_owner)
		ai_controller.clear_blackboard_key(BB_FOLLOW_TARGET)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_deleted(datum/source)
	SIGNAL_HANDLER
	unbind_levy_owner()

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_death(mob/living/source, gibbed)
	SIGNAL_HANDLER
	unbind_levy_owner()

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/clear_levy_combat()
	levy_defense_target = null
	if(!ai_controller)
		return
	ai_controller.CancelActions()
	ai_controller.blackboard[BB_MOB_AGGRO_TABLE] = list()
	for(var/target_key in list(BB_BASIC_MOB_CURRENT_TARGET, BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION, BB_HIGHEST_THREAT_MOB, BB_CURRENT_PET_TARGET, BB_BASIC_MOB_RETALIATE_LIST, BB_TARGET_LAST_SEEN, BB_TARGET_LAST_SEEN_TURF, BB_TARGET_SEARCH_TURF))
		ai_controller.clear_blackboard_key(target_key)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/valid_levy_target(atom/target)
	if(!ai_controller || QDELETED(target) || target == levy_owner || target == src)
		return FALSE
	var/datum/targetting_datum/basic/estate_levy/targetting = ai_controller.blackboard[BB_TARGETTING_DATUM]
	if(!istype(targetting) || !targetting.can_attack(src, target))
		return FALSE
	var/maintain_range = ai_controller.blackboard[BB_AGGRO_MAINTAIN_RANGE] || 12
	return z == target.z && get_dist(src, target) <= maintain_range

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/focus_levy_target(mob/living/target)
	if(!can_receive_levy_orders() || !valid_levy_target(target))
		return FALSE
	var/mob/living/current_target = ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target != target)
		ai_controller.CancelActions()
		ai_controller.clear_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET_HIDING_LOCATION)
		ai_controller.clear_blackboard_key(BB_TARGET_SEARCH_TURF)
	ai_controller.clear_blackboard_key(BB_FOLLOW_TARGET)
	ai_controller.clear_blackboard_key(BB_TRAVEL_DESTINATION)
	var/datum/component/ai_aggro_system/aggro = GetComponent(/datum/component/ai_aggro_system)
	aggro?.add_threat_to_mob_capped(target, 40, 40)
	ai_controller.set_blackboard_key(BB_CURRENT_PET_TARGET, target)
	ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, target)
	ai_controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, target)
	ai_controller.remember_target_at(target)
	ai_controller.nudge_target_scan()
	ai_controller.wake_for_combat()
	return TRUE

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/defend_levy_owner(mob/living/source, atom/attacker)
	if(source != levy_owner || QDELETED(source) || source.stat == DEAD || !can_receive_levy_orders() || !isliving(attacker))
		return
	var/maintain_range = ai_controller.blackboard[BB_AGGRO_MAINTAIN_RANGE] || 12
	if(z != source.z || get_dist(src, source) > maintain_range)
		return
	var/mob/living/living_attacker = attacker
	if(living_attacker.client || living_attacker.mind || living_attacker.key)
		return
	var/mob/living/previous_target = levy_defense_target
	levy_defense_target = living_attacker
	if(!focus_levy_target(living_attacker))
		levy_defense_target = previous_target

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	defend_levy_owner(source, attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_weapon_attack(mob/living/source, mob/living/victim, mob/living/attacker, obj/item/weapon)
	SIGNAL_HANDLER
	if(victim == source && weapon?.force)
		defend_levy_owner(source, attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_animal_attack(mob/living/source, mob/living/attacker)
	SIGNAL_HANDLER
	defend_levy_owner(source, attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_hand_attack(mob/living/source, mob/living/attacker, atom/victim, datum/martial_art/style)
	SIGNAL_HANDLER
	if(attacker?.cmode)
		defend_levy_owner(source, attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_owner_bitten(mob/living/source, mob/living/attacker)
	SIGNAL_HANDLER
	defend_levy_owner(source, attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/on_levy_attacked(mob/living/source, atom/attacker, damage)
	SIGNAL_HANDLER
	if(!can_receive_levy_orders() || !isliving(attacker) || attacker == src)
		return
	var/mob/living/living_attacker = attacker
	if(living_attacker.client || living_attacker.mind || living_attacker.key)
		ai_controller.CancelActions()
		ai_controller.forget_target(living_attacker)
		ai_controller.set_blackboard_key(BB_BASIC_MOB_FLEE_TARGET, living_attacker)
		ai_controller.wake_for_combat()
		return
	if(!valid_levy_target(ai_controller.blackboard[BB_CURRENT_PET_TARGET]))
		focus_levy_target(living_attacker)

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/order_levy_follow()
	if(!can_receive_levy_orders() || QDELETED(levy_owner))
		return FALSE
	clear_levy_combat()
	levy_hold_position = null
	ai_controller.clear_blackboard_key(BB_TRAVEL_DESTINATION)
	ai_controller.set_blackboard_key(BB_FOLLOW_TARGET, levy_owner)
	ai_controller.wake_for_combat()
	return TRUE

/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/proc/order_levy_hold(turf/position)
	if(!can_receive_levy_orders() || !position || position.z != z)
		return FALSE
	clear_levy_combat()
	levy_hold_position = position
	ai_controller.clear_blackboard_key(BB_FOLLOW_TARGET)
	ai_controller.set_blackboard_key(BB_TRAVEL_DESTINATION, position)
	ai_controller.wake_for_combat()
	return TRUE

/datum/ai_planning_subtree/estate_levy_guard/SelectBehaviors(datum/ai_controller/controller, seconds_per_tick)
	var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/levy = controller.pawn
	if(!istype(levy) || !levy.can_receive_levy_orders())
		return SUBTREE_RETURN_FINISH_PLANNING
	if(levy.levy_defense_target && !levy.valid_levy_target(levy.levy_defense_target))
		levy.levy_defense_target = null
	var/list/aggro_table = controller.blackboard[BB_MOB_AGGRO_TABLE]
	if(length(aggro_table))
		for(var/mob/threat as anything in aggro_table.Copy())
			if(!levy.valid_levy_target(threat))
				controller.forget_target(threat)
	var/atom/commanded_target = controller.blackboard[BB_CURRENT_PET_TARGET]
	if(commanded_target && !levy.valid_levy_target(commanded_target))
		controller.CancelActions()
		controller.clear_blackboard_key(BB_CURRENT_PET_TARGET)
		controller.forget_target(commanded_target)
		commanded_target = null
	var/atom/current_target = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(current_target && !levy.valid_levy_target(current_target))
		controller.CancelActions()
		controller.forget_target(current_target)
		current_target = null
	var/atom/highest_threat = controller.blackboard[BB_HIGHEST_THREAT_MOB]
	if(highest_threat && !levy.valid_levy_target(highest_threat))
		controller.forget_target(highest_threat)
		highest_threat = null
	var/mob/living/flee_target = controller.blackboard[BB_BASIC_MOB_FLEE_TARGET]
	if(flee_target)
		if(QDELETED(flee_target) || flee_target.stat == DEAD || flee_target.z != levy.z || !can_see(levy, flee_target, 8))
			controller.CancelActions()
			controller.clear_blackboard_key(BB_BASIC_MOB_FLEE_TARGET)
		else
			controller.queue_behavior(/datum/ai_behavior/run_away_from_target, BB_BASIC_MOB_FLEE_TARGET, BB_BASIC_MOB_FLEE_TARGET_HIDING_LOCATION)
			return SUBTREE_RETURN_FINISH_PLANNING
	if(SHOULD_RESIST(levy) || !(levy.mobility_flags & MOBILITY_STAND))
		return
	if(commanded_target)
		if(current_target != commanded_target)
			controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, commanded_target)
		return
	if(current_target)
		return
	if(highest_threat)
		controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, highest_threat)
		return
	if(levy.levy_hold_position)
		if(levy.levy_hold_position.z == levy.z && !levy.Adjacent(levy.levy_hold_position))
			controller.set_blackboard_key(BB_TRAVEL_DESTINATION, levy.levy_hold_position)
			controller.queue_behavior(/datum/ai_behavior/travel_towards/hold/adjacent, BB_TRAVEL_DESTINATION)
		return SUBTREE_RETURN_FINISH_PLANNING
	if(!QDELETED(levy.levy_owner) && levy.levy_owner.z == levy.z && get_dist(levy, levy.levy_owner) <= 12)
		if(controller.blackboard[BB_FOLLOW_TARGET] != levy.levy_owner)
			controller.set_blackboard_key(BB_FOLLOW_TARGET, levy.levy_owner)
		controller.queue_behavior(/datum/ai_behavior/follow_friend, BB_FOLLOW_TARGET)
		return SUBTREE_RETURN_FINISH_PLANNING

/datum/action/cooldown/spell/minion_order/estate_levy
	name = "Order Estate Levy"
	desc = "Order your estate soldiers within 12 tiles.<br>\
	<br>\
	Cast on a turf: Order all nearby estate soldiers to move there.<br>\
	Cast on yourself: Recall estate soldiers and set them to retaliate-only.<br>\
	Cast on a hostile NPC: Order all estate soldiers to attack that target. They will never target players.<br>\
	Cast on one of your soldiers: Toggle its stance between holding position and following you.<br>\
	<br>\
	Estate soldiers always prioritize fleeing from players that are attacking them."
	button_icon = 'icons/mob/actions/mage_conjure.dmi'
	button_icon_state = "order_servants"
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_MIND | SPELL_REQUIRES_SAME_Z
	associated_stat = null
	zizo_spell = FALSE
	aim_assist = FALSE

/datum/action/cooldown/spell/minion_order/estate_levy/is_wheel_selectable()
	return click_to_activate

/datum/action/cooldown/spell/minion_order/estate_levy/process_minions(order_type, turf/target_location, mob/living/target, faction_tag)
	var/mob/living/carbon/human/user = owner
	if(!istype(user) || !length(user.estate_levy_soldiers))
		to_chat(owner, span_warning("I have no estate soldiers to command."))
		reset_spell_cooldown()
		return
	if(order_type == "goto" && (!isopenturf(target_location) || target_location.is_blocked_turf()))
		to_chat(user, span_warning("That position is blocked."))
		reset_spell_cooldown()
		return
	if(order_type == "attack" && istype(target, /mob/living/carbon/human/species/human/northern/highwayman/estate_levy))
		var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/own_levy = target
		if(own_levy.levy_owner == user)
			order_type = "toggle_stance"
	if(order_type == "attack" && (QDELETED(target) || target.client || target.mind || target.key))
		to_chat(user, span_warning("My soldiers will not attack players."))
		reset_spell_cooldown()
		return
	var/count = 0
	var/list/soldiers = user.estate_levy_soldiers
	for(var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/levy as anything in soldiers.Copy())
		if(QDELETED(levy) || levy.levy_owner != user || !levy.can_receive_levy_orders() || levy.z != user.z || get_dist(levy, user) > order_range)
			continue
		switch(order_type)
			if("follow")
				if(levy.order_levy_follow())
					count++
			if("goto")
				if(levy.order_levy_hold(target_location))
					count++
			if("attack")
				if(levy.focus_levy_target(target))
					count++
			if("toggle_stance", "aggressive")
				if(levy != target)
					continue
				if(levy.levy_hold_position ? levy.order_levy_follow() : levy.order_levy_hold(get_turf(levy)))
					count++
	if(count)
		to_chat(user, span_notice("[count] estate [count == 1 ? "soldier obeys" : "soldiers obey"] my order."))
	else
		to_chat(user, span_warning("No estate soldiers can carry out that order."))
		reset_spell_cooldown()

/datum/action/cooldown/spell/manor/estate_levy_dismiss
	name = "Dismiss Estate Levy"
	desc = "Cast on yourself to send all your estate soldiers home, regardless of distance. Does not reset Rally Estate Levy's cooldown."
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "shieldsparkles"
	click_to_activate = TRUE
	self_cast_possible = TRUE
	cast_range = 1
	charge_required = FALSE
	primary_resource_type = SPELL_COST_NONE
	cooldown_time = 1 SECONDS
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_MIND | SPELL_REQUIRES_SAME_Z
	associated_skill = /datum/skill/misc/athletics
	associated_stat = null
	has_visual_effects = FALSE
	aim_assist = FALSE
	sound = null

/datum/action/cooldown/spell/manor/estate_levy_dismiss/is_wheel_selectable()
	return click_to_activate

/datum/action/cooldown/spell/manor/estate_levy_dismiss/is_valid_target(atom/cast_on)
	return cast_on == owner && ..()

/datum/action/cooldown/spell/manor/estate_levy_dismiss/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	if(!istype(user) || cast_on != user || !length(user.estate_levy_soldiers))
		to_chat(owner, span_warning("I have no estate soldiers to dismiss."))
		reset_spell_cooldown()
		return FALSE
	var/count = 0
	var/list/soldiers = user.estate_levy_soldiers
	for(var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/levy as anything in soldiers.Copy())
		if(QDELETED(levy) || levy.levy_owner != user || levy.client || levy.key || levy.mind?.key)
			continue
		qdel(levy)
		count++
	to_chat(user, span_notice("I dismiss [count] estate [count == 1 ? "soldier" : "soldiers"]."))
	return count > 0

/datum/action/cooldown/spell/manor/estate_levy
	name = "Rally Estate Levy"
	desc = "Call one lightly equipped estate soldier for every two workers serving at your outpost. The levy protects you from hostile creatures, but flees from players. Use Order Estate Levy to command them and Dismiss Estate Levy to send them home."
	button_icon_state = "warriors"
	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	charge_required = TRUE
	charge_time = 2 SECONDS
	cooldown_time = 10 MINUTES
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/manor/estate_levy/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	if(!istype(user) || !user.mind)
		return FALSE
	var/datum/manor/manor = user.mind.get_owned_manor()
	if(!manor)
		to_chat(user, span_warning("I have no estate outpost to call upon."))
		return FALSE
	var/list/outpost_data = manor.get_outpost_workers()
	var/summon_count = floor(outpost_data["workers"] / 2)
	if(summon_count <= 0)
		to_chat(user, span_warning("At least two workers must serve at your outpost to summon the levy."))
		return FALSE
	var/turf/target_turf = get_turf(cast_on)
	if(!isopenturf(target_turf) || target_turf.is_blocked_turf())
		to_chat(user, span_warning("The targeted location is blocked."))
		return FALSE
	var/list/spawn_turfs = list()
	for(var/turf/open/open_turf in range(2, target_turf))
		if(!open_turf.is_blocked_turf())
			spawn_turfs += open_turf
	if(!length(spawn_turfs))
		to_chat(user, span_warning("There is no room for the levy to assemble."))
		return FALSE
	var/faction_tag = "[user.mind.current.real_name]_faction"
	if(!(faction_tag in user.faction))
		user.faction |= faction_tag
	var/spawned = 0
	while(spawned < summon_count && length(spawn_turfs))
		var/turf/spawn_turf = pick(spawn_turfs)
		spawn_turfs -= spawn_turf
		var/mob/living/carbon/human/species/human/northern/highwayman/estate_levy/levy = new(spawn_turf)
		levy.faction |= faction_tag
		levy.pet_passive = TRUE
		if(levy.ai_controller)
			var/datum/targetting_datum/basic/estate_levy/targetting = new
			levy.ai_controller.set_blackboard_key(BB_TARGETTING_DATUM, targetting)
			levy.ai_controller.set_blackboard_key(BB_PET_TARGETING_DATUM, targetting)
		levy.bind_levy_owner(user)
		spawned++
	if(!spawned)
		return FALSE
	if(!user.mind.has_spell(/datum/action/cooldown/spell/minion_order/estate_levy))
		user.mind.AddSpell(new /datum/action/cooldown/spell/minion_order/estate_levy)
	if(!user.mind.has_spell(/datum/action/cooldown/spell/manor/estate_levy_dismiss))
		user.mind.AddSpell(new /datum/action/cooldown/spell/manor/estate_levy_dismiss)
	to_chat(user, span_notice("[spawned] estate [spawned == 1 ? "soldier answers" : "soldiers answer"] the call."))
	return TRUE

/obj/structure/roguemachine/mail/proc/can_open_manor_panel(mob/living/carbon/human/user)
	if(!istype(user) || !user.mind)
		return FALSE

	var/datum/manor_panel/access_probe = new(user)
	var/allowed = access_probe.can_have_manor(user)
	qdel(access_probe)
	return allowed

/obj/structure/roguemachine/mail/proc/open_manor_panel(mob/user)
	if(.)
		return
	if(!ishuman(user))
		return

	var/mob/living/carbon/human/H = user
	if(!Adjacent(H))
		return

	var/datum/manor_panel/panel = new(H)
	var/datum/manor/manor = panel.get_manor_for_user(H)
	if(!manor)
		qdel(panel)
		to_chat(H, span_warning("У этого персонажа пока нет доступного поместья."))
		return TRUE

	H.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/keyboard_enter.ogg', 50, FALSE, -1)
	panel.ui_interact(H)
	return TRUE
