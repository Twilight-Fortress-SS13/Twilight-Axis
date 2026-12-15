#define STATUS_EFFECT_LEASH_PET /datum/status_effect/leash_pet
#define STATUS_EFFECT_LEASH_OWNER /datum/status_effect/leash_owner
#define STATUS_EFFECT_LEASH_FREEPET /datum/status_effect/leash_freepet
#define MOVESPEED_ID_LEASH "LEASH"

/datum/status_effect/leash_owner
	id = "leash_owner"
	status_type = STATUS_EFFECT_UNIQUE
	needs_processing = FALSE
	alert_type = /atom/movable/screen/alert/status_effect/leash_owner

/atom/movable/screen/alert/status_effect/leash_owner
	name = "Leash Holder"
	desc = "I am holding a leash."
	icon_state = "leash_master"

/datum/status_effect/leash_freepet
	id = "leash_freepet"
	status_type = STATUS_EFFECT_UNIQUE
	needs_processing = FALSE
	alert_type = /atom/movable/screen/alert/status_effect/leash_freepet

/atom/movable/screen/alert/status_effect/leash_freepet
	name = "Loose Leash"
	desc = "My leash is not being held."
	icon_state = "leash_freepet"

/datum/status_effect/leash_pet
	id = "leashed"
	status_type = STATUS_EFFECT_UNIQUE
	needs_processing = FALSE
	on_remove_on_mob_delete = TRUE
	var/obj/item/leash/attached_leash
	alert_type = /atom/movable/screen/alert/status_effect/leash_pet

/atom/movable/screen/alert/status_effect/leash_pet
	name = "Leashed"
	desc = "A leash is attached to me."
	icon_state = "leash_pet"

/datum/status_effect/leash_pet/on_creation(mob/living/new_owner, obj/item/leash/new_leash)
	attached_leash = new_leash
	return ..(new_owner)

/datum/status_effect/leash_pet/on_apply()
	if(!owner.stat)
		to_chat(owner, span_userdanger("You have been leashed!"))
	return ..()

/datum/status_effect/leash_pet/on_remove()
	var/obj/item/leash/leash = attached_leash
	attached_leash = null
	if(!QDELETED(leash) && leash.leash_pet == owner)
		leash.release_human(FALSE)
	return ..()

/obj/item/leash
	name = "rope leash"
	desc = "A simple rope with a knot at the end for leading animals or attaching to a collar."
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	icon_state = "leash"
	lefthand_file = 'icons/mob/inhands/weapons/swords_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/swords_righthand.dmi'
	equip_sound = 'sound/foley/equip/rummaging-01.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	possible_item_intents = list(/datum/intent/use)
	throw_range = 4
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_POCKET
	force = 1
	throwforce = 1
	w_class = WEIGHT_CLASS_SMALL
	var/mob/living/carbon/leash_pet
	var/mob/living/leash_master
	var/mob/living/carbon/leash_freepet
	var/obj/item/leash_attachment
	var/datum/component/leash/human_link
	var/last_yank = -15
	var/moving_human = FALSE
	var/human_generation = 0
	var/human_strain_pending = FALSE
	var/rope_color = HALTER_ROPE_COLOR
	var/list/led
	var/obj/structure/tied_to
	var/short_lead = FALSE
	var/mob/living/holder
	var/list/trail

/obj/item/leash/leather
	name = "leather leash"
	desc = "A strip of treated leather with a metal clasp for leading animals or attaching to a collar."
	icon_state = "leatherleash"
	item_state = "leatherleash"
	rope_color = "#845733"

/obj/item/leash/chain
	name = "chain leash"
	desc = "A durable metal chain with a clasp for leading animals or attaching to a collar."
	icon_state = "chainleash"
	item_state = "chainleash"
	rope_color = "#a9a9a9"
	resistance_flags = FIRE_PROOF
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'

/obj/item/leash/Destroy()
	release_human()
	release_all()
	set_holder(null)
	return ..()

