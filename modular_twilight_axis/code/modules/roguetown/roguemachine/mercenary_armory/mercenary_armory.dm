/proc/is_own_merc_medal(mob/living/carbon/human/user, obj/item/medal)
	if(!ishuman(user) || !istype(medal))
		return FALSE

	if(!is_mercenary_job(user))
		return FALSE

	return medal.type == get_merc_medal_type(user.merctype)

/obj/structure/roguemachine/mail
	var/obj/item/loaded_merc_medal
	var/datum/weakref/merc_medal_owner
	var/datum/merc_armory_panel/merc_armory

/obj/structure/roguemachine/mail/attackby(obj/item/P, mob/user, params)
	if(istype(P, /obj/item/clothing/neck/roguetown/luckcharm/mercmedal))
		if(load_merc_medal(P, user))
			return
	return ..()

/obj/structure/roguemachine/mail/Destroy()
	QDEL_NULL(merc_armory)
	return_merc_medal()
	return ..()

/obj/structure/roguemachine/mail/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	if(gone == loaded_merc_medal)
		loaded_merc_medal = null
		merc_medal_owner = null

/obj/structure/roguemachine/mail/proc/load_merc_medal(obj/item/medal, mob/living/carbon/human/user)
	if(!is_own_merc_medal(user, medal))
		to_chat(user, span_warning("The machine doesn't respond."))
		return FALSE

	if(loaded_merc_medal)
		to_chat(user, span_warning("There is already a medal inside."))
		return TRUE

	if(!user.transferItemToLoc(medal, src))
		return TRUE

	loaded_merc_medal = medal
	merc_medal_owner = WEAKREF(user)
	playsound(src, 'sound/misc/coininsert.ogg', 100, FALSE, -1)
	open_merc_armory(user)
	return TRUE

/obj/structure/roguemachine/mail/proc/return_merc_medal()
	if(!loaded_merc_medal)
		return

	var/obj/item/medal = loaded_merc_medal
	var/mob/living/owner = merc_medal_owner?.resolve()
	loaded_merc_medal = null
	merc_medal_owner = null

	medal.forceMove(drop_location())
	if(owner && owner.Adjacent(src))
		owner.put_in_hands(medal)
		to_chat(owner, span_notice("I take [medal] out of [src]."))

/obj/structure/roguemachine/mail/proc/open_merc_armory(mob/living/carbon/human/user)
	if(!merc_armory)
		merc_armory = new(src)
	merc_armory.ui_interact(user)

/datum/merc_armory_panel
	var/obj/structure/roguemachine/mail/host

/datum/merc_armory_panel/New(obj/structure/roguemachine/mail/host)
	src.host = host

/datum/merc_armory_panel/Destroy()
	SStgui.close_uis(src)
	host = null
	return ..()

/datum/merc_armory_panel/ui_host(mob/user)
	return host

/datum/merc_armory_panel/ui_state(mob/user)
	return GLOB.human_adjacent_state

/datum/merc_armory_panel/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MercenaryArmory", "MERCENARY'S GUILD")
		ui.open()

/datum/merc_armory_panel/ui_status(mob/user, datum/ui_state/state)
	if(!is_medal_owner(user) || !user.Adjacent(host))
		return UI_CLOSE
	return ..()

/datum/merc_armory_panel/ui_close(mob/user)
	. = ..()
	if(!QDELETED(host) && is_medal_owner(user))
		host.return_merc_medal()

/datum/merc_armory_panel/proc/is_medal_owner(mob/user)
	if(QDELETED(host) || !host.loaded_merc_medal)
		return FALSE
	return host.merc_medal_owner?.resolve() == user

/datum/merc_armory_panel/proc/get_item_category(item_path)
	if(ispath(item_path, /obj/item/rogueweapon/scabbard))
		return "Gear"
	if(ispath(item_path, /obj/item/storage))
		return "Gear"
	if(ispath(item_path, /obj/item/rogueweapon))
		return "Weapons"
	if(ispath(item_path, /obj/item/gun))
		return "Weapons"
	return "Apparel"

/datum/merc_armory_panel/ui_data(mob/user)
	var/mob/living/carbon/human/buyer = user
	var/datum/advclass/merc_class = buyer.get_advclass_datum()
	var/datum/fund/account = SStreasury.get_account(buyer)
	var/obj/item/medal = host.loaded_merc_medal

	var/list/items_data = list()
	for(var/item_path in get_merc_armory_stock(buyer))
		var/price = get_merc_armory_price(item_path)
		if(price <= 0)
			continue
		if(get_merc_armory_round_stock(buyer, item_path) <= 0)
			continue
		var/obj/item/item_type = item_path
		items_data += list(list(
			"ref" = "[item_path]",
			"name" = title_case(initial(item_type.name)),
			"category" = get_item_category(item_path),
			"qty" = 1,
			"price_base" = price,
			"price_tariff" = 0,
			"price" = price,
			"has_stats" = item_has_stat_card(item_path) ? TRUE : FALSE,
		))

	var/margin_label = "Porters' Margin"
	if(SSmerchant_trade?.gnome_automation_unlocked)
		margin_label = "Gnomes' Margin"

	return list(
		"motto" = "MERCENARY'S GUILD",
		"can_read" = buyer.can_read(host, TRUE) ? TRUE : FALSE,
		"has_account" = account ? TRUE : FALSE,
		"balance" = account ? round(account.balance) : 0,
		"class_name" = merc_class ? merc_class.name : "Sellsword",
		"medal_name" = medal ? title_case(medal.name) : "",
		"margin_label" = margin_label,
		"margin_pct" = round(get_merc_armory_fee() * 100),
		"items" = items_data,
	)

/datum/merc_armory_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE

	var/mob/living/carbon/human/buyer = usr
	if(!is_medal_owner(buyer))
		return TRUE

	switch(action)
		if("eject")
			ui.close()
			return TRUE

		if("preview")
			var/item_path = text2path(params["ref"])
			if(!(item_path in get_merc_armory_stock(buyer)))
				return FALSE
			if(!buyer.can_read(host, TRUE))
				return FALSE
			show_item_stats(buyer, list(item_path))
			return FALSE

		if("buy")
			var/item_path = text2path(params["ref"])
			if(!(item_path in get_merc_armory_stock(buyer)))
				return TRUE
			buy_item(buyer, item_path)
			return TRUE

/datum/merc_armory_panel/proc/buy_item(mob/living/carbon/human/buyer, item_path)
	var/price = get_merc_armory_price(item_path)
	if(price <= 0)
		return

	if(get_merc_armory_round_stock(buyer, item_path) <= 0)
		to_chat(buyer, span_warning("The machine doesn't respond."))
		return

	var/obj/item/item_type = item_path
	var/item_name = initial(item_type.name)
	var/datum/fund/account = SStreasury.get_account(buyer)
	if(!account)
		to_chat(buyer, span_warning("I have no account with the Meister."))
		return

	var/reason = "Mercenary's Guild armory ([item_name])"
	if(!SStreasury.burn(account, price, reason, LEDGER_CITIZEN_CONTRACT_PAID))
		to_chat(buyer, span_warning("I don't have enough mammon."))
		return

	add_merc_armory_round_sale(buyer, item_path)
	var/obj/item/bought = new item_path(get_turf(buyer))
	bought.atc_sealed = TRUE
	buyer.put_in_hands(bought)
	host.visible_message(span_warning("[buyer] receives something."))
	playsound(host.loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
	log_game("[key_name(buyer)] bought [item_path] for [price] mammon from the Mercenary's Guild armory at [host].")
