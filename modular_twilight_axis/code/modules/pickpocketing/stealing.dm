#define STEAL_NOISY_ITEM_VALUE 10
#define STEAL_NOISE_PER_ITEM 0.5
#define STEAL_NOISE_MAX 5

/proc/getSellpriceInAtom(atom/movable/movable)
	var/sellprice_total = movable.sellprice
	for(var/atom/movable/content in movable.contents)
		sellprice_total += getSellpriceInAtom(content)
	return sellprice_total

/proc/getStealNoisePenalty(obj/item/container)
	var/noisy_items = 0
	for(var/obj/item/stored in container.get_all_contents() - container)
		var/stored_value = stored.sellprice
		if(istype(stored, /obj/item/roguecoin))
			var/obj/item/roguecoin/coin = stored
			stored_value = coin.quantity * coin.sellprice
		if(stored_value >= STEAL_NOISY_ITEM_VALUE)
			noisy_items++
	return min(noisy_items * STEAL_NOISE_PER_ITEM, STEAL_NOISE_MAX)

/mob/living/carbon/human/proc/canStealItem(obj/item/thing, mob/living/carbon/human/target)
	if(!thing)
		return FALSE

	if(isclothing(thing))
		var/obj/item/clothing/thing_clothing = thing
		if(thing_clothing.armor)
			for(var/armor_type in thing_clothing.armor.getList())
				if(thing_clothing.armor.getRating(armor_type) > 0)
					return FALSE

	if(target.IsUnconscious() || !(target.mobility_flags & MOBILITY_STAND))
		return TRUE

	if(thing.wlength > WLENGTH_NORMAL)
		return FALSE
	if(thing.w_class > WEIGHT_CLASS_BULKY)
		return FALSE

	return TRUE

/mob/living/carbon/human/proc/applyTheftRisk(mob/living/carbon/human/thief)
	if(thief.has_status_effect(/datum/status_effect/debuff/risk_low))
		thief.apply_status_effect(/datum/status_effect/debuff/risk_high)
		return
	thief.apply_status_effect(/datum/status_effect/debuff/risk_low)

