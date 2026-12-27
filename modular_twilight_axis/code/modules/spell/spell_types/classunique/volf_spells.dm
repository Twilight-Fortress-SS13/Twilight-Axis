/datum/action/cooldown/spell/volf
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	primary_resource_type = SPELL_COST_STAMINA
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	sound = null
	charge_required = FALSE
	hide_charge_effect = TRUE
	has_visual_effects = FALSE
	ignore_combat_tag = TRUE
	self_cast_possible = FALSE

/datum/action/cooldown/spell/volf/can_cast_spell(feedback = TRUE)
	if(!..())
		return FALSE
	var/mob/living/caster = owner
	if(!istype(caster) || !isturf(caster.loc) || caster.buckled)
		return FALSE
	return TRUE

/datum/action/cooldown/spell/volf/sight
	name = "Sight"
	desc = "Hold your breath and listen for a single heartbeat. One pulse briefly shows the silhouettes of the living up to 7 paces away, even through walls. Those who sneak or hide behind invisibility stay unseen. Moving, attacking, casting, taking damage or entering Combat Mode breaks your focus."
	fluff_desc = "A volf does not rush the fold. It lies in the grass until it has counted every sheep, every dog and every shepherd. The first Rune Volfs were taught the same patience, kneeling outside heretic doors through the nite with this rune cut into their palms, and none were allowed to draw steel until they could say how many were breathing inside."
	button_icon_state = "sight"
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_cost = 10
	cooldown_time = 0.5 SECONDS

/datum/action/cooldown/spell/volf/sight/cast(atom/cast_on)
	var/mob/living/caster = owner
	if(!caster.client || caster.client.eye != caster || caster.lying)
		return FALSE
	if(caster.cmode || HAS_TRAIT(caster, TRAIT_BLIND))
		return FALSE
	. = ..()
	if(!caster.apply_status_effect(/datum/status_effect/volf_sight))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/volf/sight/Remove(mob/living/remove_from)
	remove_from?.remove_status_effect(/datum/status_effect/volf_sight)
	return ..()

/datum/action/cooldown/spell/volf/step
	name = "Step"
	desc = "Stand still, then cross to an empty spot in sight up to 7 paces away without a word and with barely a sound. Cannot pass through walls, doors, bars or windows. Breaks sneaking."
	fluff_desc = "The invocation was the first thing the Order cut from this rune. Whispers carry in stone halls, and too many scouts had been hanged for a single word. What remains is slower than a Magos' Blink and asks for steady feet, but the sentry on the other side of the courtyard will never hear it."
	button_icon_state = "step"
	cast_range = 7
	charge_required = TRUE
	channel_cast = TRUE
	charge_time = CHARGETIME_BARRAGE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_MOVE
	primary_resource_cost = SPELLCOST_TELEPORT
	cooldown_time = 48 SECONDS

/datum/action/cooldown/spell/volf/step/cast(atom/cast_on)
	var/mob/living/caster = owner
	var/turf/start = caster.loc
	var/turf/destination = get_turf(cast_on)
	var/blocked_reason = arcyne_validate_blink_dest(destination, caster)
	if(!blocked_reason)
		blocked_reason = arcyne_validate_blink_path(start, destination)
	if(!blocked_reason && (destination.is_blocked_turf() || !(destination in view(cast_range, start))))
		blocked_reason = "I need an empty tile in sight."
	if(!blocked_reason && (length(caster.grabbedby) || caster.lying))
		blocked_reason = "I need to stand free."
	if(blocked_reason)
		to_chat(caster, span_warning(blocked_reason))
		return FALSE
	if(!do_teleport(caster, destination, no_effects = TRUE, channel = TELEPORT_CHANNEL_MAGIC))
		return FALSE

	. = ..()
	new /obj/effect/temp_visual/blink/shadowstep/volf/step(start)
	new /obj/effect/temp_visual/blink/shadowstep/volf/step(destination)
	playsound(start, 'sound/magic/shadowstep.ogg', 8, TRUE, -5)
	return TRUE

