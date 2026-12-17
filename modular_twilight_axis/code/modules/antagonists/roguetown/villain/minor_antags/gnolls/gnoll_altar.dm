/obj/structure/gnoll_altar // NOT A MANIAC ALTAR, TRUST ME!
	name = "Graggarite Altar"
	desc = "What a disgusting thing, what type of monster would make this!?"
	icon = 'icons/roguetown/maniac/creations.dmi'
	icon_state = "creation1"
	resistance_flags = INDESTRUCTIBLE
	density = TRUE
	anchored = TRUE
	var/points = 2 // We gain free points to try to build our... BUILD
	var/list/datum/graggar_ritual/ritual_list = list(
		/datum/graggar_ritual/mark::name 						= /datum/graggar_ritual/mark,
		/datum/graggar_ritual/change_mark::name					= /datum/graggar_ritual/change_mark,
		/datum/graggar_ritual/miracle::name						= /datum/graggar_ritual/miracle,
		/datum/graggar_ritual/power::name						= /datum/graggar_ritual/power,
		/datum/graggar_ritual/unarmed_master::name				= /datum/graggar_ritual/unarmed_master,
		/datum/graggar_ritual/rage::name						= /datum/graggar_ritual/rage,
		/datum/graggar_ritual/pack_tactic::name					= /datum/graggar_ritual/pack_tactic,
		/datum/graggar_ritual/trait/blood_resistance::name		= /datum/graggar_ritual/trait/blood_resistance,
		/datum/graggar_ritual/trait/critical_resistance::name	= /datum/graggar_ritual/trait/critical_resistance,
		/datum/graggar_ritual/trait/enduring::name				= /datum/graggar_ritual/trait/enduring,
		/datum/graggar_ritual/trait/no_pain::name				= /datum/graggar_ritual/trait/no_pain,
		/datum/graggar_ritual/trait/ritualist::name				= /datum/graggar_ritual/trait/ritualist,
		/datum/graggar_ritual/trait/thermal_vision::name		= /datum/graggar_ritual/trait/thermal_vision,
		/datum/graggar_ritual/trait/dodge_expert::name			= /datum/graggar_ritual/trait/dodge_expert,
		/datum/graggar_ritual/trait/light_step::name			= /datum/graggar_ritual/trait/light_step,
		/datum/graggar_ritual/trait/medical_expert::name		= /datum/graggar_ritual/trait/medical_expert,
	)

/obj/structure/gnoll_altar/examine(mob/user)
	. = ..()
	if(isgnoll(user))
		. += span_graggar("This altar currently has [points] slaughter-lux!")
		if(length(GLOB.marked_by_graggar))
			. += span_graggar("You currently have mark, use TRACK to find them!")
		else
			. += span_graggar("You currently has no marked victim, find it with ritual!")

/obj/structure/gnoll_altar/attack_hand(mob/user)
	if(!ishuman(user))
		return FALSE
	if(!isgnoll(user))
		var/mob/living/carbon/human/H = user
		if(H.has_status_effect(/datum/status_effect/hunted))
			if(alert(H, "You can voluntarily donate your lux to the altar, removing the Graggar mark from you, but this will greatly harm you. Do you wish to continue?", "GRAGGAR ALTAR", "Yes", "No") == "Yes")
				take_lux(H)
				return TRUE
		return FALSE
	if(QDELETED(user) || QDELETED(src))
		return FALSE
	if(istype(user.mind?.picked_advclass, /datum/advclass/gnoll_impure))
		return FALSE
	var/choice = tgui_input_list(user, "WHAT DO YOU WANT, HOUND?", "GRAGGAR! GRAGGAR! GRAGGAR!", ritual_list)
	if(!choice || QDELETED(src) || QDELETED(user))
		return FALSE
	var/ritual = ritual_list[choice]
	var/datum/graggar_ritual/our_ritual = new ritual
	if(!our_ritual)
		return FALSE

	if(!our_ritual.can_apply(user, src))
		return FALSE
	our_ritual.on_apply(user)

/obj/structure/gnoll_altar/proc/take_lux(mob/living/carbon/human/H)
	var/obj/item/bodypart/chest = H.get_bodypart(BODY_ZONE_CHEST)
	if(!chest.has_wound(/datum/wound/fracture/chest))
		if(!do_after(H, 2 SECONDS, target = src))
			return
		if(chest)
			if(!HAS_TRAIT(H, TRAIT_NOPAIN))
				H.emote("agony")
			chest.add_wound(/datum/wound/fracture/chest)
			H.apply_damage(70, BRUTE, BODY_ZONE_CHEST)
			H.visible_message(span_alert("[H.name]'s chest suddenly tears open, exposing the ribs, which begin to crumble... And soon, the [src.name] absorbs the lux from the opened wound."))
	H.apply_status_effect(/datum/status_effect/debuff/devitalised/greater)
	H.remove_status_effect(/datum/status_effect/hunted)
	++points
	message_gnolls("THE MARKED VICTIM VOLUNTARILY GAVE UP ITS LUX! NOW GO TO YOUR ALTAR AND FIND ANOTHER VICTIM!")
