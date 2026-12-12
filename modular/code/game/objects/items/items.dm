/obj/item
	var/allow_self_unequip = TRUE

/obj/item/allow_attack_hand_drop(mob/user)
	if(ishuman(user))
		var/mob/living/carbon/human/C = user

		if(!(src in C.held_items) && !allow_self_unequip)
			to_chat(C, span_warning("I need help taking this off!"))
			return FALSE

		if(!(src in C.held_items) && unequip_delay_self)
			if(unequip_delay_self >= 10)
				C.visible_message(span_smallnotice("[C] starts taking off [src]..."), span_smallnotice("I start taking off [src]..."))
			if(edelay_type)
				if(move_after(C, minone(unequip_delay_self-C.STASPD), target = C))
					return TRUE
				else
					to_chat(C, span_warning("I'm struggling to take it off."))
					return FALSE
			else
				if(do_after(C, minone(unequip_delay_self-C.STASPD), target = C))
					return TRUE
				else
					to_chat(C, span_warning("I'm struggling to take it off."))
					return FALSE

	return ..()

/obj/item/MouseDrop(atom/over)
	if(!usr || !over) // TA EDIT
		return FALSE // TA EDIT

	if(loc == usr && ishuman(usr)) // TA EDIT
		var/mob/living/carbon/human/C = usr

		if(!(src in C.held_items) && (!allow_self_unequip || HAS_TRAIT(C, TRAIT_CHUNKYFINGERS))) //Zombie fingers don't take things off.
			to_chat(C, span_warning("I need help taking this off!"))
			return FALSE

		if(!(src in C.held_items) && unequip_delay_self)
			if(unequip_delay_self >= 10)
				C.visible_message(span_smallnotice("[C] starts taking off [src]..."), span_smallnotice("I start taking off [src]..."))
			var/completed // TA EDIT START
			if(edelay_type)
				completed = move_after(C, minone(unequip_delay_self-C.STASPD), target = C)
			else
				completed = do_after(C, minone(unequip_delay_self-C.STASPD), target = C)
			if(!completed)
				to_chat(C, span_warning("I'm struggling to take it off."))
				return FALSE
			if(QDELETED(src) || QDELETED(C) || loc != C || C.incapacitated() || !allow_self_unequip || HAS_TRAIT(C, TRAIT_CHUNKYFINGERS))
				return FALSE // TA EDIT END

	..() // TA EDIT
	return TRUE // TA EDIT
