/*
Bloodsuck flow overview (top-down reading order):

TA note:
	Upstream override entrypoints in this file must stay in shorthand form:
		/mob/living/carbon/human/add_bite_animation()
		/mob/living/carbon/human/remove_bite()
		/mob/living/carbon/human/vampire_conversion_prompt()
		/mob/living/carbon/human/drinksomeblood()
	New helper procs must be declared with explicit /proc/, for example:
		/mob/living/carbon/human/proc/helper_name()

add_bite_animation(), remove_bite()
	Visual feedback for blood drinking.

can_use_drinksomeblood(), check_silver_block(), check_conjured_summon_block()
	Pre-flight validation before blood interaction.

get_vampire_drinker(), get_vampire_victim()
	Resolve vampire context for actor and target.

perform_initial_blooddrink()
	Immediate blood loss, messages, sounds, signals.

force_puke(), should_puke_*
	Side effects for invalid or forbidden blood sources.

build_blood_handle(), consume_vitae()
	Blood preference flags and vitae processing.

has_vampire_soul_left_body(), attempt_diablerie(), handle_diablerie(), process_vampire_blood()
	Diablerie resolution and blood mechanics.

get_conversion_costs(), can_pay_conversion_cost(), apply_conversion_cost()
	Cost calculation for spawn creation.

handle_offer_conversion_refusal()
	Refusal handling.

finish_vampire_conversion(), attempt_siring_prompt()
	Checks and initiates siring flow.

vampire_conversion_prompt()
	Player-facing conversion and spawn creation.

get_siring_block_reason()
	Validates that the target can even enter the conversion branch.

requires_finishing_blooddrink_delay()
	Delay gate for lethal blood-drinking attempts.

resolve_blooddrink_consequences()
	Post-drink resolution logic. Silently skips siring for hard-blocked targets.

drinksomeblood()
	Main entry point.
*/

#define TA_VAMP_BLOODDRINK_INITIAL_BLOOD_LOSS 3
#define TA_VAMP_BLOODDRINK_FULL_DRAIN_BITES 6
#define TA_VAMP_BLOODDRINK_TARGET_FINAL_BLOOD BLOOD_VOLUME_BAD
#define TA_VAMP_BLOODDRINK_LOCK_TIMEOUT (45 SECONDS)
#define TA_VAMP_SIRING_RECOVERED_BLOOD BLOOD_VOLUME_OKAY
#define TA_VAMP_SIRING_DRAINED_MEMORY (2 MINUTES)
#define TA_VAMP_SIRING_CHOICE_TIMEOUT (30 SECONDS)
#define TA_VAMP_SIRING_CHANNEL_TIME (7 SECONDS)
#define TA_VAMP_SIRING_LOCK_MARGIN (15 SECONDS)
#define TA_VAMP_SIRING_DECLINE_COOLDOWN (15 SECONDS)
// Temporarily disabled. Uncomment to restore Vampire Lord forced conversion.
//#define TA_VAMP_LORD_FORCE_CONVERT

/// VISUALS
/mob/living/carbon/human/add_bite_animation()
	remove_overlay(SUNDER_LAYER)
	var/mutable_appearance/bite_overlay = mutable_appearance('icons/effects/clan.dmi', "bite", -SUNDER_LAYER)
	overlays_standing[SUNDER_LAYER] = bite_overlay
	apply_overlay(SUNDER_LAYER)
	addtimer(CALLBACK(src, PROC_REF(remove_bite)), 1.5 SECONDS)

/mob/living/carbon/human/remove_bite()
	remove_overlay(SUNDER_LAYER)

/// BASIC CHECKS
/mob/living/carbon/human
	var/tmp/ta_blooddrink_busy_since = 0
	var/tmp/ta_blooddrink_token = 0
	var/tmp/datum/weakref/ta_drained_warning_ref
	var/tmp/ta_siring_token = 0
	var/tmp/ta_siring_expires = 0
	var/tmp/ta_siring_offer_ready_at = 0
	var/tmp/ta_drained_until = 0

/mob/living/carbon
	var/tmp/ta_diablerized = FALSE

/mob/living/carbon/human/proc/ta_blooddrink_in_progress()
	if(!ta_blooddrink_busy_since)
		return FALSE
	if(world.time >= ta_blooddrink_busy_since + TA_VAMP_BLOODDRINK_LOCK_TIMEOUT)
		ta_blooddrink_busy_since = 0
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/can_use_drinksomeblood()
	if(world.time <= next_move)
		return FALSE
	if(world.time < last_drinkblood_use + 2 SECONDS)
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/ta_stop_blood_sipping()
	var/obj/item/grabbing/bite/bite = mouth
	if(istype(bite))
		bite.sippy = FALSE

/mob/living/carbon/human/proc/ta_siring_in_progress()
	if(!vampire_conversion_prompt_active)
		return FALSE
	if(world.time >= ta_siring_expires)
		vampire_conversion_prompt_active = FALSE
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/ta_begin_siring(duration)
	vampire_conversion_prompt_active = TRUE
	ta_siring_expires = world.time + duration + TA_VAMP_SIRING_LOCK_MARGIN
	ta_siring_token++
	return ta_siring_token

/mob/living/carbon/human/proc/ta_siring_valid(token)
	return token == ta_siring_token && ta_siring_in_progress()

/mob/living/carbon/human/proc/ta_extend_siring(token, duration)
	if(!ta_siring_valid(token))
		return FALSE
	ta_siring_expires = world.time + duration + TA_VAMP_SIRING_LOCK_MARGIN
	return TRUE

/mob/living/carbon/human/proc/ta_end_siring(token)
	if(token == ta_siring_token)
		vampire_conversion_prompt_active = FALSE

/mob/living/carbon/human/proc/ta_is_drained_for_siring()
	if(blood_volume > TA_VAMP_SIRING_RECOVERED_BLOOD)
		ta_drained_until = 0
	else if(blood_volume <= BLOOD_VOLUME_BAD || world.time < ta_drained_until)
		ta_drained_until = world.time + TA_VAMP_SIRING_DRAINED_MEMORY
	return world.time < ta_drained_until

/mob/living/carbon/human/proc/ta_can_sire(datum/antagonist/vampire/VDrinker)
	return clan && VDrinker.can_sire_thrall()

/mob/living/carbon/human/proc/ta_siring_refused_by(mob/living/carbon/victim)
	return HAS_TRAIT_FROM(victim, TRAIT_REFUSED_VAMP_CONVERT, REF(src)) && !ta_get_rockhill_conversion_ambition(src, victim.mind)

