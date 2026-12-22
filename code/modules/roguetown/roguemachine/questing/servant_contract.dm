GLOBAL_LIST_EMPTY(serv_contracts)

/proc/get_serv_contract(mob/living/M)
	for(var/datum/serv_contract/contract as anything in GLOB.serv_contracts)
		if(contract.noble_ref?.resolve() == M || contract.servant_ref?.resolve() == M)
			return contract
	return null

/proc/advance_serv_contracts_one_day()
	for(var/datum/serv_contract/contract as anything in GLOB.serv_contracts.Copy())
		contract.on_day_passed()

/proc/serv_contract_time_text(real_time)
	return "[station_duration_text(real_time)] ([DisplayTimeText(real_time, 1)])"

/proc/can_serve_under_contract(mob/living/carbon/human/H)
	if(!istype(H) || !H.mind)
		return FALSE
	if(H.job in GLOB.sidefolk_positions)
		return TRUE
	if(H.job in GLOB.wanderer_positions)
		return TRUE
	if(H.job in GLOB.peasant_positions)
		return TRUE
	return FALSE

/proc/serv_contract_same_origin(mob/living/a, mob/living/b)
	var/datum/virtue/origin/origin_a = a?.client?.prefs?.virtue_origin
	var/datum/virtue/origin/origin_b = b?.client?.prefs?.virtue_origin
	if(!istype(origin_a) || !istype(origin_b))
		return FALSE
	return origin_a.type == origin_b.type

/datum/serv_contract
	var/datum/weakref/noble_ref
	var/datum/weakref/servant_ref
	var/datum/weakref/item_ref
	var/noble_name
	var/servant_name
	var/days
	var/days_served = 0
	var/rate = 0
	var/nature
	var/day_timer_id
	var/mood_timer_id

/datum/serv_contract/New(mob/living/carbon/human/noble, mob/living/carbon/human/servant, obj/item/servant_contract/item, days, rate, nature)
	noble_ref = WEAKREF(noble)
	servant_ref = WEAKREF(servant)
	item_ref = WEAKREF(item)
	noble_name = noble.real_name
	servant_name = servant.real_name
	src.days = days
	src.rate = rate
	src.nature = nature
	day_timer_id = addtimer(CALLBACK(src, PROC_REF(on_day_passed)), SERV_CONTRACT_DAY_LENGTH, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)
	mood_timer_id = addtimer(CALLBACK(src, PROC_REF(mood_check)), SERV_CONTRACT_MOOD_INTERVAL, TIMER_STOPPABLE | TIMER_LOOP | TIMER_DELETE_ME)
	RegisterSignal(noble, COMSIG_PARENT_QDELETING, PROC_REF(on_party_deleted))
	RegisterSignal(servant, COMSIG_PARENT_QDELETING, PROC_REF(on_party_deleted))
	GLOB.serv_contracts += src
	log_game("SERVITUDE CONTRACT: [noble.ckey] \\ [noble_name] employs [servant.ckey] \\ [servant_name] for [days] dae\s at [rate] mammon a dae as [nature]")
	log_game("SERVITUDE CONTRACT: [servant.ckey] \\ [servant_name] employed by [noble.ckey] \\ [noble_name] for [days] dae\s at [rate] mammon a dae as [nature]")

/datum/serv_contract/Destroy()
	if(day_timer_id)
		deltimer(day_timer_id)
		day_timer_id = null
	if(mood_timer_id)
		deltimer(mood_timer_id)
		mood_timer_id = null
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	if(noble)
		UnregisterSignal(noble, COMSIG_PARENT_QDELETING)
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	if(servant)
		UnregisterSignal(servant, COMSIG_PARENT_QDELETING)
	GLOB.serv_contracts -= src
	return ..()

/datum/serv_contract/proc/on_party_deleted(datum/source)
	SIGNAL_HANDLER
	INVOKE_ASYNC(src, PROC_REF(end_contract))

/datum/serv_contract/proc/on_day_passed()
	days_served++
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	var/noble_dead = !noble || noble.stat == DEAD
	var/servant_dead = !servant || servant.stat == DEAD
	if(days_served >= days)
		pay_rate()
		complete_term()
	else if(noble_dead || servant_dead)
		end_by_death(noble_dead ? noble_name : servant_name)
	else
		pay_rate()

