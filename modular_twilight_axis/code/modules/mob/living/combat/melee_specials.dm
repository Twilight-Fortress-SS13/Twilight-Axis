/datum/ta_following_melee_attack
	var/datum/special_intent/special
	var/mob/living/user
	var/obj/item/rogueweapon/weapon
	var/turf/origin
	var/list/wave_delays
	var/list/tile_offsets
	var/list/telegraphs = list()
	var/list/current_tiles = list()
	var/turf/last_turf
	var/last_facing

/datum/ta_following_melee_attack/New(datum/special_intent/source, list/delays, list/offsets = null)
	..()
	special = source
	user = source.howner
	weapon = source.iparent
	origin = get_turf(user)
	wave_delays = delays.Copy()
	tile_offsets = offsets ? offsets.Copy() : list(list(0, 1), list(0, 2))

/datum/ta_following_melee_attack/proc/start()
	if(!can_track())
		qdel(src)
		return
	RegisterSignal(user, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH), PROC_REF(interrupt))
	RegisterSignal(user, COMSIG_CARBON_SWAPHANDS, PROC_REF(on_swap_hands))
	RegisterSignal(user, COMSIG_LIVING_STATUS_IMMOBILIZE, PROC_REF(on_immobilize))
	RegisterSignal(weapon, list(COMSIG_QDELETING, COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(interrupt))
	RegisterSignal(special, COMSIG_QDELETING, PROC_REF(interrupt))
	INVOKE_ASYNC(src, PROC_REF(execute_waves))

/datum/ta_following_melee_attack/Destroy()
	if(user)
		UnregisterSignal(user, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_CARBON_SWAPHANDS, COMSIG_LIVING_STATUS_IMMOBILIZE))
	if(weapon)
		UnregisterSignal(weapon, list(COMSIG_QDELETING, COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED))
	if(special)
		UnregisterSignal(special, COMSIG_QDELETING)
	telegraph_clear(telegraphs)
	special = null
	user = null
	weapon = null
	origin = null
	wave_delays = null
	tile_offsets = null
	current_tiles = null
	last_turf = null
	return ..()

/datum/ta_following_melee_attack/proc/can_track()
	if(QDELETED(src) || QDELETED(special) || special.cancelled || QDELETED(user) || QDELETED(weapon) || !origin)
		return FALSE
	if(special.howner != user || special.iparent != weapon || !special.ta_melee_ready(user, weapon) || !(user.mobility_flags & MOBILITY_MOVE))
		return FALSE
	var/turf/current = get_turf(user)
	return current && current.z == origin.z

/datum/ta_following_melee_attack/proc/get_tiles()
	var/list/tiles = list()
	var/turf/current = get_turf(user)
	var/facing = telegraph_cardinal(user.dir)
	var/list/pattern = telegraph_resolve_turfs(current, facing, tile_offsets)
	for(var/turf/T in pattern)
		if(!special.ta_melee_reachable(T))
			break
		tiles += T
	return tiles

/datum/ta_following_melee_attack/proc/update_telegraph(force_refresh = FALSE)
	var/turf/current = get_turf(user)
	var/facing = telegraph_cardinal(user.dir)
	if(!force_refresh && current == last_turf && facing == last_facing)
		return
	last_turf = current
	last_facing = facing
	current_tiles = get_tiles()
	telegraph_apply(telegraphs, current_tiles, /obj/effect/temp_visual/telegraph)

/datum/ta_following_melee_attack/proc/interrupt(datum/source)
	SIGNAL_HANDLER
	if(!QDELETED(special))
		special.cancelled = TRUE
	qdel(src)

/datum/ta_following_melee_attack/proc/on_swap_hands(datum/source)
	SIGNAL_HANDLER
	if(!QDELETED(weapon) && weapon.wielded == 1)
		return
	interrupt(source)

/datum/ta_following_melee_attack/proc/on_immobilize(datum/source, amount)
	SIGNAL_HANDLER
	if(amount > 0)
		addtimer(CALLBACK(src, PROC_REF(check_mobility)), 0)

/datum/ta_following_melee_attack/proc/check_mobility()
	if(!QDELETED(src) && !can_track())
		interrupt(user)

/datum/ta_following_melee_attack/proc/execute_waves()
	for(var/wave_delay in wave_delays)
		if(!can_track())
			if(!QDELETED(src))
				qdel(src)
			return
		var/wave_end = world.time + wave_delay
		update_telegraph(TRUE)
		special.pre_delay(current_tiles, wave_delay)
		while(world.time < wave_end)
			sleep(min(2, wave_end - world.time))
			if(!can_track())
				if(!QDELETED(src))
					qdel(src)
				return
			if(world.time < wave_end)
				update_telegraph()
		if(!can_track())
			if(!QDELETED(src))
				qdel(src)
			return
		update_telegraph(TRUE)
		special.post_delay(current_tiles)
		if(QDELETED(src))
			return
	qdel(src)