/mob/living/carbon/human/proc/ta_siring_blocks_drinking(mob/living/carbon/human/victim)
	if(!istype(victim) || !victim.ta_siring_in_progress())
		return FALSE
	to_chat(src, span_warning("[victim] уже находится под действием проклятия, его кровь мне не даётся."))
	ta_stop_blood_sipping()
	return TRUE

/mob/living/carbon/human/proc/ta_conversion_takes_priority(mob/living/carbon/victim)
	if(!ishuman(victim))
		return FALSE

	var/datum/antagonist/vampire/VDrinker = get_vampire_drinker()
	if(!VDrinker)
		return FALSE

	if(get_vampire_victim(victim))
		return FALSE
	if(!victim.mind)
		return FALSE
	if(get_siring_block_reason(victim, TRUE))
		return FALSE
	if(ta_siring_refused_by(victim))
		return FALSE
	if(!ta_can_sire(VDrinker) && !can_offer_pallid_drain(victim))
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/check_silver_block(mob/living/carbon/victim)
	var/datum/antagonist/vampire/VDrinker = get_vampire_drinker()
	if(!VDrinker)
		return TRUE
	if(!ishuman(victim))
		return TRUE

	var/mob/living/carbon/human/H = victim
	var/has_silver_cross = istype(H.wear_neck, /obj/item/clothing/neck/roguetown/psicross/silver)
	if(!has_silver_cross && !HAS_TRAIT(H, TRAIT_SILVER_BLESSED))
		return TRUE

	to_chat(src, span_userdanger("СЕРЕБРО! МОЯ ПОГИБЕЛЬ!"))
	adjust_fire_stacks(5, /datum/status_effect/fire_handler/fire_stacks/sunder)
	Stun(5 SECONDS)
	ignite_mob()

	// Do not leave a permanent no-healing sunder when ignition is prevented.
	var/datum/status_effect/fire_handler/fire_stacks/sunder/sunder = has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder)
	if(sunder && !sunder.on_fire)
		qdel(sunder)

	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon, vomit), 0, TRUE), rand(1 SECONDS, 2 SECONDS))
	return FALSE

/mob/living/carbon/human/proc/check_conjured_summon_block(mob/living/carbon/victim)
	if(!HAS_TRAIT(victim, TRAIT_CONJURED_SUMMON))
		return TRUE

	to_chat(src, span_warning("Это лишь иллюзия - в её жилах нет ни капли настоящей крови."))
	return FALSE

/// CONTEXT
/mob/living/carbon/human/proc/get_vampire_drinker()
	return mind?.has_antag_datum(/datum/antagonist/vampire)

/mob/living/carbon/human/proc/get_vampire_victim(mob/living/carbon/victim)
	return victim.mind?.has_antag_datum(/datum/antagonist/vampire)

/mob/living/carbon/human/proc/has_vampire_soul_left_body(mob/living/carbon/victim)
	if(!istype(victim))
		return FALSE

	var/datum/mind/victim_mind = victim.mind
	if(victim_mind?.current && victim_mind.current != victim)
		return TRUE
	return !victim.key

/// INITIAL ACTION
/mob/living/carbon/human/proc/perform_initial_blooddrink(mob/living/carbon/victim, sublimb_grabbed)
	if(ishuman(victim))
		var/mob/living/carbon/human/H = victim
		H.add_bite_animation()

	last_drinkblood_use = world.time
	changeNext_move(CLICK_CD_MELEE)

	ta_take_victim_blood(victim, TA_VAMP_BLOODDRINK_INITIAL_BLOOD_LOSS)
	victim.handle_blood()

	playsound(loc, 'sound/misc/drink_blood.ogg', 100, FALSE, -4)

	SEND_SIGNAL(src, COMSIG_LIVING_DRINKED_LIMB_BLOOD, victim)

	victim.visible_message(
		span_danger("[src] пьёт кровь [victim]!"),
		span_userdanger("[src] пьёт мою кровь!"),
		span_hear("..."),
		COMBAT_MESSAGE_RANGE,
		src
	)

	to_chat(src, span_warning("Я пью кровь [victim]."))
	log_combat(src, victim, "drank blood from ")

/// SIDE EFFECTS
/mob/living/carbon/human/proc/force_puke(use_danger = FALSE)
	to_chat(src, use_danger ? span_danger("Меня сейчас стошнит...") : span_warning("Меня сейчас стошнит..."))
	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/carbon, vomit), 0, TRUE), rand(8 SECONDS, 15 SECONDS))

/mob/living/carbon/human/proc/should_puke_nonvamp()
	if(HAS_TRAIT(src, TRAIT_HORDE) || HAS_TRAIT(src, TRAIT_NASTY_EATER) || HAS_TRAIT(src, TRAIT_SANGUIVORE))
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/should_puke_bad_source(mob/living/carbon/victim)
	if(HAS_TRAIT(victim, TRAIT_BLACKBLOOD))
		return TRUE
	if(victim.mind?.has_antag_datum(/datum/antagonist/werewolf))
		return TRUE
	if(victim.stat != DEAD && victim.mind?.has_antag_datum(/datum/antagonist/zombie))
		return TRUE
	return FALSE

/mob/living/carbon/human/proc/handle_pallid_blood_drink_reaction(mob/living/carbon/victim)
	var/datum/component/pallid_addiction/addiction = GetComponent(/datum/component/pallid_addiction)
	if(!addiction)
		return FALSE
	return addiction.handle_blood_drink_reaction(src, victim)

/// BLOOD MECHANICS
/mob/living/carbon/human/proc/build_blood_handle(mob/living/carbon/victim, datum/antagonist/vampire/VVictim)
	var/blood_handle

	if(victim.stat == DEAD)
		blood_handle |= BLOOD_PREFERENCE_DEAD
	else
		blood_handle |= BLOOD_PREFERENCE_LIVING

	if(HAS_TRAIT(victim, TRAIT_CLERGY) || HAS_TRAIT(victim, TRAIT_INQUISITION))
		blood_handle |= BLOOD_PREFERENCE_HOLY

	if(HAS_TRAIT(victim, TRAIT_CLERGY) || HAS_TRAIT(victim, TRAIT_INQUISITION) || HAS_TRAIT(victim, TRAIT_NOBLE))
		blood_handle |= BLOOD_PREFERENCE_FANCY

	if(VVictim)
		blood_handle |= BLOOD_PREFERENCE_KIN
		blood_handle &= ~BLOOD_PREFERENCE_LIVING

	return blood_handle

