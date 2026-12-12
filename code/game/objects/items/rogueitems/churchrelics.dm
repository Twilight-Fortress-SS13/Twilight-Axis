///Кадило для церкви десяти

/obj/item/flashlight/flare/torch/lantern/tennite_censer
	name = "Censer of the Ten"
	desc = "A finely wrought thurible whose fragrant smoke carries the blessing of the Ten."
	icon = 'icons/roguetown/items/undivided_censer.dmi'
	icon_state = "undivided_censer"
	item_state = "undivided_censer"
	lefthand_file = 'icons/roguetown/items/undivided_censer.dmi'
	righthand_file = 'icons/roguetown/items/undivided_censer.dmi'
	experimental_inhand = FALSE
	light_outer_range = 8
	light_color = "#ffd900"
	possible_item_intents = list(/datum/intent/flail/smash/golgotha)
	fuel = 999 MINUTES
	force = 30
	var/obj/item/church_incense/loaded_incense
	var/next_incense_effect
	var/next_incense_smoke
	var/last_incense_process

/obj/item/flashlight/flare/torch/lantern/tennite_censer/proc/get_censer_hand_state()
	if(!ishuman(loc))
		return
	var/mob/living/carbon/human/holder = loc
	var/hand_index = holder.get_held_index_of_item(src)
	var/hand = (hand_index % 2) ? "lefthand" : "righthand"
	var/body_type = "human"
	if(istype(holder.dna?.species, /datum/species/human/halfelf) || istype(holder.dna?.species, /datum/species/halforc))
		body_type = "half"
	var/gender = (holder.gender == FEMALE) ? "fem" : "male"
	return "und_censer_[body_type]_[gender]_[hand]"

/obj/item/flashlight/flare/torch/lantern/tennite_censer/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	if(isinhands && !override_state)
		override_state = get_censer_hand_state()
	return ..()

/obj/item/flashlight/flare/torch/lantern/tennite_censer/worn_overlays(isinhands = FALSE, icon_file)
	. = ..()
	if(!isinhands || !on)
		return
	var/hand_state = get_censer_hand_state()
	if(hand_state)
		. += mutable_appearance(icon_file, "[hand_state]_light")

/obj/item/flashlight/flare/torch/lantern/tennite_censer/update_brightness(mob/user = null)
	..()
	icon_state = on ? "undivided_censer_open" : "undivided_censer"
	item_state = on ? "undivided_censer_open" : "undivided_censer"

/datum/intent/splash/tennite_censer
	name = "splash"
	no_attack = TRUE

/obj/item/flashlight/flare/torch/lantern/tennite_censer/proc/is_church_role(mob/user)
	return user && (user.job in GLOB.church_positions)

/obj/item/flashlight/flare/torch/lantern/tennite_censer/attack(mob/living/M, mob/living/user)
	if(user.used_intent?.type in list(/datum/intent/bless, /datum/intent/splash/tennite_censer))
		return FALSE
	return ..()

/obj/item/flashlight/flare/torch/lantern/tennite_censer/examine(mob/user)
	. = ..()
	if(fuel > 0)
		. += span_info("Activate in your hand to open it.")
		. += span_info("When opened, use the 'BLESS' intent to anoint Tennite silver weapons or sprinkle worshippers of the Ten. Sprinkled worshippers gain increased Willpower, Constitution, and Fortune for a time.")
		. += span_info("The 'SPLASH' intent sprays fragrant incense in a three-tile cone. It lifts the spirits of the faithful, but unsettles Zizo's followers and Ascendants.")
	if(loaded_incense)
		. += span_notice("Loaded with [loaded_incense.name]. It burns for five minutes while the censer is open.")
		. += span_info("Right-click the closed censer to remove the incense.")
	else
		. += span_info("It has no incense loaded.")
	if(fuel <= 0)
		. += span_info("It is gone.")

/obj/item/flashlight/flare/torch/lantern/tennite_censer/attackby(obj/item/I, mob/user, params)
	if(!istype(I, /obj/item/church_incense))
		return ..()
	if(on)
		to_chat(user, span_warning("Extinguish [src] before loading incense."))
		return TRUE
	if(loaded_incense)
		to_chat(user, span_warning("[src] already has incense loaded."))
		return TRUE
	if(!user.transferItemToLoc(I, src))
		return TRUE
	loaded_incense = I
	loaded_incense.burn_remaining = 5 MINUTES
	to_chat(user, span_notice("I load [I] into [src]."))
	return TRUE

/obj/item/flashlight/flare/torch/lantern/tennite_censer/rmb_self(mob/user, keybind = FALSE)
	if(keybind || on || !loaded_incense || loc != user)
		return ..()
	var/obj/item/church_incense/incense_to_unload = loaded_incense
	loaded_incense = null
	last_incense_process = 0
	user.put_in_hands(incense_to_unload)
	to_chat(user, span_notice("I remove [incense_to_unload] from [src]."))
	return TRUE