/obj/item/leash/examine(mob/user)
	. = ..()
	if(leash_pet)
		. += span_notice("It is attached to [leash_pet].")
	if(LAZYLEN(led))
		. += span_info(short_lead ? "The lead is shortened." : "The lead is loosened.")
		var/list/names = list()
		for(var/mob/living/simple_animal/animal as anything in led)
			names += "\the [animal]"
		. += span_info("[capitalize(english_list(names))] [length(led) > 1 ? "are" : "is"] on this leash.")
	if(tied_to)
		. += span_notice("It is tied to \the [tied_to].")

/obj/item/leash/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use it on a person wearing a suitable collar or chain restraints to attach a leash. Use it in hand to pull them closer. They can resist to detach it.")
	. += span_info("Use it on a domestic or tame animal to lead it. It can lead up to [HALTER_MAX_LED] animals or herds at once. Use it in hand to shorten or loosen the lead.")
	. += span_info("Hold it in hand or on your hip, or tie it to a fence or tree. Dropping it releases animals, but a person can drag the loose leash.")

/obj/item/leash/proc/get_attachment(mob/living/carbon/target)
	var/obj/item/collar = target.get_item_by_slot(SLOT_NECK)
	if(collar?.leashable)
		return collar
	var/obj/item/cuffs = target.get_item_by_slot(SLOT_HANDCUFFED)
	if(istype(cuffs, /obj/item/rope/chain))
		return cuffs
	return null

/obj/item/leash/proc/valid_attachment()
	if(QDELETED(leash_pet) || QDELETED(leash_attachment))
		return FALSE
	return (leash_pet.get_item_by_slot(SLOT_NECK) == leash_attachment && leash_attachment.leashable) || (leash_pet.get_item_by_slot(SLOT_HANDCUFFED) == leash_attachment && istype(leash_attachment, /obj/item/rope/chain))

/obj/item/leash/attack(mob/living/target, mob/living/user)
	if(!iscarbon(target))
		return TRUE
	var/mob/living/carbon/C = target
	if(leash_pet || LAZYLEN(led) || tied_to)
		to_chat(user, span_warning("This leash is already in use."))
		return TRUE
	if(C.GetComponent(/datum/component/leash) || C.has_status_effect(/datum/status_effect/leash_pet))
		to_chat(user, span_notice("[C] is already leashed."))
		return TRUE
	if(C.cmode && (C.mobility_flags & MOBILITY_STAND))
		to_chat(user, span_warning("I can't leash them, they're too tense!"))
		return TRUE
	var/obj/item/attachment = get_attachment(C)
	if(!attachment)
		to_chat(user, span_notice("[C] needs a collar before I can attach a leash."))
		return TRUE
	C.visible_message(span_warning("[user] raises \the [src] to [C]'s neck!"), span_warning("[user] begins attaching a leash to me!"))
	if(!do_mob(user, C, (C.handcuffed || C.compliance) ? 5 : 50))
		return TRUE
	if(QDELETED(src) || QDELETED(user) || QDELETED(C) || QDELETED(attachment) || !user.is_holding(src) || (user != C && !user.Adjacent(C)) || leash_pet || LAZYLEN(led) || tied_to || C.GetComponent(/datum/component/leash) || C.has_status_effect(/datum/status_effect/leash_pet) || (C.cmode && (C.mobility_flags & MOBILITY_STAND)) || get_attachment(C) != attachment)
		return TRUE
	leash_pet = C
	leash_attachment = attachment
	human_generation++
	human_link = C.AddComponent(/datum/component/leash, src, HALTER_LEAD_DISTANCE, null, null, "fishing_line", 'icons/effects/beam.dmi', FALSE, null, null, rope_color, 7, TRUE)
	if(QDELETED(human_link))
		release_human(FALSE)
		return TRUE
	C.apply_status_effect(/datum/status_effect/leash_pet, src)
	if(!C.has_status_effect(/datum/status_effect/leash_pet))
		release_human(FALSE)
		return TRUE
	w_class = WEIGHT_CLASS_BULKY
	RegisterSignal(C, COMSIG_MOVABLE_MOVED, PROC_REF(on_human_moved))
	RegisterSignal(C, COMSIG_QDELETING, PROC_REF(on_human_deleted))
	RegisterSignal(C, COMSIG_COMPONENT_REMOVING, PROC_REF(on_human_link_lost))
	RegisterSignal(attachment, list(COMSIG_ITEM_DROPPED, COMSIG_MOVABLE_MOVED), PROC_REF(on_attachment_moved))
	RegisterSignal(attachment, COMSIG_QDELETING, PROC_REF(on_attachment_lost))
	set_holder(user)
	update_human_holder()
	log_combat(user, C, "leashed")
	C.visible_message(span_notice("[user] attaches \the [src] to [C]."))
	return TRUE

