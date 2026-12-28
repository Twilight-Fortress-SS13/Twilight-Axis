/datum/status_effect/buff/goodloving
	id = "Good Loving"
	alert_type = /atom/movable/screen/alert/status_effect/buff/goodloving
	effectedstats = list("fortune" = 2)
	duration = 60 MINUTES //Note, you can only benefit from this buff ONCE

/atom/movable/screen/alert/status_effect/buff/goodloving
	name = "Good Loving"
	desc = "Some good loving has left me feeling very fortunate."
	icon_state = "stressg"

/atom/movable/screen/alert/status_effect/buff/clergybuff
	name = "Decem Dii Vult"
	desc = "I am a member of this temple, sworn to defend the House of the Ten until my very dying breath."
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "tenbless"

/datum/status_effect/buff/clergybuff
	id = "clergybuff"
	alert_type = /atom/movable/screen/alert/status_effect/buff/clergybuff
	effectedstats = list(STATKEY_STR = 1,STATKEY_WIL = 2,STATKEY_INT = 1,STATKEY_SPD = 1,STATKEY_CON = 2,STATKEY_LCK = 1)
	var/lastcheck = 0

/datum/status_effect/buff/clergybuff/process()

	.=..()
	var/area/rogue/our_area = get_area(owner)
	if(!(our_area.holy_area) && !(world.time < lastcheck + 10 SECONDS))
		lastcheck = world.time
		var/preserve = FALSE
		for(var/turf/T in view(5, owner))
			var/area/rogue/mercyarea = get_area(T)
			if(mercyarea.holy_area)
				preserve = TRUE
		for(var/mob/living/carbon/human/H in view(7, owner))
			if(H.mind?.assigned_role == "Bishop")
				preserve = TRUE
		if(!preserve)
			owner.remove_status_effect(/datum/status_effect/buff/clergybuff)

/mob/living/carbon/human
	var/priest_timer_check = 0
	var/matthios_banner_timer_check = 0

/area/rogue
	var/holy_area = FALSE

/area/rogue/Entered(mob/living/carbon/human/guy)

	.=..()
	if((src.holy_area == TRUE) && HAS_TRAIT(guy, TRAIT_CLERGY_TA) && !guy.has_status_effect(/datum/status_effect/buff/clergybuff) && !HAS_TRAIT(guy, TRAIT_EXCOMMUNICATED) && !HAS_TRAIT(guy, TRAIT_HERESIARCH))
		guy.apply_status_effect(/datum/status_effect/buff/clergybuff)

/datum/status_effect/buff/mist_form
	id = "mist_form"
	duration = 6666
	alert_type = /atom/movable/screen/alert/status_effect/buff/dagger_dash

/datum/status_effect/buff/mist_form/on_apply()
	if(!isliving(owner)) return FALSE
	var/mob/living/L = owner

	L.alpha = 100

	ADD_TRAIT(L, "ethereal", MAGIC_TRAIT)
	ADD_TRAIT(L, TRAIT_PACIFISM, MAGIC_TRAIT)
	ADD_TRAIT(L, TRAIT_GRABIMMUNE, MAGIC_TRAIT)
	ADD_TRAIT(L, TRAIT_PUSHIMMUNE, MAGIC_TRAIT)
	ADD_TRAIT(L, TRAIT_NOSLIPALL, MAGIC_TRAIT)
	ADD_TRAIT(L, TRAIT_SPELLCOCKBLOCK, MAGIC_TRAIT)


	L.status_flags |= GODMODE


	L.density = FALSE


	L.pass_flags |= LETPASSTHROW

	L.pass_flags |= PASSMOB

	return ..()

/datum/status_effect/buff/mist_form/on_remove()
	var/mob/living/L = owner
	if(!L) return

	L.alpha = 255


	L.density = TRUE


	REMOVE_TRAIT(L, "ethereal", MAGIC_TRAIT)
	REMOVE_TRAIT(L, TRAIT_PACIFISM, MAGIC_TRAIT)
	REMOVE_TRAIT(L, TRAIT_GRABIMMUNE, MAGIC_TRAIT)
	REMOVE_TRAIT(L, TRAIT_PUSHIMMUNE, MAGIC_TRAIT)
	REMOVE_TRAIT(L, TRAIT_NOSLIPALL, MAGIC_TRAIT)
	REMOVE_TRAIT(L, TRAIT_SPELLCOCKBLOCK, MAGIC_TRAIT)

	L.status_flags &= ~GODMODE
	L.pass_flags &= ~LETPASSTHROW
	L.pass_flags &= ~PASSMOB

	..()

