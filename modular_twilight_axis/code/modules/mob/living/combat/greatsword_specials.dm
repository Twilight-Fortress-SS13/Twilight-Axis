/datum/ta_following_sword_attack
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

/datum/ta_following_sword_attack/New(datum/special_intent/source, list/delays, list/offsets = null)
	..()
	special = source
	user = source.howner
	weapon = source.iparent
	origin = get_turf(user)
	wave_delays = delays.Copy()
	tile_offsets = offsets ? offsets.Copy() : list(list(0, 1), list(0, 2))

/datum/ta_following_sword_attack/proc/start()
	if(!can_track())
		qdel(src)
		return
	RegisterSignal(user, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH), PROC_REF(interrupt))
	RegisterSignal(weapon, list(COMSIG_QDELETING, COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(interrupt))
	RegisterSignal(special, COMSIG_QDELETING, PROC_REF(interrupt))
	INVOKE_ASYNC(src, PROC_REF(execute_waves))

/datum/ta_following_sword_attack/Destroy()
	if(user)
		UnregisterSignal(user, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH))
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

/datum/ta_following_sword_attack/proc/can_track()
	if(QDELETED(src) || QDELETED(special) || special.cancelled || QDELETED(user) || QDELETED(weapon) || !origin)
		return FALSE
	if(special.howner != user || special.iparent != weapon || !special.ta_greatsword_ready(user, weapon))
		return FALSE
	var/turf/current = get_turf(user)
	return current && current.z == origin.z

/datum/ta_following_sword_attack/proc/get_tiles()
	var/list/tiles = list()
	var/turf/current = get_turf(user)
	var/facing = telegraph_cardinal(user.dir)
	var/list/pattern = telegraph_resolve_turfs(current, facing, tile_offsets)
	for(var/turf/T in pattern)
		if(!special.ta_greatsword_reachable(T))
			break
		tiles += T
	return tiles

/datum/ta_following_sword_attack/proc/update_telegraph(force_refresh = FALSE)
	var/turf/current = get_turf(user)
	var/facing = telegraph_cardinal(user.dir)
	if(!force_refresh && current == last_turf && facing == last_facing)
		return
	last_turf = current
	last_facing = facing
	current_tiles = get_tiles()
	telegraph_apply(telegraphs, current_tiles, /obj/effect/temp_visual/telegraph)

