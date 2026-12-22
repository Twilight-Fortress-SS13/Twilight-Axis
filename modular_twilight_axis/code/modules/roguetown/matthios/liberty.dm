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
#define MATTHIOS_RACKET_COST 500
#define MATTHIOS_RACKET_PERSONAL_CAP 250
#define MATTHIOS_RACKET_RATE 10
#define MATTHIOS_RACKET_DURATION_DAYS 1
#define MATTHIOS_RACKET_TRIP_CAP 300

#define MATTHIOS_RACKET_DAY (matthios_racket_day(GLOB.dayspassed))

GLOBAL_LIST_EMPTY(matthios_idols)
GLOBAL_VAR_INIT(matthios_favor, 0)
GLOBAL_VAR_INIT(matthios_points, 0)
GLOBAL_VAR_INIT(matthios_next_idol, 0)
GLOBAL_VAR_INIT(matthios_last_blockade_day, -1)
GLOBAL_VAR_INIT(matthios_blockades_ordered, 0)
GLOBAL_VAR_INIT(matthios_blockade_route, null)
GLOBAL_VAR_INIT(matthios_last_smuggler_day, -1)
GLOBAL_LIST_EMPTY(matthios_market_stock)
GLOBAL_LIST_EMPTY(matthios_rackets)
GLOBAL_LIST_EMPTY(matthios_caravan_history)
GLOBAL_VAR_INIT(matthios_racket_next_id, 0)

/datum/mind
	var/matthios_credit = 0

	var/matthios_racket_investment_day = 0
	var/matthios_racket_invested = 0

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
	var/datum/weakref/defense_target

/obj/item/old_compass/attack_self(mob/user)
	if(!is_matthios_follower(user) || loc != user || !user.canUseTopic(src, BE_CLOSE))
		return
	var/mob/living/carbon/human/H = user
	if(!(src in H.held_items))
		return
	var/list/choices = list()
	var/atom/current = idol_target?.resolve()
	if(matthios_compass_valid_target(current, H))
		choices["Обновить показания"] = current
	var/datum/quest/kill/current_defense = defense_target?.resolve()
	if(current_defense?.matthios_defense_destination())
		choices["Обновить показания"] = current_defense
	for(var/obj/structure/fluff/statue/matthios/idol as anything in GLOB.matthios_idols)
		if(QDELETED(idol) || idol.obj_broken || !get_turf(idol))
			continue
		choices["[idol.liberty_label] (#[idol.liberty_id])"] = idol
	var/defense_index = 0
	for(var/datum/quest/kill/Q as anything in matthios_active_defense_contracts())
		defense_index++
		choices["Защита: [Q.matthios_defense_label()] (№[defense_index])"] = Q
	matthios_revolution_compass_choices(H, choices)
	if(!length(choices))
		to_chat(H, span_warning("Компас не чувствует идолов Свободы, целей поручений или контрактов против братства."))
		return
	var/choice = tgui_input_list(H, "Куда направиться?", "old compass", choices)
	if(!choice || QDELETED(src) || !is_matthios_follower(H) || loc != H || !(src in H.held_items) || !H.canUseTopic(src, BE_CLOSE))
		return
	var/datum/chosen = choices[choice]
	if(istype(chosen, /datum/quest/kill))
		var/datum/quest/kill/Q = chosen
		if(!Q.matthios_defense_destination())
			return
		defense_target = WEAKREF(Q)
		idol_target = null
	else
		var/atom/idol = chosen
		if(!matthios_compass_valid_target(idol, H))
			return
		idol_target = WEAKREF(idol)
		defense_target = null
	START_PROCESSING(SSobj, src)
	update_bearing(H, TRUE)

/obj/item/old_compass/process()
	if(!get_bearing_destination())
		idol_target = null
		defense_target = null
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
	if(slot == ITEM_SLOT_HANDS && (idol_target || defense_target) && is_matthios_follower(user))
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
	defense_target = null
	return ..()

/obj/item/old_compass/proc/get_bearing_destination()
	if(defense_target)
		var/datum/quest/kill/Q = defense_target.resolve()
		return Q?.matthios_defense_destination()
	var/atom/A = idol_target?.resolve()
	if(!matthios_compass_valid_target(A, loc))
		return null
	if(istype(A, /obj/structure/matthios_revolution_banner))
		var/obj/structure/matthios_revolution_banner/B = A
		return B.tracking_destination()
	return get_turf(A)

/obj/item/old_compass/proc/update_bearing(mob/living/carbon/human/H, report = FALSE)
	var/atom/idol = idol_target?.resolve()
	var/turf/from = get_turf(H)
	var/turf/destination = get_bearing_destination()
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
		var/datum/quest/kill/Q = defense_target?.resolve()
		var/label = Q ? Q.matthios_defense_label() : matthios_compass_target_label(idol)
		to_chat(H, span_notice("[html_encode(label)]: [direction_text], [distance] кл. по горизонтали, уровень высоты [destination.z] (перепад: [height])."))

/datum/quest/kill/on_claim(mob/user)
	. = ..()
	if(SSticker.current_state != GAME_STATE_PLAYING || !matthios_defense_destination())
		return
	var/label = matthios_defense_label()
	for(var/mob/living/carbon/human/H in GLOB.player_list)
		if(H.client && H.stat != DEAD && is_matthios_follower(H))
			to_chat(H, span_boldwarning("Братство в опасности! Принят контракт на устранение нашей операции: [label]. Старый компас укажет место предстоящего боя."))

/datum/quest/kill/proc/matthios_defense_destination()
	if(QDELETED(src) || complete || failed || !quest_receiver_reference?.resolve() || !matthios_contract_tagged())
		return null
	if(!length(matthios_contract_targets()))
		return null
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	if(QDELETED(landmark))
		return null
	return get_turf(landmark)

/datum/quest/kill/proc/matthios_defense_label()
	var/list/names = list()
	for(var/datum/target as anything in matthios_contract_targets())
		if(istype(target, /datum/blockade))
			var/datum/blockade/B = target
			names += "Блокада: [get_subroute_name(B.subroute)]"
		else if(istype(target, /datum/matthios_racket))
			var/datum/matthios_racket/R = target
			names += "Вольная пошлина: [get_subroute_name(R.subroute)]"
	return length(names) ? english_list(names) : region

/proc/matthios_active_defense_contracts()
	. = list()
	for(var/obj/item/quest_writ/writ as anything in GLOB.quest_scrolls)
		var/datum/quest/kill/Q = writ.assigned_quest
		if(istype(Q) && Q.matthios_defense_destination())
			. |= Q

/proc/matthios_defense_ui_data()
	. = list()
	for(var/datum/quest/kill/Q as anything in matthios_active_defense_contracts())
		. += list(list(
			"key" = REF(Q),
			"name" = Q.matthios_defense_label(),
			"region" = Q.region,
			"engaged" = Q.has_started(),
		))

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
	var/datum/weakref/liberty_builder
	var/list/liberty_visitors = list()
	var/liberty_loss_notified = FALSE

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
	if(user.mind)
		liberty_builder = WEAKREF(user.mind)
	message_admins("[key_name_admin(user)] constructed an Idol of Liberty at [ADMIN_VERBOSEJMP(T)]")
	log_admin("[key_name(user)] constructed an Idol of Liberty at [AREACOORD(T)]")

/obj/structure/fluff/statue/matthios/attackby(obj/item/W, mob/user, params)
	if(user.cmode)
		return ..()
	if(can_use_liberty(user))
		liberty_record_interaction(user)
	if(istype(W, /obj/item/quest_writ))
		var/obj/item/quest_writ/writ = W
		if(writ.assigned_quest?.matthios_contract_tagged())
			liberty_intercept_contract(writ, user)
			return
	if(!is_matthios_follower(user))
		return ..()
	liberty_offer_by_hand(W, user)

/obj/structure/fluff/statue/matthios/proc/liberty_record_interaction(mob/user)
	if(is_matthios_follower(user) && user.mind)
		liberty_visitors |= WEAKREF(user.mind)

