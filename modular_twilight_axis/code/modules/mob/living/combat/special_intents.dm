/datum/special_intent/ranged
	abstract_type = /datum/special_intent/ranged
	use_clickloc = TRUE
	respect_adjacency = FALSE
	custom_skill = /datum/skill/combat/bows
	tile_coordinates = list()
	delay = 0
	var/atom/actual_target
	var/stored_params
	var/tmp/target_z
	var/tmp/turf/target_level_turf
	var/tmp/atom/final_target
	var/tmp/is_arc_mode = FALSE
	var/tmp/shot_failed = FALSE

/datum/special_intent/ranged/_reset()
	shot_failed = FALSE
	. = ..()

// TA EDIT START
/datum/special_intent/ranged/proc/can_release_arrow(mob/living/user, obj/item/gun/ballistic/revolver/grenadelauncher/bow/B)
	if(!istype(B) || QDELETED(B) || QDELETED(user) || user.stat || user.get_active_held_item() != B || B.obj_broken)
		return FALSE
	if((B.needs_free_hand && user.get_inactive_held_item()) || user.get_num_arms(FALSE) < 2)
		to_chat(user, span_warning("I need a free hand to fire [B]!"))
		return FALSE
	return TRUE
// TA EDIT END

/datum/special_intent/ranged/check_reqs(mob/living/carbon/human/user, obj/item/I)
	. = ..()
	if(!.)
		return FALSE
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = I
	// TA EDIT START
	// if(!istype(B) || B.chambered)
	if(!can_release_arrow(user, B))
		return FALSE
	if(B.chambered)
		return TRUE
	// TA EDIT END
	for(var/obj/item/quiver/Q in user.contents)
		if(length(Q.arrows))
			return TRUE
	to_chat(user, span_warning("I have no arrows!"))
	return FALSE

// Если выстрел сорвался, кулдаун не накладывается
/datum/special_intent/ranged/apply_cooldown(cd, override = FALSE)
	if(shot_failed)
		return
	// TA EDIT START
	// return ..()
	// Bow specials use their listed cooldown regardless of weapon balance.
	if(override)
		howner.remove_status_effect(/datum/status_effect/debuff/specialcd)
	howner.apply_status_effect(/datum/status_effect/debuff/specialcd, cd ? cd : cooldown)
	// TA EDIT END

/datum/special_intent/ranged/proc/fail_shot()
	shot_failed = TRUE
	return FALSE

// /datum/special_intent/ranged/proc/ensure_arrow_nocked()
/datum/special_intent/ranged/proc/ensure_arrow_nocked(followup = FALSE) // TA EDIT
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	// if(!B || !howner)
	if(!can_release_arrow(howner, B) || !get_turf(howner) || QDELETED(final_target) || !get_turf(final_target)) // TA EDIT
		return FALSE
	// TA EDIT START
	if(B.chambered)
		// return TRUE
		return !followup && !QDELETED(B.chambered.BB)
	if(!B.magazine || length(B.magazine.stored_ammo) || istype(B, /obj/item/gun/ballistic/revolver/grenadelauncher/bow/short/paint))
		return FALSE
	// TA EDIT END

	for(var/obj/item/quiver/Q in howner.contents)
		if(!length(Q.arrows))
			continue
		// TA EDIT START
		// var/obj/item/ammo_casing/caseless/rogue/found_arrow = Q.pick_ammo(/obj/item/ammo_casing/caseless/rogue/arrow)
		// if(!found_arrow)
		var/obj/item/ammo_casing/caseless/rogue/arrow/found_arrow = Q.pick_ammo(/obj/item/ammo_casing/caseless/rogue/arrow, B.magazine.caliber)
		if(!found_arrow?.BB || !B.magazine.give_round(found_arrow))
			continue
		// TA EDIT END
		Q.arrows -= found_arrow
		Q.update_icon()
		// B.chambered = found_arrow
		// found_arrow.forceMove(B)
		// Keep the arrow in the magazine so bow.process_fire applies the same modifiers as a manual load.
		B.chamber_round() // TA EDIT
		B.update_icon()
		return TRUE

	// TA EDIT START
	// to_chat(howner, span_warning("I have no arrows!"))
	if(!followup)
		to_chat(howner, span_warning("I have no arrows!"))
	// TA EDIT END
	return FALSE