/datum/ta_following_sword_attack/proc/interrupt(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/datum/ta_following_sword_attack/proc/execute_waves()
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

/datum/special_intent/proc/ta_greatsword_ready(mob/living/user, obj/item/W)
	return !QDELETED(user) && !QDELETED(W) && user.get_active_held_item() == W && (!requires_wielding || W.wielded) && !W.gripswapping && !W.obj_broken && !W.current_alt_grip_index && !user.stat && (user.mobility_flags & MOBILITY_STAND) && !user.incapacitated()

/datum/special_intent/proc/ta_greatsword_interrupted(datum/source)
	SIGNAL_HANDLER
	cancelled = TRUE

/datum/special_intent/proc/ta_greatsword_valid_target(mob/living/target)
	if(QDELETED(target) || target == howner || target.stat == DEAD || HAS_TRAIT(target, "ethereal"))
		return FALSE
	if(target.mobility_flags & MOBILITY_STAND)
		return TRUE
	var/mob/living/simple_animal/mount = target.buckled
	return istype(mount) && mount.mount_initialized && mount.buckle_lying <= 0

/datum/special_intent/proc/ta_greatsword_damage(mob/living/target, obj/item/rogueweapon/W, dam, d_type, zone, bclass, no_pen = FALSE, full_pen = FALSE)
	if(cancelled || !ta_greatsword_valid_target(target) || !ta_greatsword_ready(howner, W))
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
		if(H.apply_damage(hit_damage, W.damtype, affecting, armor_block))
			if(!QDELETED(affecting) && !QDELETED(H) && !QDELETED(W) && !QDELETED(howner))
				affecting.bodypart_attacked_by(bclass, max(hit_damage - armor_block, 0), howner, zone, crit_message = TRUE, weapon = W, pen_info = pen_info)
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
		if(hit_damage > 0 && A.apply_damage(hit_damage, W.damtype, hitlim))
			if(!QDELETED(A) && !QDELETED(W) && !QDELETED(howner))
				playsound(A, pick(W.hitsound), 80, TRUE)
				if(W.damtype == BRUTE && HAS_TRAIT(A, TRAIT_SIMPLE_WOUNDS))
					var/wound_damage = hit_damage
					if((W.is_silver || (W.is_even_lesser_silver && is_npc(A))) && HAS_TRAIT(A, TRAIT_SILVER_WEAK))
						wound_damage *= SILVER_SIMPLEMOB_DAM_MULT
					A.simple_woundcritroll(bclass, wound_damage, howner, selzone, weapon = W, penfactor = armor_penetration)
				if(!QDELETED(A))
					SEND_SIGNAL(A, COMSIG_ATOM_WAS_ATTACKED, howner, hit_damage)
	else
		var/armor_block = target.run_armor_check(zone, d_type, damage = dam, used_weapon = W, armor_penetration = armor_penetration, pen_info = armor_penetration ? 1 : 0, blade_dulling = bclass, intdamfactor = special_integrity_factor)
		target.apply_damage(dam, W.damtype, target.simple_limb_hit(zone), full_pen ? 0 : armor_block)
	if(!QDELETED(W))
		W.remove_bintegrity(1, howner)
	howner?.visible_message("[msg]</font>")
	return TRUE

/datum/special_intent/proc/ta_greatsword_reachable(turf/T)
	var/turf/start = get_turf(howner)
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

/datum/special_intent/proc/ta_greatsword_filter(list/turfs)
	var/list/valid = list()
	for(var/turf/T in turfs)
		if(ta_greatsword_reachable(T))
			valid += T
	return valid

/datum/special_intent/wave_swing/greatsword/ta
	special_armor_penetration = PEN_LIGHT
	special_standard_penetration = TRUE
	special_integrity_factor = 1
	self_immob = 2 SECONDS
	self_vuln = 2 SECONDS
	self_clickcd = 2.5 SECONDS
	var/turf/start_turf
	var/busy_until = 0

/datum/special_intent/wave_swing/greatsword/ta/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	if(world.time < busy_until)
		return FALSE
	if(!ta_greatsword_ready(user, I))
		to_chat(user, span_warning("I need to use the standard two-handed grip!"))
		return FALSE
	return TRUE

/datum/special_intent/wave_swing/greatsword/ta/on_create()
	busy_until = world.time + 3 SECONDS
	RegisterSignal(iparent, list(COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(ta_greatsword_interrupted), override = TRUE)
	start_turf = get_turf(howner)
	return ..()

/datum/special_intent/wave_swing/greatsword/ta/_process_grid(list/turfs, newdelay)
	if(cancelled || !ta_greatsword_ready(howner, iparent) || get_turf(howner) != start_turf)
		cancelled = TRUE
		return
	return ..(ta_greatsword_filter(turfs), newdelay)

/datum/special_intent/wave_swing/greatsword/ta/post_delay(list/turfs)
	if(cancelled || !ta_greatsword_ready(howner, iparent) || get_turf(howner) != start_turf)
		cancelled = TRUE
		return
	return ..(ta_greatsword_filter(turfs))

/datum/special_intent/ta_greatsword
	requires_wielding = TRUE
	respect_adjacency = FALSE
	post_icon_state = "sweep_fx"
	sfx_pre_delay = 'sound/combat/wooshes/bladed/wooshlarge (2).ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'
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
	var/start_dir

/datum/special_intent/ta_greatsword/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	if(world.time < busy_until)
		return FALSE
	if(!ta_greatsword_ready(user, I))
		if(requires_wielding)
			to_chat(user, span_warning("I need to use the standard two-handed grip!"))
		return FALSE
	return TRUE

/datum/special_intent/ta_greatsword/_reset()
	. = ..()
	wave_number = 0
	wave_targets = list()
	start_turf = null

/datum/special_intent/ta_greatsword/on_create()
	busy_until = world.time + 3 SECONDS
	RegisterSignal(iparent, list(COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(ta_greatsword_interrupted), override = TRUE)
	start_turf = get_turf(howner)
	start_dir = howner.dir
	if(commit_time)
		howner.Immobilize(commit_time)
		howner.apply_status_effect(/datum/status_effect/debuff/clickcd, commit_time)

/datum/special_intent/ta_greatsword/proc/can_continue()
	var/turf/current = get_turf(howner)
	return ta_greatsword_ready(howner, iparent) && start_turf && current && current.z == start_turf.z && (isnull(allowed_movement) || get_dist(current, start_turf) <= allowed_movement)

/datum/special_intent/ta_greatsword/_process_grid(list/turfs, newdelay)
	if(cancelled || !can_continue())
		cancelled = TRUE
		return
	return ..(ta_greatsword_filter(turfs), newdelay)

/datum/special_intent/ta_greatsword/post_delay(list/turfs)
	if(cancelled || !can_continue())
		cancelled = TRUE
		return
	wave_number++
	wave_targets = list()
	. = ..(ta_greatsword_filter(turfs))
	wave_targets = null

/datum/special_intent/ta_greatsword/npc_use_chance(mob/living/user, atom/target)
	return npc_front_chance(user)

/datum/special_intent/ta_greatsword/apply_hit(turf/T)
	. = ..()
	for(var/mob/living/L in T)
		if(cancelled || !can_continue())
			break
		if(!ta_greatsword_valid_target(L) || wave_targets[L])
			continue
		wave_targets[L] = TRUE
		hit_target(L)

/datum/special_intent/ta_greatsword/proc/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT)

/datum/special_intent/ta_greatsword/sweeping_guard
	name = "Sweeping Guard"
	desc = "Два широких рубящих удара перед собой. Первый замедляет противников на 2.5 секунды, второй делает их уязвимыми на 2 секунды. Оба удара направлены в грудь."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(0,1), list(1,1), list(-1,0, 0.8 SECONDS), list(0,0, 0.8 SECONDS), list(1,0, 0.8 SECONDS), list(-1,1, 0.8 SECONDS), list(0,1, 0.8 SECONDS), list(1,1, 0.8 SECONDS))
	delay = 0.6 SECONDS
	cooldown = 25 SECONDS
	stamcost = 30
	commit_time = 1.5 SECONDS
	dam = 35

/datum/special_intent/ta_greatsword/sweeping_guard/hit_target(mob/living/target)
	if(!apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(QDELETED(target) || target.stat == DEAD)
		return
	if(wave_number == 1)
		target.apply_slowdown(2.5 SECONDS)
	else
		target.apply_status_effect(/datum/status_effect/debuff/vulnerable, 2 SECONDS)

/datum/special_intent/ta_greatsword/highland_onslaught
	name = "Highland Onslaught"
	desc = "Два последовательных удара по груди противника. Первый нарушает его защиту на 2 секунды, второй наносит более сильный удар по той же клетке. Можно использовать в одноручном хвате без снижения урона приема."
	requires_wielding = FALSE
	tile_coordinates = list(list(0,0), list(0,0, 0.7 SECONDS))
	delay = 0.5 SECONDS
	cooldown = 22 SECONDS
	stamcost = 25
	commit_time = 1.3 SECONDS

/datum/special_intent/ta_greatsword/highland_onslaught/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, wave_number == 1 ? 20 : 40, "slash", BODY_ZONE_CHEST, BCLASS_CUT)
	if(wave_number == 1 && !QDELETED(target) && target.stat != DEAD)
		target.apply_status_effect(/datum/status_effect/debuff/exposed, 2 SECONDS)

/datum/special_intent/ta_greatsword/crescent_cut
	name = "Crescent Cut"
	desc = "После короткого замаха наносит мощный рубящий удар по широкой дуге перед собой. Всегда поражает грудь."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(1,1))
	delay = 0.8 SECONDS
	cooldown = 25 SECONDS
	stamcost = 25
	dam = 60
	commit_time = 0.9 SECONDS

