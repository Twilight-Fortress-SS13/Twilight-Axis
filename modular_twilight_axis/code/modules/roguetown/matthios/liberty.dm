#define MATTHIOS_FAVOR_TIER_ONE 1000
#define MATTHIOS_FAVOR_TIER_TWO 2000
#define MATTHIOS_COMMISSION_BASE 50
#define MATTHIOS_COMMISSION_TIER_ONE 30
#define MATTHIOS_COMMISSION_TIER_TWO 10
#define MATTHIOS_BLOCKADE_COST 3000
#define MATTHIOS_BLOCKADE_LIMIT 2
#define MATTHIOS_SMUGGLER_COST 300
#define MATTHIOS_COUNTERFEIT_COST 50
#define MATTHIOS_COUNTERFEIT_AMOUNT 10
#define MATTHIOS_MIN_LISTED_VALUE 10
#define MATTHIOS_MARKET_PRICE_PERCENT 60

GLOBAL_LIST_EMPTY(matthios_idols)
GLOBAL_VAR_INIT(matthios_favor, 0)
GLOBAL_VAR_INIT(matthios_points, 0)
GLOBAL_VAR_INIT(matthios_next_idol, 0)
GLOBAL_VAR_INIT(matthios_last_blockade_day, -1)
GLOBAL_VAR_INIT(matthios_blockades_ordered, 0)
GLOBAL_VAR_INIT(matthios_blockade_route, null)
GLOBAL_VAR_INIT(matthios_last_smuggler_day, -1)
GLOBAL_LIST_EMPTY(matthios_market_stock)

/datum/mind
	var/matthios_credit = 0

/obj
	var/matthios_contraband = FALSE

/obj/proc/mark_matthios_contraband()
	matthios_contraband = TRUE
	debris = null
	static_debris = null
	sellprice = 0
	static_price = TRUE

/obj/proc/inherit_matthios_contraband(obj/source)
	if(source?.matthios_contraband)
		mark_matthios_contraband()

/obj/item
	var/matthios_counterfeit = FALSE

/obj/item/roguecoin
	var/matthios_machine_ejection = FALSE

/obj/item/roguecoin/proc/matthios_finish_ejection()
	matthios_machine_ejection = FALSE

/obj/item/mark_matthios_contraband()
	if(matthios_contraband)
		return
	..()
	mark_as_looted()
	has_item_quality = TRUE
	item_quality = ITEM_QUALITY_LOOTED
	smeltresult = null
	salvage_result = null
	salvage_amount = 0
	unmintable = TRUE
	tat_trade_locked = TRUE
	materia = null
	grind_results = null
	juice_results = null
	if(!GetComponent(/datum/component/unsellable))
		AddComponent(/datum/component/unsellable, "is scavenged contraband")
	for(var/obj/item/child in contents)
		child.mark_matthios_contraband()

/datum/reagents
	var/matthios_reagents = FALSE

/datum/reagents/proc/transfer_matthios_provenance(datum/reagents/target, amount)
	if(!target || target == src || amount <= 0 || isliving(target.my_atom))
		return
	var/obj/item/source_item = my_atom
	if(!matthios_reagents && !(istype(source_item) && source_item.matthios_contraband))
		return
	target.matthios_reagents = TRUE
	var/obj/item/target_item = target.my_atom
	if(istype(target_item))
		target_item.mark_matthios_contraband()

/obj/item/roguecoin/gold/counterfeit
	matthios_counterfeit = TRUE
	sellprice = 0
	materia = null
	craft_blocked = TRUE
	unmintable = TRUE
	tat_trade_locked = TRUE

/obj/item/roguecoin/gold/counterfeit/dinar
	name = "dinar"
	desc = "The dinar is a gold coin."
	plural_name = "dinars"
	icon = 'modular_twilight_axis/lore/icons/zyb_valuable.dmi'

/obj/item/roguecoin/goldkrona/counterfeit
	matthios_counterfeit = TRUE
	sellprice = 0
	materia = null
	craft_blocked = TRUE
	unmintable = TRUE
	tat_trade_locked = TRUE

/obj/item/roguecoin/proc/counterfeit_face_value()
	return quantity * ((istype(src, /obj/item/roguecoin/goldkrona) || SSmapping.config.map_name == "Rockhill") ? 14 : 10)

/proc/matthios_counterfeit_type(map_name)
	switch(map_name)
		if("Rockhill")
			return /obj/item/roguecoin/goldkrona/counterfeit
		if("Desert Town")
			return /obj/item/roguecoin/gold/counterfeit/dinar
	return /obj/item/roguecoin/gold/counterfeit

/proc/matthios_counterfeit_label(map_name)
	switch(map_name)
		if("Rockhill")
			return "Поддельные кроны"
		if("Desert Town")
			return "Поддельные динары"
	return "Поддельные зенары"