/atom/movable/screen/alert/status_effect/buff/smartium
	name = "Smartium"
	desc = "My mind expanded!"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "smartium"

/datum/status_effect/buff/smartium
	id = "smartium"
	alert_type = /atom/movable/screen/alert/status_effect/buff/smartium
	effectedstats = list(STATKEY_INT = 5,STATKEY_CON = -2,STATKEY_WIL = -2)
	duration = 30 SECONDS

/atom/movable/screen/alert/status_effect/buff/corps_dust
	name = "Corps Dust"
	desc = "!"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "body_dust"

/datum/status_effect/buff/corps_dust
	id = "body_dust"
	alert_type = /atom/movable/screen/alert/status_effect/buff/corps_dust
	effectedstats = list(STATKEY_INT = -3,STATKEY_PER = -3,STATKEY_CON = -1,STATKEY_WIL = 2,STATKEY_STR = 1)
	duration = 30 SECONDS
	var/ignor_damage_slowdown = 0
	var/ignor_grab = 0
	var/ignore_slowdown = 0

/datum/status_effect/buff/corps_dust/on_apply()
	. = ..()
	if(owner)
		to_chat(owner, span_warning("AHAHAHA!! AHAHAHAHAHAHAHAH!!!!"))
		if(!HAS_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN))
			ignor_damage_slowdown = 1
			ADD_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_GENERIC)
		if(!HAS_TRAIT(owner, TRAIT_GRABIMMUNE))
			ignor_grab = 1
			ADD_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_GENERIC)
		if(!HAS_TRAIT(owner, TRAIT_IGNORESLOWDOWN))
			ignore_slowdown = 1
			ADD_TRAIT(owner, TRAIT_IGNORESLOWDOWN, TRAIT_GENERIC)
		addtimer(CALLBACK(src, PROC_REF(remove_corps_dust_traits)), 30 SECONDS)
		owner.hallucination = min(owner.hallucination + 10, 50)

/datum/status_effect/buff/corps_dust/proc/remove_corps_dust_traits() //do not remove any owner standart traits. Only drug buffs.
	if(ignor_damage_slowdown == 1)
		REMOVE_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_GENERIC)
	if(ignor_grab == 1)
		REMOVE_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_GENERIC)
	if(ignore_slowdown == 1)
		REMOVE_TRAIT(owner, TRAIT_IGNORESLOWDOWN, TRAIT_GENERIC)

/datum/status_effect/buff/corps_dust/tick()
	if(owner) //removes all mobility control effects
		if(owner.has_status_effect(/datum/status_effect/incapacitating/stun))
			owner.remove_status_effect(/datum/status_effect/incapacitating/stun)
		if(owner.has_status_effect(/datum/status_effect/incapacitating/knockdown))
			owner.remove_status_effect(/datum/status_effect/incapacitating/knockdown)
		if(owner.has_status_effect(/datum/status_effect/incapacitating/immobilized))
			owner.remove_status_effect(/datum/status_effect/incapacitating/immobilized)
		if(owner.has_status_effect(/datum/status_effect/incapacitating/unconscious))
			owner.remove_status_effect(/datum/status_effect/incapacitating/unconscious)
		if(owner.has_status_effect(/datum/status_effect/incapacitating/sleeping))
			owner.remove_status_effect(/datum/status_effect/incapacitating/sleeping)


/datum/status_effect/buff/corps_dust/on_remove()
	if(owner)
		to_chat(owner, span_notice("Ugh... Whats happen?.."))
	. = ..()

/atom/movable/screen/alert/status_effect/buff/grave_powder
	name = "Grave dust"
	desc = "!"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'
	icon_state = "grave_dust"

/datum/status_effect/buff/grave_powder
	id = "grave_dust"
	alert_type = /atom/movable/screen/alert/status_effect/buff/grave_powder
	effectedstats = list(STATKEY_INT = -5,STATKEY_CON = -5)
	duration = 10 SECONDS
	var/ignor_damage_slowdown = 0
	var/ignor_grab = 0
	var/ignore_slowdown = 0

