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
	if(!ta_melee_ready(user, I))
		to_chat(user, span_warning("I need to use the standard two-handed grip!"))
		return FALSE
	return TRUE

/datum/special_intent/wave_swing/greatsword/ta/on_create()
	busy_until = world.time + 3 SECONDS
	RegisterSignal(iparent, list(COMSIG_ITEM_DROPPED, COMSIG_ITEM_POST_UNEQUIP, COMSIG_ITEM_BROKEN, COMSIG_ITEM_TA_GRIP_CHANGED), PROC_REF(ta_melee_interrupted), override = TRUE)
	start_turf = get_turf(howner)
	return ..()

/datum/special_intent/wave_swing/greatsword/ta/_process_grid(list/turfs, newdelay)
	if(cancelled || !ta_melee_ready(howner, iparent) || get_turf(howner) != start_turf)
		cancelled = TRUE
		return
	return ..(ta_melee_filter(turfs), newdelay)

/datum/special_intent/wave_swing/greatsword/ta/post_delay(list/turfs)
	if(cancelled || !ta_melee_ready(howner, iparent) || get_turf(howner) != start_turf)
		cancelled = TRUE
		return
	return ..(ta_melee_filter(turfs))

/datum/special_intent/ta_melee/greatsword
	sfx_pre_delay = 'sound/combat/wooshes/bladed/wooshlarge (2).ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'

/datum/special_intent/ta_melee/greatsword/sweeping_guard
	name = "Sweeping Guard"
	desc = "Два широких рубящих удара перед собой. Первый замедляет противников на 2.5 секунды, второй делает их уязвимыми на 2 секунды. Оба удара направлены в грудь."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(0,1), list(1,1), list(-1,0, 0.8 SECONDS), list(0,0, 0.8 SECONDS), list(1,0, 0.8 SECONDS), list(-1,1, 0.8 SECONDS), list(0,1, 0.8 SECONDS), list(1,1, 0.8 SECONDS))
	delay = 0.6 SECONDS
	cooldown = 25 SECONDS
	stamcost = 30
	commit_time = 1.5 SECONDS
	dam = 35

/datum/special_intent/ta_melee/greatsword/sweeping_guard/hit_target(mob/living/target)
	if(!apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(QDELETED(target) || target.stat == DEAD)
		return
	if(wave_number == 1)
		target.apply_slowdown(2.5 SECONDS)
	else
		target.apply_status_effect(/datum/status_effect/debuff/vulnerable, 2 SECONDS)

/datum/special_intent/ta_melee/greatsword/highland_onslaught
	name = "Highland Onslaught"
	desc = "Два последовательных удара по груди противника. Первый нарушает его защиту на 2 секунды, второй наносит более сильный удар по той же клетке. Можно использовать в одноручном хвате без снижения урона приема."
	requires_wielding = FALSE
	tile_coordinates = list(list(0,0), list(0,0, 0.7 SECONDS))
	delay = 0.5 SECONDS
	cooldown = 22 SECONDS
	stamcost = 25
	commit_time = 1.3 SECONDS

/datum/special_intent/ta_melee/greatsword/highland_onslaught/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, wave_number == 1 ? 20 : 40, "slash", BODY_ZONE_CHEST, BCLASS_CUT)
	if(wave_number == 1 && !QDELETED(target) && target.stat != DEAD)
		target.apply_status_effect(/datum/status_effect/debuff/exposed, 2 SECONDS)

/datum/special_intent/ta_melee/greatsword/crescent_cut
	name = "Crescent Cut"
	desc = "После короткого замаха наносит мощный рубящий удар по широкой дуге перед собой. Всегда поражает грудь."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(1,1))
	delay = 0.8 SECONDS
	cooldown = 25 SECONDS
	stamcost = 25
	dam = 60
	commit_time = 0.9 SECONDS

/datum/special_intent/ta_melee/greatsword/reaping_sweep
	name = "Reaping Sweep"
	desc = "Широкий низкий взмах по ногам противников, замедляющий их на 4 секунды. При попадании по всаднику с вероятностью 50% выбивает его из седла."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,1), list(0,1), list(1,1))
	delay = 0.7 SECONDS
	cooldown = 25 SECONDS
	stamcost = 25
	dam = 40
	commit_time = 0.8 SECONDS