/obj/item/flashlight/flare/torch/lantern/tennite_censer/attack_self(mob/user)
	if(fuel <= 0)
		to_chat(user, span_info("It is gone."))
		return
	if(on)
		turn_off()
		return
	playsound(src.loc, 'sound/items/censer_on.ogg', 100)
	possible_item_intents = list(/datum/intent/flail/smash/golgotha)
	if(is_church_role(user))
		possible_item_intents += list(/datum/intent/bless, /datum/intent/splash/tennite_censer)
	user.update_a_intents()
	on = TRUE
	next_incense_effect = world.time + 10 SECONDS
	next_incense_smoke = world.time
	last_incense_process = world.time
	update_brightness()
	if(soundloop)
		soundloop.start()
	if(ismob(loc))
		var/mob/M = loc
		M.update_inv_hands()
	START_PROCESSING(SSobj, src)

/obj/item/flashlight/flare/torch/lantern/tennite_censer/process()
	..()
	if(!on || !loaded_incense)
		return
	if(QDELETED(loaded_incense))
		loaded_incense = null
		return
	loaded_incense.burn_remaining -= world.time - last_incense_process
	last_incense_process = world.time
	if(loaded_incense.burn_remaining <= 0)
		visible_message(span_notice("The [loaded_incense.name] in [src] burns away."))
		QDEL_NULL(loaded_incense)
		return
	var/turf/smoke_center = get_turf(src)
	if(next_incense_smoke <= world.time && smoke_center)
		var/list/smoke_turfs = list()
		for(var/turf/T in range(2, smoke_center))
			smoke_turfs += T
		if(length(smoke_turfs))
			new /obj/effect/temp_visual/small_smoke(pick(smoke_turfs))
		next_incense_smoke = world.time + 2 SECONDS
	if(next_incense_effect <= world.time && smoke_center)
		for(var/mob/living/carbon/C in range(2, smoke_center))
			if(!(C.patron?.type in ALL_DIVINE_PATRONS))
				continue
			loaded_incense.apply_effect(C)
		next_incense_effect = world.time + 1 SECONDS

/obj/item/flashlight/flare/torch/lantern/tennite_censer/turn_off()
	..()
	last_incense_process = 0
	possible_item_intents = list(/datum/intent/flail/smash/golgotha)
	if(ismob(loc))
		var/mob/M = loc
		M.update_a_intents()

/obj/item/flashlight/flare/torch/lantern/tennite_censer/afterattack(atom/movable/A, mob/user, proximity)
	if(on && user.used_intent?.type in list(/datum/intent/bless, /datum/intent/splash/tennite_censer) && !is_church_role(user))
		to_chat(user, span_warning("Only members of the local Church of Ten may do that!."))
		return
	if(on && user.used_intent?.type == /datum/intent/splash/tennite_censer)
		var/splash_direction = get_dir(user, A)
		if(!splash_direction)
			splash_direction = user.dir
		user.visible_message(span_notice("[user] splashes a fragrant cloud of incense from [src]!"))
		var/list/splash_targets = cone(user, list(splash_direction), range(3, user))
		for(var/turf/T in splash_targets)
			new /obj/effect/temp_visual/censer_dust(T)
		for(var/mob/living/carbon/human/H in splash_targets)
			if(H.stat == DEAD || H.patron?.type in OLD_GOD_PATRON)
				continue
			if(H.patron?.type == /datum/patron/inhumen/zizo || H.mind?.special_role == ROLE_ASCENDANT)
				H.add_stress(/datum/stressevent/blessed_evil)
			else if(H.patron?.type in ALL_DIVINE_PATRONS)
				H.add_stress(/datum/stressevent/blessed)
		return
	if(!on || user.used_intent?.type != /datum/intent/bless)
		. = ..()
		return
	if(!proximity)
		return
	if(isitem(A))
		var/datum/component/silverbless/CP = A.GetComponent(/datum/component/silverbless)
		if(!CP)
			to_chat(user, span_info("\The [A] cannot be blessed."))
			return
		if(CP.is_blessed)
			to_chat(user, span_info("\The [A] has already been blessed."))
			return
		if(!(CP.silver_type & SILVER_TENNITE))
			to_chat(user, span_info("\The [A] cannot receive Ten's blessings."))
			return
		playsound(user, 'sound/magic/censercharging.ogg', 100)
		user.visible_message(span_info("[user] holds \the [src] over \the [A]..."))
		if(!do_after(user, 5 SECONDS, target = A))
			return
		CP.try_bless(BLESSING_TENNITE)
		new /obj/effect/temp_visual/censer_dust(get_turf(A))
		return
	if(!ishuman(A))
		return
	var/mob/living/carbon/human/H = A
	if(!(H.patron?.type in ALL_DIVINE_PATRONS))
		to_chat(user, span_info("The censer's fragrance only affects worshippers of the Ten."))
		return
	if(H.has_status_effect(/datum/status_effect/buff/tennite_censer))
		to_chat(user, span_info("They have already received the censer's blessing."))
		return
	playsound(user, 'sound/magic/censercharging.ogg', 100)
	user.visible_message(span_info("[user] sprinkles \the [H] with fragrant incense..."))
	if(!do_after(user, 5 SECONDS, target = H))
		return
	if(!(H.patron?.type in ALL_DIVINE_PATRONS) || H.has_status_effect(/datum/status_effect/buff/tennite_censer))
		return
	H.apply_status_effect(/datum/status_effect/buff/tennite_censer)
	to_chat(H, span_hypnophrase("The fragrance of the Ten's incense invigorates you!"))
	playsound(H, 'sound/magic/holyshield.ogg', 100)
	new /obj/effect/temp_visual/censer_dust(get_turf(H))