/datum/special_intent/ta_greatsword/reaping_sweep
	name = "Reaping Sweep"
	desc = "Широкий низкий взмах по ногам противников, замедляющий их на 4 секунды. При попадании по всаднику с вероятностью 50% выбивает его из седла."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(0,1), list(1,1))
	delay = 0.7 SECONDS
	cooldown = 25 SECONDS
	stamcost = 25
	dam = 40
	commit_time = 0.8 SECONDS

/datum/special_intent/ta_greatsword/reaping_sweep/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG), BCLASS_CUT)
	if(QDELETED(target) || target.stat == DEAD)
		return
	target.apply_slowdown(4 SECONDS)
	var/mob/living/simple_animal/mount = target.buckled
	if(istype(mount) && mount.mount_initialized && mount.buckle_lying <= 0 && prob(50))
		mount.unbuckle_mob(target, TRUE)

/datum/special_intent/ta_greatsword/flowing_blade
	name = "Flowing Blade"
	desc = "Два быстрых последовательных рубящих удара по груди. Второй удар замедляет противников на 2 секунды. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время приема."
	tile_coordinates = list(list(0,0), list(0,1), list(0,0, 0.5 SECONDS), list(0,1, 0.5 SECONDS))
	delay = 0.4 SECONDS
	cooldown = 18 SECONDS
	stamcost = 20
	dam = 25
	allowed_movement = null