/obj/effect/temp_visual/blink/shadowstep/volf/step
	duration = 1 SECONDS
	light_outer_range = 0

/datum/status_effect/volf_sight
	id = "volf_sight"
	duration = 1.5 SECONDS
	tick_interval = 0.3 SECONDS
	alert_type = null
	on_remove_on_mob_delete = TRUE

	var/sight_range = 7
	var/client/viewer
	var/list/markers = list()

/datum/status_effect/volf_sight/on_apply()
	viewer = owner.client
	if(!can_keep_sight())
		return FALSE
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_APPLY_DAMGE, PROC_REF(on_damage))
	var/list/interruptions = list(
		COMSIG_MOB_ITEM_ATTACK,
		COMSIG_MOB_ATTACK_RANGED,
		COMSIG_MOB_FIRED_GUN,
		COMSIG_MOB_KICK_ATTACK,
		COMSIG_MOB_STATCHANGE,
		COMSIG_MOB_LOGOUT,
		COMSIG_MOB_BEFORE_SPELL_CAST,
		COMSIG_MOVABLE_MOVED,
	)
	RegisterSignals(owner, interruptions, PROC_REF(end_sight))
	ADD_TRAIT(owner, TRAIT_VOLF, id)
	owner.update_sight()
	pulse()

/datum/status_effect/volf_sight/tick()
	if(!can_keep_sight())
		qdel(src)

/datum/status_effect/volf_sight/proc/on_damage(mob/living/source, damage)
	SIGNAL_HANDLER
	if(damage > 0)
		qdel(src)

/datum/status_effect/volf_sight/proc/end_sight()
	SIGNAL_HANDLER
	qdel(src)

/datum/status_effect/volf_sight/proc/can_keep_sight()
	if(!viewer || owner.client != viewer || viewer.eye != owner)
		return FALSE
	if(owner.cmode || owner.lying || HAS_TRAIT(owner, TRAIT_BLIND))
		return FALSE
	return isturf(owner.loc)

/datum/status_effect/volf_sight/proc/pulse()
	var/atom/movable/screen/fullscreen/volf/sight/vignette = owner.screens["volf"]
	if(istype(vignette))
		animate(vignette, alpha = 255, time = 0.3 SECONDS)
		animate(alpha = 0, time = 1.2 SECONDS)

	var/turf/origin = owner.loc
	for(var/turf/position as anything in find_living_tiles(origin))
		var/image/marker = image('modular_twilight_axis/icons/effects/effects.dmi', origin, "static", BLIND_LAYER + 0.1)
		marker.plane = FULLSCREEN_PLANE
		marker.alpha = 0
		marker.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
		marker.pixel_x = (position.x - origin.x) * world.icon_size
		marker.pixel_y = (position.y - origin.y) * world.icon_size
		markers += marker
		viewer.images += marker
		animate(marker, alpha = 230, time = 0.3 SECONDS)
		animate(alpha = 0, time = 1.2 SECONDS)

/datum/status_effect/volf_sight/proc/clear_markers()
	if(viewer)
		viewer.images -= markers
	markers.Cut()

/datum/status_effect/volf_sight/proc/find_living_tiles(turf/origin)
	var/list/occupied_tiles = list()
	for(var/mob/living/life in range(sight_range, origin))
		if(life == owner || life.stat == DEAD)
			continue
		if(life.invisibility > owner.see_invisible || is_hidden_from_sight(life))
			continue
		if(isturf(life.loc))
			occupied_tiles |= life.loc
	return occupied_tiles

/datum/status_effect/volf_sight/proc/is_hidden_from_sight(mob/living/life)
	if(life.rogue_sneaking || life.m_intent == MOVE_INTENT_SNEAK)
		return TRUE
	return life.mob_timers[MT_INVISIBILITY] > world.time

