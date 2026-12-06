//скелет стрелы
/obj/item/ammo_casing/caseless/rogue/arrow/arcane
	name = "arcane arrow"
	desc = "An arrow woven from raw arcyne energy. It crumbles once pulled from a wound."
	icon_state = "bronzearrow"
	projectile_type = /obj/projectile/bullet/reusable/arrow/arcane
	max_integrity = 8
	var/was_embedded = FALSE

/obj/item/ammo_casing/caseless/rogue/arrow/arcane/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/conjured_item, null, FALSE, null, null)

/obj/item/ammo_casing/caseless/rogue/arrow/arcane/Moved()
	. = ..()
	if(QDELETED(src))
		return
	if(is_embedded)
		was_embedded = TRUE
	else if(was_embedded)
		crumble()

/obj/item/ammo_casing/caseless/rogue/arrow/arcane/proc/crumble()
	if(QDELETED(src))
		return
	visible_message(span_warning("[src] crumbles into arcyne dust!"))
	qdel(src)

/obj/projectile/bullet/reusable/arrow/arcane
	name = "arcane arrow"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane
	icon_state = "arrow_proj"
	damage = 50
	armor_penetration = PEN_NONE
	embedchance = 70
	speed = 0.15

//пробивная
/obj/item/ammo_casing/caseless/rogue/arrow/arcane/piercing
	name = "arcane arrow of true piercing"
	icon_state = "blacksteelarrow"
	desc = "An arrow of arcyne energy that ignores armor entirely and always lodges in the flesh."
	projectile_type = /obj/projectile/bullet/reusable/arrow/arcane/piercing

/obj/projectile/bullet/reusable/arrow/arcane/piercing
	name = "arcane arrow of true piercing"
	icon_state = "blacksteelarrow_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane/piercing
	damage = 40
	nodamage = TRUE
	embedchance = 0

/obj/projectile/bullet/reusable/arrow/arcane/piercing/on_hit(atom/target, blocked = FALSE)
	. = ..()
	if(!isliving(target))
		return
	var/mob/living/L = target
	if(L.anti_magic_check())
		visible_message(span_warning("[src] shatters harmlessly against [target]!"))
		playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
		QDEL_NULL(dropped)
		return BULLET_ACT_BLOCK

	L.apply_damage(damage, BRUTE, def_zone, 0)

	var/embedded = FALSE
	if(iscarbon(L))
		var/mob/living/carbon/C = L
		var/obj/item/bodypart/BP = C.get_bodypart(check_zone(def_zone))
		if(BP)
			BP.bodypart_attacked_by(woundclass, damage, zone_precise = def_zone, crit_message = TRUE, weapon = src)
			if(dropped && BP.add_embedded_object(dropped, FALSE, TRUE, TRUE))
				embedded = TRUE
				dropped = null
	if(!embedded)
		QDEL_NULL(dropped)

//бола
/obj/item/ammo_casing/caseless/rogue/arrow/arcane/slowing
	name = "arcane bola"
	icon_state = "arrow_kinetic"
	desc = "An arrow of arcyne energy that deals no harm, but binds the legs of whoever it strikes."
	projectile_type = /obj/projectile/bullet/reusable/arrow/arcane/slowing

/obj/projectile/bullet/reusable/arrow/arcane/slowing
	name = "arcane bola"
	icon_state = "arrowkinetic_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane/slowing
	damage = 0
	nodamage = TRUE
	embedchance = 0
	trains_ranged_skill = FALSE

/obj/projectile/bullet/reusable/arrow/arcane/slowing/handle_drop()
	return

/obj/projectile/bullet/reusable/arrow/arcane/slowing/on_hit(atom/target, blocked = FALSE)
	. = ..()
	QDEL_NULL(dropped)
	if(!isliving(target))
		return
	var/mob/living/L = target
	if(L.anti_magic_check())
		visible_message(span_warning("[src] shatters harmlessly against [target]!"))
		playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
		return BULLET_ACT_BLOCK
	L.apply_status_effect(/datum/status_effect/debuff/arcane_snare)
	to_chat(L, span_warning("Arcyne bindings coil around my legs!"))

/atom/movable/screen/alert/status_effect/debuff/arcane_snare
	name = "Arcane Snare"
	desc = "Arcyne bindings hold my legs. I am slower and cannot run."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "bola"

/datum/status_effect/debuff/arcane_snare
	id = "arcane_snare"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/arcane_snare
	effectedstats = list(STATKEY_SPD = -3)
	duration = 30 SECONDS