/datum/serv_contract/proc/pay_rate()
	if(rate <= 0)
		return
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	if(!servant)
		return
	var/datum/fund/account = SStreasury.get_account(servant)
	if(!account)
		SStreasury.hold_citizen_payment(servant, rate, "Servitude contract with [noble_name]", noble_name, LEDGER_CITIZEN_CONTRACTS)
		to_chat(servant, span_notice("You have no MEISTER account. [rate] mammon from [noble_name] is held for you until you open one."))
		var/mob/living/carbon/human/noble_hold = noble_ref?.resolve()
		if(noble_hold)
			to_chat(noble_hold, span_notice("[servant_name] has no MEISTER account. [rate] mammon is held for them until they open one."))
		log_game("SERVITUDE PAYMENT HELD: [rate] mammon from [noble_name] to [servant_name] (day [days_served] of [days])")
		return
	SStreasury.mint(account, rate, "Servitude contract with [noble_name]", noble_name, LEDGER_CITIZEN_CONTRACTS)
	to_chat(servant, span_notice("You receive [rate] mammon from [noble_name]'s manor for this dae's service."))
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	if(noble)
		to_chat(noble, span_notice("[servant_name] receives [rate] mammon from your manor for this dae's service."))
	log_game("SERVITUDE PAYMENT: [rate] mammon from [noble_name] to [servant_name] (day [days_served] of [days])")

/datum/serv_contract/proc/end_by_death(dead_name)
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	var/message = span_notice("With [dead_name]'s death, the contract of servitude is severed.")
	if(noble)
		to_chat(noble, message)
		log_game("SERVITUDE CONTRACT: [noble_name]'s contract with [servant_name] ended by [dead_name]'s death")
	if(servant)
		to_chat(servant, message)
	pay_rate()
	end_contract()

/datum/serv_contract/proc/status_lines()
	. = list()
	. += "[servant_name] serves [noble_name] for [days] dae\s at [rate] mammon a dae."
	. += "Nature of service: [nature]"
	. += "The contract ends in [serv_contract_time_text(time_left())]."
	. += "Either party can end it at any time with the \"End Servitude Contract\" verb or the contract in hand. The stipend for the dae in progress is forfeited."

/datum/serv_contract/proc/try_end_early(mob/living/user)
	if(user != noble_ref?.resolve() && user != servant_ref?.resolve())
		return
	var/other_name = user == noble_ref?.resolve() ? servant_name : noble_name
	if(tgui_alert(user, "End your contract of servitude with [other_name]? The stipend for the dae in progress is forfeited.", "Contract of Servitude", list("Yes", "No")) != "Yes")
		return
	if(QDELETED(src))
		return
	log_game("SERVITUDE CONTRACT: ended early by [user.ckey] \\ [user.real_name] ([noble_name] and [servant_name])")
	end_contract()

/datum/serv_contract/proc/complete_term()
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	if(noble)
		to_chat(noble, span_notice("Your contract of servitude with [servant_name] is complete."))
		log_game("SERVITUDE CONTRACT: [noble_name]'s contract with [servant_name] completed")
	if(servant)
		to_chat(servant, span_notice("Your contract of servitude with [noble_name] is complete."))
	end_contract()

/datum/serv_contract/proc/end_contract()
	if(QDELETED(src))
		return
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	if(noble && !QDELETED(noble))
		remove_verb(noble, /mob/living/carbon/human/proc/servant_end_contract)
		to_chat(noble, span_notice("Your contract of servitude with [servant_name] is over."))
	if(servant && !QDELETED(servant))
		remove_verb(servant, /mob/living/carbon/human/proc/servant_end_contract)
		to_chat(servant, span_notice("Your contract of servitude with [noble_name] is over."))
	var/obj/item/servant_contract/item = item_ref?.resolve()
	if(item)
		item.contract = null
		item.name = "contract of servitude"
	qdel(src)

/datum/serv_contract/proc/time_left()
	return max(0, timeleft(day_timer_id)) + max(0, days - days_served - 1) * SERV_CONTRACT_DAY_LENGTH

/datum/serv_contract/proc/mood_check()
	var/mob/living/carbon/human/noble = noble_ref?.resolve()
	var/mob/living/carbon/human/servant = servant_ref?.resolve()
	if(!noble || !servant || QDELETED(noble) || QDELETED(servant))
		return
	if(noble.stat == DEAD || servant.stat == DEAD)
		return
	var/turf/noble_turf = get_turf(noble)
	var/turf/servant_turf = get_turf(servant)
	if(!noble_turf || !servant_turf || noble_turf.z != servant_turf.z || get_dist(noble_turf, servant_turf) > SERV_CONTRACT_MOOD_RANGE)
		return
	if(!serv_contract_same_origin(noble, servant))
		return
	noble.add_stress(/datum/stressevent/origin_companion)
	servant.add_stress(/datum/stressevent/origin_companion)