/mob/living/carbon/human/proc/ta_drain_bite_blood(mob/living/carbon/victim, spare_life = FALSE)
	ta_take_victim_blood(victim, get_vitae_blood_loss(victim), spare_life ? TA_VAMP_BLOODDRINK_TARGET_FINAL_BLOOD : 0)

/mob/living/carbon/human/proc/ta_take_victim_blood(mob/living/carbon/victim, amount, blood_floor = 0)
	var/blood_before = victim.blood_volume
	victim.blood_volume = max(blood_before - amount, min(blood_before, blood_floor))
	if(!ishuman(victim))
		return
	var/mob/living/carbon/human/human_victim = victim
	human_victim.ta_note_attacker(src)
	human_victim.ta_log_damage(src, (blood_before - victim.blood_volume) * TA_SILVER_INQUISITION_BLOOD_DAMAGE)

/mob/living/carbon/human/proc/ta_drain_for_siring(mob/living/carbon/victim)
	if(victim.bloodpool > 0)
		consume_vitae(victim, TRUE)
	else
		ta_drain_bite_blood(victim, TRUE)

/mob/living/carbon/human/proc/consume_vitae(mob/living/carbon/victim, spare_life = FALSE)
	var/used_vitae = get_vitae_drain_per_bite(victim)

	ta_drain_bite_blood(victim, spare_life)

	if(victim.bloodpool < used_vitae)
		used_vitae = victim.bloodpool
		to_chat(src, span_warning("...Но увы, лишь жалкие остатки..."))

	victim.adjust_bloodpool(-used_vitae)
	victim.adjust_hydration(- used_vitae * 0.1)

	if(victim.mind && !victim.clan && !HAS_TRAIT(victim, TRAIT_PALLID))
		used_vitae = used_vitae * CLIENT_VITAE_MULTIPLIER

	adjust_bloodpool(used_vitae)
	adjust_hydration(used_vitae * 0.1)

/mob/living/carbon/human/proc/get_vitae_drain_per_bite(mob/living/carbon/victim)
	return max(CEILING(victim.maxbloodpool / TA_VAMP_BLOODDRINK_FULL_DRAIN_BITES, 1), 1)

/mob/living/carbon/human/proc/get_vitae_blood_loss(mob/living/carbon/victim)
	return max(((BLOOD_VOLUME_NORMAL - TA_VAMP_BLOODDRINK_TARGET_FINAL_BLOOD) / TA_VAMP_BLOODDRINK_FULL_DRAIN_BITES) - TA_VAMP_BLOODDRINK_INITIAL_BLOOD_LOSS, 0)

/// DIABLERIE
/mob/living/carbon/human/proc/handle_diablerie(mob/living/carbon/victim, datum/antagonist/vampire/VDrinker, datum/antagonist/vampire/VVictim)

	if(VVictim)
		if(victim.ta_diablerized)
			return TRUE
		victim.ta_diablerized = TRUE
		var/is_breaker = GLOB.coven_breakers_list.Find(victim)

		if(!is_breaker)
			AdjustMasquerade(-1)

		message_admins("[ADMIN_LOOKUPFLW(src)] successfully Diablerized [ADMIN_LOOKUPFLW(victim)]")
		log_attack("[key_name(src)] successfully Diablerized [key_name(victim)].")

		to_chat(src, span_danger("Я... Поглотил своего сородича!"))

		if(is_breaker)
			VDrinker.research_points += 2
			GLOB.coven_breakers_list -= victim

			to_chat(src, span_danger("Их кровь провоняла нарушенными клятвами. Я забираю больше силы!"))
			to_chat(src, span_notice("Справедливость за Маскарад свершилась."))

		if(VVictim.generation > VDrinker.generation)
			VDrinker.generation = VVictim.generation

			var/victim_blood_skill = victim.get_skill_level(/datum/skill/magic/blood)
			var/drinker_blood_skill = get_skill_level(/datum/skill/magic/blood)
			if(victim_blood_skill > drinker_blood_skill)
				adjust_skillrank_up_to(/datum/skill/magic/blood, victim_blood_skill, TRUE)
				to_chat(src, span_notice("Их мастерство гемомантии перетекает в меня!"))

			var/stolen_thralls = round(VVictim.max_thralls / 2)
			if(stolen_thralls > 0)
				VDrinker.max_thralls += stolen_thralls
				to_chat(src, span_notice("Их власть над рабами усиливает мою! (+[stolen_thralls] макс. рабов)"))

		if(victim.clan != clan)
			VDrinker.research_points += TA_VAMP_DIABLERIE_RESEARCH_BONUS

		VDrinker.research_points += VVictim.research_spent

		victim.dust(drop_items = TRUE)

		return TRUE

	if(victim.blood_volume < BLOOD_VOLUME_SURVIVE && victim.stat != DEAD)

		to_chat(src, span_warning("Эта жалкая жертва ради собственного удовольствия затрагивает что-то глубоко в моём разуме."))

		AdjustMasquerade(-1)

		victim.death()

		return TRUE

	return FALSE

/mob/living/carbon/human/proc/attempt_diablerie(mob/living/carbon/victim, datum/antagonist/vampire/VDrinker, datum/antagonist/vampire/VVictim)
	if(!istype(victim) || !istype(VDrinker) || !istype(VVictim))
		return FALSE

	to_chat(src, span_userdanger("<b>Я ПЫТАЮСЬ ПОГЛОТИТЬ ДУШУ [victim].</b>"))
	visible_message(span_danger("[src] впивается в [victim], пытаясь поглотить душу!"))
	if(!do_mob(src, victim, TA_VAMP_DIABLERIE_DELAY, double_progress = TRUE, can_move = FALSE))
		to_chat(src, span_warning("Мне не удалось завершить диаблерию."))
		return FALSE
	if(QDELETED(src) || QDELETED(victim))
		return TRUE

	if(victim.ta_diablerized)
		to_chat(src, span_warning("Душа [victim] уже поглощена другим."))
		return TRUE

	if(victim.bloodpool > 0 && !has_vampire_soul_left_body(victim))
		to_chat(src, span_warning("[victim] снова полнится витэ, и душа ускользает от меня."))
		return FALSE

	VDrinker = get_vampire_drinker()
	VVictim = get_vampire_victim(victim)
	if(!istype(VDrinker) || !istype(VVictim))
		return FALSE

	return handle_diablerie(victim, VDrinker, VVictim)