/obj/structure/fluff/statue/matthios/deconstruct(disassembled = TRUE)
	if(!QDELETED(src) && SSticker.current_state == GAME_STATE_PLAYING)
		liberty_apply_loss()
	return ..()

/obj/structure/fluff/statue/matthios/proc/liberty_apply_loss()
	if(liberty_loss_notified)
		return
	liberty_loss_notified = TRUE
	var/list/affected = liberty_visitors.Copy()
	if(liberty_builder)
		affected |= liberty_builder
	for(var/datum/weakref/person_ref as anything in affected)
		var/datum/mind/M = person_ref.resolve()
		var/mob/living/carbon/human/H = M?.current
		if(!istype(H) || QDELETED(H) || H.stat == DEAD)
			continue
		if(person_ref == liberty_builder)
			H.add_stress(/datum/stressevent/matthios_idol_builder_lost)
			H.remove_status_effect(/datum/status_effect/debuff/matthios_idol_lost)
			H.apply_status_effect(/datum/status_effect/debuff/matthios_idol_builder_lost)
			to_chat(H, span_boldwarning("Идол Свободы, который вы воздвигли, уничтожен!"))
		else
			H.add_stress(/datum/stressevent/matthios_idol_lost)
			if(!H.has_status_effect(/datum/status_effect/debuff/matthios_idol_builder_lost))
				H.apply_status_effect(/datum/status_effect/debuff/matthios_idol_lost)
			to_chat(H, span_warning("Один из Идолов Свободы, к которому вы обращались, уничтожен."))
	log_game("MATTHIOS: Idol [liberty_id] destroyed at [AREACOORD(src)].")

/datum/stressevent/matthios_idol_lost
	timer = 30 MINUTES
	stressadd = 4
	max_stacks = 1
	desc = span_red("Святыня братства, к которой я обращался, разрушена.")

/datum/stressevent/matthios_idol_builder_lost
	timer = 30 MINUTES
	stressadd = 10
	max_stacks = 1
	desc = span_boldred("Воздвигнутый моими руками Идол Свободы разрушен. Горечь утраты не дает мне покоя.")

/datum/status_effect/debuff/matthios_idol_lost
	id = "matthios_idol_lost"
	duration = 30 MINUTES
	effectedstats = list(STATKEY_LCK = -2)
	alert_type = /atom/movable/screen/alert/status_effect/matthios_idol_lost

/atom/movable/screen/alert/status_effect/matthios_idol_lost
	name = "Утраченная святыня"
	desc = "Разрушение Идола Свободы пошатнуло мою удачу."
	icon_state = "stressb"

/datum/status_effect/debuff/matthios_idol_builder_lost
	id = "matthios_idol_builder_lost"
	duration = 30 MINUTES
	effectedstats = list(STATKEY_INT = -3, STATKEY_LCK = -4)
	alert_type = /atom/movable/screen/alert/status_effect/matthios_idol_builder_lost

/atom/movable/screen/alert/status_effect/matthios_idol_builder_lost
	name = "Разрушенный идол"
	desc = "Утрата созданной мной святыни мешает ясно мыслить и лишает удачи."
	icon_state = "stressvb"

/obj/structure/fluff/statue/matthios/Destroy()
	GLOB.matthios_idols -= src
	return ..()

/obj/structure/fluff/statue/matthios/attack_right(mob/user)
	if(can_use_liberty(user))
		liberty_record_interaction(user)
		return ..()

/obj/structure/fluff/statue/matthios/get_mechanics_examine(mob/user)
	. = ..()
	if(is_matthios_follower(user))
		. += span_info("[html_encode(liberty_label)] (#[liberty_id])")
		. += span_info("ЛКМ - открыть дела братства. Выберите ценности или монеты из своего инвентаря, чтобы пожертвовать, продать или внести на счет через интерфейс. В списке видны ценности стоимостью от 10 маммон до вычета комиссии. При использовании предмета в руке на идоле настоящие монеты автоматически поступают на личный счет без комиссии, а допустимые ценности продаются после вычета комиссии. Порог в 10 маммон действует только на список инвентаря. Деньги с личного счета также можно пожертвовать. Блокады и корабли контрабандистов оплачиваются из общего фонда братства. Перехваченный подписанный контракт против действующей вольной пошлины или блокады братства можно сдать идолу до начала боя. Для добровольного отказа владелец должен передать свиток маттиоситу из рук в руки.")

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
	if(W.matthios_counterfeit || W.matthios_contraband || (W.flags_1 & HOARDMASTER_SPAWNED_1) || W.special_item || W.tat_trade_locked || W.is_important || W.obj_broken || W.item_quality == ITEM_QUALITY_GIFT)
		return FALSE
	if(length(W.contents) || W.GetComponent(/datum/component/unsellable) || W.GetComponent(/datum/component/conjured_item) || W.GetComponent(/datum/component/cursed_item) || W.GetComponent(/datum/component/martyrweapon) || W.GetComponent(/datum/component/silverbless))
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

#define MATTHIOS_INTERCEPT_COOLDOWN (5 MINUTES)
#define MATTHIOS_INTERCEPT_COMPENSATION_PERCENT 25
#define MATTHIOS_INTERCEPT_FAVOR_PERCENT 10

/datum/quest
	var/list/matthios_toll_ids
	var/matthios_blockade_contract = FALSE
	var/list/matthios_contract_aggressors

/datum/blockade
	var/matthios_ordered = FALSE
	var/matthios_intercepted_until = 0

/proc/matthios_toll_contract_type(quest_type)
	return quest_type == QUEST_CLEAR_OUT || quest_type == QUEST_RAID

/proc/matthios_intercept_day()
	return MATTHIOS_RACKET_DAY

/proc/matthios_toll_active(datum/matthios_racket/R)
	return R && matthios_racket_days_left(R.started_day, matthios_intercept_day()) > 0

/proc/matthios_toll_reissue_time(quest_type, region_name)
	. = 0
	if(!matthios_toll_contract_type(quest_type))
		return
	for(var/subroute as anything in GLOB.matthios_rackets)
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		if(matthios_toll_active(R) && get_subroute_threat_region(subroute) == region_name)
			. = max(., R.intercepted_until - world.time)

/datum/quest/proc/matthios_tag_tolls()
	if(source != QUEST_SOURCE_DEFENSE || !matthios_toll_contract_type(quest_type))
		return
	for(var/subroute as anything in GLOB.matthios_rackets)
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		if(matthios_toll_active(R) && region == get_subroute_threat_region(subroute))
			LAZYADD(matthios_toll_ids, R.id)

/datum/quest/proc/matthios_contract_tagged()
	return matthios_blockade_contract || length(matthios_toll_ids)

/datum/quest/proc/matthios_matches_toll(datum/matthios_racket/R)
	return R && matthios_toll_active(R) && length(matthios_toll_ids) && (R.id in matthios_toll_ids) && source == QUEST_SOURCE_DEFENSE && matthios_toll_contract_type(quest_type) && region == get_subroute_threat_region(R.subroute)

/datum/quest/proc/matthios_contract_targets()
	. = list()
	if(matthios_blockade_contract && istype(src, /datum/quest/kill/blockade_defense))
		var/datum/quest/kill/blockade_defense/Q = src
		var/datum/blockade/B = Q.blockade_ref?.resolve()
		if(B?.matthios_ordered && (B in GLOB.active_blockades) && B.active_quest_ref?.resolve() == src)
			. += B
	if(length(matthios_toll_ids))
		for(var/subroute as anything in GLOB.matthios_rackets)
			var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
			if(matthios_matches_toll(R))
				. += R

/datum/quest/kill/proc/matthios_can_intercept()
	if(!matthios_contract_tagged() || complete || failed || has_started() || !quest_receiver_reference?.resolve())
		return FALSE
	return !!length(matthios_contract_targets())

/proc/matthios_contract_compensation(reward)
	return max(0, floor(reward * MATTHIOS_INTERCEPT_COMPENSATION_PERCENT / 100))

/proc/matthios_contract_favor(reward)
	return max(0, floor(reward * MATTHIOS_INTERCEPT_FAVOR_PERCENT / 100))