/datum/special_intent/proc/ta_melee_ready(mob/living/user, obj/item/W)
	return !QDELETED(user) && !QDELETED(W) && user.get_active_held_item() == W && (!requires_wielding || W.wielded) && !W.gripswapping && !W.obj_broken && !W.current_alt_grip_index && !user.stat && (user.mobility_flags & MOBILITY_STAND) && !user.incapacitated()

/datum/special_intent/proc/ta_melee_interrupted(datum/source)
	SIGNAL_HANDLER
	cancelled = TRUE

/datum/special_intent/proc/ta_melee_valid_target(mob/living/target)
	if(QDELETED(target) || target == howner || target.stat == DEAD || HAS_TRAIT(target, "ethereal"))
		return FALSE
	if(target.mobility_flags & MOBILITY_STAND)
		return TRUE
	var/mob/living/simple_animal/mount = target.buckled
	return istype(mount) && mount.mount_initialized && mount.buckle_lying <= 0

/datum/special_intent
	var/ta_last_hit_damaged = FALSE

/datum/special_intent/proc/ta_melee_damage(mob/living/target, obj/item/rogueweapon/W, dam, d_type, zone, bclass, no_pen = FALSE, full_pen = FALSE)
	ta_last_hit_damaged = FALSE
	if(cancelled || !ta_melee_valid_target(target) || !ta_melee_ready(howner, W))
		return FALSE
	var/armor_penetration = no_pen ? PEN_NONE : special_armor_penetration
	var/msg = "<font color='#c2663c'>[name] strikes [target] in the [span_combatsecondarybp(parse_zone(zone))]!"
	if(ishuman(target))
		var/mob/living/carbon/human/H = target
		if(!zone)
			zone = BODY_ZONE_CHEST
		var/obj/item/bodypart/affecting = H.get_bodypart(zone)
		if(!affecting)
			zone = BODY_ZONE_CHEST
			affecting = H.get_bodypart(zone)
		if(!affecting)
			return FALSE
		var/pen_info = armor_penetration ? get_pen_info(H, howner, H.get_best_worn_armor(zone, d_type), zone, d_type, armor_penetration, W) : 0
		var/armor_block = H.run_armor_check(zone, d_type, damage = dam, used_weapon = W, armor_penetration = armor_penetration, pen_info = pen_info, blade_dulling = bclass, intdamfactor = special_integrity_factor)
		if(full_pen)
			armor_block = 0
		var/weakness = H.check_weakness(W, howner)
		var/hit_damage = dam * (weakness || 1)
		var/limb_damage_before = affecting.get_damage()
		var/was_damageable = !(H.status_flags & GODMODE)
		if(H.apply_damage(hit_damage, W.damtype, affecting, armor_block))
			if(was_damageable && (QDELETED(H) || QDELETED(affecting) || affecting.owner != H || affecting.get_damage() > limb_damage_before))
				ta_last_hit_damaged = TRUE
			if(!QDELETED(affecting) && !QDELETED(H) && !QDELETED(W) && !QDELETED(howner))
				affecting.bodypart_attacked_by(bclass, max(hit_damage - armor_block, 0), howner, zone, crit_message = TRUE, weapon = W, pen_info = pen_info)
				if(was_damageable && (QDELETED(H) || QDELETED(affecting) || affecting.owner != H || affecting.get_damage() > limb_damage_before))
					ta_last_hit_damaged = TRUE
			msg += "<b> It pierces through to their flesh!</b>"
			if(!QDELETED(H) && !QDELETED(W))
				playsound(H, pick(W.hitsound), 80, TRUE)
	else if(istype(target, /mob/living/simple_animal))
		var/mob/living/simple_animal/A = target
		var/selzone = A.resolve_reachable_zone(zone, howner)
		var/hitlim = A.simple_limb_hit(selzone)
		var/animal_damage = dam * A.weakpoint_damage_mod(selzone) * W.antibeast_factor
		var/pen_info = armor_penetration ? get_pen_info_for_rating(howner, A.get_barding_armor_rating(selzone, d_type), armor_penetration, W) : 0
		var/armor_block = A.run_armor_check(selzone, d_type, damage = animal_damage, used_weapon = W, armor_penetration = armor_penetration, pen_info = pen_info, blade_dulling = bclass, intdamfactor = special_integrity_factor)
		if(full_pen)
			armor_block = 0
		var/hit_damage = max(animal_damage - armor_block, 0)
		if(A.has_status_effect(/datum/status_effect/debuff/exposed))
			hit_damage *= EXPOSED_INTEG_MOD
			playsound(A, 'sound/combat/exposed_pop.ogg', 100, TRUE)
			A.visible_message(span_danger("[A] suffers a savage blow while exposed!"))
			A.remove_status_effect(/datum/status_effect/debuff/exposed)
		else if(A.has_status_effect(/datum/status_effect/debuff/vulnerable))
			hit_damage *= VULN_INTEG_MOD
			playsound(A, 'sound/combat/vulnerable_pop.ogg', 100, TRUE)
			A.visible_message(span_biginfo("[A] is struck while vulnerable!"))
			A.remove_status_effect(/datum/status_effect/debuff/vulnerable)
		var/physical_damage_before = A.getBruteLoss() + A.getFireLoss()
		var/was_damageable = !(A.status_flags & GODMODE)
		if(hit_damage > 0 && A.apply_damage(hit_damage, W.damtype, hitlim))
			if(was_damageable && (QDELETED(A) || A.getBruteLoss() + A.getFireLoss() > physical_damage_before))
				ta_last_hit_damaged = TRUE
			if(!QDELETED(A) && !QDELETED(W) && !QDELETED(howner))
				playsound(A, pick(W.hitsound), 80, TRUE)
				if(W.damtype == BRUTE && HAS_TRAIT(A, TRAIT_SIMPLE_WOUNDS))
					var/wound_damage = hit_damage
					if((W.is_silver || (W.is_even_lesser_silver && is_npc(A))) && HAS_TRAIT(A, TRAIT_SILVER_WEAK))
						wound_damage *= SILVER_SIMPLEMOB_DAM_MULT
					A.simple_woundcritroll(bclass, wound_damage, howner, selzone, weapon = W, penfactor = armor_penetration)
					if(was_damageable && (QDELETED(A) || A.getBruteLoss() + A.getFireLoss() > physical_damage_before))
						ta_last_hit_damaged = TRUE
				if(!QDELETED(A))
					SEND_SIGNAL(A, COMSIG_ATOM_WAS_ATTACKED, howner, hit_damage)
	else
		var/armor_block = target.run_armor_check(zone, d_type, damage = dam, used_weapon = W, armor_penetration = armor_penetration, pen_info = armor_penetration ? 1 : 0, blade_dulling = bclass, intdamfactor = special_integrity_factor)
		var/physical_damage_before = target.getBruteLoss() + target.getFireLoss()
		var/was_damageable = !(target.status_flags & GODMODE)
		if(target.apply_damage(dam, W.damtype, target.simple_limb_hit(zone), full_pen ? 0 : armor_block))
			if(was_damageable && (QDELETED(target) || target.getBruteLoss() + target.getFireLoss() > physical_damage_before))
				ta_last_hit_damaged = TRUE
	if(!QDELETED(W))
		W.remove_bintegrity(1, howner)
	howner?.visible_message("[msg]</font>")
	return TRUE

