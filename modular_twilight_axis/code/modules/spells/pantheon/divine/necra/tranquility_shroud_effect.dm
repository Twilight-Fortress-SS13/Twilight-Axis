/proc/tranquility_shroud_stress_for_mode(shroud_mode)
	switch(shroud_mode)
		if(TRANQUILITY_SHROUD_MODE_DEADITE)
			return /datum/stressevent/tranquility_shroud/deadite
		if(TRANQUILITY_SHROUD_MODE_VAMPIRE)
			return /datum/stressevent/tranquility_shroud/vampire
	return /datum/stressevent/tranquility_shroud/restless

/datum/status_effect/tranquility_shroud
	id = "tranquility_shroud"
	alert_type = /atom/movable/screen/alert/status_effect/buff/shroud
	duration = TRANQUILITY_SHROUD_DURATION
	status_type = STATUS_EFFECT_UNIQUE
	on_remove_on_mob_delete = TRUE
	var/removal_reason
	var/holy_skill = 0
	var/shroud_tier = CLERIC_T0
	var/shroud_mode = TRANQUILITY_SHROUD_MODE_RESTLESS
	var/mask_active = TRUE
	var/protection_active = FALSE
	var/suppress_remove_message = FALSE
	var/stress_event_type
	var/datum/weakref/caster_ref
	var/retaliation_used = FALSE
	var/list/cached_appearance
	var/granted_undead_faction = FALSE
	var/list/granted_shroud_traits
	var/vampire_sunlit = FALSE

/datum/status_effect/tranquility_shroud/on_creation(mob/living/new_owner, mob/living/caster, caster_holy_skill, applied_shroud_tier = CLERIC_T0, selected_mode = TRANQUILITY_SHROUD_MODE_RESTLESS)
	if(caster)
		caster_ref = WEAKREF(caster)
	holy_skill = caster_holy_skill
	if(isnull(holy_skill))
		holy_skill = 0
	shroud_tier = applied_shroud_tier
	if(selected_mode)
		shroud_mode = selected_mode
	stress_event_type = tranquility_shroud_stress_for_mode(shroud_mode)
	. = ..()
	if(.)
		update_shroud_alert()
	return .

/datum/status_effect/tranquility_shroud/on_apply()
	if(!owner || QDELETED(owner) || owner.stat != CONSCIOUS || (owner.mob_biotypes & MOB_UNDEAD) || owner.mind?.has_antag_datum(/datum/antagonist/zombie))
		return FALSE
	var/area/rogue/under/cave/licharena/arena = get_area(owner)
	if(istype(arena) && arena.hallowed_against_undead_disguise)
		to_chat(owner, span_warning("The hallowed ground rejects the shroud, and a stolen guise of the dead will not take hold here!"))
		return FALSE
	mask_active = TRUE
	protection_active = (shroud_mode == TRANQUILITY_SHROUD_MODE_RESTLESS && shroud_tier >= CLERIC_T1)
	owner.AddElement(/datum/element/tranquility_shroud)
	apply_shroud_disguise()
	apply_shroud_stress()
	update_shroud_visuals()
	return TRUE

/datum/status_effect/tranquility_shroud/on_remove()
	if(owner && !QDELETED(owner))
		remove_shroud_stress()
		remove_shroud_disguise()
		owner.RemoveElement(/datum/element/tranquility_shroud)
		if(!suppress_remove_message)
			if(removal_reason == TRANQUILITY_SHROUD_REMOVAL_HALLOWED)
				to_chat(owner, span_boldwarning("The Archlich's domain tears apart my stolen guise, and the shroud falls from me!"))
			else if(removal_reason)
				to_chat(owner, span_warning("The mist tears and can no longer hide me from the undead!"))
			else
				to_chat(owner, span_notice("The mist disperses around me."))
	return ..()

/datum/status_effect/tranquility_shroud/proc/dispel(reason, mob/living/undead_source)
	if(QDELETED(src))
		return
	removal_reason = reason
	qdel(src)

/datum/status_effect/tranquility_shroud/proc/update_shroud_visuals()
	if(!owner || QDELETED(owner))
		return
	update_shroud_alert()

/datum/status_effect/tranquility_shroud/proc/get_shroud_alert_icon_state()
	if(protection_active)
		return "shroud_defence"
	switch(shroud_mode)
		if(TRANQUILITY_SHROUD_MODE_DEADITE)
			return "shroud_t2"
		if(TRANQUILITY_SHROUD_MODE_VAMPIRE)
			return "shroud_t3"
	return "shroud_t0"

/datum/status_effect/tranquility_shroud/proc/update_shroud_alert()
	if(!linked_alert)
		return
	linked_alert.icon = 'modular_twilight_axis/icons/mob/actions/necramiracles.dmi'
	linked_alert.icon_state = get_shroud_alert_icon_state()

