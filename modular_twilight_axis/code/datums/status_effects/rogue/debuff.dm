/atom/movable/screen/alert/status_effect/emberwine
	name = "Aphrodisiac"
	desc = "The warmth is spreading through my body..."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "emberwine"

/datum/status_effect/debuff/emberwine
	id = "emberwine"
	effectedstats = list(STATKEY_LCK = -1)
	duration = 1 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/emberwine
/*
/* Kockout */
/datum/status_effect/debuff/knockout
	id = "knockout"
	effectedstats = null
	alert_type = null
	duration = 12 SECONDS
	var/time = 0

/datum/status_effect/debuff/knockout/tick()
	time += 1
	switch(time)
		if(3)
			if(prob(50)) //You don't always know...
				var/msg = pick("I feel sleepy...", "I feel relaxed.", "My eyes feel a little heavy.")
				to_chat(owner, span_warn(msg))

		if(5)
			if(prob(50))
				owner.Slowdown(20)
			else
				owner.Slowdown(10)
		if(8)
			if(iscarbon(owner))
				var/mob/living/carbon/C = owner
				var/msg = pick("yawn", "cough", "clearthroat")
				C.emote(msg, forced = TRUE)
		if(12)
			// it's possible that stacking effects delay this.
			// If we hit 12 regardless we end
			Destroy()

/datum/status_effect/debuff/knockout/on_remove()
	if(iscarbon(owner))
		var/mob/living/carbon/C = owner
		if(C.IsSleeping()) //No need to add more it's already pretty long.
			return ..()
		C.SetSleeping(20 SECONDS)
	..()

/atom/movable/screen/alert/status_effect/debuff/knockout
	name = "Drowsy"
*/
/datum/status_effect/debuff/vampiric_slowdown
	id = "vampiric_slowdown"
	duration = 120
	alert_type = null
	effectedstats = list(STATKEY_SPD = -10)

/datum/status_effect/debuff/vampiric_slowdown/on_apply()
	. = ..()
	if(owner)
		to_chat(owner, span_warning("The dark link weighs heavily on my soul, slowing my movements!"))

/datum/status_effect/debuff/vampiric_slowdown/on_remove()
	if(owner)
		to_chat(owner, span_notice("The burden lifts, and I regain my speed."))
	. = ..()

/datum/status_effect/stacking/hypothermia
	id = "hypothermia"
	status_type = STATUS_EFFECT_REFRESH
	max_stacks = 18
	delay_before_decay = 10 SECONDS
	tick_interval = 1 SECONDS

	var/last_frozen_time = 0
	var/current_speed_penalty = 0

/datum/status_effect/stacking/hypothermia/refresh(mob/living/new_owner, ...)
	var/list/A = args
	var/amount = (A.len >= 2) ? A[2] : 1
	add_stacks(amount)

/datum/status_effect/stacking/hypothermia/add_stacks(stacks_added)
	if(!owner || owner.stat == DEAD)
		return FALSE

	var/datum/status_effect/freon/freeze/F = owner.has_status_effect(/datum/status_effect/freon/freeze)
	if(F)
		F.ice_integrity = min(F.ice_integrity + (stacks_added * 5), 250)
		owner.balloon_alert(owner, "Ice reinforcing! ([F.ice_integrity])")
		return TRUE

	if(stacks_added > 0)
		last_frozen_time = world.time

	stacks = clamp(stacks + stacks_added, 0, max_stacks)

	var/new_penalty = -round(stacks * 0.5)
	if(new_penalty != current_speed_penalty)
		owner.change_stat(STATKEY_SPD, -current_speed_penalty)
		current_speed_penalty = new_penalty
		owner.change_stat(STATKEY_SPD, current_speed_penalty)

	if(stacks == 6)
		owner.balloon_alert(owner, "My limbs are going numb...")
	else if(stacks == 12)
		owner.balloon_alert(owner, "The cold is clouding the mind!")

	if(stacks >= 18)
		do_final_freeze()
		return TRUE

	update_frost_visuals()
	return TRUE