/datum/special_intent/ta_melee/greatsword/reaping_sweep/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG), BCLASS_CUT)
	if(QDELETED(target) || target.stat == DEAD)
		return
	target.apply_slowdown(4 SECONDS)
	var/mob/living/simple_animal/mount = target.buckled
	if(istype(mount) && mount.mount_initialized && mount.buckle_lying <= 0 && prob(50))
		mount.unbuckle_mob(target, TRUE)

/datum/special_intent/ta_melee/greatsword/flowing_blade
	name = "Flowing Blade"
	desc = "Два быстрых последовательных рубящих удара по груди. Второй удар замедляет противников на 2 секунды. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время приема."
	tile_coordinates = list(list(0,0), list(0,1), list(0,0, 0.5 SECONDS), list(0,1, 0.5 SECONDS))
	delay = 0.4 SECONDS
	attack_lock_time = 1 SECONDS
	follows_owner = TRUE
	attack_offsets = list(list(0, 1), list(0, 2))
	following_extra_delays = list(0.5 SECONDS)
	cooldown = 18 SECONDS
	stamcost = 20
	dam = 25
	allowed_movement = null

/datum/special_intent/ta_melee/greatsword/flowing_blade/hit_target(mob/living/target)
	if(!apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_CHEST, BCLASS_CUT))
		return
	if(wave_number == 2 && !QDELETED(target) && target.stat != DEAD)
		target.apply_slowdown(2 SECONDS)

/datum/special_intent/ta_melee/greatsword/dancing_edge
	name = "Dancing Edge"
	desc = "Рубящий взмах перед собой, замедляющий противников на 2 секунды. После удара позволяет отступить на одну клетку назад, если путь свободен."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0))
	delay = 0.5 SECONDS
	attack_lock_time = 0.6 SECONDS
	cooldown = 20 SECONDS
	stamcost = 20
	dam = 30

/datum/special_intent/ta_melee/greatsword/dancing_edge/hit_target(mob/living/target)
	. = ..()
	if(!QDELETED(target) && target.stat != DEAD)
		target.apply_slowdown(2 SECONDS)

/datum/special_intent/ta_melee/greatsword/dancing_edge/post_delay(list/turfs)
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

/datum/special_intent/ta_melee/greatsword/sundering_strike
	name = "Sundering Strike"
	desc = "После замаха наносит тяжелый удар по груди противников прямо перед собой. Обладает повышенным бронепробитием и наносит на 50% больше урона прочности доспехов. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время замаха."
	tile_coordinates = list(list(0,0))
	delay = 1 SECONDS
	attack_lock_time = 1.1 SECONDS
	follows_owner = TRUE
	attack_offsets = list(list(0, 1))
	cooldown = 25 SECONDS
	stamcost = 30
	dam = 55
	special_armor_penetration = PEN_MEDIUM
	special_integrity_factor = 1.5
	allowed_movement = null

/datum/special_intent/ta_melee/greatsword/execution
	name = "Execution"
	desc = "После продолжительного замаха наносит тяжелый рубящий удар по голове противников в клетке прямо перед собой. Область удара следует за направлением взгляда и перемещением владельца. Позволяет свободно перемещаться во время замаха."
	tile_coordinates = list(list(0,0))
	delay = 1.2 SECONDS
	attack_lock_time = 1.3 SECONDS
	follows_owner = TRUE
	attack_offsets = list(list(0, 1))
	cooldown = 30 SECONDS
	stamcost = 30
	dam = 60
	allowed_movement = null

/datum/special_intent/ta_melee/greatsword/execution/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, dam, "slash", BODY_ZONE_HEAD, BCLASS_CHOP)