/datum/special_intent/proc/ta_melee_reachable(turf/T, turf/start)
	if(!start)
		start = get_turf(howner)
	if(!start || !T || start.z != T.z || get_dist(start, T) > 2)
		return FALSE
	if(start == T)
		return !T.is_blocked_turf(exclude_mobs = TRUE)
	var/turf/previous = start
	for(var/turf/step in get_line(start, T))
		if(step == start)
			continue
		if(step.is_blocked_turf(exclude_mobs = TRUE) || !previous.Adjacent(step))
			return FALSE
		previous = step
	return previous == T

/datum/special_intent/proc/ta_melee_filter(list/turfs)
	var/list/valid = list()
	for(var/turf/T in turfs)
		if(ta_melee_reachable(T))
			valid += T
	return valid

/datum/special_intent/ta_melee
	requires_wielding = TRUE
	respect_adjacency = FALSE
	post_icon_state = "sweep_fx"
	special_armor_penetration = PEN_LIGHT
	special_standard_penetration = TRUE
	special_integrity_factor = 1
	var/dam = 30
	var/turf/start_turf
	var/busy_until = 0
	var/allowed_movement = 0
	var/wave_number = 0
	var/list/wave_targets
	var/commit_time = 0
	var/attack_lock_time = 0
	var/follows_owner = FALSE
	var/list/attack_offsets
	var/list/following_extra_delays
	var/following_attack_type = /datum/ta_following_melee_attack
	var/commit_until = 0
	var/start_dir