/obj/item/leash/proc/on_human_deleted()
	SIGNAL_HANDLER
	release_human()

/obj/item/leash/proc/on_human_link_lost(datum/source, datum/component/removed)
	SIGNAL_HANDLER
	if(removed == human_link)
		release_human()

/obj/item/leash/proc/on_attachment_moved()
	SIGNAL_HANDLER
	addtimer(CALLBACK(src, PROC_REF(check_attachment), human_generation), 1, TIMER_UNIQUE)

/obj/item/leash/proc/check_attachment(generation)
	if(generation == human_generation && leash_pet && !valid_attachment())
		release_human()

/obj/item/leash/proc/on_attachment_lost()
	SIGNAL_HANDLER
	release_human()

/obj/item/leash/proc/release_human(remove_effect = TRUE)
	var/mob/living/carbon/target = leash_pet
	if(!target)
		return
	var/mob/living/previous_master = leash_master
	var/obj/item/attachment = leash_attachment
	leash_pet = null
	leash_master = null
	leash_freepet = null
	leash_attachment = null
	human_generation++
	human_strain_pending = FALSE
	UnregisterSignal(target, list(COMSIG_MOVABLE_MOVED, COMSIG_QDELETING, COMSIG_COMPONENT_REMOVING))
	if(attachment)
		UnregisterSignal(attachment, list(COMSIG_ITEM_DROPPED, COMSIG_MOVABLE_MOVED, COMSIG_QDELETING))
	var/datum/component/leash/old_link = human_link
	human_link = null
	if(!QDELETED(old_link))
		qdel(old_link)
	if(!QDELETED(target))
		if(remove_effect)
			target.remove_status_effect(/datum/status_effect/leash_pet)
		target.remove_status_effect(/datum/status_effect/leash_freepet)
	clear_master_effect(previous_master)
	w_class = initial(w_class)
	untie()
	set_holder(null)

/obj/item/leash/proc/clear_master_effect(mob/living/previous_master)
	if(QDELETED(previous_master))
		return
	for(var/obj/item/leash/other in previous_master.contents)
		if(other != src && other.leash_master == previous_master)
			return
	previous_master.remove_status_effect(/datum/status_effect/leash_owner)

/obj/item/leash/proc/update_human_holder()
	if(!leash_pet)
		return
	var/mob/living/new_master = (holder && holder != leash_pet && !tied_to) ? holder : null
	if(leash_master != new_master)
		var/mob/living/previous_master = leash_master
		leash_master = new_master
		clear_master_effect(previous_master)
		if(leash_master)
			leash_master.apply_status_effect(/datum/status_effect/leash_owner)
	if(!leash_master && !tied_to && holder != leash_pet)
		leash_freepet = leash_pet
		leash_pet.apply_status_effect(/datum/status_effect/leash_freepet)
	else
		leash_freepet = null
		leash_pet.remove_status_effect(/datum/status_effect/leash_freepet)

/obj/item/leash/proc/on_human_moved()
	SIGNAL_HANDLER
	if(!moving_human)
		queue_human_move()

/obj/item/leash/proc/queue_human_move()
	if(leash_pet)
		addtimer(CALLBACK(src, PROC_REF(update_human_move), human_generation), 1, TIMER_UNIQUE)