/datum/quest/proc/matthios_neutral_to(mob/living/target)
	if(!matthios_contract_tagged() || !is_matthios_follower(target))
		return FALSE
	var/mob/living/carbon/human/H = target
	if(!istype(H.wear_neck, /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios))
		return FALSE
	return !length(matthios_contract_aggressors) || !(WEAKREF(H) in matthios_contract_aggressors)

/datum/quest/proc/matthios_record_aggressor(mob/living/attacker)
	if(matthios_contract_tagged() && !QDELETED(attacker))
		LAZYOR(matthios_contract_aggressors, WEAKREF(attacker))

/proc/matthios_contract_neutral_target(mob/living/pawn, atom/target)
	if(QDELETED(pawn) || !isliving(target) || !HAS_TRAIT(pawn, TRAIT_CONTRACT_HOSTILE))
		return FALSE
	var/datum/component/contract_soft_leash/leash = pawn.GetComponent(/datum/component/contract_soft_leash)
	var/datum/quest/Q = leash?.quest_ref?.resolve()
	var/mob/living/living_target = target
	return Q?.matthios_neutral_to(living_target)

/datum/quest/kill/proc/matthios_surrender_parties_valid(mob/living/carbon/human/receiver, mob/living/carbon/human/bearer)
	return !QDELETED(bearer) && ishuman(bearer) && quest_receiver_reference?.resolve() == bearer && !is_matthios_follower(bearer) && is_matthios_follower(receiver) && !is_party_member(receiver)

/obj/item/quest_writ
	var/matthios_handover_serial = 0
	var/matthios_surrender_pending = FALSE

/obj/item/quest_writ/proc/matthios_intercept_holder_valid(mob/living/carbon/human/H, datum/quest/kill/Q)
	if(QDELETED(src) || QDELETED(H) || QDELETED(Q))
		return FALSE
	if(SSticker.current_state != GAME_STATE_PLAYING || !H.mind || !(H.mobility_flags & MOBILITY_UI) || H.incapacitated())
		return FALSE
	if(loc != H || !(src in H.held_items) || claim_in_progress || assigned_quest != Q || Q.quest_scroll_ref?.resolve() != src)
		return FALSE
	return Q.matthios_can_intercept()

/obj/item/quest_writ/proc/matthios_contract_handed_over(datum/source, mob/living/receiver, mob/living/offerer)
	SIGNAL_HANDLER
	matthios_handover_serial++
	matthios_surrender_pending = FALSE
	if(!ishuman(receiver) || !ishuman(offerer))
		return
	var/mob/living/carbon/human/H = receiver
	var/mob/living/carbon/human/bearer = offerer
	var/datum/quest/kill/Q = assigned_quest
	if(!istype(Q) || !Q.matthios_surrender_parties_valid(H, bearer) || !matthios_intercept_holder_valid(H, Q))
		return
	matthios_surrender_pending = TRUE
	INVOKE_ASYNC(src, PROC_REF(matthios_prompt_surrender), H, bearer, Q, matthios_handover_serial)

/obj/item/quest_writ/proc/matthios_surrender_valid(mob/living/carbon/human/H, mob/living/carbon/human/bearer, datum/quest/kill/Q, handover_serial)
	return matthios_surrender_pending && matthios_handover_serial == handover_serial && matthios_intercept_holder_valid(H, Q) && Q.matthios_surrender_parties_valid(H, bearer)

/obj/item/quest_writ/proc/matthios_prompt_surrender(mob/living/carbon/human/H, mob/living/carbon/human/bearer, datum/quest/kill/Q, handover_serial)
	if(!matthios_surrender_valid(H, bearer, Q, handover_serial))
		if(matthios_handover_serial == handover_serial)
			matthios_surrender_pending = FALSE
		return
	var/compensation = matthios_contract_compensation(Q.reward_amount)
	if(compensation <= 0 || !SStreasury.get_account(bearer) || GLOB.matthios_points < compensation)
		matthios_surrender_pending = FALSE
		to_chat(H, span_warning("Братство не может выплатить компенсацию по этому контракту."))
		to_chat(bearer, span_warning("Братство не может выплатить компенсацию по этому контракту."))
		return
	var/label = Q.get_title() || Q.quest_type
	var/choice = tgui_alert(H, "[bearer.real_name] передает братству контракт «[label]». Закрыть контракт и выплатить его владельцу [compensation] маммон на банковский счет? Из общего фонда будет списано [compensation] очков братства. Свиток будет уничтожен.", "Отказ от контракта", list("Yes", "No"), 1 MINUTES)
	if(!matthios_surrender_valid(H, bearer, Q, handover_serial))
		if(matthios_handover_serial == handover_serial)
			matthios_surrender_pending = FALSE
		return
	matthios_surrender_pending = FALSE
	if(choice != "Yes")
		to_chat(H, span_notice("Контракт остается действующим. Вы можете вернуть свиток владельцу."))
		to_chat(bearer, span_notice("Братство не приняло отказ от контракта. Контракт остается действующим."))
		return
	if(!matthios_finish_interception(Q, H, compensation, H))
		to_chat(H, span_warning("Условия выплаты изменились. Контракт не закрыт."))
		to_chat(bearer, span_warning("Условия выплаты изменились. Контракт не закрыт."))

/obj/structure/fluff/statue/matthios/proc/liberty_intercept_contract(obj/item/quest_writ/writ, mob/user)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	var/datum/quest/kill/Q = writ.assigned_quest
	if(QDELETED(src) || obj_broken || !istype(Q) || !H.Adjacent(src) || !in_range(src, H) || !writ.matthios_intercept_holder_valid(H, Q))
		to_chat(H, span_warning("Этот контракт нельзя перехватить. Нужен действующий подписанный свиток против братства, по которому еще не начался бой."))
		return FALSE
	var/mob/living/bearer = Q.quest_receiver_reference?.resolve()
	if(bearer == H && !is_matthios_follower(H))
		to_chat(H, span_notice("Для добровольного отказа передайте свиток маттиоситу из рук в руки."))
		return FALSE
	if(writ.matthios_surrender_pending || QDELETED(bearer) || is_matthios_follower(bearer) || !is_matthios_follower(H) || Q.is_party_member(H))
		return FALSE
	if(!matthios_finish_interception(Q, H, 0, src))
		return FALSE
	playsound(loc, 'sound/items/carvty.ogg', 50, TRUE)
	SStgui.update_uis(src)
	return TRUE