/datum/status_effect/tranquility_shroud/proc/apply_shroud_stress()
	if(stress_event_type && owner)
		owner.add_stress(stress_event_type)

/datum/status_effect/tranquility_shroud/proc/remove_shroud_stress()
	if(stress_event_type && owner)
		owner.remove_stress(stress_event_type)

/atom/movable/screen/alert/status_effect/buff/shroud
	name = "Cold Mist"
	desc = "The mist clings to me. The dead will not attack me while it lasts."
	icon = 'modular_twilight_axis/icons/mob/actions/necramiracles.dmi'
	icon_state = "shroud_t0"

/atom/movable/screen/alert/status_effect/buff/shroud/Click(location, control, params)
	if(!usr || !usr.client)
		return FALSE
	var/list/paramslist = params2list(params)
	if(LAZYACCESS(paramslist, RIGHT_CLICK))
		var/mob/living/user = usr
		var/datum/status_effect/tranquility_shroud/shroud = attached_effect
		if(!istype(user) || !istype(shroud) || shroud.owner != user)
			return FALSE
		qdel(shroud)
		return FALSE
	return ..()

/datum/status_effect/tranquility_shroud/proc/uses_deadite_mask()
	return mask_active && shroud_mode == TRANQUILITY_SHROUD_MODE_DEADITE

/datum/status_effect/tranquility_shroud/proc/uses_vampire_mask()
	return mask_active && shroud_mode == TRANQUILITY_SHROUD_MODE_VAMPIRE

/datum/status_effect/tranquility_shroud/proc/apply_shroud_disguise()
	if(QDELETED(owner) || !mask_active)
		return
	grant_undead_faction()
	if(uses_deadite_mask())
		grant_deadite_traits()
	if(ishuman(owner) && (uses_deadite_mask() || uses_vampire_mask()))
		apply_skin_disguise()

/datum/status_effect/tranquility_shroud/proc/remove_shroud_disguise()
	if(granted_undead_faction)
		release_undead_faction()
	release_deadite_traits()
	if(ishuman(owner))
		restore_skin_appearance()

/datum/status_effect/tranquility_shroud/proc/grant_undead_faction()
	if(QDELETED(owner) || granted_undead_faction)
		return
	if(!owner.faction)
		owner.faction = list()
	if(FACTION_UNDEAD in owner.faction)
		return
	owner.faction += FACTION_UNDEAD
	granted_undead_faction = TRUE
	owner.ai_controller?.nudge_target_scan()

/datum/status_effect/tranquility_shroud/proc/release_undead_faction()
	if(!granted_undead_faction)
		return
	if(owner && !QDELETED(owner))
		owner.faction -= FACTION_UNDEAD
		owner.ai_controller?.nudge_target_scan()
	granted_undead_faction = FALSE

/datum/status_effect/tranquility_shroud/proc/grant_deadite_traits()
	for(var/trait as anything in list(TRAIT_NORUN, TRAIT_ZOMBIE_IMMUNE, TRAIT_ROTMAN, TRAIT_ZOMBIE_SPEECH))
		grant_shroud_trait(trait)

/datum/status_effect/tranquility_shroud/proc/release_deadite_traits()
	if(!granted_shroud_traits)
		return
	for(var/trait as anything in granted_shroud_traits.Copy())
		release_shroud_trait(trait)

/datum/status_effect/tranquility_shroud/proc/grant_shroud_trait(trait)
	if(QDELETED(owner))
		return
	if(!granted_shroud_traits)
		granted_shroud_traits = list()
	if(trait in granted_shroud_traits)
		return
	if(!HAS_TRAIT_FROM(owner, trait, TRANQUILITY_SHROUD_TRAIT_SOURCE))
		ADD_TRAIT(owner, trait, TRANQUILITY_SHROUD_TRAIT_SOURCE)
	granted_shroud_traits += trait

/datum/status_effect/tranquility_shroud/proc/release_shroud_trait(trait)
	if(!granted_shroud_traits || !(trait in granted_shroud_traits))
		return
	if(owner && !QDELETED(owner))
		REMOVE_TRAIT(owner, trait, TRANQUILITY_SHROUD_TRAIT_SOURCE)
	granted_shroud_traits -= trait
	if(!length(granted_shroud_traits))
		granted_shroud_traits = null