/proc/is_matthios_follower(mob/user)
	if(QDELETED(user) || !ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	return istype(H.patron, /datum/patron/inhumen/matthios)

/proc/update_matthios_recipes(mob/living/pious, enabled)
	if(!pious.mind || !ishuman(pious))
		return
	var/static/list/recipes = list(/datum/crafting_recipe/roguetown/engineering/old_compass, /datum/crafting_recipe/roguetown/structure/idol_of_liberty)
	for(var/recipe in recipes)
		if(enabled)
			pious.mind.teach_crafting_recipe(recipe)
		else
			pious.mind.forget_crafting_recipe(recipe)
	if(pious.craftingthing)
		pious.craftingthing.cached_craftability = null
		pious.craftingthing.update_static_data_for_all_viewers()

/obj/item/old_compass
	name = "old compass"
	desc = "Говорят, лишь по-настоящему свободный человек способен найти свой путь в мире, полагаясь только на показания компаса."
	icon = 'modular_twilight_axis/icons/roguetown/misc/old_compass.dmi'
	icon_state = "compass_n"
	w_class = WEIGHT_CLASS_TINY
	var/datum/weakref/idol_target

/obj/item/old_compass/attack_self(mob/user)
	if(!is_matthios_follower(user) || loc != user || !user.canUseTopic(src, BE_CLOSE))
		return
	var/mob/living/carbon/human/H = user
	if(!(src in H.held_items))
		return
	var/list/choices = list()
	var/obj/structure/fluff/statue/matthios/current = idol_target?.resolve()
	if(current && !current.obj_broken)
		choices["Обновить показания"] = current
	for(var/obj/structure/fluff/statue/matthios/idol as anything in GLOB.matthios_idols)
		if(QDELETED(idol) || idol.obj_broken || !get_turf(idol))
			continue
		choices["[idol.liberty_label] (#[idol.liberty_id])"] = idol
	if(!length(choices))
		to_chat(H, span_warning("Компас не чувствует ни одного идола Свободы."))
		return
	var/choice = tgui_input_list(H, "К какому идолу направиться?", "old compass", choices)
	if(!choice || QDELETED(src) || !is_matthios_follower(H) || loc != H || !(src in H.held_items) || !H.canUseTopic(src, BE_CLOSE))
		return
	var/obj/structure/fluff/statue/matthios/idol = choices[choice]
	if(QDELETED(idol) || idol.obj_broken || !get_turf(idol))
		return
	idol_target = WEAKREF(idol)
	START_PROCESSING(SSobj, src)
	update_bearing(H, TRUE)

/obj/item/old_compass/process()
	var/obj/structure/fluff/statue/matthios/idol = idol_target?.resolve()
	if(QDELETED(idol) || idol.obj_broken || !get_turf(idol))
		idol_target = null
		if(icon_state != "compass_n")
			icon_state = "compass_n"
			if(ishuman(loc))
				var/mob/living/carbon/human/H = loc
				if(src in H.held_items)
					H.update_inv_hands()
		return PROCESS_KILL
	if(ishuman(loc))
		var/mob/living/carbon/human/H = loc
		if(is_matthios_follower(H) && (src in H.held_items))
			update_bearing(H)
			return
	if(icon_state != "compass_n")
		icon_state = "compass_n"
		if(ishuman(loc))
			var/mob/living/carbon/human/H = loc
			if(src in H.held_items)
				H.update_inv_hands()
	return PROCESS_KILL

/obj/item/old_compass/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(slot == ITEM_SLOT_HANDS && idol_target && is_matthios_follower(user))
		START_PROCESSING(SSobj, src)
	else
		STOP_PROCESSING(SSobj, src)
		icon_state = "compass_n"

/obj/item/old_compass/dropped(mob/user, silent = FALSE)
	. = ..()
	STOP_PROCESSING(SSobj, src)
	icon_state = "compass_n"

/obj/item/old_compass/Destroy()
	STOP_PROCESSING(SSobj, src)
	idol_target = null
	return ..()

/obj/item/old_compass/proc/update_bearing(mob/living/carbon/human/H, report = FALSE)
	var/obj/structure/fluff/statue/matthios/idol = idol_target?.resolve()
	var/turf/from = get_turf(H)
	var/turf/destination = get_turf(idol)
	if(!from || !destination)
		return
	var/direction = 0
	var/dx = destination.x - from.x
	var/dy = destination.y - from.y
	if(abs(dx) >= abs(dy) * 0.4142 && dx)
		direction |= dx > 0 ? EAST : WEST
	if(abs(dy) >= abs(dx) * 0.4142 && dy)
		direction |= dy > 0 ? NORTH : SOUTH
	var/static/list/states = list("1" = "compass_n", "2" = "compass_s", "4" = "compass_e", "8" = "compass_w", "5" = "compass_ne", "6" = "compass_se", "9" = "compass_nw", "10" = "compass_sw")
	var/static/list/directions = list("1" = "север", "2" = "юг", "4" = "восток", "8" = "запад", "5" = "северо-восток", "6" = "юго-восток", "9" = "северо-запад", "10" = "юго-запад")
	var/next_state = states["[direction]"] || "compass_n"
	if(icon_state != next_state)
		icon_state = next_state
		H.update_inv_hands()
	if(report)
		var/distance = max(abs(destination.x - from.x), abs(destination.y - from.y))
		var/direction_text = directions["[direction]"] || "на месте"
		var/height = destination.z - from.z
		to_chat(H, span_notice("[html_encode(idol.liberty_label)]: [direction_text], [distance] кл. по горизонтали, уровень высоты [destination.z] (перепад: [height])."))

/datum/crafting_recipe/roguetown/engineering/old_compass
	name = "old compass"
	category = "Misc"
	result = /obj/item/old_compass
	reqs = list(/obj/item/ingot/iron = 1)
	skillcraft = null
	craftdiff = 0
	verbage_simple = "craft"
	verbage = "crafts"
	always_availible = FALSE

/datum/crafting_recipe/roguetown/engineering/old_compass/can_craft_by(mob/user)
	return is_matthios_follower(user)

/datum/crafting_recipe/roguetown/structure/idol_of_liberty
	name = "idol of liberty"
	category = "Misc"
	result = /obj/structure/fluff/statue/matthios
	reqs = list(/obj/item/natural/stone = 3, /obj/item/natural/dirtclod = 2)
	skillcraft = null
	craftdiff = 0
	verbage_simple = "construct"
	verbage = "constructs"
	always_availible = FALSE

/datum/crafting_recipe/roguetown/structure/idol_of_liberty/can_craft_by(mob/user)
	return is_matthios_follower(user)

/datum/crafting_recipe/roguetown/structure/idol_of_liberty/TurfCheck(mob/user, turf/T)
	if(!T || !..())
		return FALSE
	var/static/list/forbidden_areas = typecacheof(list(
		/area/rogue/indoors/town/church,
		/area/rogue/indoors/town/steward,
		/area/rogue/indoors/town/warehouse,
		/area/rogue/indoors/town/vault,
		/area/rogue/under/town/basement/keep,
		/area/rogue/outdoors/exposed/town/keep,
		/area/rogue/indoors/town/manor,
	))
	var/area/build_area = get_area(T)
	if(is_type_in_typecache(build_area, forbidden_areas))
		to_chat(user, span_warning("Здесь нельзя воздвигнуть Идол Свободы."))
		return FALSE
	return TRUE

/obj/structure/fluff/statue/matthios
	var/liberty_id
	var/liberty_label = "idol of liberty"
	var/list/treasuretypes

/obj/structure/fluff/statue/matthios/Initialize(mapload)
	. = ..()
	treasuretypes = GLOB.offering_treasure_types + list(
		/obj/item/roguecoin,
		/obj/item/ingot/gold,
		/obj/item/ingot/silver,
		/obj/item/ingot/blacksteel,
	)
	GLOB.matthios_idols += src
	liberty_id = ++GLOB.matthios_next_idol
	var/area/idol_area = get_area(src)
	if(idol_area && liberty_label == "idol of liberty")
		liberty_label = idol_area.name

/obj/structure/fluff/statue/matthios/OnCrafted(dirin, mob/user)
	. = ..()
	var/turf/T = get_turf(src)
	if(!user || !T)
		return
	message_admins("[key_name_admin(user)] constructed an Idol of Liberty at [ADMIN_VERBOSEJMP(T)]")
	log_admin("[key_name(user)] constructed an Idol of Liberty at [AREACOORD(T)]")

/obj/structure/fluff/statue/matthios/attackby(obj/item/W, mob/user, params)
	if(!is_matthios_follower(user))
		return ..()
	liberty_offer_by_hand(W, user)

/obj/structure/fluff/statue/matthios/Destroy()
	GLOB.matthios_idols -= src
	return ..()

/obj/structure/fluff/statue/matthios/attack_right(mob/user)
	if(can_use_liberty(user))
		return ..()

/obj/structure/fluff/statue/matthios/get_mechanics_examine(mob/user)
	. = ..()
	if(is_matthios_follower(user))
		. += span_info("[html_encode(liberty_label)] (#[liberty_id])")
		. += span_info("ЛКМ - открыть дела братства. Выберите ценности или монеты из своего инвентаря, чтобы пожертвовать, продать или внести на счет через интерфейс. В списке видны ценности стоимостью от 10 маммон до вычета комиссии. При использовании предмета в руке на идоле настоящие монеты автоматически поступают на личный счет без комиссии, а допустимые ценности продаются после вычета комиссии. Порог в 10 маммон действует только на список инвентаря. Деньги с личного счета также можно пожертвовать. Блокады и корабли контрабандистов оплачиваются из общего фонда братства.")

/obj/structure/fluff/statue/matthios/proc/can_use_liberty(mob/user)
	if(QDELETED(src) || obj_broken || !is_matthios_follower(user) || !user.mind)
		return FALSE
	var/mob/living/carbon/human/H = user
	return H.Adjacent(src) && in_range(src, H) && (H.mobility_flags & MOBILITY_UI) && !H.incapacitated()

/obj/structure/fluff/statue/matthios/proc/liberty_commission()
	if(GLOB.matthios_favor >= MATTHIOS_FAVOR_TIER_TWO)
		return MATTHIOS_COMMISSION_TIER_TWO
	if(GLOB.matthios_favor >= MATTHIOS_FAVOR_TIER_ONE)
		return MATTHIOS_COMMISSION_TIER_ONE
	return MATTHIOS_COMMISSION_BASE

/obj/structure/fluff/statue/matthios/proc/liberty_container_allows(obj/item/container, obj/item/W, mob/living/carbon/human/H)
	if(QDELETED(container) || QDELETED(W) || W.loc != container)
		return FALSE
	var/datum/component/storage/storage = container.GetComponent(/datum/component/storage)
	if(storage && storage.real_location() == container)
		return !storage.check_locked() && !storage.should_block_user_take(W, H, TRUE, TRUE)
	var/datum/component/holster/holster = container.GetComponent(/datum/component/holster)
	return holster && holster.sheathed == W && !container.obj_broken

/obj/structure/fluff/statue/matthios/proc/liberty_item_accessible(obj/item/W, mob/living/carbon/human/H, list/roots)
	if(!istype(W) || QDELETED(W) || QDELETED(H))
		return FALSE
	var/obj/item/current = W
	while(isitem(current.loc))
		var/obj/item/container = current.loc
		if(!liberty_container_allows(container, current, H))
			return FALSE
		current = container
	if(!roots)
		roots = H.get_equipped_items(TRUE) | H.held_items
	return current.loc == H && (current in roots)

/obj/structure/fluff/statue/matthios/proc/liberty_inventory(mob/living/carbon/human/H)
	var/list/roots = H.get_equipped_items(TRUE) | H.held_items
	listclearnulls(roots)
	var/list/items = list()
	for(var/obj/item/W in roots)
		if(!QDELETED(W) && W.loc == H)
			items |= W
	var/i = 0
	while(i < length(items))
		var/obj/item/container = items[++i]
		for(var/obj/item/W in container.contents)
			if(liberty_container_allows(container, W, H))
				items |= W
	return items

/obj/structure/fluff/statue/matthios/proc/liberty_item_location(obj/item/W, mob/living/carbon/human/H)
	if(W.loc == H)
		return (W in H.held_items) ? "В руках" : "Снаряжение"
	var/list/containers = list()
	var/atom/current = W.loc
	while(isitem(current))
		containers.Insert(1, current.name)
		current = current.loc
	return jointext(containers, " / ")

/obj/structure/fluff/statue/matthios/proc/can_offer_liberty(obj/item/W, mob/user)
	if(!istype(W) || QDELETED(W) || !can_use_liberty(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	if(!liberty_item_accessible(W, H) || !H.canUnEquip(W, FALSE) || (W.item_flags & DROPDEL))
		return FALSE
	if(W.loc == H && !(W in H.held_items) && (!W.allow_self_unequip || HAS_TRAIT(H, TRAIT_CHUNKYFINGERS)))
		return FALSE
	var/datum/component/storage/storage = W.GetComponent(/datum/component/storage)
	if(storage && (storage.check_locked() || storage.real_location() != W))
		return FALSE
	if(istype(W, /obj/item/roguecoin/aalloy) || istype(W, /obj/item/roguecoin/inqcoin))
		return FALSE
	if(W.matthios_counterfeit || W.matthios_contraband || (W.flags_1 & HOARDMASTER_SPAWNED_1) || W.special_item || W.tat_trade_locked || W.unmintable || W.atc_sealed || W.stockpile_stamp_applies() || W.is_important || W.obj_broken || W.item_quality == ITEM_QUALITY_GIFT)
		return FALSE
	if(length(W.contents) || W.GetComponent(/datum/component/unsellable) || W.GetComponent(/datum/component/cursed_item) || W.GetComponent(/datum/component/martyrweapon) || W.GetComponent(/datum/component/silverbless))
		return FALSE
	return liberty_can_donate(W)

/obj/structure/fluff/statue/matthios/proc/liberty_can_donate(obj/item/W)
	for(var/path in treasuretypes)
		if(istype(W, path))
			return TRUE
	return FALSE

/obj/structure/fluff/statue/matthios/proc/liberty_listed_value(obj/item/W, mob/user)
	if(!can_offer_liberty(W, user))
		return 0
	var/value = floor(W.get_real_price())
	return value >= MATTHIOS_MIN_LISTED_VALUE ? value : 0

/obj/structure/fluff/statue/matthios/proc/liberty_offer_by_hand(obj/item/W, mob/user)
	if(!can_offer_liberty(W, user))
		to_chat(user, span_warning("Идол не принимает этот предмет."))
		return FALSE
	var/mob/living/carbon/human/H = user
	if(!(W in H.held_items))
		return FALSE
	var/value = floor(W.get_real_price())
	if(value < 1)
		to_chat(user, span_warning("Этот предмет ничего не стоит."))
		return FALSE
	var/commission = liberty_commission()
	var/action = istype(W, /obj/item/roguecoin) ? "deposit" : "sell"
	if(action == "sell" && floor(value * (100 - commission) / 100) <= 0)
		to_chat(user, span_warning("После вычета комиссии этот предмет ничего не стоит."))
		return FALSE
	return offer_liberty(W, H, action, value, commission)

/obj/structure/fluff/statue/matthios/proc/liberty_prepare_offer(obj/item/W, mob/living/carbon/human/H)
	var/atom/original_location = W.loc
	if(original_location == H)
		if(!(W in H.held_items) && !W.allow_attack_hand_drop(H))
			return FALSE
	else if(isitem(original_location))
		var/obj/item/container = original_location
		var/datum/component/storage/storage = container.GetComponent(/datum/component/storage)
		var/datum/component/holster/holster = container.GetComponent(/datum/component/holster)
		var/delay = storage && storage.real_location() == container ? W.inv_storage_delay : holster?.sheathe_time
		if(delay && !move_after(H, delay, target = container, progress = TRUE))
			return FALSE
	return !QDELETED(W) && W.loc == original_location && can_offer_liberty(W, H)

/obj/structure/fluff/statue/matthios/proc/liberty_remove_offer(obj/item/W, mob/living/carbon/human/H)
	if(!can_offer_liberty(W, H))
		return FALSE
	if(W.loc == H)
		return H.dropItemToGround(W) && !QDELETED(W) && W.loc == H.drop_location()
	var/obj/item/container = W.loc
	var/turf/destination = get_turf(H)
	if(!destination)
		return FALSE
	var/datum/component/storage/storage = container.GetComponent(/datum/component/storage)
	if(storage && storage.real_location() == container)
		if(!storage.remove_from_storage(W, destination))
			return FALSE
	else
		var/datum/component/holster/holster = container.GetComponent(/datum/component/holster)
		if(!holster || holster.sheathed != W)
			return FALSE
		W.forceMove(destination)
	return !QDELETED(W) && W.loc == destination

/obj/structure/fluff/statue/matthios/proc/offer_liberty(obj/item/W, mob/user, action, quoted_value, quoted_commission)
	if(!can_offer_liberty(W, user))
		to_chat(user, span_warning("Идол не принимает этот предмет."))
		return FALSE
	var/mob/living/carbon/human/H = user
	if(!liberty_prepare_offer(W, H))
		return FALSE
	var/value = floor(W.get_real_price())
	if(value < 1 || value != quoted_value)
		to_chat(user, span_warning("Стоимость изменилась или предмет ничего не стоит."))
		return FALSE
	var/coin = istype(W, /obj/item/roguecoin)
	var/donating = action == "donate"
	if(donating)
		if(!liberty_can_donate(W))
			return FALSE
	else if(action == "deposit")
		if(!coin)
			return FALSE
	else if(action == "sell")
		if(coin || quoted_commission != liberty_commission())
			to_chat(user, span_warning("Комиссия изменилась. Выберите действие заново."))
			return FALSE
	else
		return FALSE
	var/payout = floor(value * (100 - liberty_commission()) / 100)
	if(!donating && !coin && payout <= 0)
		return FALSE
	if(!liberty_remove_offer(W, H))
		return FALSE
	if(donating)
		liberty_apply_donation(user, value)
	else if(coin)
		user.mind.matthios_credit += value
		to_chat(user, span_notice("На вашем счете [user.mind.matthios_credit] маммон."))
	else
		user.mind.matthios_credit += payout
		to_chat(user, span_notice("На ваш счет зачислено [payout] маммон. Остаток: [user.mind.matthios_credit] маммон."))
	log_admin("[user] ([user.ckey]) used idol of liberty: [action], [W] ([W.type]), value [value]")
	qdel(W)
	playsound(loc, 'sound/items/carvty.ogg', 50, TRUE)
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_apply_donation(mob/user, value)
	GLOB.matthios_favor += value
	GLOB.matthios_points += value
	record_round_statistic(STATS_MATTHIOS_BROTHERHOOD_DONATED, value)
	for(var/mob/player in GLOB.player_list)
		var/datum/antagonist/bandit/B = player.mind?.has_antag_datum(/datum/antagonist/bandit)
		if(B)
			B.favor += value
			B.totaldonated += value
			to_chat(player, span_notice("[user.name] жертвует [value] маммон. Ваши очки благосклонности: [B.favor]."))
	to_chat(user, span_notice("Благосклонность Маттиоса: [GLOB.matthios_favor]. Очки братства: [GLOB.matthios_points]."))

/obj/structure/fluff/statue/matthios/proc/liberty_donate_credit(mob/user, amount)
	if(!can_use_liberty(user) || !isnum(amount) || amount <= 0 || amount != round(amount) || user.mind.matthios_credit < amount)
		return FALSE
	user.mind.matthios_credit -= amount
	liberty_apply_donation(user, amount)
	log_admin("[user] ([user.ckey]) donated [amount] mammons from personal credit at idol of liberty")
	playsound(loc, 'sound/items/carvty.ogg', 50, TRUE)
	return TRUE

/obj/structure/fluff/statue/matthios/attack_hand(mob/living/user)
	. = ..()
	if(. || !can_use_liberty(user))
		return
	ui_interact(user)

/proc/matthios_market_pack_allowed(datum/supply_pack/PA)
	if(!PA || !length(PA.contains))
		return FALSE
	for(var/path in PA.contains)
		if(!ispath(path, /obj/item) || ispath(path, /obj/item/roguecoin) || ispath(path, /obj/item/ingot) || ispath(path, /obj/item/rogueore) || ispath(path, /obj/item/roguegem))
			return FALSE
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_spawn_pack(datum/supply_pack/PA)
	for(var/path in PA.contains)
		var/obj/item/I = new path(get_turf(src))
		if(!QDELETED(I))
			liberty_remove_coins(I)
			I.mark_matthios_contraband()

/obj/structure/fluff/statue/matthios/proc/liberty_remove_coins(obj/item/I)
	if(!length(I.contents))
		return
	for(var/obj/item/child in I.contents.Copy())
		if(istype(child, /obj/item/roguecoin))
			qdel(child)
		else
			liberty_remove_coins(child)

/proc/matthios_market_bulk_allowed(datum/trade_good/TG)
	if(!TG || !ispath(TG.item_type, /obj/item) || ispath(TG.item_type, /obj/item/roguecoin))
		return FALSE
	return istype(TG, /datum/trade_good/equipment/crafted) || istype(TG, /datum/trade_good/potion) || istype(TG, /datum/trade_good/animal_preserved/dried_fish) || istype(TG, /datum/trade_good/animal_preserved/salumoi) || istype(TG, /datum/trade_good/animal_preserved/sausage) || istype(TG, /datum/trade_good/animal_fresh/cheese) || istype(TG, /datum/trade_good/magical)

/// Independent round-long stock, keyed by region and the original catalogue entry.
/datum/matthios_market_stock
	var/realm_id
	var/product_key
	var/is_bulk = FALSE
	var/remaining = 0
	var/reserve_limit = 0
	var/list/datum/weakref/suppliers = list()

/datum/matthios_market_stock/proc/register_arrival(datum/trade_ship/ship)
	var/datum/weakref/ship_ref = WEAKREF(ship)
	if(ship_ref in suppliers)
		return
	suppliers += ship_ref
	// A new delivery replenishes the reserve, never stacks it.
	remaining = reserve_limit

/datum/matthios_market_stock/proc/has_active_supplier()
	var/active = FALSE
	for(var/datum/weakref/ship_ref as anything in suppliers.Copy())
		var/datum/trade_ship/ship = ship_ref.resolve()
		if(QDELETED(ship) || !ship.accepts_deliveries())
			suppliers -= ship_ref
			continue
		active = TRUE
	return active

/datum/matthios_market_stock/proc/take(quantity)
	if(!isnum(quantity) || quantity != round(quantity) || quantity <= 0)
		return FALSE
	if(has_active_supplier())
		return TRUE
	if(quantity > remaining)
		return FALSE
	remaining -= quantity
	return TRUE

/proc/matthios_market_price(base_price)
	return max(1, ceil(base_price * MATTHIOS_MARKET_PRICE_PERCENT / 100))

/proc/matthios_market_pack_price(datum/supply_pack/PA)
	// Use the configured base, not the randomized merchant price or ship discount.
	var/base_price = initial(PA.cost)
	if(istype(PA, /datum/supply_pack/rogue))
		var/datum/supply_pack/rogue/rogue_pack = PA
		if(rogue_pack.derive_cost)
			base_price = rogue_pack.derive_pack_cost() || base_price
	return matthios_market_price(base_price)

/proc/matthios_market_item_reserve(obj/item/item_path)
	if(ispath(item_path, /obj/item/quiver) || ispath(item_path, /obj/item/ammo_casing))
		return 20
	if(ispath(item_path, /obj/item/rogueweapon/shield) || ispath(item_path, /obj/item/gun))
		return 5
	if(ispath(item_path, /obj/item/clothing))
		var/obj/item/clothing/clothing_path = item_path
		if(initial(clothing_path.armor_class) != ARMOR_CLASS_NONE || ispath(clothing_path, /obj/item/clothing/suit/roguetown/armor) || ispath(clothing_path, /obj/item/clothing/head/roguetown/helmet))
			return 5
	if(ispath(item_path, /obj/item/reagent_containers/food))
		return 30
	var/category = GLOB.derived_categories[item_path]
	switch(category)
		if(ITEM_CAT_WEAPONS_AMMO)
			return 20
		if(ITEM_CAT_ARMOR_HELMETS, ITEM_CAT_ARMOR_CHESTPIECES, ITEM_CAT_ARMOR_LEGS, ITEM_CAT_ARMOR_NECK, ITEM_CAT_ARMOR_BOOTS, ITEM_CAT_ARMOR_GLOVES, ITEM_CAT_ARMOR_MASKS, ITEM_CAT_ARMOR_BRACERS, ITEM_CAT_ARMOR_BELTS, ITEM_CAT_ARMOR_BARDING, ITEM_CAT_ARMOR_LIGHT)
			return 5
		if(ITEM_CAT_WEAPONS_SWORDS, ITEM_CAT_WEAPONS_DAGGERS, ITEM_CAT_WEAPONS_AXES, ITEM_CAT_WEAPONS_POLEARMS, ITEM_CAT_WEAPONS_MACES, ITEM_CAT_WEAPONS_FLAILS, ITEM_CAT_WEAPONS_SHIELDS)
			return 5
		if(ITEM_CAT_TOOLS_COOKWARE, ITEM_CAT_TOOLS_FIELD, ITEM_CAT_TOOLS_WORKSHOP, ITEM_CAT_TOOLS_SUNDRIES, ITEM_CAT_TOOLS_ROGUE, ITEM_CAT_VALUABLES_RINGS, ITEM_CAT_VALUABLES_HOLY, ITEM_CAT_POTION, ITEM_CAT_MAGICAL, ITEM_CAT_GARMENT_COMMON, ITEM_CAT_GARMENT_FINE, ITEM_CAT_TAILOR_MISC, ITEM_CAT_CLOTH_MASK)
			return 10
		if(ITEM_CAT_FOODSTUFF_FRESH, ITEM_CAT_FOODSTUFF_PRESERVED, ITEM_CAT_SEAFOOD)
			return 30
	if(initial(item_path.tool_behaviour))
		return 10
	if(ispath(item_path, /obj/item/rogueweapon))
		return 5
	if(ispath(item_path, /obj/item/clothing) || ispath(item_path, /obj/item/carvedgem) || ispath(item_path, /obj/item/reagent_containers/glass/bottle/alchemical))
		return 10
	if(ispath(item_path, /obj/item/reagent_containers/glass/bottle/rogue))
		return 30
	return 20

/proc/matthios_market_pack_reserve(datum/supply_pack/PA)
	if(istype(PA, /datum/supply_pack/rogue/luxury) || istype(PA, /datum/supply_pack/rogue/gems))
		return 10
	var/reserve = 30
	for(var/item_path in PA.contains)
		reserve = min(reserve, matthios_market_item_reserve(item_path))
	return reserve

/proc/matthios_market_bulk_reserve(datum/trade_good/TG)
	if(istype(TG, /datum/trade_good/potion) || istype(TG, /datum/trade_good/magical))
		return 10
	return matthios_market_item_reserve(TG.item_type)

/proc/matthios_market_register_product(datum/trade_ship/ship, product_key, is_bulk, reserve_limit)
	var/stock_id = "[ship.realm_id]|[is_bulk]|[product_key]"
	var/datum/matthios_market_stock/stock = GLOB.matthios_market_stock[stock_id]
	if(!stock)
		stock = new
		stock.realm_id = ship.realm_id
		stock.product_key = product_key
		stock.is_bulk = is_bulk
		stock.reserve_limit = reserve_limit
		GLOB.matthios_market_stock[stock_id] = stock
	stock.register_arrival(ship)

/proc/matthios_market_register_ship(datum/trade_ship/ship)
	if(QDELETED(ship) || !SSmerchant || !ship.realm_id)
		return
	for(var/list/entry in ship.cultural_stock)
		var/datum/supply_pack/PA = SSmerchant.supply_packs[text2path(entry["pack"])]
		if(matthios_market_pack_allowed(PA))
			matthios_market_register_product(ship, entry["pack"], FALSE, matthios_market_pack_reserve(PA))
	for(var/list/entry in ship.bulk_supplies)
		var/datum/trade_good/TG = GLOB.trade_goods[entry["good"]]
		if(matthios_market_bulk_allowed(TG))
			matthios_market_register_product(ship, entry["good"], TRUE, matthios_market_bulk_reserve(TG))

/proc/matthios_market_smuggler_depart(datum/trade_ship/ship)
	if(QDELETED(ship))
		return
	ship.dock_expiry_timer_id = null
	qdel(ship)

/obj/structure/fluff/statue/matthios/proc/liberty_market_rows()
	var/list/rows = list()
	if(!SSmerchant || !SSmerchant_trade)
		return rows
	for(var/stock_id in GLOB.matthios_market_stock)
		var/datum/matthios_market_stock/stock = GLOB.matthios_market_stock[stock_id]
		var/datum/foreign_realm/realm = SSmerchant_trade.realms[stock.realm_id]
		if(!realm)
			continue
		var/unlimited = stock.has_active_supplier()
		if(!unlimited && stock.remaining <= 0)
			continue
		var/price
		var/product_name
		var/item_path
		var/quantity = 1
		if(stock.is_bulk)
			var/datum/trade_good/TG = GLOB.trade_goods[stock.product_key]
			if(!matthios_market_bulk_allowed(TG))
				continue
			price = matthios_market_price(TG.base_price)
			product_name = TG.name
			item_path = TG.item_type
		else
			var/datum/supply_pack/PA = SSmerchant.supply_packs[text2path(stock.product_key)]
			if(!matthios_market_pack_allowed(PA))
				continue
			price = matthios_market_pack_price(PA)
			product_name = PA.name
			item_path = PA.contains[1]
			quantity = length(PA.contains)
		rows += list(list("key" = stock_id, "region" = stock.realm_id, "source" = realm.name, "name" = product_name, "price" = price, "quantity" = quantity, "remaining" = stock.remaining, "unlimited" = unlimited, "limit" = stock.is_bulk ? 20 : 5, "icon" = liberty_item_icon(item_path)))
	return rows

/obj/structure/fluff/statue/matthios/proc/liberty_market(mob/user, stock_id, qty, quoted_price)
	if(!can_use_liberty(user) || !SSmerchant || !istext(stock_id))
		return FALSE
	var/datum/matthios_market_stock/stock = GLOB.matthios_market_stock[stock_id]
	if(!stock || !isnum(qty) || qty != round(qty) || qty < 1 || qty > (stock.is_bulk ? 20 : 5))
		return FALSE
	var/datum/trade_good/TG
	var/datum/supply_pack/PA
	var/price
	if(stock.is_bulk)
		TG = GLOB.trade_goods[stock.product_key]
		if(!matthios_market_bulk_allowed(TG))
			return FALSE
		price = matthios_market_price(TG.base_price)
	else
		PA = SSmerchant.supply_packs[text2path(stock.product_key)]
		if(!matthios_market_pack_allowed(PA))
			return FALSE
		price = matthios_market_pack_price(PA)
	var/total = price * qty
	if(price != quoted_price || user.mind.matthios_credit < total || !stock.take(qty))
		to_chat(user, span_warning("Цена, остаток товара или ваш счет изменились. Средства не списаны."))
		return FALSE
	user.mind.matthios_credit -= total
	if(stock.is_bulk)
		for(var/i in 1 to qty)
			var/item_path = TG.item_type
			var/obj/item/I = new item_path(get_turf(src))
			if(!QDELETED(I))
				liberty_remove_coins(I)
				I.mark_matthios_contraband()
		log_admin("[user] ([user.ckey]) bought [qty] [TG.name] for [total] via idol of liberty from [stock.realm_id]")
	else
		for(var/i in 1 to qty)
			liberty_spawn_pack(PA)
		log_admin("[user] ([user.ckey]) bought [qty] [PA.name] for [total] via idol of liberty from [stock.realm_id]")
	to_chat(user, span_notice("Вы получили товар. Потрачено [total] маммон."))
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_supply_stock()
	return list(
		/datum/supply_pack/rogue/tools/lockpicks = 25,
		/datum/supply_pack/rogue/adventure_supplies/grapplinghook = 250,
		/datum/supply_pack/rogue/tools/sacks = 15,
		/datum/supply_pack/rogue/blackmarket_tools/pouches = 10,
		/datum/supply_pack/rogue/blackmarket_tools/waterskin = 15,
		/datum/supply_pack/rogue/food/hardtack = 25,
		/datum/supply_pack/rogue/blackmarket_tools/satchel = 20,
		/datum/supply_pack/rogue/Things/goldenapple = 75,
	)

/obj/structure/fluff/statue/matthios/proc/liberty_supply_rows()
	var/list/rows = list()
	if(!SSmerchant)
		return rows
	var/list/stock = liberty_supply_stock()
	for(var/path in stock)
		var/datum/supply_pack/PA = SSmerchant.supply_packs[path]
		if(matthios_market_pack_allowed(PA))
			rows += list(list("key" = "[path]", "name" = PA.name, "price" = stock[path], "quantity" = length(PA.contains), "icon" = liberty_item_icon(PA.contains[1])))
	var/map_name = SSmapping.config.map_name
	rows += list(list("key" = "counterfeit", "name" = matthios_counterfeit_label(map_name), "price" = MATTHIOS_COUNTERFEIT_COST, "quantity" = MATTHIOS_COUNTERFEIT_AMOUNT, "icon" = liberty_item_icon(matthios_counterfeit_type(map_name))))
	return rows

/obj/structure/fluff/statue/matthios/proc/liberty_supplies(mob/user, key, quoted_price)
	if(!can_use_liberty(user) || !SSmerchant || !istext(key))
		return FALSE
	if(key == "counterfeit")
		if(quoted_price != MATTHIOS_COUNTERFEIT_COST || GLOB.matthios_points < MATTHIOS_COUNTERFEIT_COST)
			return FALSE
		GLOB.matthios_points -= MATTHIOS_COUNTERFEIT_COST
		var/coin_type = matthios_counterfeit_type(SSmapping.config.map_name)
		new coin_type(get_turf(src), MATTHIOS_COUNTERFEIT_AMOUNT)
		log_admin("[user] ([user.ckey]) received [MATTHIOS_COUNTERFEIT_AMOUNT] counterfeit coins from idol of liberty")
		return TRUE
	var/list/stock = liberty_supply_stock()
	var/path = text2path(key)
	var/price = stock[path]
	var/datum/supply_pack/PA = SSmerchant.supply_packs[path]
	if(!price || price != quoted_price || !matthios_market_pack_allowed(PA) || GLOB.matthios_points < price)
		return FALSE
	GLOB.matthios_points -= price
	liberty_spawn_pack(PA)
	log_admin("[user] ([user.ckey]) redeemed [PA.name] for [price] Matthios points")
	return TRUE

/proc/matthios_blockade_unavailable_reason()
	if(GLOB.matthios_blockades_ordered >= MATTHIOS_BLOCKADE_LIMIT)
		return "Лимит блокад братства на этот раунд исчерпан."
	if(GLOB.matthios_blockade_route)
		return "Братство уже организовало блокаду. Дождитесь ее устранения."
	if(GLOB.matthios_last_blockade_day == ECONOMY_DAY)
		return "Следующая блокада доступна на следующий торговый день."
	return null

/obj/structure/fluff/statue/matthios/proc/liberty_blockade(mob/user, route, quoted_price)
	if(!can_use_liberty(user) || !SSeconomy || !istext(route) || quoted_price != MATTHIOS_BLOCKADE_COST || matthios_blockade_unavailable_reason() || GLOB.matthios_points < MATTHIOS_BLOCKADE_COST)
		return FALSE
	var/subroute = text2path(route)
	if(!subroute)
		return FALSE
	var/previous_day = GLOB.matthios_last_blockade_day
	var/order_day = ECONOMY_DAY
	GLOB.matthios_points -= MATTHIOS_BLOCKADE_COST
	GLOB.matthios_last_blockade_day = order_day
	GLOB.matthios_blockade_route = subroute
	GLOB.matthios_blockades_ordered++
	if(!SSeconomy.gather_blockade(subroute))
		GLOB.matthios_blockade_route = null
		GLOB.matthios_blockades_ordered--
		GLOB.matthios_points += MATTHIOS_BLOCKADE_COST
		if(GLOB.matthios_last_blockade_day == order_day)
			GLOB.matthios_last_blockade_day = previous_day
		to_chat(user, span_warning("Торговый путь уже недоступен. Средства не списаны."))
		return FALSE
	to_chat(user, span_notice("Братство перекроет путь [get_subroute_name(subroute)] на рассвете. Потрачено [MATTHIOS_BLOCKADE_COST] очков братства."))
	log_admin("[user] ([user.ckey]) funded a blockade for [MATTHIOS_BLOCKADE_COST] Matthios points through idol of liberty: [get_subroute_name(subroute)]")
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_smuggler(mob/user, realm_id, quoted_price)
	if(!can_use_liberty(user) || !SSmerchant_trade || !SSmerchant || !istext(realm_id) || quoted_price != MATTHIOS_SMUGGLER_COST || GLOB.matthios_last_smuggler_day == ECONOMY_DAY || GLOB.matthios_points < MATTHIOS_SMUGGLER_COST)
		return FALSE
	var/datum/foreign_realm/realm = SSmerchant_trade.realms[realm_id]
	if(!realm)
		return FALSE
	var/datum/trade_ship/ship = new(realm)
	var/has_goods = FALSE
	for(var/list/entry in ship.cultural_stock)
		var/path = text2path(entry["pack"])
		if(entry["qty"] > 0 && matthios_market_pack_allowed(SSmerchant.supply_packs[path]))
			has_goods = TRUE
			break
	if(!has_goods)
		for(var/list/entry in ship.bulk_supplies)
			if(entry["qty_target"] > entry["qty_fulfilled"] && matthios_market_bulk_allowed(GLOB.trade_goods[entry["good"]]))
				has_goods = TRUE
				break
	if(!has_goods)
		qdel(ship)
		to_chat(user, span_warning("Контрабандистам нечего предложить. Средства не списаны."))
		return FALSE
	if(!can_use_liberty(user) || GLOB.matthios_last_smuggler_day == ECONOMY_DAY || GLOB.matthios_points < MATTHIOS_SMUGGLER_COST)
		qdel(ship)
		return FALSE
	GLOB.matthios_points -= MATTHIOS_SMUGGLER_COST
	GLOB.matthios_last_smuggler_day = ECONOMY_DAY
	// This ship never joins the legitimate fleet or contributes to its demand.
	ship.dock_state = TRADE_SHIP_STATE_DOCKED
	ship.docked_at = world.time
	ship.dock_expires_at = world.time + TRADE_SHIP_DOCK_DURATION
	ship.dock_expiry_timer_id = addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(matthios_market_smuggler_depart), ship), TRADE_SHIP_DOCK_DURATION, TIMER_STOPPABLE)
	matthios_market_register_ship(ship)
	to_chat(user, span_notice("Контрабандисты прибыли. До отплытия товары доступны без ограничений, после останутся запасы. Потрачено [MATTHIOS_SMUGGLER_COST] очков братства."))
	log_admin("[user] ([user.ckey]) called a smuggler ship from [realm.name] for [MATTHIOS_SMUGGLER_COST] Matthios points")
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_item_icon(path)
	var/static/list/icon_cache = list()
	if(!ispath(path, /obj/item))
		return null
	if(path in icon_cache)
		return icon_cache[path]
	var/obj/item/item_path = path
	var/icon_file = initial(item_path.icon)
	if(!icon_file)
		return null
	var/icon/preview = icon(icon_file, initial(item_path.icon_state), SOUTH, 1)
	var/encoded = icon2base64(preview)
	icon_cache[path] = encoded
	return encoded

/obj/structure/fluff/statue/matthios/ui_state(mob/user)
	return GLOB.human_adjacent_state

/obj/structure/fluff/statue/matthios/ui_status(mob/user, datum/ui_state/state)
	if(!can_use_liberty(user))
		return UI_CLOSE
	return ..()

/obj/structure/fluff/statue/matthios/ui_interact(mob/user, datum/tgui/ui)
	if(!can_use_liberty(user))
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "IdolOfLiberty", name)
		ui.open()