/datum/special_intent/ranged/check_range(atom/source, atom/target)
	var/turf/T1 = get_turf(source)
	var/turf/T2 = get_turf(target)
	if(!T1 || !T2) return FALSE
	if(get_dist(T1, T2) > range)
		to_chat(source, span_warning("Too far!"))
		return FALSE
	return TRUE

/datum/special_intent/ranged/deploy(mob/living/user, atom/parent, atom/target, params)
	actual_target = target
	stored_params = params
	return ..()

/datum/special_intent/ranged/proc/prepare_shot_data()
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	var/mob/living/L = howner
	if(!istype(B) || !L) return fail_shot()
	// if(!ensure_arrow_nocked()) return fail_shot() // TA EDIT

	target_z = L.z
	if(L.client && L.client.eye)
		var/turf/eye_turf = get_turf(L.client.eye)
		if(eye_turf) target_z = eye_turf.z

	var/turf/click_turf = get_turf(actual_target ? actual_target : click_loc)
	// TA EDIT START
	if(!click_turf)
		return fail_shot()
	// TA EDIT END
	target_level_turf = locate(click_turf.x, click_turf.y, target_z)
	if(!target_level_turf) return fail_shot()

	final_target = actual_target
	var/turf/final_targ_turf = get_turf(final_target)
	if(!final_target || (final_targ_turf && final_targ_turf.z != target_z))
		final_target = target_level_turf

	is_arc_mode = istype(L.a_intent, /datum/intent/arc) // TA EDIT
	return TRUE

/datum/special_intent/ranged/proc/setup_projectile(obj/projectile/proj, proj_range)
	if(!istype(proj))
		return

	var/final_range = proj_range ? proj_range : src.range

	proj.range = final_range
	proj.max_range = final_range
	proj.decayedRange = final_range
	proj.original = final_target

	if(is_arc_mode && target_level_turf)
		proj.xo = target_level_turf.x - howner.x
		proj.yo = target_level_turf.y - howner.y
	else
		proj.xo = 0
		proj.yo = 0

// /datum/special_intent/ranged/proc/perform_archery_shot()
/datum/special_intent/ranged/proc/perform_archery_shot(damage_multiplier = 1, followup = FALSE) // TA EDIT
	var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	var/mob/living/L = howner

	// TA EDIT START
	// var/old_charge = L.client ? L.client.chargedprog : 0
	// if(L.client) L.client.chargedprog = 100
	if(!ensure_arrow_nocked(followup))
		return fail_shot()
	var/obj/item/ammo_casing/arrow = B.chambered
	var/obj/projectile/P = arrow.BB
	var/old_damage = P.damage
	var/old_range = P.range
	var/old_max_range = P.max_range
	var/old_decayed_range = P.decayedRange
	var/old_aim = P.aim_peak
	var/old_steady = P.steady_aim
	var/old_original = P.original
	var/old_xo = P.xo
	var/old_yo = P.yo
	setup_projectile(P)
	P.damage *= damage_multiplier

	var/client/shooter = L.client
	var/old_charge = shooter?.chargedprog
	var/old_instability = shooter?.charge_hold_instability
	if(shooter)
		shooter.chargedprog = 100
		shooter.charge_hold_instability = 0
	// TA EDIT END

	var/old_npc_arc = B.npc_force_arc
	B.npc_force_arc = is_arc_mode

	// TA EDIT START
	// if(is_arc_mode)
		// B.process_fire(final_target, L, TRUE, null)
	// else
		// B.process_fire(final_target, L, TRUE, stored_params)
	// if(L.client) L.client.chargedprog = old_charge
	// B.npc_force_arc = old_npc_arc
	. = B.process_fire(final_target, L, TRUE, is_arc_mode ? null : stored_params)
	if(shooter)
		shooter.chargedprog = old_charge
		shooter.charge_hold_instability = old_instability
	if(!QDELETED(B))
		B.npc_force_arc = old_npc_arc
	if(.)
		return TRUE

	// A refused release must not leave the next shot boosted or outside the magazine.
	if(!QDELETED(B) && B.chambered == arrow && !QDELETED(P) && arrow.BB == P)
		P.damage = old_damage
		P.range = old_range
		P.max_range = old_max_range
		P.decayedRange = old_decayed_range
		P.aim_peak = old_aim
		P.steady_aim = old_steady
		P.original = old_original
		P.xo = old_xo
		P.yo = old_yo
		if(B.magazine && !length(B.magazine.stored_ammo))
			B.magazine.give_round(arrow)
	return fail_shot()
	// TA EDIT END