/datum/status_effect/debuff/arcane_snare/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_NORUN, id)

/datum/status_effect/debuff/arcane_snare/on_remove()
	REMOVE_TRAIT(owner, TRAIT_NORUN, id)
	return ..()

/datum/action/cooldown/spell/arcane_arrow_summon
	name = "Conjure Arcane Arrow"
	desc = "Conjure an arcane arrow into your hand. The previous one vanishes."
	button_icon = 'icons/mob/actions/mage_conjure.dmi'
	button_icon_state = "aetherknife"
	sound = 'sound/magic/whiteflame.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 120 SECONDS
	associated_skill = /datum/skill/magic/arcane
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN
	var/arrow_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane
	var/obj/item/conjured_arrow = null
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'

/datum/action/cooldown/spell/arcane_arrow_summon/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	if(conjured_arrow && !QDELETED(conjured_arrow))
		qdel(conjured_arrow)
	var/obj/item/A = new arrow_type(user.drop_location())
	A.AddComponent(/datum/component/conjured_item, null, FALSE, user, src)
	user.put_in_hands(A)
	conjured_arrow = A
	return TRUE

/datum/action/cooldown/spell/arcane_arrow_summon/Destroy()
	if(conjured_arrow && !QDELETED(conjured_arrow))
		conjured_arrow.visible_message(span_warning("[conjured_arrow] disintegrates into glittering motes!"))
		qdel(conjured_arrow)
	conjured_arrow = null
	return ..()

/datum/action/cooldown/spell/arcane_arrow_summon/piercing
	name = "Conjure Arrow of True Piercing"
	desc = "Conjure an arrow that ignores armor entirely and always lodges in the target."
	arrow_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane/piercing
	button_icon_state = "pierc"

/datum/action/cooldown/spell/arcane_arrow_summon/slowing
	name = "Conjure Bola Arrow"
	desc = "Conjure an arrow that deals no damage, but slows the target and keeps them from running for 30 seconds."
	arrow_type = /obj/item/ammo_casing/caseless/rogue/arrow/arcane/slowing
	button_icon_state = "bola"

//заполнение колчана
/datum/action/cooldown/spell/arcane_quiver_fill
	name = "Arcane Quiver"
	desc = "Hold a quiver in your hand. After a moment, it fills with arcane arrows."
	button_icon = 'icons/mob/actions/mage_conjure.dmi'
	button_icon_state = "aetherknife"
	sound = 'sound/magic/whiteflame.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_UTILITY_BUFF
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 360 SECONDS
	associated_skill = /datum/skill/magic/arcane
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN
	var/fill_time = 10 SECONDS
	button_icon_state = "quiver"
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'

/datum/action/cooldown/spell/arcane_quiver_fill/proc/find_quiver(mob/living/user)
	for(var/obj/item/I in user.held_items)
		if(istype(I, /obj/item/quiver))
			return I
	return null

/datum/action/cooldown/spell/arcane_quiver_fill/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	var/obj/item/quiver/Q = find_quiver(user)
	if(!Q)
		to_chat(user, span_warning("I need to hold a quiver in my hand."))
		return FALSE
	if(!ispath(/obj/item/ammo_casing/caseless/rogue/arrow/arcane, Q.allowed_ammo_type))
		to_chat(user, span_warning("[Q] cannot hold arrows."))
		return FALSE
	user.visible_message(span_notice("[user] begins to weave arcyne arrows into [Q]..."), span_notice("I begin to weave arcyne arrows into [Q]..."))
	if(!do_after(user, fill_time, target = user))
		return FALSE
	if(QDELETED(Q) || !(Q in user.held_items))
		to_chat(user, span_warning("I lost hold of the quiver."))
		return FALSE
	var/guard = 0
	while(Q.get_current_weight() < Q.max_storage && guard < 100)
		guard++
		var/obj/item/ammo_casing/caseless/rogue/arrow/arcane/A = new(Q)
		Q.arrows += A
	Q.update_icon()
	to_chat(user, span_notice("[Q] fills with arcane arrows."))
	return TRUE

//тройной выстрел
/datum/action/cooldown/spell/arrowrain
	name = "Arrow Rain"
	desc = "For 30 seconds, every shot from your bow looses three arrows at once."
	button_icon = 'icons/mob/actions/mage_conjure.dmi'
	button_icon_state = "aetherknife"
	sound = 'sound/magic/whiteflame.ogg'
	spell_color = GLOW_COLOR_ARCANE
	glow_intensity = GLOW_INTENSITY_LOW
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_UTILITY_BUFF
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 240 SECONDS
	associated_skill = /datum/skill/magic/arcane
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN
	button_icon_state = "arrowrain"
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'