/proc/matthios_finish_interception(datum/quest/kill/Q, mob/living/carbon/human/H, compensation, atom/intercept_location)
	if(QDELETED(Q) || !is_matthios_follower(H) || !Q.matthios_can_intercept() || Q.is_party_member(H))
		return FALSE
	var/voluntary = compensation > 0
	var/mob/living/bearer = Q.quest_receiver_reference?.resolve()
	if(QDELETED(bearer) || is_matthios_follower(bearer))
		return FALSE
	var/datum/fund/account
	if(voluntary)
		account = SStreasury.get_account(bearer)
		if(!account || compensation != matthios_contract_compensation(Q.reward_amount) || GLOB.matthios_points < compensation)
			return FALSE
	var/list/targets = Q.matthios_contract_targets()
	if(!length(targets))
		return FALSE
	var/label = Q.get_title() || Q.quest_type
	var/mob/issuer = Q.quest_giver_reference?.resolve()

	for(var/datum/target as anything in targets)
		if(istype(target, /datum/matthios_racket))
			var/datum/matthios_racket/R = target
			R.intercepted_until = world.time + MATTHIOS_INTERCEPT_COOLDOWN
		else if(istype(target, /datum/blockade))
			var/datum/blockade/B = target
			B.matthios_intercepted_until = world.time + MATTHIOS_INTERCEPT_COOLDOWN
	var/favor = 0
	if(voluntary)
		GLOB.matthios_points -= compensation
		ta_econ_record("brotherhood", "contract_surrender", list("count" = 1, "points_spent" = compensation, "bank_compensation_gross" = compensation))
		SStreasury.mint(account, compensation, "Matthios contract surrender", null, LEDGER_CITIZEN_CONTRACTS)
	else if(!is_matthios_follower(issuer))
		favor = matthios_contract_favor(Q.reward_amount)
		GLOB.matthios_favor += favor
		GLOB.matthios_points += favor
		ta_econ_record("brotherhood", "contract_intercept", list("count" = 1, "points_earned" = favor, "favor_earned" = favor))
	var/refund_text = Q.refund_issuer_funding("Contract intercepted", H)
	Q.mark_issue_log(QUEST_ISSUE_STATUS_WITHDRAWN, refund_text)
	var/deposit_returned = Q.return_deposit("Deposit returned - contract intercepted")
	if(!voluntary && bearer && bearer != H)
		to_chat(bearer, span_warning("Ваш контракт [label] перехвачен. Награда за него больше недоступна.[deposit_returned ? " Залог возвращен." : ""]"))
	if(issuer && issuer != H)
		to_chat(issuer, span_warning("Контракт [label] перехвачен. Повторный заказ против этой операции доступен через 5 минут.[refund_text ? " Возврат средств: [refund_text]." : ""]"))
	Q.on_issuer_withdrawn(H)
	SSquestpool.remove_from_pool(Q)
	record_round_statistic(STATS_CONTRACTS_WITHDRAWN)
	record_contract_stat(Q, CONTRACT_STAT_WITHDRAWN)
	SSquestpool.log_event("withdraw", "[SSquestpool.describe_user(H)] intercepted [Q.source] [Q.quest_type] (compensation [compensation], favor [favor], brotherhood points [favor], issuer refund [refund_text || "none"])")
	log_quest(H.ckey, H.mind, H, "Intercept [Q.source] [Q.quest_type] [label], compensation [compensation], favor [favor], brotherhood points [favor]")
	log_admin("[key_name(H)] intercepted [label] at [AREACOORD(intercept_location)], bearer [key_name(bearer)], compensation [compensation], favor [favor], brotherhood points [favor]")
	qdel(Q)
	if(voluntary)
		to_chat(bearer, span_notice("Свиток сдан. На ваш банковский счет начислено [compensation] маммон (с учетом обычных банковских удержаний).[deposit_returned ? " Залог возвращен." : ""]"))
		to_chat(H, span_notice("Контракт закрыт. Братство выплатило его владельцу [compensation] маммон."))
	else
		to_chat(H, span_notice("Свиток перехвачен. Братство получило [favor] благосклонности Маттиоса и [favor] очков братства."))
	return TRUE

#undef MATTHIOS_INTERCEPT_COOLDOWN
#undef MATTHIOS_INTERCEPT_COMPENSATION_PERCENT
#undef MATTHIOS_INTERCEPT_FAVOR_PERCENT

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
		ta_econ_record("brotherhood", "item_donation", list("count" = 1, "points_earned" = value, "favor_earned" = value))
		ta_econ_record("idol_donated_items", W.type, list("count" = 1, "value" = value))
	else if(coin)
		user.mind.matthios_credit += value
		ta_econ_record("idol_credit", "deposit", list("count" = 1, "in" = value))
		to_chat(user, span_notice("На вашем счете [user.mind.matthios_credit] маммон."))
	else
		user.mind.matthios_credit += payout
		ta_econ_record("idol_credit", "item_sale", list("count" = 1, "in" = payout, "gross_value" = value, "commission" = value - payout))
		ta_econ_record("idol_sold_items", W.type, list("count" = 1, "gross_value" = value, "credit" = payout, "commission" = value - payout))
		to_chat(user, span_notice("На ваш счет зачислено [payout] маммон. Остаток: [user.mind.matthios_credit] маммон."))
	log_admin("[user] ([user.ckey]) used idol of liberty: [action], [W] ([W.type]), value [value]")
	qdel(W)
	playsound(loc, 'sound/items/carvty.ogg', 50, TRUE)
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_apply_donation(mob/user, value)
	GLOB.matthios_favor += value
	GLOB.matthios_points += value
	record_round_statistic(STATS_MATTHIOS_BROTHERHOOD_DONATED, value)
	to_chat(user, span_notice("Благосклонность Маттиоса: [GLOB.matthios_favor]. Очки братства: [GLOB.matthios_points]."))

/obj/structure/fluff/statue/matthios/proc/liberty_donate_credit(mob/user, amount)
	if(!can_use_liberty(user) || !isnum(amount) || amount <= 0 || amount != round(amount) || user.mind.matthios_credit < amount)
		return FALSE
	user.mind.matthios_credit -= amount
	liberty_apply_donation(user, amount)
	ta_econ_record("idol_credit", "donation", list("count" = 1, "out" = amount))
	ta_econ_record("brotherhood", "credit_donation", list("count" = 1, "points_earned" = amount, "favor_earned" = amount))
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
	return max(1, ceil(base_price * (MATTHIOS_MARKET_PRICE_PERCENT - matthios_revolution_discount()) / 100))

/proc/matthios_market_pack_price(datum/supply_pack/PA)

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
		if(entry["qty"] > 0 && matthios_market_pack_allowed(PA))
			matthios_market_register_product(ship, entry["pack"], FALSE, matthios_market_pack_reserve(PA))
	for(var/list/entry in ship.bulk_supplies)
		var/datum/trade_good/TG = GLOB.trade_goods[entry["good"]]
		if(entry["qty_target"] > entry["qty_fulfilled"] && matthios_market_bulk_allowed(TG))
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
	ta_econ_record("idol_credit", "market", list("count" = 1, "out" = total))
	var/category = stock.is_bulk ? (get_derived_category(TG.item_type) || ITEM_CAT_MISCELLANEOUS) : (PA.group || "Miscellaneous")
	ta_econ_record("idol_market_categories", category, list("orders" = 1, "units" = qty, "revenue" = total))
	ta_econ_record("idol_market_products", stock.product_key, list("orders" = 1, "units" = qty, "revenue" = total, "discounted_units" = matthios_revolution_discount() ? qty : 0, "discount_percentage_point_units" = qty * matthios_revolution_discount()))
	ta_econ_record("idol_market_realms", stock.realm_id, list("orders" = 1, "units" = qty, "revenue" = total))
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
		/datum/supply_pack/rogue/Things/goldenapple = 300,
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
		ta_econ_record("brotherhood", "counterfeit", list("count" = 1, "points_spent" = MATTHIOS_COUNTERFEIT_COST, "coins_issued" = MATTHIOS_COUNTERFEIT_AMOUNT))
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
	ta_econ_record("brotherhood", "supplies", list("count" = 1, "points_spent" = price))
	ta_econ_record("idol_supply_products", key, list("orders" = 1, "points_spent" = price))
	liberty_spawn_pack(PA)
	log_admin("[user] ([user.ckey]) redeemed [PA.name] for [price] Matthios points")
	return TRUE

/datum/matthios_racket
	var/id = 0
	var/subroute
	var/draft_day
	var/started_day = 0
	var/started_at = 0
	var/intercepted_until = 0
	var/funded = 0
	var/list/contributions = list()

/proc/matthios_racket_route_available(subroute)
	if(!SSeconomy || !SSregionthreat || !SSquestpool || !ispath(subroute, /datum/trade_subroute) || !length(get_subroute_regions(subroute)))
		return FALSE
	if(SSeconomy.gathering_blockades[subroute] || SSeconomy.find_blockade_for_subroute(subroute))
		return FALSE
	var/region_id = get_subroute_threat_region(subroute)
	var/datum/threat_region/TR = SSregionthreat.get_region(region_id)
	return TR && (TR.allows_quest_type(QUEST_CLEAR_OUT) || TR.allows_quest_type(QUEST_RAID)) && SSquestpool.has_landmark_for_region(region_id)

/proc/matthios_racket_reserved(subroute)
	var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
	return R && R.funded == MATTHIOS_RACKET_COST

/proc/matthios_racket_multiplier(subroute)
	var/datum/threat_region/TR = SSregionthreat.get_region(get_subroute_threat_region(subroute))
	return clamp(round((TR?.latent_ambush || 0) / THREAT_POINTS_PER_BAND), 1, 3)