/datum/status_effect/volf_sight/on_remove()
	clear_markers()
	viewer = null
	REMOVE_TRAIT(owner, TRAIT_VOLF, id)
	owner.update_sight()
	return ..()

/datum/action/cooldown/spell/stasis
	name = "Stasis"
	desc = "Carve a rune into the moment and anchor yourself to where you stand. After 30 seconds you are dragged back to it, wherever you may be."
	fluff_desc = "Every hunter plans the way in. This rune was made for those who had no way out. It borrows from the Origin Magicks of Naledi, though no Vizier would put their name to so crude a copy: it mends no wounds and returns no blood, only the body. The Order asks for nothing more, since a corpse that comes home can still be searched for letters."
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	button_icon_state = "stasis"
	sound = 'sound/magic/timeforward.ogg'
	spell_color = GLOW_COLOR_HEX
	glow_intensity = GLOW_INTENSITY_LOW
	click_to_activate = TRUE
	self_cast_possible = TRUE
	cast_range = 3
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_UTILITY_BUFF
	invocations = list("Au Monde.")
	invocation_type = INVOCATION_WHISPER
	charge_required = TRUE
	weapon_cast_penalized = FALSE
	charge_time = CHARGETIME_MINOR
	hold_drain = 0
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_sound = 'sound/magic/chargingold.ogg'
	cooldown_time = 2 MINUTES
	associated_skill = /datum/skill/magic/arcane
	point_cost = 2
	spell_tier = 2
	spell_impact_intensity = SPELL_IMPACT_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/stasis/is_valid_target(atom/cast_on)
	. = ..()
	if(!.)
		return FALSE
	if(cast_on != owner)
		if(owner)
			owner.balloon_alert(owner, "Can't cast on others!")
		return FALSE
	return TRUE

/datum/action/cooldown/spell/stasis/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/target = cast_on
	if(!istype(target))
		return FALSE
	target.apply_status_effect(/datum/status_effect/buff/volf_stasis)
	playsound(target.loc, 'sound/magic/timeforward.ogg', 100, FALSE)
	target.balloon_alert_to_viewers("<font color='[GLOW_COLOR_HEX]'>rune anchored!")
	to_chat(target, span_notice("Rune anchors me to this place."))
	return TRUE

/atom/movable/screen/alert/status_effect/buff/volf_stasis
	name = "Stasis"
	desc = "My body is tethered to where the rune was carved. Soon it will drag me back."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "stasis"

#define VOLF_STASIS_FILTER "volf_stasis"

/datum/status_effect/buff/volf_stasis
	id = "volf_stasis"
	var/outline_colour = "#9c2a70"
	alert_type = /atom/movable/screen/alert/status_effect/buff/volf_stasis
	status_type = STATUS_EFFECT_UNIQUE
	duration = 30 SECONDS
	var/turf/origin

/datum/status_effect/buff/volf_stasis/on_creation(mob/living/new_owner)
	. = ..()
	origin = get_turf(new_owner)

/datum/status_effect/buff/volf_stasis/on_apply()
	. = ..()
	var/filter = owner.get_filter(VOLF_STASIS_FILTER)
	if(!filter)
		owner.add_filter(VOLF_STASIS_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 2))

	var/mutable_appearance/effect = mutable_appearance('icons/effects/effects.dmi', "curse", -JOYBRINGER_LAYER, alpha = 128)
	effect.appearance_flags = RESET_COLOR
	effect.blend_mode = BLEND_ADD
	effect.color = "#9c2a70"

	owner.overlays_standing[VOLF_STASIS_FILTER] = effect
	owner.apply_overlay(VOLF_STASIS_FILTER)

	owner.visible_message(span_warning("[owner]'s form turns hazy, as though caught between moments."), span_notice("Rune anchors me to this place."))