/mob/living/carbon/human/proc/process_vampire_blood(mob/living/carbon/victim, datum/antagonist/vampire/VDrinker, datum/antagonist/vampire/VVictim)
	var/blood_handle = build_blood_handle(victim, VVictim)
	clan?.handle_bloodsuck(src, blood_handle)

	if(VVictim && has_vampire_soul_left_body(victim))
		return attempt_diablerie(victim, VDrinker, VVictim)

	if(victim.bloodpool > 0)
		consume_vitae(victim)
		return FALSE

	if(VVictim)
		return attempt_diablerie(victim, VDrinker, VVictim)

	if(handle_diablerie(victim, VDrinker, VVictim))
		return TRUE

	return FALSE

/mob/living/carbon/human/proc/get_conversion_costs(datum/antagonist/vampire/VDrinker)
	var/list/costs = list(
		"research_cost" = 0,
		"maxbloodpool_cost" = 0,
	)

	switch(VDrinker.generation)
		if(GENERATION_ANCILLAE)
			costs["research_cost"] = TA_VAMP_CONVERT_ANCILLAE_RESEARCH_COST
			costs["maxbloodpool_cost"] = TA_VAMP_CONVERT_ANCILLAE_MAXBLOODPOOL_COST
		if(GENERATION_NEONATE)
			costs["research_cost"] = TA_VAMP_CONVERT_NEONATE_RESEARCH_COST
			costs["maxbloodpool_cost"] = TA_VAMP_CONVERT_NEONATE_MAXBLOODPOOL_COST

	return costs

/mob/living/carbon/human/proc/can_pay_conversion_cost(datum/antagonist/vampire/VDrinker)
	var/list/costs = get_conversion_costs(VDrinker)
	var/research_cost = costs["research_cost"]
	var/maxbloodpool_cost = costs["maxbloodpool_cost"]

	if(VDrinker.research_points < research_cost)
		return FALSE
	if(maxbloodpool <= maxbloodpool_cost)
		return FALSE

	return TRUE

/mob/living/carbon/human/proc/apply_conversion_cost(datum/antagonist/vampire/VDrinker)
	var/list/costs = get_conversion_costs(VDrinker)
	var/research_cost = costs["research_cost"]
	var/maxbloodpool_cost = costs["maxbloodpool_cost"]

	if(!can_pay_conversion_cost(VDrinker))
		return FALSE

	VDrinker.research_points -= research_cost
	maxbloodpool = max(maxbloodpool - maxbloodpool_cost, 1)
	adjust_bloodpool(0)

	return TRUE

/mob/living/carbon/human/proc/show_conversion_cost_feedback(mob/living/carbon/human/target, datum/antagonist/vampire/VDrinker, voluntary = FALSE)
	if(voluntary)
		to_chat(src, span_warning("Я увлекаю [target] в проклятие."))
		return

	var/list/costs = get_conversion_costs(VDrinker)
	var/research_cost = costs["research_cost"]
	var/maxbloodpool_cost = costs["maxbloodpool_cost"]

	to_chat(src, span_warning("Я ломаю душу [target] и вбиваю проклятие силой, жертвуя собственной мощью."))

	if(research_cost || maxbloodpool_cost)
		var/list/losses = list()
		if(research_cost)
			losses += "[research_cost] ОИ"
		if(maxbloodpool_cost)
			losses += "[maxbloodpool_cost] макс. кровозапаса"
		to_chat(src, span_notice("Я теряю [english_list(losses)]."))
	else
		to_chat(src, span_notice("Эта конвертация мне ничего не стоит."))

/mob/living/carbon/human/proc/get_vampire_conversion_reward_maxbloodpool_cap(datum/antagonist/vampire/VDrinker)
	if(!istype(VDrinker))
		return 0

	switch(VDrinker.generation)
		if(GENERATION_NEONATE)
			return TA_VAMP_REWARD_NEONATE_MAXBLOODPOOL_CAP
		if(GENERATION_ANCILLAE)
			return TA_VAMP_REWARD_ANCILLAE_MAXBLOODPOOL_CAP

	return 0

/mob/living/carbon/human/proc/apply_vampire_conversion_reward(datum/antagonist/vampire/VDrinker, research_reward = 0, maxbloodpool_reward = 0)
	if(!istype(VDrinker))
		return 0

	if(research_reward)
		VDrinker.research_points += research_reward

	var/maxbloodpool_gain = 0
	var/maxbloodpool_cap = get_vampire_conversion_reward_maxbloodpool_cap(VDrinker)
	if(maxbloodpool_reward > 0 && maxbloodpool_cap > maxbloodpool)
		var/new_maxbloodpool = min(maxbloodpool + maxbloodpool_reward, maxbloodpool_cap)
		maxbloodpool_gain = new_maxbloodpool - maxbloodpool
		maxbloodpool = new_maxbloodpool
		adjust_bloodpool(0)

	return maxbloodpool_gain

/mob/living/carbon/human/proc/grant_offer_conversion_reward(datum/antagonist/vampire/VDrinker)
	if(!istype(VDrinker))
		return FALSE

	var/maxbloodpool_gain = apply_vampire_conversion_reward(VDrinker, TA_VAMP_CONVERT_OFFER_RESEARCH_REWARD, TA_VAMP_CONVERT_OFFER_MAXBLOODPOOL_REWARD)
	var/reward_text = "+[TA_VAMP_CONVERT_OFFER_RESEARCH_REWARD] ОИ"
	if(maxbloodpool_gain)
		reward_text = "[reward_text], +[maxbloodpool_gain] макс. кровозапаса"
	to_chat(src, span_notice("Я поглотил часть жизненной силы жертвы и стал сильнее, а мое проклятие укоренилось в ней! ([reward_text])"))
	return TRUE

/mob/living/carbon/human/proc/grant_pallid_drain_reward(datum/antagonist/vampire/VDrinker)
	if(!istype(VDrinker))
		return FALSE

	var/maxbloodpool_gain = apply_vampire_conversion_reward(VDrinker, TA_VAMP_DRAIN_RESEARCH_REWARD, TA_VAMP_DRAIN_MAXBLOODPOOL_REWARD)
	var/reward_text = "+[TA_VAMP_DRAIN_RESEARCH_REWARD] ОИ"
	if(maxbloodpool_gain)
		reward_text = "[reward_text], +[maxbloodpool_gain] макс. кровозапаса"
	to_chat(src, span_notice("Иссушение питает мое проклятие. ([reward_text])"))
	return TRUE