/proc/matthios_racket_contribution_room(invested, funded)
	return max(0, min(MATTHIOS_RACKET_PERSONAL_CAP - invested, MATTHIOS_RACKET_COST - funded))

/datum/mind/proc/matthios_racket_invested_today(current_day)
	return matthios_racket_investment_day == current_day ? matthios_racket_invested : 0

/datum/mind/proc/matthios_racket_commit(amount, funded, current_day)
	var/invested_today = matthios_racket_invested_today(current_day)
	if(!isnum(amount) || amount != round(amount) || amount <= 0 || matthios_credit < amount || amount > matthios_racket_contribution_room(invested_today, funded))
		return FALSE
	matthios_credit -= amount
	matthios_racket_investment_day = current_day
	matthios_racket_invested = invested_today + amount
	return TRUE

/datum/mind/proc/matthios_racket_refund(amount, pledge_day, current_day)
	matthios_credit += amount

	if(pledge_day == current_day && matthios_racket_investment_day == current_day)
		matthios_racket_invested = max(0, matthios_racket_invested - amount)

/proc/matthios_racket_close(datum/matthios_racket/R, reason, refund = FALSE)
	if(!R || GLOB.matthios_rackets[R.subroute] != R)
		return
	GLOB.matthios_rackets -= R.subroute
	if(refund)
		for(var/datum/mind/M as anything in R.contributions)
			if(!QDELETED(M))
				M.matthios_racket_refund(R.contributions[M], R.draft_day, MATTHIOS_RACKET_DAY)
				ta_econ_record("free_toll", "operation_[R.id]", list("refunded" = R.contributions[M]))
				ta_econ_record("idol_credit", "toll_refund", list("in" = R.contributions[M]))
	else if(R.started_day)
		scom_announce("Reports of a Free Toll on [get_subroute_name(R.subroute)] have ceased.")
	var/list/telemetry = ta_econ_row(GLOB.ta_econ_metrics, "free_toll", "operation_[R.id]")
	telemetry["status"] = reason
	telemetry["closed_at_seconds"] = round(world.time / 10, 0.1)
	log_game("MATTHIOS RACKET #[R.id]: [reason], funded [R.funded], refund [refund].")
	qdel(R)

/proc/matthios_racket_day(dawns_passed)
	return max(0, dawns_passed) + 1

/proc/matthios_racket_days_left(started_day, current_day)
	if(started_day <= 0 || current_day < started_day)
		return 0
	return max(0, started_day + MATTHIOS_RACKET_DURATION_DAYS - current_day)

/proc/matthios_racket_dawn()
	for(var/subroute as anything in GLOB.matthios_rackets.Copy())
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		if(R.started_day)
			if(!matthios_racket_days_left(R.started_day, MATTHIOS_RACKET_DAY))
				matthios_racket_close(R, "expired")
			continue
		if(MATTHIOS_RACKET_DAY <= R.draft_day)
			continue
		if(R.funded != MATTHIOS_RACKET_COST || !matthios_racket_route_available(R.subroute))
			matthios_racket_close(R, "funding incomplete or route unavailable", TRUE)
			continue
		R.started_day = MATTHIOS_RACKET_DAY
		R.started_at = world.time
		var/list/telemetry = ta_econ_row(GLOB.ta_econ_metrics, "free_toll", "operation_[R.id]")
		telemetry["status"] = "active"
		telemetry["started_at_seconds"] = round(world.time / 10, 0.1)
		telemetry["funded_at_start"] = R.funded
		telemetry["contributors_at_start"] = length(R.contributions)
		record_round_statistic(STATS_MATTHIOS_RACKET_STARTED, 1)
		record_round_statistic(STATS_MATTHIOS_RACKET_FUNDED, R.funded)
		scom_announce("Scouts report a Free Toll on [get_subroute_name(R.subroute)] ([get_subroute_threat_region(R.subroute)]). Trade remains open. Commission a Clear Out or Raid contract in that region to end the Free Toll.")
		log_game("MATTHIOS RACKET #[R.id] started on [get_subroute_name(R.subroute)], [length(R.contributions)] investors.")

/proc/matthios_racket_on_blockade(subroute)
	var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
	if(R)
		matthios_racket_close(R, "road blockaded", !R.started_day)

/proc/matthios_racket_on_contract(datum/quest/kill/Q)
	if(!Q || Q.failed || Q.source != QUEST_SOURCE_DEFENSE || (Q.quest_type != QUEST_CLEAR_OUT && Q.quest_type != QUEST_RAID))
		return
	for(var/subroute as anything in GLOB.matthios_rackets.Copy())
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		if(!Q.matthios_matches_toll(R))
			continue
		record_round_statistic(STATS_MATTHIOS_RACKET_CLEARED, 1)
		matthios_racket_close(R, "defense contract completed")

/proc/matthios_racket_trip_prepare(datum/caravan_trip/trip, datum/standing_order/request, datum/region_offer/offer, datum/economic_region/tribute)
	if(SSticker.current_state != GAME_STATE_PLAYING)
		return
	var/datum/economic_region/request_region = request ? GLOB.economic_regions[request.region_id] : null
	var/datum/economic_region/offer_region = offer ? GLOB.economic_regions[offer.region_id] : null

	trip.matthios_trade_subroutes = list(
		"request" = request_region?.subroute,
		"offer" = offer_region?.subroute,
		"tribute" = tribute?.subroute,
	)
	for(var/subroute as anything in GLOB.matthios_rackets)
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		if(!matthios_racket_days_left(R.started_day, MATTHIOS_RACKET_DAY))
			continue
		var/matches_request = request_region?.subroute == subroute
		var/matches_offer = offer_region?.subroute == subroute
		var/matches_tribute = tribute?.subroute == subroute
		if(!matches_request && !matches_offer && !matches_tribute)
			continue
		if(!trip.matthios_racket_operations)
			trip.matthios_racket_operations = list()
		trip.matthios_racket_operations += list(list(
			"id" = R.id,
			"subroute" = subroute,
			"multiplier" = matthios_racket_multiplier(subroute),
			"shares" = R.contributions.Copy(),
			"request" = matches_request,
			"offer" = matches_offer,
			"tribute" = matches_tribute,
		))

/proc/matthios_racket_payout(revenue, multiplier)
	return min(MATTHIOS_RACKET_TRIP_CAP, max(0, floor(revenue * MATTHIOS_RACKET_RATE * clamp(multiplier, 1, 3) / 100)))

/proc/matthios_trade_trip_revenues(list/subroutes, request_revenue, offer_revenue, tribute_revenue)
	var/list/result = list()
	var/list/revenues = list("request" = request_revenue, "offer" = offer_revenue, "tribute" = tribute_revenue)
	for(var/component in revenues)
		var/subroute = subroutes?[component]
		if(!ispath(subroute, /datum/trade_subroute))
			continue
		result[subroute] = (result[subroute] || 0) + max(0, revenues[component])
	return result

/proc/matthios_trade_history_row(subroute, day, create = FALSE)
	var/day_key = "[day]"
	var/list/by_route = GLOB.matthios_caravan_history[day_key]
	if(!by_route)
		if(!create)
			return null
		by_route = list()
		GLOB.matthios_caravan_history[day_key] = by_route
	var/list/row = by_route[subroute]
	if(!row && create)
		row = list(
			"caravans" = 0,
			"monetized_caravans" = 0,
			"revenue" = 0,
			"potential" = list(0, 0, 0),
			"paid" = 0,
		)
		by_route[subroute] = row
	return row

/proc/matthios_trade_record_revenue(list/row, revenue)
	row["caravans"] += 1
	if(revenue > 0)
		row["monetized_caravans"] += 1
	row["revenue"] += revenue
	var/list/potential = row["potential"]
	for(var/multiplier in 1 to 3)
		potential[multiplier] += matthios_racket_payout(revenue, multiplier)