/datum/special_intent/ta_greatsword/flowing_blade/on_create()
	. = ..()
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, 1 SECONDS)

/datum/special_intent/ta_greatsword/flowing_blade/_manage_grid()
	var/datum/ta_following_sword_attack/attack = new(src, list(delay, 0.5 SECONDS))
	attack.start()

/datum/special_intent/ta_greatsword/flowing_blade/hit_target(mob/living/target)
	if(!apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(wave_number == 2 && !QDELETED(target) && target.stat != DEAD)
		target.apply_slowdown(2 SECONDS)

/datum/special_intent/ta_greatsword/dancing_edge
	name = "Dancing Edge"
	desc = "Рубящий взмах перед собой, замедляющий противников на 2 секунды. После удара позволяет отступить на одну клетку назад, если путь свободен."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0))
	delay = 0.5 SECONDS
	cooldown = 20 SECONDS
	stamcost = 20
	dam = 30

/datum/special_intent/ta_greatsword/dancing_edge/on_create()
	. = ..()
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, 0.6 SECONDS)

/datum/special_intent/ta_greatsword/dancing_edge/hit_target(mob/living/target)
	. = ..()
	if(!QDELETED(target) && target.stat != DEAD)
		target.apply_slowdown(2 SECONDS)

/datum/special_intent/ta_greatsword/dancing_edge/post_delay(list/turfs)
	. = ..()
	if(!cancelled && can_continue() && !howner.buckled)
		var/back_dir = turn(start_dir, 180)
		var/turf/destination = get_step(howner, back_dir)
		if(destination && !is_blocked_turf(destination, FALSE))
			var/mob/living/user = howner
			var/old_nodirchange = user.nodirchange
			user.nodirchange = TRUE
			user.Move(destination, back_dir)
			if(!QDELETED(user))
				user.nodirchange = old_nodirchange
				user.setDir(start_dir)

/datum/special_intent/ta_greatsword/sundering_strike
	name = "Sundering Strike"
	desc = "После замаха наносит тяжелый удар по груди противников прямо перед собой. Обладает повышенным бронепробитием и наносит на 50% больше урона прочности доспехов. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время замаха."
	tile_coordinates = list(list(0,0))
	delay = 1 SECONDS
	cooldown = 25 SECONDS
	stamcost = 30
	dam = 55
	special_armor_penetration = PEN_MEDIUM
	special_integrity_factor = 1.5
	allowed_movement = null

/datum/special_intent/ta_greatsword/sundering_strike/on_create()
	. = ..()
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, 1.1 SECONDS)

/datum/special_intent/ta_greatsword/sundering_strike/_manage_grid()
	var/datum/ta_following_sword_attack/attack = new(src, list(delay), list(list(0, 1)))
	attack.start()

/datum/special_intent/ta_greatsword/execution
	name = "Execution"
	desc = "После продолжительного замаха наносит тяжелый рубящий удар по голове противников в клетке прямо перед собой. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время замаха."
	tile_coordinates = list(list(0,0))
	delay = 1.2 SECONDS
	cooldown = 30 SECONDS
	stamcost = 30
	dam = 60
	allowed_movement = null

/datum/special_intent/ta_greatsword/execution/on_create()
	. = ..()
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, 1.3 SECONDS)

/datum/special_intent/ta_greatsword/execution/_manage_grid()
	var/datum/ta_following_sword_attack/attack = new(src, list(delay), list(list(0, 1)))
	attack.start()

/datum/special_intent/ta_greatsword/execution/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_HEAD, BCLASS_CHOP)