/mob/living/carbon/human/proc/apply_pallid_curse(mob/living/carbon/human/sire)
	if(!istype(sire))
		return FALSE
	if(HAS_TRAIT(src, TRAIT_PALLID))
		ADD_TRAIT(src, TA_TRAIT_PALLID_DRAIN_IMMUNE, TRAIT_GENERIC)
		return FALSE

	ADD_TRAIT(src, TRAIT_PALLID, REF(sire))
	ADD_TRAIT(src, TRAIT_VAMP_BITTEN, TRAIT_GENERIC)
	ADD_TRAIT(src, TA_TRAIT_PALLID_DRAIN_IMMUNE, TRAIT_GENERIC)
	apply_status_effect(/datum/status_effect/debuff/devitalised, 10 MINUTES)
	Paralyze(TA_VAMP_CONVERT_RESIST_STUN_TIME)

	AddComponent(/datum/component/pallid_addiction, sire, TRUE)

	if(mind)
		mind.AddSpell(new /obj/effect/proc_holder/spell/self/pallid_sense(null, sire))
	if(sire.mind && !locate(/obj/effect/proc_holder/spell/self/pallid_track) in sire.mind.spell_list)
		sire.mind.AddSpell(new /obj/effect/proc_holder/spell/self/pallid_track)

	return TRUE

/mob/living/carbon/human/proc/apply_pallid_drain_effects()
	ta_stabilize_death_gift_body(FALSE)
	apply_status_effect(/datum/status_effect/incapacitating/stun, TA_VAMP_DRAIN_STUN_TIME)
	apply_status_effect(/datum/status_effect/incapacitating/knockdown, TA_VAMP_DRAIN_STUN_TIME)

/mob/living/carbon/human/proc/handle_offer_conversion_refusal(mob/living/carbon/human/sire)
	if(HAS_TRAIT(src, TRAIT_PALLID) || HAS_TRAIT(src, TA_TRAIT_PALLID_DRAIN_IMMUNE) || HAS_TRAIT(src, TA_TRAIT_PALLID_DRAINED_ONCE))
		to_chat(src, span_warning("Иссушенное тело уже не принимает проклятие Каина."))
		to_chat(sire, span_warning("[src] уже иссушен, проклятие не может разорвать его повторно."))
		return TRUE

	ADD_TRAIT(src, TRAIT_REFUSED_VAMP_CONVERT, REF(sire))

	to_chat(src, span_userdanger("Отвергнутое проклятие оставляет след на моей душе!"))
	to_chat(sire, span_danger("[src] отвергает проклятие, но скверна остаётся в крови!"))

	apply_pallid_curse(sire)

	var/datum/antagonist/vampire/VDrinker = sire?.get_vampire_drinker()
	if(VDrinker)
		sire.apply_vampire_conversion_reward(VDrinker, TA_VAMP_REFUSAL_RESEARCH_REWARD, 0)
		to_chat(sire, span_notice("Отвергнутая кровь всё же чему-то меня научила. +[TA_VAMP_REFUSAL_RESEARCH_REWARD] ОИ"))

	return TRUE

/mob/living/carbon/human/proc/finish_vampire_conversion(mob/living/carbon/human/sire, datum/antagonist/vampire/VDrinker, voluntary = FALSE)
	if(!istype(sire) || !istype(VDrinker))
		return FALSE
	if(ta_vampire_species_blocked(src))
		vampire_conversion_prompt_active = FALSE
		return FALSE

	if(!sire.clan)
		to_chat(sire, span_warning("У меня нет клана, которому я мог бы отдать эту душу."))
		return FALSE

	var/datum/antagonist/vampire/new_antag = new /datum/antagonist/vampire(
		incoming_clan = sire.clan,
		forced_clan = TRUE,
		generation = max(VDrinker.generation - 1, GENERATION_THINBLOOD)
	)
	if(!mind || !new_antag.can_be_owned(mind))
		qdel(new_antag)
		to_chat(src, span_warning("Моя душа не способна принять это проклятие."))
		to_chat(sire, span_warning("Душа [src] не способна принять проклятие."))
		return FALSE

	// Force convert costs resources; offer convert is free
	if(!voluntary)
		if(!sire.apply_conversion_cost(VDrinker))
			qdel(new_antag)
			to_chat(sire, span_warning("У меня больше нет сил для создания порождения."))
			return FALSE

	var/datum/mind/original_mind = mind

	if(stat == DEAD)
		revive(full_heal = TRUE)
	else
		heal_overall_damage(INFINITY, INFINITY)

	stat = CONSCIOUS

	remove_status_effect(/datum/status_effect/debuff/rotted_zombie)
	mind?.remove_antag_datum(/datum/antagonist/zombie)

	if(client)
		remove_verb(client, GLOB.ghost_verbs)
		client.init_verbs()

	visible_message(span_danger("Тёмная энергия начинает перетекать от [sire] в [src]..."))
	visible_message(span_red("[src] восстаёт как новое порождение!"))

	original_mind?.transfer_to(src, TRUE)

	if(ta_vampire_lord_expansion_active())
		new_antag.antag_flags |= (VDrinker.antag_flags & FLAG_ANTAG_CAP_IGNORE)

	mind?.add_antag_datum(new_antag)
	VDrinker.register_thrall(new_antag)
	ta_handle_rockhill_ambition_conversion(sire, original_mind)
	sire.show_conversion_cost_feedback(src, VDrinker, voluntary)
	if(voluntary)
		sire.grant_offer_conversion_reward(VDrinker)
	adjust_bloodpool(VAMP_CONVERT_BLOOD_GAIN)
	reagents?.remove_reagent(/datum/reagent/vampsolution, 30)
	remove_status_effect(/datum/status_effect/debuff/vampbite)
	apply_status_effect(/datum/status_effect/incapacitating/stun, VAMP_CONVERT_POST_STUN)

	return TRUE