/datum/status_effect/buff/volf_stasis/on_remove()
	. = ..()
	if(owner && origin)
		do_teleport(owner, origin, no_effects = TRUE)
		playsound(owner.loc, 'sound/magic/timereverse.ogg', 100, FALSE)
		owner.balloon_alert_to_viewers("<font color='[GLOW_COLOR_HEX]'>snaps back!")
		owner.visible_message(span_warning("[owner] suddenly snaps back to an earlier position!"), span_notice("Rune pulls me back."))
	owner.remove_filter(VOLF_STASIS_FILTER)
	owner.remove_overlay(VOLF_STASIS_FILTER)

/datum/action/cooldown/spell/blink/shadowstep/volf
	name = "Blink"
	desc = "Whisper the rune's name and leap through shadow to a spot in sight up to 5 paces away. Cannot pass through walls, doors, bars or windows. Only works on the same plane as the caster."
	fluff_desc = "The Yogi of Naledi taught their disciples to trade places with their own shadow. Otavan runesmiths, who had little patience for meditation, burned the same lesson into flesh. It lacks the grace of the original, and those who have seen it up close speak of teeth before they speak of a man."
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	button_icon_state = "blink"
	invocations = list("Je Passerai.")
	phase = /obj/effect/temp_visual/blink/shadowstep/volf
	cooldown_time = 48 SECONDS
	sound = null

/obj/effect/temp_visual/blink/shadowstep/volf
	icon = 'modular_twilight_axis/icons/effects/effects.dmi'
	icon_state = "curse"
	light_color = COLOR_PALE_PURPLE_GRAY

/datum/action/cooldown/spell/volf/walk
	name = "Walk"
	desc = "Stand still for 5 seconds as you meld with the shadows, then emerge from a chosen spot 2 to 5 paces away. Closed doors will not stop you, but walls and barred windows will. Runes mark both ends of the passage, and sneaking muffles the sound."
	fluff_desc = "A locked door casts a shadow on both sides, and to the rune they are one and the same. Heretics learned to bar their cellars against the Inquisition, then to brick them up entirely. The wiser ones learned to watch the floor for a violet glow."
	button_icon_state = "walk"
	cast_range = 5
	allow_cross_z = TRUE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN
	primary_resource_cost = 20
	cooldown_time = 60 SECONDS

/datum/action/cooldown/spell/volf/walk/proc/is_path_clear(turf/start, turf/destination)
	var/turf/current = start
	if(start.z > destination.z)
		current = get_step_multiz(start, DOWN)
	else if(start.z < destination.z)
		current = get_step_multiz(start, UP)
	for(var/i in 0 to get_dist(start, destination))
		current = get_step(current, get_dir(current, destination))
		if(!current || current.density)
			return FALSE
		for(var/obj/structure/roguewindow/window in current)
			if(!window.climbable)
				return FALSE
	return TRUE

/datum/action/cooldown/spell/volf/walk/cast(atom/cast_on)
	var/mob/living/caster = owner
	var/turf/start = caster.loc
	var/turf/destination = get_turf(cast_on)
	if(istransparentturf(destination) || destination.density)
		to_chat(caster, span_warning("I cannot runewalk there!"))
		return FALSE
	if(get_dist(start, destination) < 2 && start.z == destination.z)
		to_chat(caster, span_warning("Too close!"))
		return FALSE
	if(!is_path_clear(start, destination))
		to_chat(caster, span_warning("The path is blocked!"))
		return FALSE

	var/volume = 100
	if(caster.m_intent == MOVE_INTENT_SNEAK)
		volume = 20
	to_chat(caster, span_info("I begin to meld with the shadows.."))
	playsound(destination, 'sound/magic/shadowstep_destination.ogg', volume, FALSE, 5)
	var/obj/effect/start_rune = new /obj/effect/temp_visual/blink/shadowstep/volf/walk(start)
	var/obj/effect/destination_rune = new /obj/effect/temp_visual/blink/shadowstep/volf/walk(destination)
	var/finished = do_after(caster, 5 SECONDS)
	qdel(start_rune)
	qdel(destination_rune)
	if(!finished || !do_teleport(caster, destination, no_effects = TRUE))
		return FALSE

	. = ..()
	log_admin("[key_name(caster)] used Walk from [AREACOORD(start)] to [AREACOORD(destination)]")
	playsound(start, 'sound/magic/shadowstep.ogg', volume, FALSE)
	playsound(destination, 'sound/magic/shadowstep.ogg', volume, FALSE)
	return TRUE