/datum/special_intent/ranged/doubleshot
	name = "Double Shot"
	desc = "Instantly looses a second arrow from your quiver right after the first. Aims for the targeted zone."
	range = 14
	use_doafter = 1 SECONDS
	stamcost = 25
	cooldown = 15 SECONDS

/datum/special_intent/ranged/doubleshot/on_create()
	if(!prepare_shot_data()) return
	// TA EDIT START
	// var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	// setup_projectile(B.chambered?.BB)
	// perform_archery_shot()
	if(!perform_archery_shot())
		return
	// TA EDIT END
	addtimer(CALLBACK(src, PROC_REF(fire_second_arrow)), 2)
	// apply_cooldown(cooldown) // TA EDIT - process_attack() applies it once.

/datum/special_intent/ranged/doubleshot/proc/fire_second_arrow()
	// var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	// if(!howner || howner.stat || !B || B.loc != howner) return
	// var/obj/item/ammo_casing/caseless/rogue/found_arrow
	// for(var/obj/item/quiver/Q in howner.contents)
		// if(length(Q.arrows))
			// found_arrow = Q.pick_ammo(/obj/item/ammo_casing/caseless/rogue/arrow)
			// if(found_arrow)
				// Q.arrows -= found_arrow
				// Q.update_icon()
				// break
	// if(!found_arrow) return
	// B.chambered = found_arrow
	// found_arrow.forceMove(B)
	// setup_projectile(B.chambered.BB)
	// perform_archery_shot()
	perform_archery_shot(followup = TRUE) // TA EDIT

/datum/special_intent/ranged/longshot
	name = "Long Shot"
	desc = "A carefully aimed, overdrawn shot. The further the target, the more devastating the impact."
	range = 25
	use_doafter = 1.5 SECONDS
	stamcost = 30
	cooldown = 20 SECONDS

/datum/special_intent/ranged/longshot/on_create()
	if(!prepare_shot_data())
		return
	// TA EDIT START
	// var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	// setup_projectile(B.chambered?.BB)

	var/dist_val = get_dist(howner, final_target)
	// B.chambered.BB.damage *= (1.0 + (min(dist_val, 25) * 0.12))
	// perform_archery_shot()
	if(!perform_archery_shot(1.0 + (min(dist_val, 25) * 0.12)))
		return
	// apply_cooldown(cooldown) // process_attack() applies it once.
	// TA EDIT END

/datum/special_intent/ranged/backstep
	name = "Evasive Shot"
	desc = "Fires a hasty shot while simultaneously vaulting backward, granting a temporary burst of speed."
	range = 14
	use_doafter = 0.5 SECONDS
	stamcost = 20
	cooldown = 10 SECONDS
	var/backstep_dist = 2

/datum/special_intent/ranged/backstep/on_create()
	if(!prepare_shot_data())
		return
	// TA EDIT START
	// var/obj/item/gun/ballistic/revolver/grenadelauncher/bow/B = iparent
	// setup_projectile(B.chambered?.BB)
	// perform_archery_shot()
	if(!perform_archery_shot())
		return
	// TA EDIT END

	var/throwtarget = get_edge_target_turf(howner, get_dir(howner, get_step_away(howner, get_turf(final_target))))
	howner.safe_throw_at(throwtarget, backstep_dist, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)
	howner.apply_status_effect(/datum/status_effect/buff/archer_haste)

/datum/special_intent/ranged/backstep/proc/do_backstep()
	if(!howner || howner.stat)
		return
	var/turf/back_turf = get_ranged_target_turf(howner, turn(howner.dir, 180), 2)
	if(back_turf)
		howner.jump_action(back_turf)
	howner.apply_status_effect(/datum/status_effect/buff/archer_haste)

/datum/status_effect/buff/archer_haste
	id = "archer_haste"
	duration = 5 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/archer_haste
	effectedstats = list(STATKEY_SPD = 5)

/atom/movable/screen/alert/status_effect/archer_haste
	name = "Wind's Agility"
	desc = "Your movements feel significantly lighter after a swift evasive maneuver."
	icon_state = "buff"