/obj/item/leash/proc/human_distance()
	var/turf/from = get_turf(leash_pet)
	var/turf/destination = get_turf(src)
	if(!from || !destination || from.z != destination.z)
		return INFINITY
	return get_dist(from, destination)

/obj/item/leash/proc/pull_human(atom/towards)
	if(!leash_pet || !towards || QDELETED(human_link) || moving_human)
		return FALSE
	var/turf/from = get_turf(leash_pet)
	var/turf/destination = get_turf(towards)
	if(!from || !destination || !isturf(leash_pet.loc) || from.z != destination.z || from == destination)
		return FALSE
	for(var/mob/M in from)
		if(M.density && M != leash_pet && M != leash_master)
			return FALSE
	moving_human = TRUE
	. = human_link.pull_to(get_step_towards(leash_pet, towards))
	moving_human = FALSE

/obj/item/leash/proc/update_human_move(generation)
	if(generation != human_generation || !leash_pet)
		return
	if(!valid_attachment() || QDELETED(human_link))
		release_human()
		return
	if((holder && !is_held_by(holder)) || (!holder && !tied_to && !isturf(loc)))
		queue_holder_update()
		return
	human_link.redraw_manual_beam()
	if(holder == leash_pet)
		return
	var/dist = human_distance()
	if(dist > 7)
		release_human()
		return
	if(leash_master || tied_to)
		if(dist > (tied_to ? HALTER_TIE_DISTANCE : HALTER_LEAD_DISTANCE))
			pull_human(leash_master ? leash_master : src)
			if(leash_master && leash_pet?.cmode && leash_master.m_intent == MOVE_INTENT_RUN)
				leash_master.stamina_add(1)
	else if(isturf(loc))
		moving_human = TRUE
		for(var/i in 1 to min(2, max(0, dist - 1)))
			if(!step_towards(src, leash_pet))
				break
		moving_human = FALSE
	if(leash_pet && human_distance() > 3 && !human_strain_pending)
		human_strain_pending = TRUE
		addtimer(CALLBACK(src, PROC_REF(check_human_strain), human_generation), 3, TIMER_UNIQUE)

/obj/item/leash/proc/check_human_strain(generation)
	if(generation != human_generation || !leash_pet)
		return
	human_strain_pending = FALSE
	if(human_distance() > 3 && leash_master)
		leash_pet.visible_message(span_warning("[leash_pet] is pulled to the ground by their leash!"), span_warning("You are pulled to the ground by your leash!"))
		leash_pet.apply_effect(20, EFFECT_KNOCKDOWN, 0)
	if(human_distance() > 5)
		addtimer(CALLBACK(src, PROC_REF(check_human_snap), human_generation), 3, TIMER_UNIQUE)

/obj/item/leash/proc/check_human_snap(generation)
	if(generation != human_generation || !leash_pet || human_distance() <= 5)
		return
	leash_pet.visible_message(span_warning("The leash snaps free from [leash_pet]!"))
	leash_pet.apply_effect(20, EFFECT_KNOCKDOWN, 0)
	leash_pet.adjustOxyLoss(5)
	release_human()

/obj/item/leash/attack_self(mob/user)
	if(leash_pet)
		if(user != leash_master || !is_held_by(leash_master) || world.time < last_yank + 15)
			return
		last_yank = world.time
		pull_human(leash_master)
		if(leash_pet)
			log_combat(user, leash_pet, "leash-yanked")
			leash_pet.visible_message(span_warning("[user] yanks [leash_pet] closer with \the [src]."))
		return
	. = ..()
	short_lead = !short_lead
	trail = null
	apply_lead()
	to_chat(user, span_notice(short_lead ? "I shorten the lead." : "I loosen the lead."))

/obj/item/leash/Moved(atom/oldloc, direction, forced = FALSE)
	. = ..()
	if(leash_pet || LAZYLEN(led) || tied_to)
		queue_holder_update()
		if(!moving_human)
			queue_human_move()

/obj/item/leash/equipped(mob/user, slot, initial = FALSE, silent = FALSE)
	. = ..()
	queue_holder_update()