/proc/matthios_trade_trip_record(datum/caravan_trip/trip, request_revenue, offer_revenue, tribute_revenue)
	if(SSticker.current_state != GAME_STATE_PLAYING || !length(trip.matthios_trade_subroutes))
		return
	var/list/revenues = matthios_trade_trip_revenues(trip.matthios_trade_subroutes, request_revenue, offer_revenue, tribute_revenue)
	trip.matthios_trade_subroutes = null
	for(var/subroute as anything in revenues)
		var/revenue = revenues[subroute]
		var/list/row = matthios_trade_history_row(subroute, MATTHIOS_RACKET_DAY, TRUE)
		matthios_trade_record_revenue(row, revenue)
		log_game("CARAVAN TRADE: day [MATTHIOS_RACKET_DAY], subroute [get_subroute_name(subroute)], revenue [revenue]m.")

/proc/matthios_trade_history_snapshot()
	var/list/rows = list()
	for(var/day_key in GLOB.matthios_caravan_history)
		var/list/by_route = GLOB.matthios_caravan_history[day_key]
		for(var/subroute as anything in by_route)
			var/list/row = by_route[subroute]
			var/list/potential = row["potential"]
			rows += list(list(
				"day" = text2num(day_key),
				"subroute" = "[subroute]",
				"name" = get_subroute_name(subroute),
				"caravans" = row["caravans"],
				"monetized_caravans" = row["monetized_caravans"],
				"revenue" = row["revenue"],
				"potential_10" = potential[1],
				"potential_20" = potential[2],
				"potential_30" = potential[3],
				"paid" = row["paid"],
			))
	return rows

/proc/matthios_trade_public_orders(subroute)
	var/count = 0
	var/payout = 0
	for(var/datum/standing_order/O as anything in GLOB.standing_order_pool)
		if(O.is_fulfilled || O.day_expires <= ECONOMY_DAY)
			continue
		var/datum/economic_region/region = GLOB.economic_regions[O.region_id]
		if(!region || region.subroute != subroute || region.is_region_blockaded)
			continue
		count++
		payout += O.total_payout
	return list("count" = count, "value" = payout)

/proc/matthios_trade_intelligence(subroute, day, multiplier)
	var/list/yesterday = matthios_trade_history_row(subroute, day - 1)
	var/list/today = matthios_trade_history_row(subroute, day)
	var/list/orders = matthios_trade_public_orders(subroute)
	var/list/potential = yesterday?["potential"]
	return list(
		"has_history" = day > 1,
		"caravans" = yesterday?["caravans"] || 0,
		"monetized_caravans" = yesterday?["monetized_caravans"] || 0,
		"revenue" = yesterday?["revenue"] || 0,
		"potential" = potential ? potential[clamp(multiplier, 1, 3)] : 0,
		"today_caravans" = today?["caravans"] || 0,
		"today_revenue" = today?["revenue"] || 0,
		"orders" = orders["count"],
		"order_value" = orders["value"],
	)

/proc/matthios_racket_share(payout, previous, cumulative)
	return floor(payout * cumulative / MATTHIOS_RACKET_COST) - floor(payout * previous / MATTHIOS_RACKET_COST)

/proc/matthios_racket_capped_share(total, previous, cumulative)
	if(total <= 0)
		return 0
	var/cap = min(total, MATTHIOS_RACKET_TRIP_CAP)
	return floor(cap * cumulative / total) - floor(cap * previous / total)

/proc/matthios_racket_trip_pay(datum/caravan_trip/trip, request_revenue, offer_revenue, tribute_revenue)
	var/list/operations = trip.matthios_racket_operations
	trip.matthios_racket_operations = null
	if(!length(operations) || SSticker.current_state != GAME_STATE_PLAYING)
		return

	var/total = 0
	var/total_revenue = 0
	for(var/list/operation as anything in operations)
		var/revenue = (operation["request"] ? request_revenue : 0) + (operation["offer"] ? offer_revenue : 0) + (operation["tribute"] ? tribute_revenue : 0)
		operation["revenue"] = revenue
		operation["payout"] = matthios_racket_payout(revenue, operation["multiplier"])
		ta_econ_record("free_toll", "operation_[operation["id"]]", list("caravans_returned" = 1, "matched_revenue" = revenue, "payout_before_shared_cap" = operation["payout"]))
		total += operation["payout"]
		total_revenue += revenue
	record_round_statistic(STATS_MATTHIOS_RACKET_CARAVANS, 1)
	record_round_statistic(STATS_MATTHIOS_RACKET_REVENUE, total_revenue)
	if(total <= 0)
		return
	var/cumulative = 0
	var/total_paid = 0
	for(var/list/operation as anything in operations)
		var/previous = cumulative
		cumulative += operation["payout"]
		var/payout = matthios_racket_capped_share(total, previous, cumulative)
		if(payout <= 0)
			continue
		var/list/shares = operation["shares"]
		var/paid = 0
		var/invested = 0
		for(var/datum/mind/M as anything in shares)
			var/previous_invested = invested
			invested += shares[M]
			var/amount = matthios_racket_share(payout, previous_invested, invested)
			if(amount <= 0 || QDELETED(M))
				continue
			M.matthios_credit += amount
			paid += amount
			if(M.current)
				to_chat(M.current, span_notice("Доход от вольной пошлины: [amount] маммон зачислено на ваш счет в Идоле Свободы."))
		total_paid += paid
		var/list/history_row = matthios_trade_history_row(operation["subroute"], MATTHIOS_RACKET_DAY)
		if(history_row)
			history_row["paid"] += paid
		ta_econ_record("free_toll", "operation_[operation["id"]]", list("paid" = paid))
		ta_econ_record("idol_credit", "toll_payout", list("in" = paid))
		log_game("MATTHIOS RACKET #[operation["id"]]: caravan revenue [operation["revenue"]], threat multiplier [operation["multiplier"]], paid [paid]m.")
	record_round_statistic(STATS_MATTHIOS_RACKET_PAID, total_paid)

/obj/structure/fluff/statue/matthios/proc/liberty_racket_contribute(mob/user, route, quoted_id, amount)
	if(!can_use_liberty(user) || SSticker.current_state != GAME_STATE_PLAYING || !istext(route))
		return FALSE
	var/subroute = text2path(route)
	if(!matthios_racket_route_available(subroute))
		return FALSE
	var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
	if(!isnum(quoted_id) || quoted_id != (R?.id || 0))
		return FALSE
	if(R && (R.started_day || R.draft_day != MATTHIOS_RACKET_DAY))
		return FALSE
	if(!user.mind.matthios_racket_commit(amount, R?.funded || 0, MATTHIOS_RACKET_DAY))
		return FALSE
	if(!R)
		R = new()
		R.id = ++GLOB.matthios_racket_next_id
		R.subroute = subroute
		R.draft_day = MATTHIOS_RACKET_DAY
		GLOB.matthios_rackets[subroute] = R
	R.contributions[user.mind] = (R.contributions[user.mind] || 0) + amount
	R.funded += amount
	var/list/telemetry = ta_econ_row(GLOB.ta_econ_metrics, "free_toll", "operation_[R.id]")
	telemetry["route"] = "[subroute]"
	telemetry["route_name"] = get_subroute_name(subroute)
	telemetry["status"] = "funding"
	telemetry["draft_day"] = R.draft_day
	telemetry["contributors_current"] = length(R.contributions)
	ta_econ_record("free_toll", "operation_[R.id]", list("contributed" = amount, "contribution_count" = 1))
	ta_econ_record("idol_credit", "toll_contribution", list("count" = 1, "out" = amount))
	to_chat(user, span_notice("Целевой взнос: [amount] маммон. Собрано [R.funded] из [MATTHIOS_RACKET_COST]."))
	log_admin("[user] ([user.ckey]) contributed [amount]m to Matthios racket #[R.id] on [get_subroute_name(R.subroute)].")
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_racket_withdraw(mob/user, route, quoted_id)
	if(!can_use_liberty(user) || SSticker.current_state != GAME_STATE_PLAYING || !istext(route) || !isnum(quoted_id))
		return FALSE
	var/subroute = text2path(route)
	if(!ispath(subroute, /datum/trade_subroute))
		return FALSE
	var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
	if(!R || quoted_id != R.id || R.funded >= MATTHIOS_RACKET_COST || R.started_day)
		return FALSE
	var/amount = R.contributions[user.mind]
	if(!amount)
		return FALSE
	R.contributions -= user.mind
	R.funded -= amount
	user.mind.matthios_racket_refund(amount, R.draft_day, MATTHIOS_RACKET_DAY)
	ta_econ_record("free_toll", "operation_[R.id]", list("refunded" = amount, "withdrawal_count" = 1))
	ta_econ_record("idol_credit", "toll_refund", list("in" = amount))
	var/list/telemetry = ta_econ_row(GLOB.ta_econ_metrics, "free_toll", "operation_[R.id]")
	telemetry["contributors_current"] = length(R.contributions)
	if(!R.funded)
		matthios_racket_close(R, "all pledges withdrawn")
	return TRUE