/datum/status_effect/stacking/hypothermia/proc/update_frost_visuals()
	if(!owner)
		return
	var/r = clamp(255 - (stacks * 11), 50, 255)
	var/g = clamp(255 - (stacks * 6), 140, 255)
	var/b = 255
	owner.add_atom_colour(rgb(r, g, b), ADMIN_COLOUR_PRIORITY)
	owner.update_atom_colour()

/datum/status_effect/stacking/hypothermia/tick()
	if(!owner || owner.stat == DEAD)
		return

	if(world.time > last_frozen_time + delay_before_decay)
		if(stacks > 0)
			add_stacks(-1)
			return

	if(!owner)
		return

	owner.update_move_intent_slowdown()

	if(stacks >= 1 && stacks <= 5)
		if(prob(10))
			owner.emote("shiver")

	else if(stacks >= 6 && stacks <= 11)
		owner.adjustFireLoss(1.5)
		if(owner.stamina < owner.max_stamina)
			owner.stamina_add(10)

	else if(stacks >= 12)
		owner.adjustFireLoss(3)
		owner.adjustOxyLoss(3)

		if(owner.stamina < owner.max_stamina)
			owner.stamina_add(15)

		if(prob(15))
			owner.apply_status_effect(STATUS_EFFECT_SLEEPING, 40)

		if(prob(15))
			owner.visible_message(span_danger("[owner] is staggering from the terrible cold!"))
			owner.Knockdown(20)

/datum/status_effect/stacking/hypothermia/proc/do_final_freeze()
	if(!owner)
		return
	owner.apply_status_effect(/datum/status_effect/freon/freeze)
	qdel(src)

/datum/status_effect/stacking/hypothermia/on_remove()
	if(owner)
		owner.change_stat(STATKEY_SPD, -current_speed_penalty)
		owner.remove_atom_colour(ADMIN_COLOUR_PRIORITY)
		owner.update_move_intent_slowdown()

/atom/movable/screen/alert/status_effect/shrink
	name = "Shrink"
	desc = "I'm tiny!"
	icon_state = "debuff"

/datum/status_effect/debuff/shrink
	id = "shrink"
	alert_type = /atom/movable/screen/alert/status_effect/shrink
	effectedstats = list(STATKEY_SPD = -1, STATKEY_CON = -1)
	duration = 2 MINUTES

/atom/movable/screen/alert/status_effect/debuff/smartium
	name = "Smartium"
	desc = "My mind cracked!"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "smartium_bad"

/datum/status_effect/debuff/smartium
	id = "smartium_bad"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/smartium
	effectedstats = list(STATKEY_INT = -10)
	var/psycho = 0
	duration = 30 SECONDS

/datum/status_effect/debuff/smartium/on_apply()
	. = ..()
	if(owner)
		to_chat(owner, span_warning("AHAHAHA!! AHAHAHAHAHAHAHAH!!!!"))
		if(!HAS_TRAIT(owner, TRAIT_PSYCHOSIS))
			psycho = 1
			owner.hallucination = min(owner.hallucination + 10, 30) MINUTES
			ADD_TRAIT(owner, TRAIT_PSYCHOSIS, TRAIT_GENERIC)
		if(owner.has_status_effect(/datum/status_effect/buff/smartium))
			owner.remove_status_effect(/datum/status_effect/buff/smartium)
			owner.apply_status_effect(/datum/status_effect/debuff/smartium)

/datum/status_effect/debuff/smartium/on_remove()
	. = ..()
	if(owner)
		to_chat(owner, span_notice("Ugh... Whats happen?.."))
		if(psycho == 1)
			REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, TRAIT_GENERIC)

/datum/status_effect/debuff/heavy_stomp
	id = "heavy_stomp"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/heavy_stomp
	effectedstats = list(STATKEY_CON = -1, STATKEY_SPD = -1)
	duration = 15 SECONDS

/datum/status_effect/debuff/heavy_stomp/i
	id = "heavy_stomp_i"
	effectedstats = list(STATKEY_STR = -1, STATKEY_WIL = -1, STATKEY_SPD = -1)
	duration = 15 SECONDS

/datum/status_effect/debuff/heavy_stomp/ii
	id = "heavy_stomp_ii"
	effectedstats = list(STATKEY_STR = -1, STATKEY_WIL = -1, STATKEY_CON = -1, STATKEY_SPD = -1)
	duration = 15 SECONDS