/obj/item/leash/dropped(mob/user, silent)
	. = ..()
	queue_holder_update()

/obj/item/leash/proc/queue_holder_update()
	addtimer(CALLBACK(src, PROC_REF(reconcile_holder)), 1, TIMER_UNIQUE)

/obj/item/leash/proc/is_held_by(mob/living/candidate)
	return !QDELETED(candidate) && loc == candidate && (candidate.is_holding(src) || candidate.get_item_by_slot(SLOT_BELT_L) == src || candidate.get_item_by_slot(SLOT_BELT_R) == src)

/obj/item/leash/proc/reconcile_holder()
	if(QDELETED(src))
		return
	if(!leash_pet && !LAZYLEN(led))
		set_holder(null)
		return
	var/mob/living/new_holder
	if(isliving(loc) && !tied_to)
		var/mob/living/candidate = loc
		if(is_held_by(candidate))
			new_holder = candidate
	set_holder(new_holder)
	if(!holder && !tied_to && LAZYLEN(led))
		release_all()
	if(leash_pet)
		if(!holder && !tied_to && !isturf(loc))
			release_human()
			return
		update_human_holder()
		queue_human_move()

/obj/item/leash/pre_attack(atom/target, mob/living/user, params)
	var/static/list/tie_posts = typecacheof(list(
		/obj/structure/fluff/railing,
		/obj/structure/flora/roguetree,
		/obj/structure/flora/newtree,
	))
	if(..())
		return TRUE
	if(iscarbon(target))
		attack(target, user)
		return TRUE
	if(isanimal(target))
		put_on(target, user)
		return TRUE
	if((LAZYLEN(led) || leash_pet) && is_type_in_typecache(target, tie_posts))
		tie(target, user)
		return TRUE
	return FALSE

/obj/item/leash/attack_hand(mob/user)
	if(!tied_to)
		return ..()
	var/obj/structure/post = tied_to
	untie()
	. = ..()
	queue_holder_update()
	if(loc != user)
		release_all()
		return
	apply_lead()
	user.visible_message(span_notice("[user] unties the leash from \the [post]."), span_notice("I untie the leash from \the [post]."))

/obj/item/leash/proc/set_holder(mob/living/new_holder)
	if(holder == new_holder)
		return
	if(holder && holder != leash_pet)
		UnregisterSignal(holder, list(COMSIG_MOVABLE_MOVED, COMSIG_QDELETING))
	holder = new_holder
	trail = null
	if(holder && holder != leash_pet)
		RegisterSignal(holder, COMSIG_MOVABLE_MOVED, PROC_REF(on_holder_moved))
		RegisterSignal(holder, COMSIG_QDELETING, PROC_REF(on_holder_lost))

/obj/item/leash/proc/on_holder_lost(datum/source)
	SIGNAL_HANDLER
	set_holder(null)
	release_human()
	release_all()

/obj/item/leash/proc/on_holder_moved(mob/source, atom/old_loc)
	SIGNAL_HANDLER
	queue_human_move()
	if(!short_lead || tied_to || !LAZYLEN(led))
		return
	var/turf/left = get_turf(old_loc)
	if(!left || left == get_turf(source))
		return
	if(!trail)
		trail = list()
	trail.Insert(1, left)
	if(length(trail) > HALTER_MAX_LED)
		trail.len = HALTER_MAX_LED
	addtimer(CALLBACK(src, PROC_REF(walk_trail)), 1, TIMER_UNIQUE)

/obj/item/leash/proc/walk_trail()
	if(!short_lead || tied_to || !holder)
		return
	for(var/i in 1 to min(LAZYLEN(led), LAZYLEN(trail)))
		var/mob/living/simple_animal/animal = led[i]
		var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
		if(leash?.owner == src && !animal.client)
			leash.pull_to(trail[i])