/datum/special_intent/ta_melee/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	if(world.time < busy_until)
		return FALSE
	if(!ta_melee_ready(user, I))
		if(requires_wielding)
			to_chat(user, span_warning("I need to use the standard two-handed grip!"))
		return FALSE
	return TRUE

/datum/special_intent/ta_melee/_reset()
	. = ..()
	wave_number = 0
	wave_targets = list()
	start_turf = null
	commit_until = 0

/datum/special_intent/ta_melee/on_create()
	busy_until = world.time + 3 SECONDS
	RegisterSignal(iparent, list(COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(ta_melee_interrupted), override = TRUE)
	start_turf = get_turf(howner)
	start_dir = howner.dir
	if(commit_time)
		var/datum/status_effect/incapacitating/immobilized/commit_effect = howner.Immobilize(commit_time)
		if(!QDELETED(commit_effect))
			commit_until = commit_effect.duration
	if(attack_lock_time || commit_time)
		howner.apply_status_effect(/datum/status_effect/debuff/clickcd, attack_lock_time ? attack_lock_time : commit_time)

/datum/special_intent/ta_melee/_manage_grid()
	if(!follows_owner)
		return ..()
	var/list/wave_delays = list(delay)
	if(length(following_extra_delays))
		wave_delays += following_extra_delays
	var/datum/ta_following_melee_attack/attack = new following_attack_type(src, wave_delays, attack_offsets)
	attack.start()

/datum/special_intent/ta_melee/proc/can_continue()
	var/turf/current = get_turf(howner)
	if(!ta_melee_ready(howner, iparent))
		return FALSE
	if(!(howner.mobility_flags & MOBILITY_MOVE))
		var/datum/status_effect/incapacitating/immobilized/immobilized = howner.IsImmobilized()
		if(!commit_until || QDELETED(immobilized) || immobilized.duration > commit_until || howner.buckled || howner.IsFrozen())
			return FALSE
	return start_turf && current && current.z == start_turf.z && (isnull(allowed_movement) || get_dist(current, start_turf) <= allowed_movement)

/datum/special_intent/ta_melee/_process_grid(list/turfs, newdelay)
	if(cancelled || !can_continue())
		cancelled = TRUE
		return
	return ..(ta_melee_filter(turfs), newdelay)

/datum/special_intent/ta_melee/post_delay(list/turfs)
	if(cancelled || !can_continue())
		cancelled = TRUE
		return
	wave_number++
	wave_targets = list()
	. = ..(ta_melee_filter(turfs))
	wave_targets = null

/datum/special_intent/ta_melee/npc_use_chance(mob/living/user, atom/target)
	return npc_front_chance(user)

/datum/special_intent/ta_melee/apply_hit(turf/T)
	. = ..()
	for(var/mob/living/L in T)
		if(cancelled || !can_continue())
			cancelled = TRUE
			break
		if(!ta_melee_valid_target(L) || wave_targets[L])
			continue
		wave_targets[L] = TRUE
		hit_target(L)

/datum/special_intent/ta_melee/proc/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT)

/datum/special_intent/ta_melee/pattern
	following_attack_type = /datum/ta_following_melee_attack/pattern

/datum/special_intent/ta_melee/pattern/_create_grid()
	affected_turfs[0] = ta_melee_filter(telegraph_resolve_turfs(get_turf(howner), telegraph_cardinal(howner.dir), attack_offsets, stop_at_dense = FALSE))

/datum/special_intent/ta_melee/pattern/on_create()
	. = ..()
	start_dir = telegraph_cardinal(start_dir)

/datum/special_intent/ta_melee/pattern/proc/npc_pattern_chance(mob/living/user)
	var/turf/origin = get_turf(user)
	if(!origin)
		return 0
	var/enemies = 0
	var/allies = 0
	for(var/turf/T in telegraph_resolve_turfs(origin, telegraph_cardinal(user.dir), attack_offsets, stop_at_dense = FALSE))
		if(!ta_melee_reachable(T, origin))
			continue
		for(var/mob/living/L in T)
			if(L == user || L.stat == DEAD || !(L.mobility_flags & MOBILITY_STAND) || HAS_TRAIT(L, "ethereal"))
				continue
			if(user.faction_check_mob(L))
				allies++
			else
				enemies++
	if(!enemies)
		return 0
	if(allies)
		return 5
	if(enemies >= 3)
		return 100
	return enemies >= 2 ? 60 : 15

/datum/ta_following_melee_attack/pattern/get_tiles()
	return special.ta_melee_filter(telegraph_resolve_turfs(get_turf(user), telegraph_cardinal(user.dir), tile_offsets, stop_at_dense = FALSE))