/datum/status_effect/debuff/heavy_stomp/iii
	id = "heavy_stomp_iii"
	effectedstats = list(STATKEY_WIL = -1, STATKEY_CON = -1, STATKEY_SPD = -1, STATKEY_LCK = -1)
	duration = 15 SECONDS

/atom/movable/screen/alert/status_effect/debuff/heavy_stomp
	name = "Off-balance Tremor"
	desc = "Fuck, this really heavy!"

/datum/status_effect/debuff/blood_call
	id = "blood_call"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/blood_call
	effectedstats = list(STATKEY_INT = -2)
	duration = 15 SECONDS

/datum/status_effect/debuff/blood_call/on_creation(mob/living/new_owner, newduration)
	duration = newduration SECONDS

/datum/status_effect/debuff/blood_call/i
	id = "blood_call_i"
	effectedstats = list(STATKEY_SPD = -2)
	duration = 15 SECONDS

/datum/status_effect/debuff/blood_call/ii
	id = "blood_call_ii"
	effectedstats = list(STATKEY_CON = -2)
	duration = 15 SECONDS

/atom/movable/screen/alert/status_effect/debuff/blood_call
	name = "Blood Call"
	desc = "Hard to concentrate!"

/datum/status_effect/debuff/spell_vampire_block/New()
	qdel(src)

#define BLOODMARK_VITAE_REWARD 50

/atom/movable/screen/alert/status_effect/debuff/bloodmark
	name = "Blood Mark"
	desc = "A red thread is tied through me. Whoever pulls it will drink."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "bloodmark"

/datum/status_effect/debuff/bloodmark
	id = "bloodmark"
	duration = 15 SECONDS
	status_type = STATUS_EFFECT_REFRESH
	alert_type = /atom/movable/screen/alert/status_effect/debuff/bloodmark
	var/datum/weakref/marker

/datum/status_effect/debuff/bloodmark/on_creation(mob/living/new_owner, mob/living/new_marker)
	marker = WEAKREF(new_marker)
	return ..()

/datum/status_effect/debuff/bloodmark/refresh(mob/living/new_owner, mob/living/new_marker)
	marker = WEAKREF(new_marker)
	return ..()

/datum/status_effect/debuff/bloodmark/on_apply()
	RegisterSignal(owner, COMSIG_ITEM_ATTACK_EFFECT, PROC_REF(onAttacked))
	owner.add_filter("bloodmark", 2, list("type" = "outline", "color" = "#ac0000", "alpha" = 100, "size" = 1))
	owner.balloon_alert_to_viewers("<font color='#ac0000'>Marked!</font>")
	to_chat(owner, span_userdanger("Something red tightens under my skin, like a thread pulled taut."))
	return ..()

/datum/status_effect/debuff/bloodmark/on_remove()
	UnregisterSignal(owner, COMSIG_ITEM_ATTACK_EFFECT)
	owner.remove_filter("bloodmark")
	owner.balloon_alert_to_viewers("mark fades")
	return ..()

/datum/status_effect/debuff/bloodmark/proc/onAttacked(datum/source, mob/living/attacker, obj/item/bodypart/affecting, intent, selzone, obj/item/weapon)
	SIGNAL_HANDLER
	if(!istype(attacker) || !HAS_TRAIT(attacker, TRAIT_BLOODRAIDER))
		return

	var/mob/living/marker_mob = marker?.resolve()
	if(attacker == marker_mob)
		return

	if(marker_mob && !QDELETED(marker_mob))
		marker_mob.adjust_bloodpool(BLOODMARK_VITAE_REWARD)
		to_chat(marker_mob, span_cult("The thread sings as [owner]'s blood answers a blow."))

	if(istype(weapon, /obj/item/rogueweapon))
		addtimer(CALLBACK(weapon, TYPE_PROC_REF(/datum, _AddComponent), list(/datum/component/bloodblade)), 1)
		attacker.visible_message(span_danger("[attacker]'s blade drinks deep of [owner], and the steel turns dark!"), \
			span_cult("My blade drinks of [owner] and tastes the thread. Its edge runs hungry."))

	owner.balloon_alert_to_viewers("<font color='#ac0000'>Mark spent!</font>")
	qdel(src)