/atom/movable/screen/alert/status_effect/buff/tennite_censer
	name = "The Ten's Blessing"
	desc = "The fragrant incense of the Ten strengthens me."
	icon_state = "censerbuff"

/datum/status_effect/buff/tennite_censer
	id = "tennite_censer"
	alert_type = /atom/movable/screen/alert/status_effect/buff/tennite_censer
	duration = 15 MINUTES
	effectedstats = list(STATKEY_WIL = 1, STATKEY_CON = 1, STATKEY_LCK = 1)

/datum/stressevent/incense_rose
	timer = 30 SECONDS
	stressadd = -5
	desc = span_green("The sweet fragrance of rose incense lifts my spirits.")

/obj/item/church_incense
	name = "incense"
	desc = "A stick of incense made to be burned in a censer."
	icon = 'icons/roguetown/items/undivided_censer.dmi'
	icon_state = "Incense_rose"
	item_state = "Incense_rose"
	lefthand_file = 'icons/roguetown/items/undivided_censer.dmi'
	righthand_file = 'icons/roguetown/items/undivided_censer.dmi'
	experimental_inhand = FALSE
	w_class = WEIGHT_CLASS_TINY
	var/inhand_state_prefix
	var/burn_remaining = 5 MINUTES

/obj/item/church_incense/proc/get_incense_hand_state()
	if(!ishuman(loc) || !inhand_state_prefix)
		return
	var/mob/living/carbon/human/holder = loc
	var/hand_index = holder.get_held_index_of_item(src)
	var/hand = (hand_index % 2) ? "LH" : "RH"
	var/body_type = "hum"
	if(istype(holder.dna?.species, /datum/species/human/halfelf) || istype(holder.dna?.species, /datum/species/halforc))
		body_type = "half"
	var/gender = (holder.gender == FEMALE) ? "F" : "M"
	return "[inhand_state_prefix]_[body_type]_[gender]_[hand]"

/obj/item/church_incense/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	if(isinhands && !override_state)
		override_state = get_incense_hand_state()
	return ..()

/obj/item/church_incense/proc/apply_effect(mob/living/carbon/target)
	return

/obj/item/church_incense/examine(mob/user)
	. = ..()
	. += span_info("Load it into a censer. Its effects reach living creatures while the censer burns.")

/obj/item/church_incense/blackberry
	name = "blackberry incense"
	desc = "Its dark, berry-sweet smoke fills the righteous followers of Ten with energy to live one more day."
	inhand_state_prefix = "Incense_b"
	icon_state = "Incense_blackberry"
	item_state = "Incense_blackberry"

/obj/item/church_incense/blackberry/apply_effect(mob/living/carbon/target)
	target.energy_add(10)

/obj/item/church_incense/calendula
	name = "calendula incense"
	desc = "Its gentle smoke gradually mends fleshwounds of those who faithful."
	inhand_state_prefix = "Incense_cal"
	icon_state = "Incense_calendula"
	item_state = "Incense_calendula"

/obj/item/church_incense/calendula/apply_effect(mob/living/carbon/target)
	if(HAS_TRAIT(target, TRAIT_NOREGEN))
		return
	target.adjustBruteLoss(-2.5, 0)
	target.adjustFireLoss(-2.5, 0)
	target.adjustOxyLoss(-2, 0)

/obj/item/church_incense/rose
	name = "rose incense"
	desc = "Its rich floral fragrance fills the heart with joy."
	inhand_state_prefix = "Incense_rose"
	icon_state = "Incense_rose"
	item_state = "Incense_rose"

/obj/item/church_incense/rose/apply_effect(mob/living/carbon/target)
	target.add_stress(/datum/stressevent/incense_rose)

/obj/item/church_incense/citrus
	name = "citrus incense"
	desc = "Its sharp, fresh smoke clears the veins of the faithful Ten worshippers from any poisons they suffer from."
	inhand_state_prefix = "Incense_citrus"
	icon_state = "Incense_citrus"
	item_state = "Incense_citrus"

/obj/item/church_incense/citrus/apply_effect(mob/living/carbon/target)
	if(HAS_TRAIT(target, TRAIT_NOREGEN))
		return
	target.adjustToxLoss(-2.5)
