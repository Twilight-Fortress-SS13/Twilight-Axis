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
// Тут переопределяем выдачу награды с оффовской на старую систему с выдачей физических монет
/obj/item/quest_writ/pre_attack(atom/A, mob/living/user, params)
	. = ..()
	if(.)
		return

	if(!istype(A, /obj/structure/roguemachine/contractledger))
		return FALSE

	if(istype(src, /obj/item/quest_writ/blockade))
		return FALSE

	if(!assigned_quest?.complete)
		return FALSE

	var/obj/structure/roguemachine/contractledger/ledger = A

	ledger.ta_cash_contract(user, src)

	return TRUE


// Обрабатываем контракт и считаем награду
/obj/structure/roguemachine/contractledger/proc/ta_cash_contract(mob/living/user, obj/item/quest_writ/scroll)
	if(!scroll.assigned_quest?.complete)
		return

	var/datum/quest/Q = scroll.assigned_quest
	var/mob/living/holder = Q.quest_receiver_reference?.resolve()
	var/mob/living/beneficiary = holder || user
	var/base_reward = Q.reward_amount
	var/deposit_return = Q.return_deposit("Contract deposit returned - [src.name]")

	Q.record_completion_stats(base_reward)

	var/tax_amt = 0
	var/guild_fee_paid = 0
	var/remaining = base_reward
	var/datum/fund/till = new("Contract Ledger cash")
	var/list/shares = Q.fellowship_shares(base_reward, beneficiary)

	for(var/mob/living/payee as anything in shares)
		remaining -= shares[payee]

		till.owner_ref = WEAKREF(payee)

		tax_amt += Q.pay_reward(till, payee, shares[payee], "Contract reward - [src.name]", src.name)

		guild_fee_paid += pay_innkeeper_referral_fees(till, Q, shares[payee])

	pay_merc_contract_bonuses(Q, shares)

	remaining = mammon_round(remaining)

	if(remaining > 0)
		till.owner_ref = WEAKREF(beneficiary)

		tax_amt += Q.pay_reward(till, beneficiary, remaining, "Contract reward remainder", src.name)

		guild_fee_paid += pay_innkeeper_referral_fees(till, Q, remaining)

	var/take_home = till.balance

	var/coins = whole_mammon(take_home)

	if(till.balance > 0)
		SStreasury.burn(till, till.balance, "Contract paid in coins", LEDGER_CITIZEN_COIN_OUT)

	qdel(till)

	SSquestpool.record_completion(user, Q, take_home, tax_amt)

	qdel(Q)
	qdel(scroll)

	ta_dispense_coins(coins)

	var/list/deductions = list()

	if(tax_amt > 0)
		deductions += "[tax_amt] mammon of contract levy"

	if(guild_fee_paid > 0)
		deductions += "[guild_fee_paid] mammon for the Guild's cut"

	var/deductions_clause = length(deductions) ? ", less [english_list(deductions)]" : ""
	var/deposit_clause = deposit_return > 0 ? " The deposit of [deposit_return] mammon has been returned to the original payer." : ""

	say("Contract completed! Reward: [base_reward] mammon[deductions_clause]. [coins] mammon paid in coins.[deposit_clause]")


// Тут создаются монеты на столе
/obj/structure/roguemachine/contractledger/proc/ta_dispense_coins(amount)
	if(amount <= 0)
		return

	var/turf/counter = get_turf(src)

	var/list/previous = counter.contents.Copy()


	budget2change(amount, putinhands = FALSE, custom_turf = counter)


	for(var/obj/item/roguecoin/coin in counter.contents - previous)
		coin.plane = plane
		coin.layer = layer + 0.01


		RegisterSignal(coin, COMSIG_MOVABLE_MOVED, PROC_REF(ta_reset_coin_layer))


/obj/structure/roguemachine/contractledger/proc/ta_reset_coin_layer(obj/item/roguecoin/coin)
	SIGNAL_HANDLER

	UnregisterSignal(coin, COMSIG_MOVABLE_MOVED)

	coin.plane = initial(coin.plane)
	coin.layer = initial(coin.layer)