/mob/living/carbon/human/proc/attempt_steal(mob/living/carbon/human/user, mob/living/carbon/human/target)
	if(target == src)
		return
	var/mob/living/carbon/human/user_human = user
	var/mob/living/carbon/human/target_human = target
	if(user_human.get_active_held_item())
		to_chat(user, span_warning("I can't pickpocket while my hand is full!"))
		return

	// The roll is skill-based d6s, an expert thief rolls 4d6 (about 14).
	var/thiefskill = user.get_skill_level(/datum/skill/misc/stealing) + (has_world_trait(/datum/world_trait/matthios_fingers) ? 2 : 0)
	var/initial_steal_roll = roll("[thiefskill]d6")
	var/advantage_roll = 0
	var/stealroll = initial_steal_roll
	// Fortune of the victim protects them, fortune of the thief helps.
	var/targetperception = target_human.STAPER + (target_human.STALUC - 10) - (user.STALUC - 10)
	var/list/stealablezones = list("chest", "neck", "groin")
	var/list/stealpos = list()
	var/list/mobsbehind = list()
	var/exp_to_gain = user_human.STAINT
	var/steal_timer = 1 SECONDS
	if(user.STASPD < target_human.STASPD)
		steal_timer += ((target_human.STASPD - user.STASPD) * 5)
	if(user.STAPER < target_human.STAPER)
		steal_timer += ((target_human.STAPER - user.STAPER) * 3)

	if(target_human.cmode)
		targetperception += 5
		to_chat(user, span_notice("[target_human] is tense and is more likely to detect me."))

	// A thief who was almost caught is shaky and easier to notice.
	if(user.has_status_effect(/datum/status_effect/debuff/risk_low))
		targetperception += 3
		steal_timer += 0.5 SECONDS
	if(user.has_status_effect(/datum/status_effect/debuff/risk_high))
		targetperception += 5
		steal_timer += 1 SECONDS

	// Matthios devotees and lucky thieves roll with advantage.
	if(HAS_TRAIT(user, TRAIT_FREEMAN) || user.goodluck(20))
		advantage_roll = roll("[thiefskill]d6")
	stealroll = max(initial_steal_roll, advantage_roll)

	if(user.Adjacent(target))
		to_chat(user, span_notice("I try to steal from [target_human]..."))
		if(do_after(user, steal_timer, target = target_human, progress = 0))
			if(!user.Adjacent(target))
				return to_chat(user, span_warning("They moved away!"))

			if(user.mob_timers[MT_INVISIBILITY] > world.time)
				user.mob_timers[MT_INVISIBILITY] = world.time
				user.update_sneak_invis(reset = TRUE)

			if(HAS_TRAIT(user, TRAIT_FREEMAN) && initial_steal_roll < targetperception && advantage_roll >= targetperception)
				to_chat(user, span_green("Matthios tips fate in my favor..."))
			if(stealroll >= targetperception)
				if(target_human.can_see_cone(user) && target_human.stat == CONSCIOUS)
					to_chat(user, span_warning("[target_human] is looking right at me. This isn't going to work."))
					return
				if(user_human.get_active_held_item())
					to_chat(user, span_warning("I can't pickpocket while my hand is full!"))
					return
				if(!(user.zone_selected in stealablezones))
					to_chat(user, span_warning("What am I going to steal from there?"))
					return
				mobsbehind |= cone(target_human, list(turn(target_human.dir, 180)), list(user))
				if(mobsbehind.Find(user) || target_human.IsUnconscious() || target_human.eyesclosed || target_human.eye_blind || target_human.eye_blurry || !(target_human.mobility_flags & MOBILITY_STAND))
					switch(user_human.zone_selected)
						if("chest")
							if(canStealItem(target_human.get_item_by_slot(SLOT_BACK_L), target_human))
								stealpos.Add(target_human.get_item_by_slot(SLOT_BACK_L))
							if(canStealItem(target_human.get_item_by_slot(SLOT_BACK_R), target_human))
								stealpos.Add(target_human.get_item_by_slot(SLOT_BACK_R))
						if("neck")
							if(canStealItem(target_human.get_item_by_slot(SLOT_NECK), target_human))
								stealpos.Add(target_human.get_item_by_slot(SLOT_NECK))
						if("groin")
							if(canStealItem(target_human.get_item_by_slot(SLOT_BELT_R), target_human))
								stealpos.Add(target_human.get_item_by_slot(SLOT_BELT_R))
							if(canStealItem(target_human.get_item_by_slot(SLOT_BELT_L), target_human))
								stealpos.Add(target_human.get_item_by_slot(SLOT_BELT_L))
					if(length(stealpos) > 0)
						var/obj/item/picked = pick(stealpos)

						var/noise_penalty = getStealNoisePenalty(picked)
						if(!target_human.IsUnconscious() && noise_penalty > 0)
							stealroll -= noise_penalty
							to_chat(user, span_notice("My fingers find [picked], heavy with the promise of loot..."))
							if(stealroll < targetperception)
								var/badly_failed = stealroll < (targetperception * 0.66)
								if(badly_failed || user.has_status_effect(/datum/status_effect/debuff/risk_low) || user.has_status_effect(/datum/status_effect/debuff/risk_high))
									to_chat(user, span_boldwarning("...oh, crap. They heard that."))
									to_chat(target_human, span_boldwarning("[picked] rustles loudly as something behind you fiddles with it!"))
									playsound(target_human, 'modular_twilight_axis/sound/foley/pickpocketing_fail.ogg', 100)
									user.apply_status_effect(/datum/status_effect/debuff/risk_high)
								else
									to_chat(user, span_warning("...gotta back off, they'll hear it rustle."))
									user.apply_status_effect(/datum/status_effect/debuff/risk_low)
								user.changeNext_move(CLICK_CD_MELEE)
								return

						target_human.dropItemToGround(picked)
						user.put_in_active_hand(picked)
						to_chat(user, span_green("I stole [picked]!"))
						target_human.log_message("has had \the [picked] stolen by [key_name(user_human)]", LOG_ATTACK, color="white")
						user_human.log_message("has stolen \the [picked] from [key_name(target_human)]", LOG_ATTACK, color="white")

						var/mammons_in_haul = get_mammons_in_atom(picked)
						var/haul_value = mammons_in_haul
						if(!haul_value)
							haul_value = getSellpriceInAtom(picked)
						if(haul_value >= 100)
							user.apply_status_effect(/datum/status_effect/buff/risk_jackpot)
							user.remove_status_effect(/datum/status_effect/debuff/risk_low)
							user.remove_status_effect(/datum/status_effect/debuff/risk_high)
							to_chat(user, span_green("Score! This must be worth an arsing ton of mammons!"))

						if(target_human.client && target_human.stat != DEAD && !target_human.IsUnconscious())
							SEND_SIGNAL(user_human, COMSIG_ITEM_STOLEN, target_human)
							record_featured_stat(FEATURED_STATS_THIEVES, user_human)
							record_featured_stat(FEATURED_STATS_CRIMINALS, user_human)
							GLOB.azure_round_stats[STATS_ITEMS_PICKPOCKETED]++

						if(stealroll < (1.2 * targetperception) && target_human.STAINT > 8)
							to_chat(target_human, span_boldwarning("Huh? My [picked] is gone!"))
							to_chat(user, span_boldwarning("[target_human] pats themselves down - they've noticed something's wrong!"))
							applyTheftRisk(user)
					else
						exp_to_gain /= 2
						to_chat(user, span_warning("I didn't find anything there. Perhaps I should look elsewhere."))
				else
					to_chat(user, span_warning("They can see me!"))
			else
				target_human.log_message("has had an attempted pickpocket by [key_name(user_human)]", LOG_ATTACK, color="white")
				user_human.log_message("has attempted to pickpocket [key_name(target_human)]", LOG_ATTACK, color="white")
				if(stealroll <= 5)
					user_human.visible_message(span_danger("[user_human] failed to pickpocket [target_human]!"))
				to_chat(user, span_danger("I failed to pick the pocket!"))
				if(targetperception > 11)
					to_chat(target_human, span_danger("[user] brushed up against me, filthy thief!"))
				else
					to_chat(target_human, span_danger("Someone tried pickpocketing me!"))
				applyTheftRisk(user)
				exp_to_gain /= 5
			if(user != target_human && target_human.stat == CONSCIOUS)
				user.mind.add_sleep_experience(/datum/skill/misc/stealing, exp_to_gain, FALSE)
			user.changeNext_move(CLICK_CD_MELEE)
		else
			to_chat(user, span_warning("I lost contact with them!"))

/datum/status_effect/debuff/risk_low
	id = "risk_low"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/theft_risk_low
	duration = 1 MINUTES
	effectedstats = list(STATKEY_LCK = -1)

/datum/status_effect/debuff/risk_high
	id = "risk_high"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/theft_risk_high
	duration = 5 MINUTES
	effectedstats = list(STATKEY_LCK = -3)

/datum/status_effect/buff/risk_jackpot
	id = "risk_jackpot"
	alert_type = /atom/movable/screen/alert/status_effect/buff/risk_jackpot
	duration = 5 MINUTES
	effectedstats = list(STATKEY_LCK = 3)

/atom/movable/screen/alert/status_effect/debuff/theft_risk_low
	name = "Rumbled"
	desc = "Shaking hands, trembling fingers. Almost blew it. Almost. Better be more careful..."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "theft_risk_low"

/atom/movable/screen/alert/status_effect/debuff/theft_risk_high
	name = "Busted!"
	desc = "They saw me!"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "theft_risk_high"

/atom/movable/screen/alert/status_effect/buff/risk_jackpot
	name = "Score!"
	desc = "I filched something valuable off a hapless rube. Ehehe."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "risk_jackpot"