/datum/status_effect/tranquility_shroud/proc/apply_skin_disguise()
	var/mob/living/carbon/human/human_owner = owner
	if(!human_owner || cached_appearance)
		return
	cached_appearance = list(
		"skin_tone" = human_owner.skin_tone,
		"original_skin_tone" = human_owner.original_skin_tone,
	)
	if(uses_vampire_mask())
		human_owner.original_skin_tone = human_owner.skin_tone
		human_owner.skin_tone = TRANQUILITY_SHROUD_VAMPIRE_SKIN_TONE
		to_chat(human_owner, span_notice("My skin grows pale, and an alien, cold stillness hides beneath it."))
		human_owner.update_body()
		return
	if(uses_deadite_mask())
		human_owner.original_skin_tone = human_owner.skin_tone
		human_owner.skin_tone = TRANQUILITY_SHROUD_DEADITE_SKIN_TONE
		to_chat(human_owner, span_notice("My skin takes on a greenish, deathly hue."))
		human_owner.update_body()

/datum/status_effect/tranquility_shroud/proc/restore_skin_appearance()
	var/mob/living/carbon/human/human_owner = owner
	if(!human_owner || !cached_appearance)
		cached_appearance = null
		return
	human_owner.skin_tone = cached_appearance["skin_tone"]
	human_owner.original_skin_tone = cached_appearance["original_skin_tone"]
	cached_appearance = null
	if(!QDELETED(human_owner))
		human_owner.update_body()

/datum/status_effect/tranquility_shroud/proc/process_sun_burn()
	if(!uses_vampire_mask())
		vampire_sunlit = FALSE
		return
	if(QDELETED(owner) || owner.stat == DEAD)
		vampire_sunlit = FALSE
		return
	if(GLOB.tod != "day")
		if(vampire_sunlit)
			to_chat(owner, span_notice("The searing gaze of Astrata no longer torments me."))
		vampire_sunlit = FALSE
		return
	if(!ishuman(owner))
		vampire_sunlit = FALSE
		return
	var/mob/living/carbon/human/human_owner = owner
	if(human_owner.advsetup || !isturf(human_owner.loc))
		vampire_sunlit = FALSE
		return
	var/turf/loc_turf = human_owner.loc
	if(!loc_turf.can_see_sky())
		if(vampire_sunlit)
			to_chat(human_owner, span_notice("The searing gaze of Astrata no longer torments me."))
		vampire_sunlit = FALSE
		return
	if(HAS_TRAIT(human_owner, TRAIT_WEATHER_PROTECTED))
		if(!vampire_sunlit)
			to_chat(human_owner, span_danger("I am sheltered from Astrata's wrath."))
		vampire_sunlit = TRUE
		return
	if(!vampire_sunlit)
		to_chat(human_owner, span_danger("Sunlight sears my flesh!"))
	vampire_sunlit = TRUE
	human_owner.fire_act(1, TRANQUILITY_SHROUD_SUN_BURN_DAMAGE)
	if(human_owner.on_fire)
		addtimer(CALLBACK(human_owner, TYPE_PROC_REF(/mob/living/carbon, freak_out)), 0, TIMER_UNIQUE | TIMER_OVERRIDE)

/mob/living/carbon/human/proc/is_face_concealed_for_shroud()
	if(wear_mask && (wear_mask.flags_inv & HIDEFACE))
		return TRUE
	if(head && (head.flags_inv & HIDEFACE))
		return TRUE
	if(wear_neck && (wear_neck.flags_inv & HIDEFACE))
		return TRUE
	return FALSE

/datum/status_effect/tranquility_shroud/proc/trigger_shroud_retaliation(mob/living/undead_source)
	if(!protection_active)
		return FALSE
	protection_active = FALSE
	update_shroud_visuals()
	if(retaliation_used)
		return FALSE
	if(shroud_mode != TRANQUILITY_SHROUD_MODE_RESTLESS || shroud_tier < CLERIC_T1)
		return FALSE
	if(owner && !QDELETED(owner) && HAS_TRAIT(owner, TRAIT_GRAVEROBBER))
		return FALSE
	if(QDELETED(undead_source) || undead_source.stat == DEAD)
		return FALSE
	if(!isliving(undead_source))
		return FALSE
	retaliation_used = TRUE
	var/turf/undead_turf = get_turf(undead_source)
	playsound(undead_turf, 'sound/magic/whiteflame.ogg', 60, TRUE)
	new /obj/effect/temp_visual/explosion(undead_turf)
	undead_source.Stun(TRANQUILITY_SHROUD_RETALIATION_DURATION)
	undead_source.adjust_fire_stacks(TRANQUILITY_SHROUD_RETALIATION_FIRE_STACKS, /datum/status_effect/fire_handler/fire_stacks/divine)
	undead_source.ignite_mob()
	if(owner && !QDELETED(owner))
		to_chat(owner, span_notice("Necra's ward flares with white light, stunning and igniting the undead who struck me!"))
		owner.visible_message(span_warning("The pale ward around [owner] bursts into white flame, engulfing [undead_source]!"))
	return TRUE
