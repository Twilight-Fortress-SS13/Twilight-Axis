/obj/item/rogueweapon/sword/sabre/moonblade
	name = "Moonblade"
	desc = "A relic from the Holy See's own vaults, this blessed silver sabre bears the crescent seal of Noc, the Nite-Scholar.<br>Only in the hands of one who has taken the Oath do the runes along its edge kindle with cold blue moonlight."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/martyrruneblade.dmi'
	icon_state = "martyrruneblade"
	item_state = "martyrruneblade"
	light_system = MOVABLE_LIGHT
	light_on = FALSE
	light_color = "#4285ff"
	light_power = 2
	light_outer_range = 3
	gripsprite = TRUE
	bigboy = TRUE
	dropshrink = 0.6
	pixel_x = -16
	pixel_y = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	// Decaritterschwerte combat stats with Martyr relic durability.
	force = 25
	force_wielded = 28
	max_integrity = 9999
	max_blade_int = 200
	minstr = 7
	wdefense = 4
	wbalance = WBALANCE_NORMAL
	is_important = TRUE
	is_silver = TRUE
	smeltresult = null
	possible_item_intents = list(/datum/intent/sword/cut/sabre, /datum/intent/sword/cut/sabre/heavy, /datum/intent/sword/thrust/sabre, /datum/intent/sword/strike, /datum/intent/arc/moonblade)
	gripped_intents = list(/datum/intent/sword/cut/sabre, /datum/intent/sword/cut/sabre/heavy, /datum/intent/sword/thrust/sabre, /datum/intent/sword/strike, /datum/intent/arc/moonblade)
	special = /datum/special_intent/martyr_moonblade

/obj/item/rogueweapon/sword/sabre/moonblade/getonmobprop(tag)
	if(tag != "wielded")
		return ..()
	// Both two-handed sprites point right in the DMI. Raise the tip above the grip.
	return list(
		"shrink" = 0.5,
		"sx" = 8, "sy" = 4, "nx" = -7, "ny" = 4,
		"wx" = -10, "wy" = 4, "ex" = 11, "ey" = 4,
		"northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0,
		"nturn" = 55, "sturn" = -55, "wturn" = 45, "eturn" = -45,
		"nflip" = WEST, "sflip" = 0, "wflip" = WEST, "eflip" = 0,
	)

/datum/intent/arc/moonblade
	desc = "Fire a single shot over intervening creatures. Oath beams strike everyone in their path."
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
	desc = "Выпускает священную аркану собранную в клинке во врага. При клятве в клинке собирается больше арканы, выстреливая луч, что поражает всё на своём пути."
	use_clickloc = TRUE
	range = 10
	stamcost = 25
	cooldown = 20 SECONDS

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
	if(relic?.is_active)
		INVOKE_ASYNC(src, PROC_REF(channel_beam), howner, click_loc)
		return

	var/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/shot = new(get_turf(howner))
	shot.firer = howner
	shot.fired_from = iparent
	shot.aim_peak = ACC_RANGED_BASE + max(1, howner.STAPER - 9) * ACC_RANGED_PER_SKILL
	shot.def_zone = howner.zone_selected
	shot.arcshot = arc
	if(howner.buckled)
		shot.max_range = max(ceil(shot.max_range / 2), 2)
	shot.range = CEILING(get_dist_euclidian(howner, click_loc), 1)
	shot.preparePixelProjectile(click_loc, howner)
	playsound(howner, 'sound/magic/teleport_diss.ogg', 75, TRUE)
	shot.fire()

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade
	name = "moonlight"
	// Barker with a standard lead sphere. Only the primary hit scales with damfactor.
	damage = 120 * 0.7
	secondary_damage = 30
	secondary_damage_type = BURN
	max_range = 3
	ammo_type = null
	embedchance = 0
	can_hit_turfs = TRUE
	light_color = "#abbdff"
	light_outer_range = 2
	light_power = 2

// Special aims at a turf. Resolve its occupant first so ARC gets a direct hit too.
/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/select_target(turf/T, atom/target)
	if(T == original && target == T)
		for(var/mob/living/victim in T)
			if(can_hit_target(victim, permutated, TRUE, TRUE))
				return victim.lowest_buckled_mob()
	return ..()

/obj/projectile/bullet/twilight_lead/twilight_runelock/blessed/moonblade/on_hit(atom/target, blocked = FALSE)
	. = ..()
	// Runelock silver normally requires a firearm. Only the struck mob is affected.
	if(isliving(target) && HAS_TRAIT(target, TRAIT_SILVER_WEAK))
		var/mob/living/victim = target
		victim.adjust_fire_stacks(3, /datum/status_effect/fire_handler/fire_stacks/sunder/blessed)
		victim.ignite_mob()

/datum/special_intent/martyr_moonblade/proc/channel_beam(mob/living/caster, turf/target)
	var/datum/action/cooldown/spell/obelisk_beam/beam_type = /datum/action/cooldown/spell/obelisk_beam
	caster.face_atom(target)
	caster.visible_message(span_warning("[caster]'s blade gathers a blinding shaft of moonlight!"))
	if(!do_after(caster, initial(beam_type.charge_duration), target = caster) || QDELETED(iparent) || caster.get_active_held_item() != iparent)
		return
	var/datum/component/martyrweapon/relic = iparent.GetComponent(/datum/component/martyrweapon)
	if(!relic?.is_active)
		return
	var/list/segments = list()
	var/beam_range = initial(beam_type.beam_range)
	if(relic.has_combat_oath())
		fire_obelisk_beam(caster, beam_range, segments, /obj/effect/obeliskbeam/moonblade, 50)
	else
		fire_obelisk_beam(caster, beam_range, segments)
	if(!length(segments))
		return
	var/duration = initial(beam_type.beam_duration)
	for(var/obj/effect/obeliskbeam/segment in segments)
		QDEL_IN(segment, duration + 0.5 SECONDS)
	do_after(caster, duration, target = caster)
	for(var/obj/effect/obeliskbeam/segment in segments)
		segment.disperse()

/obj/effect/obeliskbeam/moonblade/damage(mob/living/hit_mob)
	hit_mob.apply_damage(30, BURN)