/datum/special_intent/ta_greatsword/last_judgment
	name = "Last Judgment"
	desc = "Два сокрушительных рубящих удара по груди. Первый поражает три клетки перед собой, второй шесть клеток на расстоянии до двух шагов. Второй удар обладает более высоким бронепробитием и наносит на 50% больше урона прочности доспехов. Во время приема владелец обездвижен."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,0, 0.8 SECONDS), list(0,0, 0.8 SECONDS), list(1,0, 0.8 SECONDS), list(-1,1, 0.8 SECONDS), list(0,1, 0.8 SECONDS), list(1,1, 0.8 SECONDS))
	delay = 0.8 SECONDS
	cooldown = 45 SECONDS
	stamcost = 45
	dam = 55
	special_armor_penetration = PEN_MEDIUM
	commit_time = 1.8 SECONDS

/datum/special_intent/ta_greatsword/last_judgment/post_delay(list/turfs)
	special_armor_penetration = wave_number ? PEN_HEAVY : PEN_MEDIUM
	special_integrity_factor = wave_number ? 1.5 : 1
	. = ..()

/datum/special_intent/ta_greatsword/last_judgment/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, wave_number == 1 ? dam : 85, "slash", BODY_ZONE_CHEST, BCLASS_CUT)

/datum/special_intent/ta_greatsword/serpents_bind
	name = "Serpent's Bind"
	desc = "Принимает заметную защитную стойку на 3 секунды. Первое успешное парирование этим мечом позволяет контратаковать противника в пределах двух клеток, нарушая его защиту на 2 секунды. Собственная атака, смена хвата или выход из режима парирования прерывают стойку. Не гарантирует парирование."
	tile_coordinates = list()
	cooldown = 25 SECONDS
	stamcost = 20
	dam = 40

/datum/special_intent/ta_greatsword/serpents_bind/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	if(!user.cmode || user.d_intent != INTENT_PARRY || !user.canparry)
		to_chat(user, span_warning("I need to be ready to parry!"))
		return FALSE
	if(user.has_status_effect(/datum/status_effect/buff/clash) || user.has_status_effect(/datum/status_effect/buff/clash/limbguard) || user.has_status_effect(/datum/status_effect/buff/ta_serpents_bind))
		return FALSE
	if(user.has_status_effect(/datum/status_effect/debuff/exposed) || user.has_status_effect(/datum/status_effect/debuff/vulnerable))
		return FALSE
	return TRUE

/datum/special_intent/ta_greatsword/serpents_bind/on_create()
	. = ..()
	var/datum/status_effect/buff/ta_serpents_bind/guard = howner.apply_status_effect(/datum/status_effect/buff/ta_serpents_bind, src)
	if(guard && !QDELETED(guard))
		howner.visible_message(span_warning("[howner] readies [howner.p_their()] blade for a counterattack!"), span_notice("I ready my blade to answer the next attack."))
		playsound(howner, 'sound/combat/clash_initiate.ogg', 100, TRUE)

/datum/special_intent/ta_greatsword/serpents_bind/_manage_grid()
	return

/datum/special_intent/ta_greatsword/serpents_bind/npc_use_chance(mob/living/user, atom/target)
	if(user.d_intent != INTENT_PARRY || !isliving(target) || get_dist(user, target) > 2)
		return 0
	return 20

/datum/special_intent/ta_greatsword/serpents_bind/proc/riposte(mob/living/defender, mob/living/attacker)
	if(QDELETED(defender) || defender != howner)
		return
	var/datum/status_effect/buff/ta_serpents_bind/guard = defender.has_status_effect(/datum/status_effect/buff/ta_serpents_bind)
	if(!guard || QDELETED(guard) || guard.special != src)
		return
	if(world.time >= guard.duration || !guard.can_hold())
		qdel(guard)
		return
	qdel(guard)
	if(!ta_greatsword_valid_target(attacker) || !ta_greatsword_reachable(get_turf(attacker)))
		return
	addtimer(CALLBACK(src, PROC_REF(execute_riposte), defender, attacker), 0)

