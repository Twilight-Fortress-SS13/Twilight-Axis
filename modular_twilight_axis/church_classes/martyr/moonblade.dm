/obj/item/rogueweapon/sword/sabre/moonblade
	name = "Moonblade"
	desc = "Noc's silver sabre. Its edge gathers moonlight, releasing it in a burst or, under the Oath of Vengeance, a searing beam."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/martyrruneblade.dmi'
	icon_state = "martyrruneblade"
	item_state = "martyrruneblade"
	gripsprite = TRUE
	bigboy = TRUE
	dropshrink = 0.6
	pixel_x = -16
	pixel_y = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	force = 22
	force_wielded = 26
	max_integrity = 9999
	is_important = TRUE
	is_silver = TRUE
	smeltresult = null
	possible_item_intents = list(/datum/intent/sword/cut/sabre, /datum/intent/sword/cut/sabre/heavy, /datum/intent/sword/thrust/sabre, /datum/intent/sword/strike, /datum/intent/arc/moonblade)
	gripped_intents = list(/datum/intent/sword/cut/sabre, /datum/intent/sword/cut/sabre/heavy, /datum/intent/sword/thrust/sabre, /datum/intent/sword/strike, /datum/intent/arc/moonblade)
	special = /datum/special_intent/martyr_moonblade

/datum/intent/arc/moonblade
	desc = "Use Special to fire above intervening creatures. The impact area still harms allies."
	needs_loaded_launcher = FALSE

/obj/item/rogueweapon/sword/sabre/moonblade/ComponentInitialize()
	AddComponent(/datum/component/silverbless, pre_blessed = BLESSING_TENNITE, silver_type = SILVER_TENNITE)

/obj/item/rogueweapon/sword/sabre/moonblade/Initialize(mapload)
	. = ..()
	if(SSroguemachine.martyrweapon)
		return INITIALIZE_HINT_QDEL
	SSroguemachine.martyrweapon = src
	AddComponent(/datum/component/martyrweapon, possible_item_intents, gripped_intents, 16, 20)

/obj/item/rogueweapon/sword/sabre/moonblade/attack_hand(mob/user)
	if(can_pick_up_martyr_blade(user))
		return ..()
	return FALSE

/obj/item/rogueweapon/sword/sabre/moonblade/proc/anti_stall()
	visible_message(span_notice("[src] dissolves into moonlight."))
	qdel(src)

/obj/item/rogueweapon/sword/sabre/moonblade/Destroy()
	if(SSroguemachine.martyrweapon == src)
		SSroguemachine.martyrweapon = null
	return ..()

/datum/special_intent/martyr_moonblade
	name = "Noc's Judgement"
	desc = "Лунная пуля взрывается в радиусе одной клетки. Под клятвой мести клинок испускает луч. ARC позволяет стрелять поверх союзников до выбранной клетки."
	use_clickloc = TRUE
	range = 10
	stamcost = 25
	cooldown = 10 SECONDS

/datum/special_intent/martyr_moonblade/check_range(atom/source, atom/target)
	if(!get_turf(target) || get_turf(source) == get_turf(target))
		return FALSE
	return ..()

// The projectile or beam handles collisions instead of a stationary attack grid.
/datum/special_intent/martyr_moonblade/_create_grid()
	return

/datum/special_intent/martyr_moonblade/on_create()
	. = ..()
	var/datum/component/martyrweapon/relic = iparent.GetComponent(/datum/component/martyrweapon)
	// Middle-click sets used_intent to Special. Read the selected weapon intent instead.
	var/arc = howner.a_intent?.arc_check()
	howner.say("Нок, порази Предателя твоего!")
	if(relic?.has_combat_oath())
		INVOKE_ASYNC(src, PROC_REF(channel_beam), howner, click_loc, arc)
		return

	var/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/shot = new(get_turf(howner))
	shot.firer = howner
	shot.fired_from = iparent
	shot.aim_peak = ACC_RANGED_BASE + max(1, howner.STAPER - 9) * ACC_RANGED_PER_SKILL
	shot.def_zone = howner.zone_selected
	shot.arcshot = arc
	shot.range = CEILING(get_dist_euclidian(howner, click_loc), 1)
	shot.preparePixelProjectile(click_loc, howner)
	playsound(howner, 'sound/magic/teleport_diss.ogg', 75, TRUE)
	shot.fire()

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade
	name = "moonlight"
	// Blessed runed sphere (100) with Doomsdae's 1.2 damage multiplier.
	damage = 120
	ammo_type = null
	embedchance = 0
	can_hit_turfs = TRUE
	light_color = "#abbdff"
	light_outer_range = 2
	light_power = 2
	var/detonated = FALSE

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/get_blast_radius()
	return 1