/obj/item/leash/proc/put_on(mob/living/simple_animal/animal, mob/living/user)
	if(LAZYLEN(led) && (animal in led))
		user.visible_message(span_notice("[user] takes the leash off \the [animal]."), span_notice("I take the leash off \the [animal]."))
		release(animal)
		return
	if(leash_pet || tied_to)
		to_chat(user, span_warning("This leash is already in use."))
		return
	if(animal.stat == DEAD || animal.client || (!HAS_TRAIT(animal, TRAIT_DOMESTIC_ANIMAL) && !animal.tame))
		to_chat(user, span_warning("I can't lead \the [animal]."))
		return
	if(animal.GetComponent(/datum/component/leash))
		to_chat(user, span_warning("\The [animal] is already haltered."))
		return
	if(LAZYLEN(led) >= HALTER_MAX_LED)
		to_chat(user, span_warning("This leash is full."))
		return
	animal.hold_still()
	if(!do_after(user, HALTER_TIE_TIME, target = animal) || QDELETED(src) || QDELETED(user) || QDELETED(animal) || animal.stat == DEAD || animal.GetComponent(/datum/component/leash) || LAZYLEN(led) >= HALTER_MAX_LED || leash_pet || tied_to || animal.client || (!HAS_TRAIT(animal, TRAIT_DOMESTIC_ANIMAL) && !animal.tame) || !user.is_holding(src) || !user.Adjacent(animal))
		return
	set_holder(user)
	LAZYADD(led, animal)
	ADD_TRAIT(animal, TRAIT_HALTERED, REF(src))
	RegisterSignal(animal, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_MOVABLE_BUCKLE, COMSIG_MOB_LOGIN), PROC_REF(on_led_lost))
	RegisterSignal(animal, COMSIG_COMPONENT_REMOVING, PROC_REF(on_animal_component_removed))
	animal.AddComponent(/datum/component/leash, src, HALTER_LEAD_DISTANCE, null, null, "fishing_line", 'icons/effects/beam.dmi', FALSE, null, null, rope_color, HALTER_SNAP_DISTANCE)
	if(!animal.GetComponent(/datum/component/leash))
		release(animal)
		return
	apply_lead()
	user.visible_message(span_notice("[user] leashes \the [animal]."), span_notice("I leash \the [animal]."))

/obj/item/leash/proc/tie(obj/structure/post, mob/living/user)
	if(!do_after(user, HALTER_TIE_TIME, target = post) || QDELETED(src) || QDELETED(user) || (!LAZYLEN(led) && !leash_pet) || tied_to || QDELETED(post) || !user.is_holding(src) || !user.Adjacent(post))
		return
	tied_to = post
	apply_lead()
	if(!user.transferItemToLoc(src, get_turf(post)))
		tied_to = null
		apply_lead()
		return
	anchored = TRUE
	set_holder(null)
	update_human_holder()
	queue_human_move()
	RegisterSignal(post, COMSIG_QDELETING, PROC_REF(on_post_lost))
	user.visible_message(span_notice("[user] ties the leash to \the [post]."), span_notice("I tie the leash to \the [post]."))

/obj/item/leash/proc/apply_lead()
	var/place = 0
	for(var/mob/living/simple_animal/animal as anything in led)
		place++
		var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
		if(!leash || leash.owner != src)
			continue
		leash.tight = short_lead && !tied_to
		leash.set_distance(tied_to ? HALTER_TIE_DISTANCE : (short_lead ? place : HALTER_LEAD_DISTANCE))

/obj/item/leash/proc/untie()
	if(!tied_to)
		return
	UnregisterSignal(tied_to, COMSIG_QDELETING)
	tied_to = null
	anchored = FALSE

/obj/item/leash/proc/release(mob/living/simple_animal/animal)
	if(!LAZYLEN(led) || !(animal in led))
		return
	UnregisterSignal(animal, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH, COMSIG_MOVABLE_BUCKLE, COMSIG_MOB_LOGIN, COMSIG_COMPONENT_REMOVING))
	LAZYREMOVE(led, animal)
	REMOVE_TRAIT(animal, TRAIT_HALTERED, REF(src))
	var/datum/component/leash/leash = animal.GetComponent(/datum/component/leash)
	if(!QDELETED(leash) && leash.owner == src)
		qdel(leash)
	if(!LAZYLEN(led))
		untie()
		set_holder(null)
	else
		apply_lead()