/obj/effect/temp_visual/blink/shadowstep/volf/walk
	duration = 6 SECONDS
	light_outer_range = 0

/datum/action/cooldown/spell/projectile/repel/volf
	name = "Repel"
	desc = "Shout the rune's demand and send forth a spectral hand that hurls a creature or loose item up to 7 paces away from you. If cast while in throw mode, it throws the object in your hand instead."
	fluff_desc = "'Laissez-moi entrer!' was the cry of the Order's breachers, who used this rune to clear the doorway of whoever was foolish enough to stand in it. The hand is said to be that of the first Rune Volf, lost to a heretic's axe and still eager to return the favour."
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/volfspells.dmi'
	button_icon_state = "repel"
	projectile_type = /obj/projectile/magic/repel/volf
	cast_range = 7
	cooldown_time = 30 SECONDS
	invocations = list("Laissez-moi entrer!")
	invocation_type = INVOCATION_SHOUT

/obj/projectile/magic/repel/volf
	name = "hand of repelling"
	icon = 'modular_twilight_axis/icons/effects/effects.dmi'
	icon_state = "cursehand0"
	range = 7

/obj/projectile/magic/repel/volf/on_hit(target, blocked = FALSE)
	var/atom/throw_target = get_edge_target_turf(firer, get_dir(firer, target))
	if(isliving(target))
		var/mob/living/L = target
		if(L.anti_magic_check() || !firer)
			L.visible_message(span_warning("[src] vanishes on contact with [target]!"))
			return BULLET_ACT_BLOCK
		if(blocked >= 100)
			return
		L.throw_at(throw_target, out_of_effective_range() ? 3 : 7, 4)
	else if(isitem(target))
		var/obj/item/I = target
		I.throw_at(throw_target, 7, 4)

/datum/action/cooldown/spell/volf/shroud
	name = "Shroud"
	desc = "Draw the dark around you while sneaking, turning invisible for 30 seconds. Your steps make no sound and your SPD rises by 5, but you cannot attack or shoot until it fades. Casting tears the shroud away early. Cannot be used in the light, or within a minute of taking damage."
	fluff_desc = "No blessing hides a Rune Volf. The shroud is stolen from the hour between Astrata's leaving and Noc's arrival, when neither of them is watching, and the priests of the Order have never forgiven its makers for it. Fresh blood spoils the rune, for the dusk will not cling to something that reeks of life."
	button_icon_state = "shroud"
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_cost = 30
	cooldown_time = 2 MINUTES

	var/last_damage_time = 0

/datum/action/cooldown/spell/volf/shroud/Grant(mob/grant_to)
	. = ..()
	if(owner)
		RegisterSignal(owner, COMSIG_MOB_APPLY_DAMGE, PROC_REF(on_damage), override = TRUE)

/datum/action/cooldown/spell/volf/shroud/Remove(mob/living/remove_from)
	if(remove_from)
		UnregisterSignal(remove_from, COMSIG_MOB_APPLY_DAMGE)
	return ..()

/datum/action/cooldown/spell/volf/shroud/proc/on_damage(datum/source, damage)
	SIGNAL_HANDLER
	if(damage > 0)
		last_damage_time = world.time

/datum/action/cooldown/spell/volf/shroud/can_cast_spell(feedback = TRUE)
	if(!..())
		return FALSE
	if(last_damage_time && world.time < last_damage_time + 60 SECONDS)
		if(feedback)
			to_chat(owner, span_warning("I was hurt too recently to turn invisible."))
		return FALSE
	return TRUE