// Special aims at a turf. Resolve its occupant first so ARC gets a direct hit too.
/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/select_target(turf/T, atom/target)
	if(T == original && target == T)
		for(var/mob/living/victim in T)
			if(can_hit_target(victim, permutated, TRUE, TRUE))
				return victim.lowest_buckled_mob()
	return ..()

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/on_hit(atom/target, blocked = FALSE)
	. = ..()
	detonate(get_turf(target), target)

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/on_range()
	var/turf/impact = get_turf(src)
	Bump(impact)
	if(!QDELETED(src))
		detonate(impact)
		qdel(src)

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/proc/detonate(turf/impact, atom/direct_hit)
	if(detonated || !impact)
		return
	detonated = TRUE
	playsound(impact, 'sound/magic/cosmic_expansion.ogg', 70, TRUE)
	for(var/turf/T in range(get_blast_radius(), impact))
		if(T.density || (T != impact && !impact.Adjacent(T)))
			continue
		new /obj/effect/temp_visual/moonburst(T)
		for(var/mob/living/victim in T)
			if(victim == firer)
				continue
			if(victim != direct_hit)
				var/armor = victim.run_armor_check(BODY_ZONE_CHEST, flag, damage = damage * 0.5)
				victim.apply_damage(damage * 0.5, BURN, BODY_ZONE_CHEST, armor)
			// Firearm silver checks require a gun as fired_from.
			if(HAS_TRAIT(victim, TRAIT_SILVER_WEAK))
				victim.adjust_fire_stacks(3, /datum/status_effect/fire_handler/fire_stacks/sunder/blessed)
				victim.ignite_mob()

/obj/effect/temp_visual/moonburst
	icon = 'icons/effects/effects.dmi'
	icon_state = "strike"
	color = "#abbdff"
	duration = 0.5 SECONDS

/datum/special_intent/martyr_moonblade/proc/channel_beam(mob/living/caster, turf/target, arc)
	caster.visible_message(span_warning("[caster]'s blade gathers a blinding shaft of moonlight!"))
	if(!do_after(caster, 1 SECONDS, target = caster) || QDELETED(iparent) || caster.get_active_held_item() != iparent)
		return
	var/datum/component/martyrweapon/relic = iparent.GetComponent(/datum/component/martyrweapon)
	if(!relic?.has_combat_oath())
		return
	var/turf/start = get_turf(caster)
	var/list/path = get_line(start, target) - start
	var/remaining = range - CEILING(get_dist_euclidian(start, target), 1)
	if(remaining > 0)
		var/turf/end = get_turf_in_angle(Get_Angle(start, target), target, remaining)
		if(end)
			path |= get_line(target, end)
	var/list/segments = list()
	playsound(caster, 'sound/magic/obeliskbeam.ogg', 150, FALSE, 0, 3)
	for(var/turf/T in path)
		if(T.opacity)
			break
		var/blocked = FALSE
		for(var/obj/O in T)
			if(O.opacity)
				blocked = TRUE
				break
		if(blocked)
			break
		if(arc && T != target)
			continue
		arc = FALSE
		var/obj/effect/obeliskbeam/moonblade/segment = new(T)
		segment.dir = get_dir(start, target)
		segment.assign_creator(caster)
		QDEL_IN(segment, 5.5 SECONDS)
		segments += segment
		for(var/mob/living/victim in T)
			if(victim != caster)
				victim.apply_damage(50, BURN)
	if(!length(segments))
		return
	var/obj/effect/obeliskbeam/first = segments[1]
	var/obj/effect/obeliskbeam/last = segments[length(segments)]
	first.icon_state = "obeliskbeam_start"
	last.icon_state = "obeliskbeam_end"
	do_after(caster, 5 SECONDS, target = caster)
	for(var/obj/effect/obeliskbeam/segment in segments)
		segment.disperse()

/obj/effect/obeliskbeam/moonblade/damage(mob/living/hit_mob)
	hit_mob.apply_damage(30, BURN)