/obj/item/leash/proc/release_all()
	for(var/mob/living/simple_animal/animal as anything in led?.Copy())
		release(animal)
	untie()

/obj/item/leash/proc/on_led_lost(datum/source)
	SIGNAL_HANDLER
	release(source)

/obj/item/leash/proc/on_post_lost(datum/source)
	SIGNAL_HANDLER
	release_human()
	release_all()

/obj/item/leash/proc/on_animal_component_removed(mob/living/simple_animal/animal, datum/component/removed)
	SIGNAL_HANDLER
	if(istype(removed, /datum/component/leash))
		var/datum/component/leash/link = removed
		if(link.owner == src && LAZYLEN(led) && (animal in led))
			animal.visible_message(span_warning("\The [animal] pulls free of the leash!"))
			release(animal)

/proc/leashed_by_other(mob/living/L)
	var/datum/component/leash/link = L.GetComponent(/datum/component/leash)
	if(!link || !istype(link.owner, /obj/item/leash))
		return FALSE
	var/obj/item/leash/leash = link.owner
	if(leash.leash_pet == L)
		return (leash.leash_master && leash.leash_master != L) || !!leash.tied_to
	if(LAZYLEN(leash.led) && (L in leash.led))
		return !!leash.holder || !!leash.tied_to
	return FALSE

/proc/get_master_leashed_mobs(mob/living/L, do_not_remove = TRUE)
	var/list/result = list()
	for(var/obj/item/leash/leash in L.contents)
		if(leash.leash_master == L && leash.leash_pet && leash.is_held_by(L))
			if(leash.human_distance() <= 5 && (leash.leash_pet in view(5, L)))
				result |= leash.leash_pet
			else if(!do_not_remove)
				leash.release_human()
		if(leash.holder == L && !leash.tied_to && leash.is_held_by(L))
			for(var/mob/living/simple_animal/animal as anything in leash.led?.Copy())
				var/turf/here = get_turf(animal)
				var/turf/there = get_turf(L)
				if(here && there && here.z == there.z && get_dist(here, there) <= 5 && (animal in view(5, L)))
					result |= animal
				else if(!do_not_remove)
					leash.release(animal)
	return result

/proc/get_freepet_leash(atom/movable/subject)
	if(!isliving(subject))
		return null
	var/datum/component/leash/link = subject.GetComponent(/datum/component/leash)
	if(link && istype(link.owner, /obj/item/leash))
		var/obj/item/leash/leash = link.owner
		if(leash.leash_freepet == subject)
			return leash
	return null

/proc/detach_mob_leashes(mob/living/M)
	var/datum/component/leash/link = M.GetComponent(/datum/component/leash)
	if(link && istype(link.owner, /obj/item/leash))
		var/obj/item/leash/leash = link.owner
		if(leash.leash_pet == M)
			leash.release_human()
		else
			leash.release(M)
	for(var/obj/item/leash/leash in M.contents)
		leash.release_human()
		leash.release_all()

/obj/item/catbell
	name = "catbell"
	desc = "A small jingly catbell."
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	icon_state = "catbell"
	lefthand_file = 'icons/mob/inhands/weapons/swords_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/swords_righthand.dmi'
	throw_range = 4
	force = 1
	throwforce = 1
	resistance_flags = FIRE_PROOF
	w_class = WEIGHT_CLASS_TINY
	var/last_ring

/obj/item/catbell/cow
	name = "cowbell"
	desc = "A small jingly cowbell"
	icon_state = "cowbell"

/obj/item/catbell/attack_self(mob/living/user)
	if(world.time < last_ring + 15)
		return
	user.visible_message(span_info("[user] starts ringing the [src]."))
	playsound(src, 'sound/items/jinglebell1.ogg', 100, extrarange = 8, ignore_walls = TRUE)
	flick("bell_commonpressed", src)
	last_ring = world.time