/datum/action/cooldown/spell/arrowrain/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	user.apply_status_effect(/datum/status_effect/buff/arrowrain)
	to_chat(user, span_notice("Arcyne energy gathers around my bow."))
	return TRUE

/atom/movable/screen/alert/status_effect/buff/arrowrain
	name = "Arrow Rain"
	desc = "My bow looses three arrows at once."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "arrowrain"

/datum/status_effect/buff/arrowrain
	id = "arrowrain"
	alert_type = /atom/movable/screen/alert/status_effect/buff/arrowrain
	duration = 30 SECONDS
	var/spread_angle = 5

/datum/status_effect/buff/arrowrain/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_FIRED_GUN, PROC_REF(on_fire))

/datum/status_effect/buff/arrowrain/on_remove()
	UnregisterSignal(owner, COMSIG_MOB_FIRED_GUN)
	return ..()

/datum/status_effect/buff/arrowrain/proc/on_fire(datum/source, obj/item/gun/gun, atom/target, params, zone_override)
	SIGNAL_HANDLER
	if(!istype(gun, /obj/item/gun/ballistic/revolver/grenadelauncher/bow))
		return
	if(!gun.chambered)
		return
	var/mob/living/user = owner
	addtimer(CALLBACK(src, PROC_REF(fire_extra), user, gun, target, params, zone_override, -spread_angle), 1)
	addtimer(CALLBACK(src, PROC_REF(fire_extra), user, gun, target, params, zone_override, spread_angle), 1)

/datum/status_effect/buff/arrowrain/proc/fire_extra(mob/living/user, obj/item/gun/gun, atom/target, params, zone_override, spread)
	if(QDELETED(user) || QDELETED(target) || QDELETED(gun))
		return
	var/obj/item/ammo_casing/caseless/rogue/arrow/arcane/C = new(null)
	C.fire_casing(target, user, params, 0, FALSE, zone_override, spread, gun)
	QDEL_IN(C, 5 SECONDS)

//приемы у дуалиста
/datum/action/cooldown/spell/weapon_technique
	name = "Weapon Technique"
	desc = ""
	button_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'
	background_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/azuremekr.dmi'
	sound = null
	click_to_activate = FALSE
	has_visual_effects = FALSE
	self_cast_possible = TRUE
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_MINOR_PROJECTILE
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 15 SECONDS
	spell_requirements = SPELL_REQUIRES_HUMAN
	var/required_weapon = /obj/item/rogueweapon
	var/required_weapon_name = "weapon"

/datum/action/cooldown/spell/weapon_technique/proc/get_held_weapon(mob/living/user)
	for(var/obj/item/I in user.held_items)
		if(istype(I, required_weapon))
			return I
	return null

/datum/action/cooldown/spell/weapon_technique/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/user = owner
	if(!istype(user) || !get_held_weapon(user))
		if(feedback)
			owner.balloon_alert(owner, "Need a [required_weapon_name] in hand!")
		return FALSE
	return TRUE

/datum/action/cooldown/spell/weapon_technique/proc/get_front_turfs(mob/living/user)
	var/turf/center = get_step(user, user.dir)
	if(!center)
		return list()
	return list(center, get_step(center, turn(user.dir, 90)), get_step(center, turn(user.dir, -90)))

//dazed
/datum/action/cooldown/spell/weapon_technique/spear_sweep
	name = "Spear Sweep"
	button_icon_state = "sweep"
	desc = "Sweep your spear across the three tiles in front of you. Anyone struck is dazed."
	required_weapon = /obj/item/rogueweapon/spear/partizan/azurepick
	required_weapon_name = "spear"
	cooldown_time = 50 SECONDS
	var/daze_duration = 10 SECONDS

/datum/action/cooldown/spell/weapon_technique/spear_sweep/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	user.visible_message(span_danger("[user] sweeps [user.p_their()] spear in a wide arc!"), span_notice("I sweep my spear in a wide arc!"))
	playsound(user, 'sound/combat/wooshes/bladed/wooshlarge (1).ogg', 100, TRUE)
	for(var/turf/T in get_front_turfs(user))
		new /obj/effect/temp_visual/kinetic_blast(T)
		for(var/mob/living/L in T)
			if(L == user)
				continue
			L.apply_status_effect(/datum/status_effect/debuff/dazed, daze_duration)
			to_chat(L, span_danger("[user]'s spear sweep leaves me dazed!"))
	return TRUE