/// SIRING TARGET VALIDATION
/mob/living/carbon/human/proc/get_siring_block_reason(mob/living/carbon/human/victim, allow_stabilized_drain = FALSE, ignore_blood = FALSE)
	if(!ishuman(victim))
		return "Только живых людей можно обратить в порождение."
	if(ta_vampire_species_blocked(victim))
		return "Конструкта нельзя обратить в вампира."
	if(victim.clan)
		return "Эта цель уже принадлежит вампирскому клану."
	if(HAS_TRAIT(victim, TRAIT_PALLID) || HAS_TRAIT(victim, TA_TRAIT_PALLID_DRAINED_ONCE))
		return "[victim] уже иссушен и не может стать порождением."
	if(!victim.mind)
		return "У этой цели нет души, которую можно забрать."
	if(!allow_stabilized_drain && !ignore_blood && !victim.ta_is_drained_for_siring())
		return "В этой цели ещё слишком много крови."
	if(victim.stat == DEAD && !allow_stabilized_drain)
		return "Труп нельзя безопасно поднять как порождение."
	if(HAS_TRAIT(victim, TRAIT_UNLYCKERABLE))
		return "[victim] не может нести Солнечное проклятие."
	if(HAS_TRAIT(victim, TRAIT_SILVER_BLESSED))
		return "Кровь [victim] благословлена серебром и отвергает проклятие."
	if(victim.mind?.has_antag_datum(/datum/antagonist/zombie))
		return "[victim] уже является умертвием."
	if(victim.mind?.has_antag_datum(/datum/antagonist/werewolf))
		return "[victim] уже отмечен другим проклятием."

	if(istype(victim.wear_neck, /obj/item/clothing/neck/roguetown/psicross/silver))
		return "[victim] защищён серебром."

	return null

/mob/living/carbon/human/proc/can_offer_pallid_drain(mob/living/carbon/victim)
	if(!ishuman(victim))
		return FALSE

	return !HAS_TRAIT(victim, TRAIT_PALLID) && !HAS_TRAIT(victim, TA_TRAIT_PALLID_DRAIN_IMMUNE) && !HAS_TRAIT(victim, TA_TRAIT_PALLID_DRAINED_ONCE)

/// SIRING
/mob/living/carbon/human/proc/attempt_siring_prompt(mob/living/carbon/human/victim, datum/antagonist/vampire/VDrinker)
	// === PRE-ALERT VALIDATION (hard blocks — nothing shown if impossible) ===
	var/block_reason = get_siring_block_reason(victim)
	if(block_reason)
		to_chat(src, span_warning(block_reason))
		return

	if(ta_siring_refused_by(victim))
		to_chat(src, span_warning("[victim] преодолел проклятие, я не смогу пленить его душу."))
		return

	if(victim.ta_siring_in_progress())
		to_chat(src, span_warning("[victim] уже находится под действием проклятия."))
		return

	if(!ta_can_sire(VDrinker) && !can_offer_pallid_drain(victim))
		to_chat(src, span_warning("Я не могу принять [victim] в клан, а иссушить эту душу уже нельзя."))
		return

	var/token = victim.ta_begin_siring(TA_VAMP_SIRING_CHOICE_TIMEOUT + TA_VAMP_SIRING_CHANNEL_TIME)
	if(!ta_run_siring(victim, VDrinker, token) && !QDELETED(victim))
		victim.ta_end_siring(token)

/mob/living/carbon/human/proc/ta_run_siring(mob/living/carbon/human/victim, datum/antagonist/vampire/VDrinker, token)
	var/datum/mind/victim_original_mind = victim.mind

	// === DETERMINE AVAILABLE OPTIONS ===
	var/can_force_convert = FALSE
#ifdef TA_VAMP_LORD_FORCE_CONVERT
	can_force_convert = istype(VDrinker, /datum/antagonist/vampire/lord)
#endif
	var/can_drain = can_offer_pallid_drain(victim)
	var/can_sire_thrall = ta_can_sire(VDrinker)

	var/reward_maxbloodpool_cap = get_vampire_conversion_reward_maxbloodpool_cap(VDrinker)
	var/remaining_maxbloodpool_reward = max(reward_maxbloodpool_cap - maxbloodpool, 0)
	var/offer_maxbloodpool_reward = min(TA_VAMP_CONVERT_OFFER_MAXBLOODPOOL_REWARD, remaining_maxbloodpool_reward)
	var/drain_maxbloodpool_reward = min(TA_VAMP_DRAIN_MAXBLOODPOOL_REWARD, remaining_maxbloodpool_reward)
	var/offer_reward_text = "+[TA_VAMP_CONVERT_OFFER_RESEARCH_REWARD] ОИ"
	var/drain_reward_text = "+[TA_VAMP_DRAIN_RESEARCH_REWARD] ОИ"
	if(offer_maxbloodpool_reward)
		offer_reward_text = "[offer_reward_text], +[offer_maxbloodpool_reward] МАКС. КРОВИ"
	if(drain_maxbloodpool_reward)
		drain_reward_text = "[drain_reward_text], +[drain_maxbloodpool_reward] МАКС. КРОВИ"
	var/force_price_text = "БЕСПЛАТНО"
	var/invite_choice = "Приглашение в клан\nБЕСПЛАТНО / [offer_reward_text]"
	var/force_choice = "Насильно обратить\n[force_price_text]"
	var/drain_choice = "Дар смерти: иссушить\nЦЕЛЬ ВЫЖИВЕТ / [drain_reward_text]"
	var/cancel_choice = "Отмена"

	var/prompt_text = "Как я поступлю с [victim]?"

	var/list/options = list()
	if(can_force_convert)
		if(can_sire_thrall)
			options += force_choice
		options += cancel_choice
		if(can_drain)
			options += drain_choice
	else
		if(can_sire_thrall)
			options += invite_choice
		if(can_drain)
			options += drain_choice
		options += cancel_choice

	var/choice = tgui_alert(src, prompt_text, "ПРОКЛЯТИЕ КАИНА", options, TA_VAMP_SIRING_CHOICE_TIMEOUT)
	if(QDELETED(src) || QDELETED(victim))
		return FALSE

	if(!victim.ta_siring_valid(token))
		to_chat(src, span_warning("Момент упущен, проклятие уже рассеялось."))
		return FALSE

	if(choice != invite_choice && choice != drain_choice && (choice != force_choice || !can_force_convert))
		ta_siring_offer_ready_at = world.time + TA_VAMP_SIRING_DECLINE_COOLDOWN
		return FALSE

	ta_stop_blood_sipping()

	// === DO_MOB CHANNEL ===
	if(choice == force_choice)
		visible_message(span_danger("[src] преобразует тело [victim] тёмной энергией!"))
	else if(choice == drain_choice)
		visible_message(span_danger("[src] окутывает тело темной силой [victim], пытаясь похитить часть его жизненных сил!"))
		to_chat(src, span_notice("Дар смерти должен оставить [victim] живым. Я иссушаю душу, но удерживаю тело от окончательной гибели."))
	else
		visible_message(span_danger("[src] обволакивает [victim] тёмной энергией, предлагая проклятие Каина!"))
	if(!do_mob(src, victim, TA_VAMP_SIRING_CHANNEL_TIME, double_progress = TRUE, can_move = FALSE))
		if(QDELETED(src) || QDELETED(victim))
			return FALSE
		if(choice == drain_choice && victim.stat == DEAD)
			if(victim.ta_stabilize_death_gift_body(TRUE, victim_original_mind))
				to_chat(src, span_notice("Дар смерти возвращает душу [victim] в тело и смыкает кровоточащие раны."))
			else
				to_chat(src, span_warning("Дар смерти не смог удержать [victim] в живом теле."))
			return FALSE
		to_chat(src, span_warning("Меня прервали во время обращения!"))
		return FALSE

	// === POST-CHANNEL RE-VALIDATION (world may have changed during 7s) ===
	if(QDELETED(src) || QDELETED(victim) || !victim.ta_siring_valid(token))
		return FALSE

	VDrinker = get_vampire_drinker()
	if(!istype(VDrinker))
		return FALSE

	var/drain_restored_dead = FALSE
	if(choice == drain_choice && victim.stat == DEAD)
		if(victim.ta_stabilize_death_gift_body(TRUE, victim_original_mind))
			drain_restored_dead = TRUE
			to_chat(src, span_notice("Дар смерти возвращает душу [victim] в тело и смыкает кровоточащие раны."))

	var/block_reason = get_siring_block_reason(victim, drain_restored_dead, TRUE)
	if(block_reason)
		to_chat(src, span_warning(block_reason))
		return FALSE

	if(ta_siring_refused_by(victim))
		to_chat(src, span_warning("[victim] преодолел проклятие, я не смогу пленить его душу."))
		return FALSE

	if(choice == drain_choice)
		ta_finish_pallid_drain(victim, VDrinker)
		return FALSE

	if(!ta_can_sire(VDrinker))
		to_chat(src, span_warning("Клан достиг предела порождений."))
		return FALSE

	if(choice == force_choice)
		if(!can_pay_conversion_cost(VDrinker))
			to_chat(src, span_warning("Мне не хватает силы для насильственного обращения."))
			return FALSE
		victim.finish_vampire_conversion(src, VDrinker, FALSE)
		return FALSE

	if(!victim.ta_extend_siring(token, VAMP_CONVERT_TIMEOUT))
		return FALSE
	INVOKE_ASYNC(victim, TYPE_PROC_REF(/mob/living/carbon/human, vampire_conversion_prompt), src, TRUE, token)
	return TRUE