//Bell attachment onto collars
/obj/item/catbell/attack(mob/living/carbon/target, mob/living/user)
	var/obj/item/clothing/neck/roguetown/collar/leather/collar = target.get_item_by_slot(SLOT_NECK)
	if(!istype(collar))
		to_chat(user, "[target] needs a collar to attach the bell!")
		return
	if(collar.bell)
		to_chat(user, "[target]'s collar already has a bell!")
		return
	target.visible_message(span_warning("[user] raises \the [src] to [target]'s neck!"), span_warning("[user] begins raising \the [src] to my neck!"), span_hear("I hear \a [src] jingling."), ignored_mobs = user)
	to_chat(user, span_warning("I begin raising \the [src] to [target]'s neck!"))
	if(!do_mob(user, target, target.handcuffed ? 0.5 SECONDS : 5 SECONDS))
		return
	log_combat(user, target, "put a bell on")
	user.visible_message(span_warning("[target] has had \a [src] clipped onto [target.p_their()] [collar.name] by [user]!"), span_warning("I clip \a [src] onto [target]'s [collar.name]!"))
	collar.bell = TRUE
	collar.bellsound = TRUE
	collar.AddComponent(/datum/component/squeak, SFX_COLLARJINGLE, 50, 100, 1)
	if(istype(src, /obj/item/catbell/cow))
		collar.icon_state = /obj/item/clothing/neck/roguetown/collar/bell/cowbell::icon_state
		collar.desc = "A leather collar with a jingly cowbell attached."
		collar.name = "cowbell collar"
	else
		collar.icon_state = /obj/item/clothing/neck/roguetown/collar/bell/catbell::icon_state
		collar.desc = "A leather collar with a jingling catbell attached."
		collar.name = "catbell collar"
	target.update_inv_neck()
	forceMove(collar) // move us inside the collar so that if we salvage it, we get the bell back


/datum/crafting_recipe/roguetown/smithing/catbell
	name = "catbell"
	result = /obj/item/catbell
	reqs = list(/obj/item/ingot/iron = 1)
	category = "Smithing"
	req_table = TRUE
	always_availible = TRUE

/datum/crafting_recipe/roguetown/smithing/cowbell
	name = "cowbell"
	result = /obj/item/catbell/cow
	reqs = list(/obj/item/ingot/iron = 1)
	category = "Smithing"
	req_table = TRUE
	always_availible = TRUE

/obj/item/clothing/neck/roguetown/collar
	leashable = TRUE
	bellsound = TRUE
	bell = TRUE

/obj/item/clothing/neck/roguetown/collar/leather
	name = "leather collar"
	desc = "A sturdy leather collar."
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/mob/collars_leashes.dmi'
	icon_state = "leathercollar"
	item_state = "leathercollar"
	leashable = TRUE
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5

/obj/item/clothing/neck/roguetown/collar/bell/cowbell
	name = "cowbell collar"
	desc = "A leather collar with a jingly cowbell attached."
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/mob/collars_leashes.dmi'
	icon_state = "cowbellcollar"
	item_state = "cowbellcollar"
	leashable = TRUE
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5
	bellsound = TRUE

/obj/item/clothing/neck/roguetown/collar/bell/catbell
	name = "catbell collar"
	desc = "A leather collar with a jingling catbell attached."
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/mob/collars_leashes.dmi'
	icon_state = "catbellcollar"
	item_state = "catbellcollar"
	leashable = TRUE
	resistance_flags = FIRE_PROOF
	dropshrink = 0.5
	bellsound = TRUE

//This right here is how you init components without copying the same bloody init repeatedly like how armorcode does it. I really don't like how this is done in the rest of the codebase. So have a proper example ~Neri
/obj/item/clothing/neck/roguetown/collar/bell/Initialize(mapload)
	if(bellsound == TRUE)
		. = ..()
		AddComponent(/datum/component/squeak, SFX_COLLARJINGLE, 50, 100, 1) //We want squeak so wearer jingles if touched while wearing collar