/obj/structure/fluff/statue/matthios/ui_data(mob/user)
	if(!can_use_liberty(user))
		return list("allowed" = FALSE)
	var/mob/living/carbon/human/H = user
	var/commission = liberty_commission()
	var/list/offerings = list()
	for(var/obj/item/W in liberty_inventory(H))
		var/value = liberty_listed_value(W, H)
		if(!value)
			continue
		var/coin = istype(W, /obj/item/roguecoin)
		offerings += list(list(
			"ref" = REF(W),
			"name" = W.name,
			"location" = liberty_item_location(W, H),
			"icon" = liberty_item_icon(W.type),
			"value" = value,
			"donate" = liberty_can_donate(W),
			"deposit" = coin,
			"payout" = coin ? 0 : floor(value * (100 - commission) / 100),
		))
	var/list/routes = list()
	var/blockade_reason = matthios_blockade_unavailable_reason()
	var/blockade_used = !!blockade_reason
	if(SSeconomy && !blockade_used)
		for(var/subroute in SSeconomy.get_blockade_candidates())
			routes += list(list("key" = "[subroute]", "name" = get_subroute_name(subroute), "regions" = get_subroute_region_names(subroute)))
	var/list/market = liberty_market_rows()
	var/list/available_regions = list()
	for(var/list/row as anything in market)
		available_regions[row["region"]] = TRUE
	var/list/realms = list()
	var/list/market_regions = list()
	var/smuggler_used = GLOB.matthios_last_smuggler_day == ECONOMY_DAY
	if(SSmerchant_trade && SSmerchant)
		for(var/id in SSmerchant_trade.realms)
			var/datum/foreign_realm/realm = SSmerchant_trade.realms[id]
			if(realm)
				if(available_regions[id])
					market_regions += list(list("key" = "[id]", "name" = realm.name))
				if(!smuggler_used)
					realms += list(list("key" = "[id]", "name" = realm.name))
	return list(
		"allowed" = TRUE,
		"label" = liberty_label,
		"idol_id" = liberty_id,
		"favor" = GLOB.matthios_favor,
		"points" = GLOB.matthios_points,
		"credit" = H.mind.matthios_credit,
		"commission" = commission,
		"tiers" = list(
			list("favor" = 0, "commission" = MATTHIOS_COMMISSION_BASE),
			list("favor" = MATTHIOS_FAVOR_TIER_ONE, "commission" = MATTHIOS_COMMISSION_TIER_ONE),
			list("favor" = MATTHIOS_FAVOR_TIER_TWO, "commission" = MATTHIOS_COMMISSION_TIER_TWO),
		),
		"offerings" = offerings,
		"market" = market,
		"market_regions" = market_regions,
		"supplies" = liberty_supply_rows(),
		"routes" = routes,
		"realms" = realms,
		"blockade_cost" = MATTHIOS_BLOCKADE_COST,
		"smuggler_cost" = MATTHIOS_SMUGGLER_COST,
		"blockade_used" = blockade_used,
		"blockade_reason" = blockade_reason,
		"blockades_remaining" = max(0, MATTHIOS_BLOCKADE_LIMIT - GLOB.matthios_blockades_ordered),
		"smuggler_used" = smuggler_used,
	)