/obj/item/servant_contract
	name = "contract of servitude"
	desc = "A formal contract of service penned by a noble. The issuing noble sets the terms; an eligible servant signs it in hand."
	icon = 'icons/clothing/mercmedals.dmi'
	icon_state = "merctoken"
	lefthand_file = 'icons/mob/inhands/misc/food_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/misc/food_righthand.dmi'
	w_class = WEIGHT_CLASS_TINY
	dropshrink = 0.5
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_MOUTH
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF
	var/datum/weakref/noble_ref
	var/noble_name
	var/days = 1
	var/rate = 0
	var/nature = SERV_NATURE_RETAINER
	var/datum/serv_contract/contract

/obj/item/servant_contract/examine(mob/user)
	. = ..()
	for(var/line in document_lines())
		. += span_bold(line)
	if(contract)
		for(var/line in contract.status_lines())
			. += span_info(line)
	else
		. += span_info("Use it in hand to set the terms, then hand it to an eligible servant to sign.")
	. += span_info("Terms of service:")
	for(var/line in rule_lines())
		. += span_info(line)

/obj/item/servant_contract/proc/document_lines()
	var/servant_text = contract ? contract.servant_name : "-"
	var/holder_name = contract ? contract.noble_name : noble_name
	var/contract_days = contract ? contract.days : days
	var/contract_rate = contract ? contract.rate : rate
	var/contract_nature = contract ? contract.nature : nature
	if(!holder_name)
		return list("This contract has not been issued by a noble yet.")
	. = list()
	. += "[servant_text] agrees to provide service to [holder_name] for [contract_days] dae\s at [contract_rate] mammon a dae and will be paid at the end of each dae."
	. += "Nature of service - [contract_nature]."
	. += "They will join [holder_name]'s personal retinue."
	. += "A noble can have only one person employed at a time."

/obj/item/servant_contract/proc/rule_lines()
	. = list()
	. += SERV_CONTRACT_ELIGIBILITY_LINE
	. += "The noble sets the daily payment (up to [SERV_CONTRACT_MAX_RATE] mammon per dae) and specifies the nature of service prior to signing."
	. += "Funds are drawn from the employer's manor."
	. += "The contract may be terminated by both parties at any time."
	. += "If ended prematurely, the stipend for the current dae is forfeited."
	. += SERV_CONTRACT_OOC_NOTE_LINE

/obj/item/servant_contract/attack_self(mob/user)
	if(isliving(user))
		ui_interact(user)

/obj/item/servant_contract/ui_state(mob/user)
	return GLOB.hands_state

/obj/item/servant_contract/ui_interact(mob/user, datum/tgui/ui)
	if(!noble_ref && ishuman(user) && HAS_TRAIT(user, TRAIT_NOBLE))
		bind_to(user)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ServantContract")
		ui.open()

/obj/item/servant_contract/ui_static_data(mob/user)
	return list(
		"max_days" = SERV_CONTRACT_MAX_DAYS,
		"max_rate" = SERV_CONTRACT_MAX_RATE,
		"rules" = rule_lines(),
	)

/obj/item/servant_contract/ui_data(mob/user)
	var/list/data = list()
	data["signed"] = !!contract
	data["issued"] = !!noble_ref
	data["is_noble"] = noble_ref?.resolve() == user
	data["noble_name"] = contract ? contract.noble_name : noble_name
	data["servant_name"] = contract ? contract.servant_name : null
	data["days"] = contract ? contract.days : days
	data["rate"] = contract ? contract.rate : rate
	data["nature"] = contract ? contract.nature : nature
	data["document_lines"] = document_lines()
	if(contract)
		data["status_lines"] = contract.status_lines()
		data["is_party"] = contract.noble_ref?.resolve() == user || contract.servant_ref?.resolve() == user
		return data
	data["can_edit"] = can_edit(user)
	data["sign_blocker"] = noble_ref ? sign_failure_reason(user) : "This contract has not been issued by a noble yet."
	return data