/datum/special_intent/ta_greatsword/serpents_bind/proc/execute_riposte(mob/living/defender, mob/living/attacker)
	if(cancelled || defender != howner || !ta_greatsword_ready(defender, iparent))
		return
	if(!ta_greatsword_valid_target(attacker) || !ta_greatsword_reachable(get_turf(attacker)))
		return
	if(!apply_generic_weapon_damage(attacker, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(!QDELETED(attacker) && attacker.stat != DEAD)
		attacker.apply_status_effect(/datum/status_effect/debuff/exposed, 2 SECONDS)
	if(!QDELETED(defender))
		playsound(defender, 'sound/combat/sp_gsword_hit.ogg', 100, TRUE)

/datum/status_effect/buff/ta_serpents_bind
	id = "ta_serpents_bind"
	duration = 3 SECONDS
	tick_interval = 0.2 SECONDS
	status_type = STATUS_EFFECT_UNIQUE
	on_remove_on_mob_delete = TRUE
	alert_type = /atom/movable/screen/alert/status_effect/buff/ta_serpents_bind
	mob_effect_icon = 'icons/mob/mob_effects.dmi'
	mob_effect_icon_state = "eff_riposte"
	mob_effect_layer = MOB_EFFECT_LAYER_GUARD + 0.001
	mob_effect_dur = 3 SECONDS
	var/datum/special_intent/ta_greatsword/serpents_bind/special
	var/obj/item/rogueweapon/weapon

/datum/status_effect/buff/ta_serpents_bind/on_creation(mob/living/new_owner, datum/special_intent/ta_greatsword/serpents_bind/source)
	special = source
	weapon = source?.iparent
	return ..()

/datum/status_effect/buff/ta_serpents_bind/on_apply()
	if(!..() || !can_hold())
		return FALSE
	RegisterSignal(owner, list(COMSIG_MOB_ITEM_ATTACK, COMSIG_MOB_ITEM_ATTACK_POST_SWINGDELAY, COMSIG_MOB_ATTACK_HAND, COMSIG_MOB_ATTACK_RANGED, COMSIG_MOB_ON_KICK, COMSIG_CARBON_SWAPHANDS, COMSIG_LIVING_ONJUMP, COMSIG_LIVING_DEATH, COMSIG_ITEM_GUN_PROCESS_FIRE), PROC_REF(interrupt))
	RegisterSignal(weapon, list(COMSIG_QDELETING, COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(interrupt))
	RegisterSignal(special, COMSIG_QDELETING, PROC_REF(interrupt))
	return TRUE

/datum/status_effect/buff/ta_serpents_bind/proc/can_hold()
	if(QDELETED(owner) || QDELETED(special) || QDELETED(weapon) || special.cancelled || special.howner != owner || special.iparent != weapon || weapon.special != special)
		return FALSE
	if(!owner.cmode || owner.d_intent != INTENT_PARRY || !owner.canparry || !special.ta_greatsword_ready(owner, weapon))
		return FALSE
	if(owner.has_status_effect(/datum/status_effect/buff/clash) || owner.has_status_effect(/datum/status_effect/buff/clash/limbguard))
		return FALSE
	return !owner.has_status_effect(/datum/status_effect/debuff/exposed) && !owner.has_status_effect(/datum/status_effect/debuff/vulnerable)

/datum/status_effect/buff/ta_serpents_bind/tick()
	if(!can_hold())
		qdel(src)

/datum/status_effect/buff/ta_serpents_bind/proc/interrupt(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/datum/status_effect/buff/ta_serpents_bind/on_remove()
	if(owner)
		UnregisterSignal(owner, list(COMSIG_MOB_ITEM_ATTACK, COMSIG_MOB_ITEM_ATTACK_POST_SWINGDELAY, COMSIG_MOB_ATTACK_HAND, COMSIG_MOB_ATTACK_RANGED, COMSIG_MOB_ON_KICK, COMSIG_CARBON_SWAPHANDS, COMSIG_LIVING_ONJUMP, COMSIG_LIVING_DEATH, COMSIG_ITEM_GUN_PROCESS_FIRE))
	if(weapon)
		UnregisterSignal(weapon, list(COMSIG_QDELETING, COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED))
	if(special)
		UnregisterSignal(special, COMSIG_QDELETING)
	special = null
	weapon = null
	. = ..()
	mob_effect = null

/atom/movable/screen/alert/status_effect/buff/ta_serpents_bind
	name = "Serpent's Bind"
	desc = "Готовность к ответному удару после успешного парирования. Собственная атака прерывает стойку."
	icon_state = "clash"