#undef BLOODMARK_VITAE_REWARD

/atom/movable/screen/alert/status_effect/debuff/darksteel_rejection
	name = "Unwelcome Darksteel"
	desc = "This steel was not forged for me. It weighs on my limbs and gnaws at my resolve."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "darksteel"

/datum/status_effect/debuff/darksteel_rejection
	id = "darksteel_rejection"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/darksteel_rejection
	effectedstats = list(STATKEY_WIL = -3, STATKEY_LCK = -3)

/datum/status_effect/debuff/permadeath
	examine_text = "<font color='#b40000'>SUBJECTPRONOUN seems mentally and spiritually unstable. Another death would scar their soul.</font>"
	var/ta_pacify_on_death = TRUE

/datum/status_effect/debuff/permadeath/permanent
	ta_pacify_on_death = FALSE

/atom/movable/screen/alert/status_effect/debuff/permadeath
	desc = "Your heart beats with arrhythmic fright, as an otherworldly chill rolls through your very spirit. Should you perish again within this tyme, your soul will return broken, unable to raise a hand against another for an hour."

/atom/movable/screen/alert/status_effect/debuff/permadeath/permanent
	desc = "Your heart beats with arrhythmic fright, as an otherworldly chill rolls through your very spirit. Should you perish again, nothing will be able to bring you back from death's grasp."

/datum/status_effect/debuff/permadeath/on_apply()
	. = ..()
	if(!. || !ta_pacify_on_death)
		return
	REMOVE_TRAIT(owner, TRAIT_DNR, id)
	RegisterSignal(owner, COMSIG_LIVING_DEATH, PROC_REF(ta_on_owner_death))

/datum/status_effect/debuff/permadeath/on_remove()
	UnregisterSignal(owner, COMSIG_LIVING_DEATH)
	return ..()

/datum/status_effect/debuff/permadeath/proc/ta_on_owner_death(datum/source, gibbed)
	SIGNAL_HANDLER
	owner.apply_status_effect(/datum/status_effect/debuff/ta_deaths_door_pending)
	qdel(src)

/datum/status_effect/debuff/ta_deaths_door_pending
	id = "ta_deaths_door_pending"
	alert_type = null
	duration = -1
	needs_processing = FALSE

/datum/status_effect/debuff/ta_deaths_door_pending/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_LIVING_REVIVE, PROC_REF(on_owner_revive))

/datum/status_effect/debuff/ta_deaths_door_pending/on_remove()
	UnregisterSignal(owner, COMSIG_LIVING_REVIVE)
	return ..()

/datum/status_effect/debuff/ta_deaths_door_pending/proc/on_owner_revive(datum/source, full_heal, admin_revive)
	SIGNAL_HANDLER
	addtimer(CALLBACK(src, PROC_REF(check_revived)), 1)

/datum/status_effect/debuff/ta_deaths_door_pending/proc/check_revived()
	if(QDELETED(src) || QDELETED(owner) || owner.stat == DEAD)
		return
	owner.apply_status_effect(/datum/status_effect/debuff/ta_deaths_door_pacifism)
	qdel(src)

/datum/status_effect/debuff/ta_deaths_door_pacifism
	id = "ta_deaths_door_pacifism"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/ta_deaths_door_pacifism
	duration = 60 MINUTES
	status_type = STATUS_EFFECT_REFRESH
	examine_text = "<font color='#b40000'>SUBJECTPRONOUN has a hollow, haunted look, as if part of them never came back.</font>"

/datum/status_effect/debuff/ta_deaths_door_pacifism/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_PACIFISM, id)
	to_chat(owner, span_danger("I crossed death's door twice. My soul returned scarred, and my hands refuse to bring harm to anyone."))

/datum/status_effect/debuff/ta_deaths_door_pacifism/on_remove()
	REMOVE_TRAIT(owner, TRAIT_PACIFISM, id)
	to_chat(owner, span_notice("The chill of death's door finally leaves me. I can fight again."))
	return ..()

/atom/movable/screen/alert/status_effect/debuff/ta_deaths_door_pacifism
	name = "Scarred Soul"
	desc = "I came back from beyond death's door once too often. For now, I cannot bring myself to harm another living being."
	icon_state = "permadeath"
