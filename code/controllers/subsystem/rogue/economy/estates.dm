/proc/estate_choice_name(estate_id)
	if(!istext(estate_id) || !length(estate_id)) // TA EDIT START
		return null
	// TA EDIT END
	if(estate_id == ESTATE_LANDLESS)
		return "Landless"
	var/datum/economic_region/region = GLOB.economic_regions[estate_id]
	if(region)
		return region.name
	//var/datum/estate_realm/realm = GLOB.estate_realms[estate_id] //TA EDIT
	return "Landless" //TA EDIT

/proc/estate_good_names(list/estate_goods, weight)
	var/list/good_ids = list()
	for(var/good_id in estate_goods)
		if(estate_goods[good_id] == weight)
			good_ids += good_id
	return trade_good_names(good_ids)

/datum/noble_estate
	var/region_id = TRADE_REGION_KINGSFIELD
	var/rank = NOBLE_RANK_NONE
/*	var/pay_rank = NOBLE_RANK_NONE
	var/coin_override = 0
	var/undelivered_days = 0
	var/undelivered_gifts = 0
	var/unsent_parcels = 0
	var/unsent_gifts = 0

/datum/noble_estate/proc/daily_income()
	var/coin = coin_override
	if(!coin)
		switch(max(rank, pay_rank))
			if(NOBLE_RANK_ROYAL)
				coin = ESTATE_COIN_ROYAL
			if(NOBLE_RANK_PEER)
				coin = ESTATE_COIN_PEER
			if(NOBLE_RANK_GENTRY)
				coin = ESTATE_COIN_GENTRY
	if(get_realm())
		coin = whole_mammon(coin * (1 - ESTATE_FOREIGN_ATC_FEE))
	return coin

/datum/noble_estate/proc/parcels_per_day()
	var/parcels = 0
	switch(max(rank, pay_rank))
		if(NOBLE_RANK_ROYAL)
			parcels = ESTATE_PARCELS_ROYAL
		if(NOBLE_RANK_PEER)
			parcels = ESTATE_PARCELS_PEER
		if(NOBLE_RANK_GENTRY)
			parcels = ESTATE_PARCELS_GENTRY
	if(get_realm())
		parcels *= 1 - ESTATE_FOREIGN_ATC_FEE
	return parcels*/ //TA EDIT

/datum/noble_estate/proc/get_region()
	if(rank == NOBLE_RANK_NONE || region_id == ESTATE_LANDLESS) //TA EDIT
		return null
	return GLOB.economic_regions[region_id] || GLOB.economic_regions[TRADE_REGION_KINGSFIELD]

/datum/noble_estate/proc/get_realm()
	if(rank == NOBLE_RANK_NONE) //TA EDIT
		return null
	return GLOB.estate_realms[region_id]

/datum/noble_estate/proc/estate_name()
	var/datum/economic_region/region = get_region()
	if(region)
		return region.name
	var/datum/estate_realm/realm = get_realm()
	return realm?.name

/datum/controller/subsystem/economy/proc/estate_region_pref(mob/living/H, client/C)
	var/datum/preferences/prefs = C?.prefs || H.client?.prefs || GLOB.preferences_datums[ckey(H.mind?.key)]
	var/region_id = prefs?.estate_region
	if(!estate_choice_name(region_id))
		return TRADE_REGION_KINGSFIELD
	return region_id

/datum/controller/subsystem/economy/proc/register_estate(mob/living/H, rank = NOBLE_RANK_NONE, client/C) //TA EDIT
	if(!H)
		return
	var/datum/noble_estate/E = estates[H]
	var/is_new = !E
	if(is_new)
		E = new()
		E.region_id = estate_region_pref(H, C)
		estates[H] = E
	var/was_ranked = E.rank > NOBLE_RANK_NONE
	E.rank = max(E.rank, rank)
	//E.pay_rank = max(E.pay_rank, pay_rank) //TA EDIT
	if(!was_ranked && E.rank > NOBLE_RANK_NONE)
		var/estate_name = E.estate_name()
		if(estate_name)
			record_featured_object_stat(FEATURED_STATS_ESTATES, estate_name)
	if(ishuman(H))
		var/mob/living/carbon/human/human = H
		human.noble_rank = E.rank
	/*if(coin_override) //TA EDIT START
		E.coin_override = coin_override
	if(is_new && grant_now)
		SStreasury.grant_estate_income(H, E.daily_income(), TRUE)*/