/datum/status_effect/buff/grave_powder/on_apply()
	. = ..()
	if(owner)
		to_chat(owner, span_warning("AHAHAHA!! AHAHAHAHAHAHAHAH!!!!"))
		if(owner.cmode)
			owner.reagents?.remove_reagent(/datum/reagent/grave_powder, 100)
			return
		if(HAS_TRAIT(owner, TRAIT_IRONMAN))
			owner.reagents?.remove_reagent(/datum/reagent/grave_powder, 100)
			return
		owner.hallucination = min(owner.hallucination + 10, 50)

/datum/status_effect/buff/grave_powder/tick()
	if(owner) //heal and immobilize owner
		if(owner.cmode)
			owner.reagents?.remove_reagent(/datum/reagent/grave_powder, 100)
			return
		if(HAS_TRAIT(owner, TRAIT_IRONMAN))
			owner.reagents?.remove_reagent(/datum/reagent/grave_powder, 100)
			return
		var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_blood(get_turf(owner))
		H.color = "#fbbebe"
		if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
			owner.blood_volume = min(owner.blood_volume+10, BLOOD_VOLUME_NORMAL)
		var/list/wCount = owner.get_wounds()
		if(length(wCount))
			owner.heal_wounds(1)
			owner.update_damage_overlays()
		owner.adjustBruteLoss(-10, 0)
		owner.adjustFireLoss(-10, 0)
		owner.adjustOxyLoss(-10, 0)
		owner.adjustToxLoss(-10, 0)
		owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -5)
		owner.adjustCloneLoss(-5, 0)

/datum/status_effect/buff/grave_powder/on_remove()
	if(owner)
		to_chat(owner, span_notice("Ugh... Whats happen?.."))
	. = ..()

/datum/status_effect/buff/druqks/baotha
	id = "baotha_blessing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/baothablessing

/atom/movable/screen/alert/status_effect/buff/baothablessing
	name = "Baothan Blessing"
	desc = "Baotha has blessed you with immunity to overdose. Rejoice!"
	icon_state = "acid"

/datum/status_effect/buff/druqks/baotha/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_CRACKHEAD, TRAIT_MIRACLE)

/datum/status_effect/buff/druqks/baotha/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_CRACKHEAD, TRAIT_MIRACLE)
	owner.visible_message("[owner]'s eyes appear to return to normal.")

/datum/status_effect/buff/druqks/on_apply()
	. = ..()
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			owner.add_stress(/datum/stressevent/high)

/datum/status_effect/buff/druqks/on_remove()
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			owner.remove_stress(/datum/stressevent/high)

	. = ..()

//Re-add drug stuff who Lagomorphica remove... Fckret.//
/datum/status_effect/buff/moondust/nextmove_modifier()
	return 0.8

/datum/status_effect/buff/moondust_purest/nextmove_modifier()
	return 0.8

/datum/status_effect/buff/herozium/nextmove_modifier()
	return 1.2

/datum/status_effect/buff/herozium/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/ozium)
	ADD_TRAIT(owner, TRAIT_NOPAIN, id)
	ADD_TRAIT(owner, TRAIT_CRITICAL_RESISTANCE, id)
	originalcmode = owner.cmode_music
	owner.cmode_music = sound("sound/music/combat_ozium.ogg")

/datum/status_effect/buff/herozium/on_remove()
	owner.remove_stress(/datum/stressevent/ozium)
	REMOVE_TRAIT(owner, TRAIT_NOPAIN, id)
	REMOVE_TRAIT(owner, TRAIT_CRITICAL_RESISTANCE, id)
	owner.cmode_music = originalcmode
	. = ..()

/datum/status_effect/buff/starsugar/nextmove_modifier()
	return 0.7
//***************************************************//

/obj/effect/proc_holder/spell/self/grenzel_discipline
	source_aspect = /datum/magic_aspect/pseudo/grenzel/doppelsoldner
	name = "Discipline"
	desc = "Enter a defensive stance, cracking at enemies' tricks with each attack parried. You know more and more about every 5 strikes, and in the end, it grants you the tempo, your opponent cannot match.\n\
	On first level gain +1 PER and +1 INT\n\
	On second level also gain +2 STR, +1 WIL and +1 INT\n\
	Third level grants you Tempo 2 and Combat Awareness. If you have later already, it's replaced with +1 INT bonus.\n\
	<b>Effect ends on exhaustion or knockdown</b>."
	overlay_state = "haste"
	recharge_time = 2 MINUTES
	ignore_cockblock = TRUE
	invocations = list("Bereit!")
	invocation_type = "shout"
	sound = 'sound/magic/haste.ogg'