/obj/structure/fluff/statue/matthios/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || !ui || ui.status != UI_INTERACTIVE || ui_status(ui.user, state) != UI_INTERACTIVE || !can_use_liberty(ui.user))
		return
	var/mob/living/carbon/human/H = ui.user
	var/success = FALSE
	switch(action)
		if("donate", "sell", "deposit")
			if(istext(params["ref"]))
				var/list/inventory = liberty_inventory(H)
				var/obj/item/W = locate(params["ref"]) in inventory
				if(liberty_listed_value(W, H))
					success = offer_liberty(W, H, action, params["value"], params["commission"])
		if("buy")
			success = liberty_market(H, params["key"], params["qty"], params["price"])
		if("redeem")
			success = liberty_supplies(H, params["key"], params["price"])
		if("blockade")
			success = liberty_blockade(H, params["key"], params["price"])
		if("smuggler")
			success = liberty_smuggler(H, params["key"], params["price"])
		if("donate_credit")
			success = liberty_donate_credit(H, params["amount"])
		if("withdraw")
			var/amount = params["amount"]
			if(isnum(amount) && amount == round(amount) && amount > 0 && H.mind.matthios_credit >= amount)
				H.mind.matthios_credit -= amount
				budget2change(amount, custom_turf = get_turf(src))
				success = TRUE
		if("rename")
			var/label = params["label"]
			if(istext(label))
				label = trim(copytext_char(STRIP_HTML_SIMPLE(copytext_char(label, 1, 41), 40), 1, 41))
				if(length(label))
					liberty_label = label
					success = TRUE
		else
			return FALSE
	if(!success)
		to_chat(H, span_warning("Действие недоступно. Проверьте предметы, остатки и средства."))
	return TRUE

#undef MATTHIOS_FAVOR_TIER_ONE
#undef MATTHIOS_FAVOR_TIER_TWO
#undef MATTHIOS_COMMISSION_BASE
#undef MATTHIOS_COMMISSION_TIER_ONE
#undef MATTHIOS_COMMISSION_TIER_TWO
#undef MATTHIOS_BLOCKADE_COST
#undef MATTHIOS_BLOCKADE_LIMIT
#undef MATTHIOS_SMUGGLER_COST
#undef MATTHIOS_COUNTERFEIT_COST
#undef MATTHIOS_COUNTERFEIT_AMOUNT
#undef MATTHIOS_MIN_LISTED_VALUE
#undef MATTHIOS_MARKET_PRICE_PERCENT