/datum/controller/subsystem/economy/proc/get_manor_owners()
	var/list/manor_owners = list()
	for(var/mob/living/carbon/human/H as anything in estates)
		manor_owners |= H
	for(var/mob/living/carbon/human/H in GLOB.player_list)
		if(H.mind?.get_owned_manor())
			manor_owners |= H
	return manor_owners

/datum/controller/subsystem/economy/proc/process_manor_shipments()
	for(var/mob/living/carbon/human/H as anything in get_manor_owners())
		if(QDELETED(H))
			estates -= H
			continue
		if(!H.mind)
			continue
		var/datum/manor/manor = H.mind.get_owned_manor()
		if(!manor)
			continue
		manor.ensure_initialized(H)
		for(var/datum/workstation/workstation in manor.workstations)
			if(workstation.workers_employed <= 0 || !length(workstation.shipment_items))
				continue
			var/list/shipment_options = list()
			for(var/item_type in workstation.shipment_items)
				if(ispath(item_type, /obj/item) && workstation.shipment_items[item_type] > 0)
					shipment_options[item_type] = workstation.shipment_items[item_type]
			if(!length(shipment_options))
				continue
			var/chance = min(workstation.workers_employed * MANOR_SHIPMENT_CHANCE_PER_WORKER, MANOR_SHIPMENT_CHANCE_MAX)
			if(!prob(chance))
				continue
			//TA EDIT START
			var/items_per_shipment = rand(1, min(2, length(shipment_options)))
			for(var/i in 1 to items_per_shipment)
				var/item_type = pickweight(shipment_options)
				manor.pending_shipments[item_type] = (manor.pending_shipments[item_type] || 0) + 1
				shipment_options -= item_type
			//TA EDIT END

		var/datum/economic_region/region = manor.get_economic_region(H) //TA EDIT
		if(!region?.is_region_blockaded)
			ship_manor_shipments(H, manor)
		//TA EDIT START
		else if(prob(manor.get_outpost_delivery_chance()))
			ship_manor_shipments(H, manor)
		//TA EDIT END

/datum/controller/subsystem/economy/proc/release_manor_backlogs()
	for(var/mob/living/carbon/human/H as anything in get_manor_owners())
		CHECK_TICK
		if(QDELETED(H) || !H.mind)
			continue
		var/datum/manor/manor = H.mind.get_owned_manor()
		if(!manor)
			continue
		var/datum/economic_region/region = manor.get_economic_region(H) //TA EDIT
		if(region?.is_region_blockaded)
			continue
		manor.process_blocked_production(H)
		ship_manor_shipments(H, manor)

/datum/controller/subsystem/economy/proc/ship_manor_shipments(mob/living/carbon/human/H, datum/manor/manor)
	if(!H || !manor || !length(manor.pending_shipments))
		return
	if(QDELETED(SSroguemachine.hermailermaster))
		send_ooc_note("<b>MEISTER:</b> HERMES is down. Your manor's shipments will not arrive until it is restored.", name = H.real_name)
		return

	var/list/items = list()
	for(var/item_type in manor.pending_shipments)
		var/item_count = manor.pending_shipments[item_type]
		if(!ispath(item_type, /obj/item) || item_count <= 0)
			continue
		for(var/i in 1 to item_count)
			items += new item_type()
	manor.pending_shipments.Cut() //TA EDIT END
	if(!length(items))
		return

	var/list/deliveries = list()
	var/obj/item/storage/roguebag/estate/sack = new_estate_sack(deliveries)
	for(var/obj/item/I as anything in items)
		if(SEND_SIGNAL(sack, COMSIG_TRY_STORAGE_INSERT, I, null, TRUE, FALSE))
			continue
		sack = new_estate_sack(deliveries)
		if(!SEND_SIGNAL(sack, COMSIG_TRY_STORAGE_INSERT, I, null, TRUE, FALSE))
			deliveries += I
	//var/sender = realm ? realm.sender : "[E.estate_name()] Estate" //TA EDIT
	for(var/obj/item/delivery as anything in deliveries)
		if(istype(delivery, /obj/item/storage/roguebag/estate) && !length(delivery.contents))
			qdel(delivery)
			continue
		if(!deliver_mail(delivery, H.real_name, manor.manor_name)) //TA EDIT
			qdel(delivery)
		//if(realm) //TA EDIT
			//send_ooc_note("<b>MEISTER:</b> ATC has remitted rent from your [realm.name] estate to the HERMES.", name = H.real_name) //TA EDIT

/datum/controller/subsystem/economy/proc/new_estate_sack(list/deliveries)
	var/obj/item/storage/roguebag/estate/sack = new()
	deliveries += sack
	return sack
