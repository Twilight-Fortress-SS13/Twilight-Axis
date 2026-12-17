/datum/graggar_ritual
	var/name = "GRAGGAR RITUAL"
	var/desc = "GRAGGAR RITUAL"
	var/free = FALSE
	var/obj/structure/gnoll_altar/altar

/datum/graggar_ritual/proc/can_apply(mob/living/carbon/human/H, obj/structure/gnoll_altar/new_altar)
	altar = new_altar
	if(!altar)
		to_chat(H, span_graggar("There is no altar!"))
		return FALSE
	if(!free && altar.points < 1)
		to_chat(H, span_graggar("You don't have enough slaughter-lux!"))
		return FALSE
	if(!H || !isgnoll(H))
		to_chat(H, span_graggar("You're not a gnoll..."))
		return FALSE
	if(free)
		if(alert(H, "[desc], do you wish to continue?", "GRAGGAR ALTAR", "Yes", "No") == "No")
			return FALSE
	else
		if(alert(H, "[desc], this will cost you 1 slaughter-lux, do you wish to continue?", "GRAGGAR ALTAR", "Yes", "No") == "No")
			return FALSE
	return TRUE

/datum/graggar_ritual/proc/on_apply(mob/living/carbon/human/H)
	return