/datum/action/cooldown/spell/volf/shroud/cast(atom/cast_on)
	var/mob/living/caster = owner
	var/turf/cover = caster.loc
	if(caster.m_intent != MOVE_INTENT_SNEAK)
		to_chat(caster, span_warning("I need to be sneaking to turn invisible."))
		return FALSE
	if(cover.get_lumcount() >= 0.25)
		to_chat(caster, span_warning("It is too bright here."))
		return FALSE
	. = ..()
	caster.visible_message(span_warning("[caster] starts to fade into thin air!"), span_notice("I start to become invisible!"))
	caster.apply_status_effect(/datum/status_effect/buff/volf_shroud)
	animate(caster, alpha = 0, time = 1 SECONDS, easing = EASE_IN)
	caster.mob_timers[MT_INVISIBILITY] = world.time + 30 SECONDS
	addtimer(CALLBACK(caster, TYPE_PROC_REF(/mob/living, update_sneak_invis), TRUE), 30 SECONDS)
	return TRUE

/datum/status_effect/buff/volf_shroud
	id = "volf_shroud"
	alert_type = /atom/movable/screen/alert/status_effect/buff/volf_shroud
	duration = 30 SECONDS
	effectedstats = list(STATKEY_SPD = 5)

/atom/movable/screen/alert/status_effect/buff/volf_shroud
	name = "Shroud"
	desc = "Dusk clings to me. I am unseen, and my steps make no sound."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "shroud"

/datum/status_effect/buff/volf_shroud/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_BREAK_SNEAK, PROC_REF(on_break_sneak))
	ADD_TRAIT(owner, TRAIT_VOLF, id)
	ADD_TRAIT(owner, TRAIT_SILENT_FOOTSTEPS, id)
	ADD_TRAIT(owner, TRAIT_LIGHT_STEP, id)
	ADD_TRAIT(owner, TRAIT_PACIFISM, id)
	owner.update_sight()

/datum/status_effect/buff/volf_shroud/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_MOB_BREAK_SNEAK)
	REMOVE_TRAIT(owner, TRAIT_VOLF, id)
	REMOVE_TRAIT(owner, TRAIT_SILENT_FOOTSTEPS, id)
	REMOVE_TRAIT(owner, TRAIT_LIGHT_STEP, id)
	REMOVE_TRAIT(owner, TRAIT_PACIFISM, id)
	owner.update_sight()
	owner.visible_message(span_warning("[owner] fades back into view."), span_notice("I become visible again."))

/datum/status_effect/buff/volf_shroud/proc/on_break_sneak()
	SIGNAL_HANDLER
	qdel(src)

/atom/movable/screen/fullscreen/volf
	icon = 'modular_twilight_axis/icons/mob/screen_full.dmi'
	icon_state = "curse1"
	layer = BLIND_LAYER

/atom/movable/screen/fullscreen/volf/lenses
	icon_state = "volf_lenses"

/atom/movable/screen/fullscreen/volf/sight
	icon_state = "volf_sight"
	alpha = 0

/mob/living/carbon/proc/update_volf_overlay()
	if(!HAS_TRAIT(src, TRAIT_VOLF))
		clear_fullscreen("volf")
		return
	var/overlay_type = /atom/movable/screen/fullscreen/volf/lenses
	if(HAS_TRAIT_FROM(src, TRAIT_VOLF, "volf_shroud"))
		overlay_type = /atom/movable/screen/fullscreen/volf
	else if(HAS_TRAIT_FROM(src, TRAIT_VOLF, "volf_sight"))
		overlay_type = /atom/movable/screen/fullscreen/volf/sight
	overlay_fullscreen("volf", overlay_type)

/datum/client_colour/volf
	colour = list(rgb(105, 36, 100), rgb(134, 72, 126), rgb(16, 16, 16), rgb(0, 0, 0))
	priority = 1