//прыжок пинок
/datum/action/cooldown/spell/weapon_technique/spear_charge
	name = "Spear Jump"
	button_icon_state = "jump"
	desc = "Jump forward with help of your spear."
	required_weapon = /obj/item/rogueweapon/spear/partizan/azurepick
	required_weapon_name = "spear"
	cooldown_time = 50 SECONDS
	primary_resource_cost = SPELLCOST_MINOR_AOE
	var/dash_range = 5

/datum/action/cooldown/spell/weapon_technique/spear_charge/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	INVOKE_ASYNC(src, PROC_REF(do_charge), user, user.dir)
	return TRUE

/datum/action/cooldown/spell/weapon_technique/spear_charge/proc/do_charge(mob/living/user, dir)
	user.visible_message(span_danger("[user] lunges forward with [user.p_their()] spear!"), span_notice("I charge forward!"))
	playsound(user, 'sound/combat/wooshes/punch/punchwoosh (1).ogg', 100, TRUE)
	for(var/i in 1 to dash_range)
		if(QDELETED(user) || user.incapacitated())
			return
		var/turf/next = get_step(user, dir)
		if(user.Move(next, dir))
			sleep(1)
			continue
		var/mob/living/victim = locate(/mob/living) in next
		if(victim && ishuman(user) && ishuman(victim))
			var/mob/living/carbon/human/H = user
			H.dna.species.kicked(H, victim)
		return

//финтос
/datum/action/cooldown/spell/weapon_technique/knife_feint
	name = "Knife Feint"
	button_icon_state = "fint"
	desc = "Feint at whoever stands right in front of you, throwing them off balance."
	required_weapon = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying/azure
	required_weapon_name = "knife"
	cooldown_time = 40 SECONDS
	var/feint_duration = 7.5 SECONDS

/datum/action/cooldown/spell/weapon_technique/knife_feint/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	var/turf/T = get_step(user, user.dir)
	var/mob/living/L
	if(T)
		L = locate(/mob/living) in T
	if(!L || L == user)
		user.visible_message(span_danger("[user] feints at thin air!"), span_warning("My feint hits nothing!"))
		playsound(user, 'sound/combat/wooshes/bladed/wooshlarge (1).ogg', 60, TRUE)
		return TRUE
	user.visible_message(span_danger("[user] feints an attack at [L]!"))
	L.interrupt_spell_channel()
	var/effect_to_apply = (L.mind ? /datum/status_effect/debuff/vulnerable : /datum/status_effect/debuff/exposed)
	L.apply_status_effect(effect_to_apply, feint_duration)
	L.apply_status_effect(/datum/status_effect/debuff/clickcd, 2.5 SECONDS)
	L.Immobilize(0.5 SECONDS)
	to_chat(user, span_notice("[L.p_they(TRUE)] fell for my feint attack!"))
	to_chat(L, span_danger("I fall for [user]'s feint attack!"))
	playsound(user, 'sound/combat/riposte.ogg', 100, TRUE)
	return TRUE

//дэш ножичный
/datum/action/cooldown/spell/weapon_technique/dagger_boost
	name = "Dagger Boost"
	button_icon_state = "gotaway"
	desc = "Become quicker on your feet and pass through other beings for a short time. Afterwards, you are winded for a while."
	required_weapon = /obj/item/rogueweapon/huntingknife/idagger/steel/rondel/azure
	required_weapon_name = "dagger"
	cooldown_time = 90 SECONDS

/datum/status_effect/debuff/slip_recovery/short
	duration = 3 SECONDS

/datum/action/cooldown/spell/weapon_technique/dagger_boost/can_cast_spell(feedback = TRUE)
	. = ..()
	if(!.)
		return FALSE
	var/mob/living/user = owner
	if(user.has_status_effect(/datum/status_effect/debuff/slip_recovery))
		if(feedback)
			user.balloon_alert(user, "Still winded!")
		return FALSE
	return TRUE

/datum/action/cooldown/spell/weapon_technique/dagger_boost/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	user.apply_status_effect(/datum/status_effect/buff/dagger_dash)
	user.apply_status_effect(/datum/status_effect/debuff/slip_recovery/short)
	playsound(user, 'sound/combat/dagger_boost.ogg', 100, TRUE)
	return TRUE