/obj/item/servant_contract/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/mob/living/user = usr
	if(!istype(user))
		return
	switch(action)
		if("set_days")
			if(!can_edit(user))
				return
			days = clamp(round(text2num("[params["days"]]")), 1, SERV_CONTRACT_MAX_DAYS)
			return TRUE
		if("set_rate")
			if(!can_edit(user))
				return
			rate = clamp(round(text2num("[params["rate"]]")), 0, SERV_CONTRACT_MAX_RATE)
			return TRUE
		if("set_nature")
			if(!can_edit(user))
				return
			var/choice = params["nature"]
			if(choice in list(SERV_NATURE_RETAINER, SERV_NATURE_SERVITUDE, SERV_NATURE_GUARD))
				nature = choice
				return TRUE
			if(choice != SERV_NATURE_OTHER)
				return
			var/custom = params["nature_text"]
			if(isnull(custom))
				nature = SERV_NATURE_OTHER
				return TRUE
			if(!istext(custom))
				return
			custom = strip_html_simple(custom, 61)
			custom = sanitize_simple(custom, list("\n"="", "\t"=""))
			custom = replacetext(custom, ascii2text(13), "")
			custom = trim(custom)
			if(!length(custom))
				return
			nature = custom
			return TRUE
		if("sign")
			if(contract || !ishuman(user))
				return
			sign_contract(user)
			return TRUE
		if("end_early")
			if(!contract)
				return
			if(contract.noble_ref?.resolve() != user && contract.servant_ref?.resolve() != user)
				return
			INVOKE_ASYNC(contract, TYPE_PROC_REF(/datum/serv_contract, try_end_early), user)
			return TRUE

/obj/item/servant_contract/proc/bind_to(mob/living/carbon/human/noble)
	noble_ref = WEAKREF(noble)
	noble_name = noble.real_name

/obj/item/servant_contract/proc/can_edit(mob/user)
	if(contract || QDELETED(src))
		return FALSE
	return noble_ref?.resolve() == user

/obj/item/servant_contract/proc/sign_failure_reason(mob/living/carbon/human/servant)
	if(contract)
		return "This contract has already been signed."
	if(!noble_ref)
		return "This contract has not been issued by a noble yet."
	var/mob/living/carbon/human/noble = noble_ref.resolve()
	if(!noble || noble.stat == DEAD)
		return "[noble_name] is dead or gone."
	if(!istype(servant))
		return "You cannot sign this contract."
	if(servant.stat == DEAD)
		return "You are dead or gone."
	if(servant == noble)
		return "You cannot sign your own contract."
	if(!can_serve_under_contract(servant))
		return SERV_CONTRACT_ELIGIBILITY_LINE
	if(get_serv_contract(servant))
		return "You are already under a contract."
	if(get_serv_contract(noble))
		return "[noble_name] already has a servant employed."
	var/turf/noble_turf = get_turf(noble)
	var/turf/servant_turf = get_turf(servant)
	if(!noble_turf || !servant_turf || noble_turf.z != servant_turf.z || get_dist(noble_turf, servant_turf) > SERV_CONTRACT_RANGE)
		return "[noble_name] needs to be nearby."
	return null

/obj/item/servant_contract/proc/sign_contract(mob/living/carbon/human/servant)
	var/failure = sign_failure_reason(servant)
	if(failure)
		to_chat(servant, span_warning(failure))
		return
	var/mob/living/carbon/human/noble = noble_ref.resolve()
	contract = new /datum/serv_contract(noble, servant, src, days, rate, nature)
	name = "signed contract of servitude: [contract.servant_name]"
	add_verb(noble, /mob/living/carbon/human/proc/servant_end_contract)
	add_verb(servant, /mob/living/carbon/human/proc/servant_end_contract)
	to_chat(noble, span_notice("[servant.real_name] has signed your contract of servitude for [contract.days] dae\s at [contract.rate] mammon a dae."))
	to_chat(servant, span_notice("You sign [noble_name]'s contract of servitude for [contract.days] dae\s at [contract.rate] mammon a dae."))
	log_game("SERVITUDE CONTRACT: signed by [servant.ckey] \\ [servant.real_name] for [noble.ckey] \\ [noble_name]")

/mob/living/carbon/human/proc/servant_end_contract()
	set name = "End Servitude Contract"
	set category = "RoleUnique.Nobility"
	set desc = "End the contract of servitude you are party to."
	var/datum/serv_contract/contract = get_serv_contract(src)
	if(!contract)
		to_chat(src, span_warning("You are not under a contract of servitude."))
		return
	contract.try_end_early(src)
