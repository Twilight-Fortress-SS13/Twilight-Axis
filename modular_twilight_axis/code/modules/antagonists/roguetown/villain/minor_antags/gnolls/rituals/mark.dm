
/datum/graggar_ritual/mark
	name = "FIND MARK"
	desc = "Graggar is trying to find a worthy opponent, up to two opponents. Killing this opponent grants a reward."
	free = TRUE

/datum/graggar_ritual/mark/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(length(GLOB.marked_by_graggar) >= 2)
		to_chat(H, span_graggar("THERE IS ENOUGH VICTIMS! KILL THEM OR MARK ANOTHER!"))
		return FALSE
	return ..()

/datum/graggar_ritual/mark/on_apply(mob/living/carbon/human/H)
	var/list/potential_victims = list()
	for(var/mob/living/carbon/human/target as anything in GLOB.human_list)
		if(!target.mind)
			continue
		if(is_bad_antag(target))
			continue
		if(target.stat == DEAD)
			continue
		if(target.has_status_effect(/datum/status_effect/hunted))
			continue
		potential_victims += target
	if(!length(potential_victims))
		to_chat(H, span_graggar("WHERE IS EVERYONE?"))
		return FALSE
	var/mob/living/carbon/human/victim = pick(potential_victims)
	victim.apply_status_effect(/datum/status_effect/hunted, altar)
	message_gnolls("NEW MARKED VICTIM - [victim.name]! KILL IT OR FORCE TO GIVE IT'S LUX TO ALTAR!")

/datum/graggar_ritual/mark/proc/is_bad_antag(mob/living/carbon/human/mark)
	if(isgnoll(mark))
		return TRUE
	/*
	if(mark.mind?.has_antag_datum(/datum/antagonist/wretch))
		return TRUE
	*/
	if(mark.mind?.has_antag_datum(/datum/antagonist/werewolf))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/vampire))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/assassin))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/hag))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/bandit))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/lich))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/skeleton))
		return TRUE
	if(mark.mind?.has_antag_datum(/datum/antagonist/dreamwalker))
		return TRUE
	return FALSE

/datum/status_effect/hunted
	id = "hunted"
	duration = -1
	effectedstats = list(STATKEY_WIL = 1)
	alert_type = /atom/movable/screen/alert/status_effect/debuff/hunted
	var/obj/structure/gnoll_altar/altar

/datum/status_effect/hunted/on_creation(mob/living/new_owner, obj/structure/gnoll_altar/our_judge)
	if(!our_judge)
		to_chat(new_owner, span_graggar("ERROR"))
		return FALSE
	altar = our_judge
	. = ..()

/datum/status_effect/hunted/on_apply()
	. = ..()
	owner.playsound_local(owner, 'sound/magic/bloodcurse.ogg', 50, FALSE, -1)
	ADD_TRAIT(owner, TRAIT_PSYCHOSIS, GRAGGAR_RITUAL_TRAIT)
	GLOB.marked_by_graggar |= owner
	RegisterSignal(owner, COMSIG_LIVING_DEATH, PROC_REF(mark_killed))
	return TRUE

/datum/status_effect/hunted/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, GRAGGAR_RITUAL_TRAIT)
	GLOB.marked_by_graggar -= owner
	UnregisterSignal(owner, COMSIG_LIVING_DEATH)
	return TRUE

/datum/status_effect/hunted/proc/mark_killed(mob/living/L, gibbed)
	SIGNAL_HANDLER

	message_gnolls("MARKED VICTIM [L.name] HAS DIED! GOOD JOB, HOUNDS! NOT GET TO YOUR ALTAR AND GET REWARD!")
	altar.points += 1
	owner.apply_status_effect(/datum/status_effect/debuff/devitalised)
	qdel(src)

/atom/movable/screen/alert/status_effect/debuff/hunted
	name = "HUNTED"
	desc = "SOMEONE, OR SOMETHING IS FOLLOWING ME..."
	icon_state = "vbloodx"

/datum/graggar_ritual/change_mark
	name = "REMOVE MARK"
	desc = "Graggar will remove random victim from your list, at the cost of your lux..."
	free = TRUE

/datum/graggar_ritual/change_mark/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	if(length(GLOB.marked_by_graggar) < 2)
		to_chat(H, span_graggar("THERE IS A PLACE FOR ANOTHER MARK, FIND ANOTHER MARK AND IF YOU CAN'T KILL IT, USE REMOVE MARK!"))
		return FALSE
	if(H.has_status_effect(/datum/status_effect/debuff/devitalised))
		to_chat(H, span_graggar("YOU CAN'T REMOVE MARK WHILE YOUR LUX IS DEVITALISED!"))
		return FALSE
	return ..()

/datum/graggar_ritual/change_mark/on_apply(mob/living/carbon/human/H)
	var/list/potential_spare = list()
	for(var/mob/living/carbon/human/target as anything in GLOB.marked_by_graggar)
		if(!target)
			continue
		potential_spare += target
	if(!length(potential_spare))
		return FALSE
	var/mob/living/carbon/human/victim = pick(potential_spare)
	victim.remove_status_effect(/datum/status_effect/hunted)
	for(var/mob/living/carbon/human/gnolls as anything in GLOB.human_list)
		if(!isgnoll(gnolls))
			continue
		if(gnolls.stat == DEAD)
			continue
		gnolls.apply_status_effect(/datum/status_effect/debuff/devitalised)
	message_gnolls("MARKED VICTIM [victim.name] HAS BEEN UNMARKED!")