/proc/matthios_racket_ui_data(datum/mind/viewer)
	var/list/routes = list()
	for(var/subroute in subtypesof(/datum/trade_subroute))
		var/datum/matthios_racket/R = GLOB.matthios_rackets[subroute]
		var/available = matthios_racket_route_available(subroute)
		if(!R && !available)
			continue
		var/multiplier = matthios_racket_multiplier(subroute)
		routes += list(list(
			"key" = "[subroute]",
			"name" = get_subroute_name(subroute),
			"regions" = get_subroute_region_names(subroute),
			"id" = R?.id || 0,
			"funded" = R?.funded || 0,
			"mine" = R ? (R.contributions[viewer] || 0) : 0,
			"active" = R ? !!R.started_day : FALSE,
			"days_left" = R ? matthios_racket_days_left(R.started_day, MATTHIOS_RACKET_DAY) : 0,
			"multiplier" = multiplier,
			"intelligence" = matthios_trade_intelligence(subroute, MATTHIOS_RACKET_DAY, multiplier),
			"available" = available && (!R || (!R.started_day && R.draft_day == MATTHIOS_RACKET_DAY)),
		))
	return list(
		"cost" = MATTHIOS_RACKET_COST,
		"personal_cap" = MATTHIOS_RACKET_PERSONAL_CAP,
		"invested" = viewer.matthios_racket_invested_today(MATTHIOS_RACKET_DAY),
		"personal_remaining" = matthios_racket_contribution_room(viewer.matthios_racket_invested_today(MATTHIOS_RACKET_DAY), 0),
		"duration_days" = MATTHIOS_RACKET_DURATION_DAYS,
		"routes" = routes,
		"rate" = MATTHIOS_RACKET_RATE,
		"cap" = MATTHIOS_RACKET_TRIP_CAP,
	)

/datum/blockade
	var/list/matthios_income_members = list()
	var/matthios_income_last_day = -1
	var/matthios_income_last = 0
	var/matthios_income_total = 0
	var/matthios_income_offset = 0

/datum/blockade/proc/matthios_income_participants()
	. = list()
	for(var/datum/mind/M as anything in matthios_income_members)
		if(!QDELETED(M) && is_matthios_follower(M.current))
			. += M

/proc/matthios_active_income_blockade()
	if(!SSeconomy || !GLOB.matthios_blockade_route)
		return null
	var/datum/blockade/B = SSeconomy.find_blockade_for_subroute(GLOB.matthios_blockade_route)
	return B?.matthios_ordered ? B : null

/proc/matthios_blockade_market_value(good_id, units, list/virtual_sales)
	if(units <= 0)
		return 0
	var/datum/roguestock/D = SSeconomy.find_stockpile_by_trade_good(good_id)
	if(!D || D.market_never_supplies)
		return 0
	return max(0, D.market_bid(units, virtual_sales[good_id] || 0))

/proc/matthios_blockade_income_quote(subroute, trading_day, consume = FALSE)
	var/list/result = list("orders" = 0, "tribute" = 0, "offers" = 0, "total" = 0)
	if(!SSeconomy || !ispath(subroute, /datum/trade_subroute))
		return result
	var/list/virtual_sales = list()
	var/list/regions = get_subroute_regions(subroute)

	for(var/datum/economic_region/ER as anything in regions)
		if(ER.tribute_day >= trading_day)
			continue
		var/tribute_revenue = 0
		var/list/units = ER.tribute_units()
		for(var/good_id in units)
			var/revenue = matthios_blockade_market_value(good_id, units[good_id], virtual_sales)
			if(revenue <= 0)
				continue
			tribute_revenue += revenue
			virtual_sales[good_id] = (virtual_sales[good_id] || 0) + units[good_id]
		result["tribute"] += tribute_revenue
		if(consume && tribute_revenue > 0)
			ER.tribute_day = trading_day

	for(var/datum/standing_order/O as anything in GLOB.standing_order_pool.Copy())
		if(O.is_fulfilled || O.petitioned || O.day_issued > trading_day || O.day_expires <= trading_day)
			continue
		var/datum/economic_region/ER = GLOB.economic_regions[O.region_id]
		if(!(ER in regions))
			continue
		var/revenue = SSeconomy.compute_order_payout(O)
		if(revenue <= 0)
			continue
		result["orders"] += revenue
		if(consume)
			GLOB.standing_order_pool -= O

	for(var/datum/region_offer/O as anything in GLOB.region_offer_pool.Copy())
		if(O.day_issued > trading_day || O.day_expires <= trading_day)
			continue
		var/datum/economic_region/ER = GLOB.economic_regions[O.region_id]
		if(!(ER in regions))
			continue
		var/revenue = matthios_blockade_market_value(O.good_id, O.units, virtual_sales)
		var/profit = max(0, revenue - whole_mammon(O.unit_price * O.units))
		if(profit <= 0)
			continue
		result["offers"] += profit
		virtual_sales[O.good_id] = (virtual_sales[O.good_id] || 0) + O.units
		if(consume)
			GLOB.region_offer_pool -= O
	result["total"] = max(0, floor(result["orders"] + result["tribute"] + result["offers"]))
	return result

/proc/matthios_blockade_income_share(total, count, position)
	if(total <= 0 || count <= 0 || position < 1 || position > count)
		return 0
	return floor(total * position / count) - floor(total * (position - 1) / count)

/proc/matthios_blockade_income_dawn()
	if(SSticker.current_state != GAME_STATE_PLAYING)
		return
	var/datum/blockade/B = matthios_active_income_blockade()
	if(!B || B.day_started >= ECONOMY_DAY || B.matthios_income_last_day == GLOB.dayspassed)
		return

	B.matthios_income_last_day = GLOB.dayspassed
	B.matthios_income_last = 0
	var/list/members = B.matthios_income_participants()
	var/count = length(members)
	if(!count)
		return
	var/list/quote = matthios_blockade_income_quote(B.subroute, max(1, ECONOMY_DAY - 1), TRUE)
	var/total = quote["total"]
	if(total <= 0)
		return
	var/paid = 0
	for(var/i in 1 to count)
		var/position = ((i - 1 + B.matthios_income_offset) % count) + 1
		var/datum/mind/M = members[i]
		var/share = matthios_blockade_income_share(total, count, position)
		if(share <= 0)
			continue
		M.matthios_credit += share
		paid += share
		if(M.current)
			to_chat(M.current, span_notice("Доход от блокады [get_subroute_name(B.subroute)]: [share] маммон зачислено на ваш счет в Идоле Свободы."))
	B.matthios_income_offset = (B.matthios_income_offset + 1) % count
	B.matthios_income_last = paid
	B.matthios_income_total += paid
	ta_econ_record("idol_credit", "blockade_payout", list("in" = paid))
	ta_econ_record("blockades", B.subroute, list("income_paid" = paid, "income_settlements" = 1, "income_orders" = quote["orders"], "income_tribute" = quote["tribute"], "income_offers" = quote["offers"]))
	record_round_statistic(STATS_MATTHIOS_BLOCKADE_REVENUE, paid)
	record_round_statistic(STATS_MATTHIOS_BLOCKADE_SETTLEMENTS, 1)
	log_game("MATTHIOS BLOCKADE [get_subroute_name(B.subroute)]: day [ECONOMY_DAY - 1], orders [quote["orders"]], tribute [quote["tribute"]], offers [quote["offers"]], paid [paid]m to [count] participants.")
	SStreasury.dirty_market_view()