/datum/special_intent/ta_melee/greatsword/last_judgment
	name = "Last Judgment"
	desc = "Два сокрушительных рубящих удара по груди. Первый поражает три клетки перед собой, второй шесть клеток на расстоянии до двух шагов. Второй удар обладает более высоким бронепробитием и наносит на 50% больше урона прочности доспехов. Во время приема владелец обездвижен."
	tile_coordinates = list(list(-1,0), list(0,0), list(1,0), list(-1,0, 0.8 SECONDS), list(0,0, 0.8 SECONDS), list(1,0, 0.8 SECONDS), list(-1,1, 0.8 SECONDS), list(0,1, 0.8 SECONDS), list(1,1, 0.8 SECONDS))
	delay = 0.8 SECONDS
	cooldown = 45 SECONDS
	stamcost = 45
	dam = 55
	special_armor_penetration = PEN_MEDIUM
	commit_time = 1.8 SECONDS

/datum/special_intent/ta_melee/greatsword/last_judgment/post_delay(list/turfs)
	special_armor_penetration = wave_number ? PEN_HEAVY : PEN_MEDIUM
	special_integrity_factor = wave_number ? 1.5 : 1
	. = ..()

/datum/special_intent/ta_melee/greatsword/last_judgment/hit_target(mob/living/target)
	apply_generic_weapon_damage(target, wave_number == 1 ? dam : 85, "slash", BODY_ZONE_CHEST, BCLASS_CUT)

/datum/special_intent/ta_melee/greatsword/serpents_bind
	name = "Serpent's Bind"
	desc = "Принимает заметную защитную стойку на 3 секунды. Первое успешное парирование этим мечом позволяет контратаковать противника в пределах двух клеток, нарушая его защиту на 2 секунды. Собственная атака, смена хвата или выход из режима парирования прерывают стойку. Не гарантирует парирование."
	tile_coordinates = list()
	cooldown = 25 SECONDS
	stamcost = 20
	dam = 40

/datum/special_intent/ta_melee/greatsword/serpents_bind/check_reqs(mob/living/carbon/human/user, obj/item/I)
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

/datum/special_intent/ta_melee/greatsword/serpents_bind/on_create()
	. = ..()
	var/datum/status_effect/buff/ta_serpents_bind/guard = howner.apply_status_effect(/datum/status_effect/buff/ta_serpents_bind, src)
	if(guard && !QDELETED(guard))
		howner.visible_message(span_warning("[howner] readies [howner.p_their()] blade for a counterattack!"), span_notice("I ready my blade to answer the next attack."))
		playsound(howner, 'sound/combat/clash_initiate.ogg', 100, TRUE)

/datum/special_intent/ta_melee/greatsword/serpents_bind/_manage_grid()
	return

/datum/special_intent/ta_melee/greatsword/serpents_bind/npc_use_chance(mob/living/user, atom/target)
	if(user.d_intent != INTENT_PARRY || !isliving(target) || get_dist(user, target) > 2)
		return 0
	return 20

/datum/special_intent/ta_melee/greatsword/serpents_bind/proc/riposte(mob/living/defender, mob/living/attacker)
	if(QDELETED(defender) || defender != howner)
		return
	var/datum/status_effect/buff/ta_serpents_bind/guard = defender.has_status_effect(/datum/status_effect/buff/ta_serpents_bind)
	if(!guard || QDELETED(guard) || guard.special != src)
		return
	if(world.time >= guard.duration || !guard.can_hold())
		qdel(guard)
		return
	qdel(guard)
	if(!ta_melee_valid_target(attacker) || !ta_melee_reachable(get_turf(attacker)))
		return
	addtimer(CALLBACK(src, PROC_REF(execute_riposte), defender, attacker), 0)

/datum/special_intent/ta_melee/greatsword/serpents_bind/proc/execute_riposte(mob/living/defender, mob/living/attacker)
	if(cancelled || defender != howner || !ta_melee_ready(defender, iparent))
		return
	if(!ta_melee_valid_target(attacker) || !ta_melee_reachable(get_turf(attacker)))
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
	var/datum/special_intent/ta_melee/greatsword/serpents_bind/special
	var/obj/item/rogueweapon/weapon

/datum/status_effect/buff/ta_serpents_bind/on_creation(mob/living/new_owner, datum/special_intent/ta_melee/greatsword/serpents_bind/source)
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
	if(!owner.cmode || owner.d_intent != INTENT_PARRY || !owner.canparry || !special.ta_melee_ready(owner, weapon))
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