/obj/effect/proc_holder/spell/self/grenzel_discipline/cast(mob/living/user)
	if(user.has_status_effect(/datum/status_effect/buff/grenzel_discipline))
		user.remove_status_effect(/datum/status_effect/buff/grenzel_discipline)
	user.apply_status_effect(/datum/status_effect/buff/grenzel_discipline)
	return TRUE

/atom/movable/screen/alert/status_effect/buff/grenzel_discipline
	name = "Discipline"
	desc = "They're attacking, and my discipline helps me figure out their tricks."
	icon_state = "buff"

/datum/status_effect/buff/grenzel_discipline
	id = "grenzel_discipline"
	alert_type = /atom/movable/screen/alert/status_effect/buff/grenzel_discipline
	duration = 60 SECONDS
	var/stacks = 0
	var/curr_lvl = 0

/datum/status_effect/buff/grenzel_discipline/on_apply()
	. = ..()
	RegisterSignal(owner,COMSIG_MOB_SUCCESFUL_PARRY, PROC_REF(do_stacks))
	RegisterSignal(owner, COMSIG_LIVING_STATUS_STUN, PROC_REF(cancel_on_incapacitation))
	RegisterSignal(owner, COMSIG_LIVING_STATUS_KNOCKDOWN, PROC_REF(cancel_on_incapacitation))

//Shameless copypaste from Zeybek. Thx!
/datum/status_effect/buff/grenzel_discipline/proc/cancel_on_incapacitation(mob/living/source, amount, updating, ignore)
	SIGNAL_HANDLER
	if(!amount || ignore)
		return
	if(!owner)
		return
	if(owner.stamina >= owner.max_stamina && !owner.IsKnockdown() && !owner.IsStun())
		return
	to_chat(owner, span_warning("Das ist unmöglich..!"))
	qdel(src)

/datum/status_effect/buff/grenzel_discipline/on_remove()
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(curr_lvl >= 1)
		H.change_stat(STATKEY_PER, -1)
		H.change_stat(STATKEY_INT, -1)

	if(curr_lvl >= 2)
		H.change_stat(STATKEY_STR, -2)
		H.change_stat(STATKEY_WIL, -1)
		H.change_stat(STATKEY_INT, -1)

	if(curr_lvl == 3)
		REMOVE_TRAIT(H, TRAIT_COMBAT_AWARE, STATUS_EFFECT_TRAIT)
		if(HAS_TRAIT(H, TRAIT_COMBAT_AWARE))
			H.change_stat(STATKEY_INT, -1)
		H.tempo_attackers = list()
		if(H.has_status_effect(/datum/status_effect/buff/tempo_two))
			H.remove_status_effect(/datum/status_effect/buff/tempo_two)

	stacks = 0
	curr_lvl = 0 //Just in case

/datum/status_effect/buff/grenzel_discipline/proc/do_stacks(mob/living/target)
	SIGNAL_HANDLER
	var/mob/living/carbon/human/H = owner
	if(target.stat != DEAD)
		stacks += 1
		if(stacks == 5)
			curr_lvl += 1
			H.change_stat(STATKEY_PER, 1)
			H.change_stat(STATKEY_INT, 1)
			to_chat(H, span_notice("<i>Ich sehe es...</i>"))
			H.balloon_alert(H,"I see it...")
			duration += 15
		if(stacks == 10)
			curr_lvl += 1
			H.change_stat(STATKEY_STR, 2)
			H.change_stat(STATKEY_WIL, 1)
			H.change_stat(STATKEY_INT, 1)
			duration += 15
			to_chat(H, span_notice("<i>Eine Chance!</i>"))
			H.balloon_alert(H,"A chance!")
		if(stacks == 15)
			curr_lvl += 1
			if(HAS_TRAIT(H, TRAIT_COMBAT_AWARE))
				H.change_stat(STATKEY_INT, 1)
			else
				ADD_TRAIT(H, TRAIT_COMBAT_AWARE, STATUS_EFFECT_TRAIT)
			to_chat(H, span_userdanger("Das war's."))
			H.balloon_alert(H,"They're done.")
			H.tempo_attackers = list(1,2,3) //FOR GOD'S SAKE I HOPE IT WON'T BRAKE ANYTHING
			H.apply_status_effect(/datum/status_effect/buff/tempo_two, 30 SECONDS)
			duration += 15
	else
		return //sosiTM - no stacking on dead bodies!

/datum/stressevent/origin_companion
	stressadd = -2
	desc = span_green("A familiar presence lifts the heart.")
	timer = 2 MINUTES