/proc/matthios_blockade_income_ui_data(datum/mind/viewer)
	var/datum/blockade/B = matthios_active_income_blockade()
	if(!B)
		return null
	var/list/members = B.matthios_income_participants()
	var/list/quote = matthios_blockade_income_quote(B.subroute, ECONOMY_DAY)
	var/total = quote["total"]
	var/joined = (viewer in B.matthios_income_members)
	var/count = length(members)
	return list(
		"key" = REF(B),
		"name" = get_subroute_name(B.subroute),
		"joined" = joined,
		"members" = count,
		"estimate" = total,
		"share" = floor(total / max(1, count + (joined ? 0 : 1))),
		"last" = B.matthios_income_last,
		"total" = B.matthios_income_total,
	)

/obj/structure/fluff/statue/matthios/proc/liberty_join_blockade(mob/user, quoted_key)
	if(!can_use_liberty(user) || SSticker.current_state != GAME_STATE_PLAYING || !istext(quoted_key))
		return FALSE
	var/datum/blockade/B = matthios_active_income_blockade()
	if(!B || quoted_key != REF(B) || (user.mind in B.matthios_income_members))
		return FALSE
	B.matthios_income_members += user.mind
	to_chat(user, span_notice("Вы записались на получение доли от блокады [get_subroute_name(B.subroute)]. Доход будет разделен на следующем рассвете, если блокада устоит."))
	return TRUE

/proc/matthios_blockade_unavailable_reason()
	if(GLOB.matthios_blockades_ordered >= MATTHIOS_BLOCKADE_LIMIT)
		return "Лимит блокад братства на этот раунд исчерпан."
	if(GLOB.matthios_blockade_route)
		return "Братство уже организовало блокаду. Дождитесь ее устранения."
	if(GLOB.matthios_last_blockade_day == MATTHIOS_RACKET_DAY)
		return "Следующая блокада доступна на следующий торговый день."
	return null

/proc/matthios_refund_failed_blockade(subroute)
	if(!subroute || GLOB.matthios_blockade_route != subroute)
		return FALSE
	GLOB.matthios_blockade_route = null
	GLOB.matthios_blockades_ordered = max(0, GLOB.matthios_blockades_ordered - 1)
	GLOB.matthios_points += MATTHIOS_BLOCKADE_COST
	ta_econ_record("brotherhood", "blockade", list("points_spent" = -MATTHIOS_BLOCKADE_COST, "refund_count" = 1))
	ta_econ_record("blockades", subroute, list("matthios_failed_to_start" = 1, "points_refunded" = MATTHIOS_BLOCKADE_COST))
	log_game("MATTHIOS BLOCKADE [get_subroute_name(subroute)]: failed to start, [MATTHIOS_BLOCKADE_COST] points refunded.")
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_blockade(mob/user, route, quoted_price)
	if(!can_use_liberty(user) || !SSeconomy || !istext(route) || quoted_price != MATTHIOS_BLOCKADE_COST || matthios_blockade_unavailable_reason() || GLOB.matthios_points < MATTHIOS_BLOCKADE_COST)
		return FALSE
	var/subroute = text2path(route)
	if(!subroute || matthios_racket_reserved(subroute))
		return FALSE
	var/previous_day = GLOB.matthios_last_blockade_day
	var/order_day = MATTHIOS_RACKET_DAY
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
	ta_econ_record("brotherhood", "blockade", list("count" = 1, "points_spent" = MATTHIOS_BLOCKADE_COST))
	ta_econ_record("blockades", subroute, list("matthios_ordered" = 1, "points_spent" = MATTHIOS_BLOCKADE_COST))
	to_chat(user, span_notice("Братство перекроет путь [get_subroute_name(subroute)] на рассвете. Потрачено [MATTHIOS_BLOCKADE_COST] очков братства."))
	log_admin("[user] ([user.ckey]) funded a blockade for [MATTHIOS_BLOCKADE_COST] Matthios points through idol of liberty: [get_subroute_name(subroute)]")
	return TRUE

/obj/structure/fluff/statue/matthios/proc/liberty_smuggler(mob/user, realm_id, quoted_price)
	if(!can_use_liberty(user) || !SSmerchant_trade || !SSmerchant || !istext(realm_id) || quoted_price != MATTHIOS_SMUGGLER_COST || GLOB.matthios_last_smuggler_day == MATTHIOS_RACKET_DAY || GLOB.matthios_points < MATTHIOS_SMUGGLER_COST)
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
	if(!can_use_liberty(user) || GLOB.matthios_last_smuggler_day == MATTHIOS_RACKET_DAY || GLOB.matthios_points < MATTHIOS_SMUGGLER_COST)
		qdel(ship)
		return FALSE
	GLOB.matthios_points -= MATTHIOS_SMUGGLER_COST
	GLOB.matthios_last_smuggler_day = MATTHIOS_RACKET_DAY

	ship.dock_state = TRADE_SHIP_STATE_DOCKED
	ship.docked_at = world.time
	ship.dock_expires_at = world.time + TRADE_SHIP_DOCK_DURATION
	ship.dock_expiry_timer_id = addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(matthios_market_smuggler_depart), ship), TRADE_SHIP_DOCK_DURATION, TIMER_STOPPABLE)
	matthios_market_register_ship(ship)
	ta_econ_record("brotherhood", "smuggler", list("count" = 1, "points_spent" = MATTHIOS_SMUGGLER_COST))
	ta_econ_record("idol_smuggler_realms", realm_id, list("orders" = 1, "points_spent" = MATTHIOS_SMUGGLER_COST))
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
	liberty_record_interaction(user)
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
			if(matthios_racket_reserved(subroute))
				continue
			var/list/quote = matthios_blockade_income_quote(subroute, ECONOMY_DAY)
			routes += list(list("key" = "[subroute]", "name" = get_subroute_name(subroute), "regions" = get_subroute_region_names(subroute), "estimate" = quote["total"]))
	var/list/market = liberty_market_rows()
	var/list/available_regions = list()
	for(var/list/row as anything in market)
		available_regions[row["region"]] = TRUE
	var/list/realms = list()
	var/list/market_regions = list()
	var/smuggler_used = GLOB.matthios_last_smuggler_day == MATTHIOS_RACKET_DAY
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
		"blockade_income" = matthios_blockade_income_ui_data(H.mind),
		"blockade_reason" = blockade_reason,
		"blockades_remaining" = max(0, MATTHIOS_BLOCKADE_LIMIT - GLOB.matthios_blockades_ordered),
		"smuggler_used" = smuggler_used,
		"racket" = matthios_racket_ui_data(H.mind),
		"defense_contracts" = matthios_defense_ui_data(),
		"revolution" = matthios_revolution_ui(H),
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
		if("blockade_join")
			success = liberty_join_blockade(H, params["key"])
		if("smuggler")
			success = liberty_smuggler(H, params["key"], params["price"])
		if("racket_contribute")
			success = liberty_racket_contribute(H, params["key"], params["id"], params["amount"])
		if("racket_withdraw")
			success = liberty_racket_withdraw(H, params["key"], params["id"])
		if("revolution_accept", "revolution_abandon")
			if(istext(params["key"]))
				var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[params["key"]]
				if(R && action == "revolution_accept")
					success = R.accept(H)
				else if(R && R.owner == H.mind)
					R.close("abandoned")
					success = TRUE
		if("donate_credit")
			success = liberty_donate_credit(H, params["amount"])
		if("withdraw")
			var/amount = params["amount"]
			if(isnum(amount) && amount == round(amount) && amount > 0 && H.mind.matthios_credit >= amount)
				H.mind.matthios_credit -= amount
				budget2change(amount, custom_turf = get_turf(src))
				ta_econ_record("idol_credit", "withdraw", list("count" = 1, "out" = amount))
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
#undef MATTHIOS_RACKET_COST
#undef MATTHIOS_RACKET_PERSONAL_CAP
#undef MATTHIOS_RACKET_RATE
#undef MATTHIOS_RACKET_DURATION_DAYS
#undef MATTHIOS_RACKET_TRIP_CAP
#undef MATTHIOS_RACKET_DAY
