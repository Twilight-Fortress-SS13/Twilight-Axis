/*
/obj/structure/roguemachine/contractledger/rockhill/cash_in(reward, original_reward, tax_amt)
	var/list/coin_types = list(
		/obj/item/roguecoin/goldkrona = FLOOR(reward / 14, 1),
		/obj/item/roguecoin/copper = reward % 14
	)

	for(var/coin_type in coin_types)
		var/amount = coin_types[coin_type]
		if(amount > 0)
			var/obj/item/roguecoin/coin_stack = new coin_type(get_turf(src))
			coin_stack.quantity = amount
			coin_stack.update_icon()
			coin_stack.update_transform()

	if(reward > 0)
		say(reward > original_reward ? \
			"Your handler assistance-increased reward of [reward] mammons has been dispensed! The difference is [reward - original_reward] mammons. ([tax_amt] mammons taxed.)" : \
			"Your reward of [reward] mammons has been dispensed. ([tax_amt] mammons taxed.)")
*/
#define TA_STOLEN_CONTRACT_MULTIPLIER 0.7

/obj/item/quest_writ/pre_attack(atom/A, mob/living/user, params)
	. = ..()
	if(.)
		return

	if(!istype(A, /obj/structure/roguemachine/goldface/public/wretch_cat) && !istype(A, /obj/structure/fluff/statue/evil))
		return FALSE

	if(istype(src, /obj/item/quest_writ/blockade))
		return FALSE

	if(!assigned_quest)
		return FALSE

	if(istype(A, /obj/structure/fluff/statue/evil))
		if(!HAS_TRAIT(user, TRAIT_FREEMAN))
			return TRUE

	if(istype(A, /obj/structure/roguemachine/goldface/public/wretch_cat))
		if(!HAS_TRAIT(user, TRAIT_OUTLAW))
			to_chat(user, span_warning("The cat ignores you."))
			return TRUE

	if(!assigned_quest.complete)
		to_chat(user, span_warning("This contract is not yet complete."))
		return TRUE

	var/datum/quest/Q = assigned_quest

	var/reward = whole_mammon(Q.reward_amount * TA_STOLEN_CONTRACT_MULTIPLIER)

	if(reward <= 0)
		to_chat(user, span_warning("This contract is worthless."))
		return TRUE

	var/paid_mammon = 0

	if(istype(A, /obj/structure/roguemachine/goldface/public/wretch_cat))
		var/obj/structure/roguemachine/goldface/public/wretch_cat/cat = A

		if(!cat.ta_dispense_coins(reward, user))
			to_chat(user, span_warning("The payment could not be processed."))
			return TRUE

		paid_mammon = reward

		to_chat(user, span_notice("You receive [reward] mammon in coins."))

		log_quest(user.ckey, user.mind, user, "Sold [Q.quest_type] to [cat.name] for [reward] mammon. Original holder: [Q.quest_receiver_name].")

	else if(istype(A, /obj/structure/fluff/statue/evil))
		var/obj/structure/fluff/statue/evil/idol = A

		if(!idol.ta_donate_contract(user, reward))
			return TRUE

		log_quest(user.ckey, user.mind, user, "Donated [Q.quest_type] to the Idol for [reward] favor. Original holder: [Q.quest_receiver_name].")

	Q.forfeit_deposit()

	Q.record_completion_stats(paid_mammon)
	SSquestpool.record_completion(user, Q, paid_mammon, 0)

	qdel(Q)
	qdel(src)

	return TRUE


/obj/structure/fluff/statue/evil/proc/ta_donate_contract(mob/living/user, amount)
	if(amount <= 0)
		return FALSE

	if(!HAS_TRAIT(user, TRAIT_FREEMAN))
		return FALSE

	var/rewarded = FALSE

	for(var/mob/player in GLOB.player_list)
		if(!player.mind)
			continue

		var/datum/antagonist/bandit/B = player.mind.has_antag_datum(/datum/antagonist/bandit)

		if(!B)
			continue

		B.favor += amount
		B.totaldonated += amount

		rewarded = TRUE

		to_chat(player, "<font color='yellow'>[user.name] donates a stolen contract worth [amount] to the shrine! You now have [B.favor] favor.</font>")

	if(!rewarded)
		return FALSE

	playsound(loc, 'sound/items/carvty.ogg', 50, TRUE)

	record_round_statistic(STATS_SHRINE_VALUE, amount)

	log_admin("[user] ([user.ckey]) submitted a stolen contract to the Idol, worth [amount] favor.")

	return TRUE


/obj/structure/roguemachine/goldface/public/wretch_cat/proc/ta_dispense_coins(amount, mob/living/user)
	if(amount <= 0 || !get_turf(user))
		return FALSE

	budget2change(amount, user, putinhands = FALSE)
	return TRUE


#undef TA_STOLEN_CONTRACT_MULTIPLIER