/mob/living/carbon/human/proc/ta_finish_pallid_drain(mob/living/carbon/human/victim, datum/antagonist/vampire/VDrinker)
	if(!can_offer_pallid_drain(victim))
		to_chat(src, span_warning("[victim] уже защищён от повторного иссушения."))
		return
	to_chat(victim, span_userdanger("Проклятая кровь выжигает след на моей душе и теле!"))
	to_chat(src, span_danger("Я иссушаю [victim], оставляя в крови след Иссушения."))
	if(!victim.apply_pallid_curse(src))
		return
	ADD_TRAIT(victim, TA_TRAIT_PALLID_DRAINED_ONCE, TRAIT_GENERIC)
	victim.apply_pallid_drain_effects()
	grant_pallid_drain_reward(VDrinker)
	INVOKE_ASYNC(victim, TYPE_PROC_REF(/mob/living/carbon/human, ta_offer_death_gift), src, VDrinker)

/// CONVERSION
/mob/living/carbon/human/vampire_conversion_prompt(mob/living/carbon/sire, voluntary = FALSE, token = 0)
	if(!mind || QDELETED(src))
		return

	if(!token)
		if(ta_siring_in_progress())
			return
		token = ta_begin_siring(VAMP_CONVERT_TIMEOUT)

	. = ta_run_conversion_prompt(sire, voluntary, token)
	if(!QDELETED(src))
		ta_end_siring(token)

/mob/living/carbon/human/proc/ta_run_conversion_prompt(mob/living/carbon/sire, voluntary, token)
	if(stat == DEAD)
		return FALSE

	var/datum/antagonist/vampire/VDrinker = sire?.mind?.has_antag_datum(/datum/antagonist/vampire)
	if(!istype(VDrinker))
		return FALSE

	var/mob/living/carbon/human/human_sire = sire
	if(!istype(human_sire) || !human_sire.ta_can_sire(VDrinker))
		to_chat(src, span_warning("Клан вампира достиг предела порождений. Проклятие рассеивается."))
		return FALSE

	var/block_reason = get_siring_block_reason(src, FALSE, TRUE)
	if(block_reason)
		to_chat(src, span_warning(block_reason))
		return FALSE

	ta_stabilize_death_gift_body(FALSE)
	apply_status_effect(/datum/status_effect/incapacitating/stun, VAMP_CONVERT_TIMEOUT)
	apply_status_effect(/datum/status_effect/incapacitating/knockdown, VAMP_CONVERT_TIMEOUT)

	var/prompt_text = "Хотите стать ВАМПИРОМ?\nВы восстанете как вампир, но ваша душа попадёт в рабство.\n\n"
	prompt_text += "При отказе проклятие оставит неизгладимый след на вашей душе и теле."

	var/vampire_choice
	var/ambition_forces_acceptance = ta_get_rockhill_conversion_ambition(sire, mind)
	if(ambition_forces_acceptance)
		vampire_choice = "ДА"
		to_chat(src, span_userdanger("Чужая вампирская амбиция опутывает мою судьбу. Я не могу отвергнуть предложенное обращение."))
		to_chat(sire, span_notice("[src] не может отвергнуть обращение, предначертанное моей амбицией."))
	else
		var/use_byond_alert = stat != CONSCIOUS || blood_volume <= BLOOD_VOLUME_SURVIVE || InCritical()
		vampire_choice = ta_tgui_tooltip_alert(
			src,
			prompt_text,
			"ПРОКЛЯТИЕ КАИНА",
			list("ДА", "НЕТ"),
			VAMP_CONVERT_TIMEOUT,
			strict_byond = use_byond_alert,
			ui_state = GLOB.tgui_always_state
		)

	if(QDELETED(src) || !mind)
		return FALSE

	if(!ta_siring_valid(token))
		to_chat(src, span_warning("Проклятие уже рассеялось, мой ответ ничего не изменит."))
		return FALSE

	remove_status_effect(/datum/status_effect/incapacitating/stun)
	remove_status_effect(/datum/status_effect/incapacitating/knockdown)

	if(QDELETED(sire) || !sire.mind)
		return FALSE

	VDrinker = sire.mind.has_antag_datum(/datum/antagonist/vampire)
	if(!istype(VDrinker))
		return FALSE

	block_reason = get_siring_block_reason(src, FALSE, TRUE)
	if(block_reason)
		to_chat(src, span_warning(block_reason))
		to_chat(sire, span_warning(block_reason))
		return FALSE

	if(!VDrinker.can_sire_thrall())
		to_chat(src, span_warning("Клан вампира достиг предела порождений. Проклятие рассеивается."))
		to_chat(sire, span_warning("Клан достиг предела порождений."))
		return FALSE

	if(!vampire_choice)
		to_chat(sire, span_warning("[src] не отвечает на зов проклятия."))
		return FALSE

	if(vampire_choice != "ДА")
		return handle_offer_conversion_refusal(sire)

	return finish_vampire_conversion(sire, VDrinker, voluntary)

/// KILL GATE
/mob/living/carbon/human/proc/requires_finishing_blooddrink_delay(mob/living/carbon/victim)
	if(victim.stat == DEAD)
		return FALSE
	if(!victim.client)
		return FALSE

	var/datum/antagonist/vampire/VVictim = get_vampire_victim(victim)
	if(VVictim)
		return victim.bloodpool <= 0

	return victim.bloodpool <= 0 && victim.blood_volume - TA_VAMP_BLOODDRINK_INITIAL_BLOOD_LOSS < BLOOD_VOLUME_SURVIVE

/// RESOLUTION
/mob/living/carbon/human/proc/resolve_blooddrink_consequences(mob/living/carbon/victim)
	var/datum/antagonist/vampire/VDrinker = get_vampire_drinker()

	if(!VDrinker)
		if(handle_pallid_blood_drink_reaction(victim))
			return
		if(should_puke_nonvamp())
			force_puke()
		return

	if(should_puke_bad_source(victim))
		force_puke(TRUE)
		return

	adjust_hydration(10)

	// Clientless victims (NPCs) — only drain blood, no diablerie or conversion
	var/datum/antagonist/vampire/VVictim = get_vampire_victim(victim)

	if(!victim.client && !VVictim)
		var/blood_handle = build_blood_handle(victim, null)
		clan?.handle_bloodsuck(src, blood_handle)
		if(victim.bloodpool > 0)
			consume_vitae(victim)
		return

	if(ta_conversion_takes_priority(victim))
		var/blood_handle = build_blood_handle(victim, VVictim)
		clan?.handle_bloodsuck(src, blood_handle)
		ta_drain_for_siring(victim)
		if(world.time >= ta_siring_offer_ready_at)
			attempt_siring_prompt(victim, VDrinker)
		return

	process_vampire_blood(victim, VDrinker, VVictim)

/// ENTRY POINT
/mob/living/carbon/human/drinksomeblood(mob/living/carbon/victim, sublimb_grabbed)
	if(ta_blooddrink_in_progress())
		return

	if(!can_use_drinksomeblood())
		return

	last_drinkblood_use = world.time

	if(!istype(victim))
		to_chat(src, span_warning("Я могу пить кровь только из живых, разумных существ!"))
		return

	if(victim.dna?.species && (NOBLOOD in victim.dna.species.species_traits))
		to_chat(src, span_warning("Увы. Нет крови."))
		return

	if(!check_conjured_summon_block(victim))
		return

	var/datum/antagonist/vampire/VDrinker = get_vampire_drinker()
	var/datum/antagonist/vampire/VVictim = get_vampire_victim(victim)
	if(victim.blood_volume <= 0 && !(VDrinker && VVictim))
		to_chat(src, span_warning("Увы. Нет крови."))
		return

	if(ta_siring_blocks_drinking(victim))
		return

	if(!check_silver_block(victim))
		return

	var/conversion_priority = ta_conversion_takes_priority(victim)
	var/lethal_finish = !conversion_priority && requires_finishing_blooddrink_delay(victim)

	if(!conversion_priority && !lethal_finish && victim.client && victim.blood_volume <= BLOOD_VOLUME_BAD && ta_drained_warning_ref?.resolve() != victim)
		ta_drained_warning_ref = WEAKREF(victim)
		to_chat(src, span_warning("[victim] почти обескровлен - каждый глоток теперь душит его. Я перестаю тянуть кровь сам."))
		ta_stop_blood_sipping()

	ta_blooddrink_token++
	var/drink_token = ta_blooddrink_token
	ta_blooddrink_busy_since = world.time
	ta_run_blooddrink(victim, sublimb_grabbed, lethal_finish)
	if(ta_blooddrink_token == drink_token)
		ta_blooddrink_busy_since = 0

/mob/living/carbon/human/proc/ta_run_blooddrink(mob/living/carbon/victim, sublimb_grabbed, lethal_finish = FALSE)
	if(lethal_finish)
		visible_message(span_danger("[src] сжимает хватку и готовится выпить [victim] до последней капли!"))
		if(!do_mob(src, victim, TA_VAMP_LETHAL_BLOODDRINK_DELAY, double_progress = TRUE, can_move = FALSE))
			to_chat(src, span_warning("Мне не удалось завершить смертельное кровопитие."))
			return
		if(QDELETED(victim) || QDELETED(src))
			return
		if(ta_siring_blocks_drinking(victim))
			return

	perform_initial_blooddrink(victim, sublimb_grabbed)
	resolve_blooddrink_consequences(victim)

#undef TA_VAMP_BLOODDRINK_INITIAL_BLOOD_LOSS
#undef TA_VAMP_BLOODDRINK_FULL_DRAIN_BITES
#undef TA_VAMP_BLOODDRINK_TARGET_FINAL_BLOOD
#undef TA_VAMP_BLOODDRINK_LOCK_TIMEOUT
#undef TA_VAMP_SIRING_RECOVERED_BLOOD
#undef TA_VAMP_SIRING_DRAINED_MEMORY
#undef TA_VAMP_SIRING_CHOICE_TIMEOUT
#undef TA_VAMP_SIRING_CHANNEL_TIME
#undef TA_VAMP_SIRING_LOCK_MARGIN
#undef TA_VAMP_SIRING_DECLINE_COOLDOWN
