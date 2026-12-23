#define ALCOHOL_BLOOD_RESTORE 10
////////////// I don't know who made this header before I refactored alcohols but I'm going to fucking strangle them because it was so ugly, holy Christ
// ALCOHOLS //
//////////////

/datum/reagent/consumable/ethanol
	name = "ethanol"
	description = "A well-known alcohol with a variety of applications."
	color = "#404030" // rgb: 64, 64, 48
	nutriment_factor = 0
	taste_description = "alcohol"
	metabolization_rate = 0.5 * REAGENTS_METABOLISM
	hydration_factor = 10 // Moving hydration up a level
	var/boozepwr = 25 //Higher numbers equal higher hardness, higher hardness equals more intense alcohol poisoning

/*
Boozepwr Chart
Note that all higher effects of alcohol poisoning will inherit effects for smaller amounts (i.e. light poisoning inherts from slight poisoning)
In addition, severe effects won't always trigger unless the drink is poisonously strong
All effects don't start immediately, but rather get worse over time; the rate is affected by the imbiber's alcohol tolerance

0: Non-alcoholic
1-10: Barely classifiable as alcohol - occasional slurring
11-20: Slight alcohol content - slurring
21-30: Below average - imbiber begins to look slightly drunk
31-40: Just below average - no unique effects
41-50: Average - mild disorientation, imbiber begins to look drunk
51-60: Just above average - disorientation, vomiting, imbiber begins to look heavily drunk
61-70: Above average - small chance of blurry vision, imbiber begins to look smashed
71-80: High alcohol content - blurry vision, imbiber completely shitfaced
81-90: Extremely high alcohol content - heavy toxin damage, passing out
91-100: Dangerously toxic - swift death
*/


/mob/living/carbon/proc/has_booze() // TA EDIT START
	if(!reagents)
		return FALSE
	for(var/datum/reagent/consumable/ethanol/booze in reagents.reagent_list)
		if(booze.volume > 0)
			return TRUE
	return FALSE // TA EDIT END

/datum/reagent/consumable/ethanol/on_mob_metabolize(mob/living/L)
	. = ..()
	if(HAS_TRAIT(L, TRAIT_ALCOHOL_INTOLERANCE))
		to_chat(L, span_warning("The alcohol burns as it spreads through my flesh!"))

/datum/reagent/consumable/ethanol/on_mob_life(mob/living/carbon/C)
	if(HAS_TRAIT(C, TRAIT_ALCOHOL_INTOLERANCE) && boozepwr > 0)
		C.adjustToxLoss(boozepwr * 0.01, 0) // poison to them: stronger alcohol hurts more (beer 0.25/tick, aqua vitae 1.5/tick)
	if(C.drunkenness < volume * boozepwr * ALCOHOL_THRESHOLD_MODIFIER || boozepwr < 0)
		var/booze_power = boozepwr
		var/alcohol_rate = ALCOHOL_RATE // TA EDIT START
		var/obj/item/organ/liver/liver = C.getorganslot(ORGAN_SLOT_LIVER)
		if(liver)
			alcohol_rate *= max(liver.alcohol_tolerance / ALCOHOL_RATE, 0.2)
		else
			alcohol_rate *= 2
		var/con_mult = 1 - ((C.STACON - 10) * 0.1)
		con_mult = max(con_mult, 0)
		if(isdwarf(C) || is_species(C, /datum/species/halforc))
			con_mult *= 0.8
		if(C.has_flaw(/datum/charflaw/addiction/alcoholic))
			con_mult *= 0.8
			if(con_mult <= 0)
				con_mult = 0.1
//		if(HAS_TRAIT(C, TRAIT_ALCOHOL_TOLERANCE))
//			alcohol_rate *= 0.5
		C.drunkenness = max((C.drunkenness + (sqrt(volume) * booze_power * alcohol_rate * con_mult)), 0) //Volume, power, and server alcohol rate effect how quickly one gets drunk
	if(C.blood_volume < BLOOD_VOLUME_NORMAL && !holder.has_reagent(/datum/reagent/water)) // TA EDIT END
		C.blood_volume = min(C.blood_volume + ALCOHOL_BLOOD_RESTORE, BLOOD_VOLUME_NORMAL)
//		if(boozepwr > 0)
//			var/obj/item/organ/liver/L = C.getorganslot(ORGAN_SLOT_LIVER)
//			if (istype(L))
//				L.applyOrganDamage(((max(sqrt(volume) * (boozepwr ** ALCOHOL_EXPONENT) * L.alcohol_tolerance, 0))/150))
	return ..()
#undef ALCOHOL_BLOOD_RESTORE

/datum/reagent/consumable/ethanol/reaction_obj(obj/O, reac_volume)
	if(istype(O, /obj/item/paper))
		var/obj/item/paper/paperaffected = O
		paperaffected.clearpaper()
		to_chat(usr, "<span class='notice'>[paperaffected]'s ink washes away.</span>")
	if(istype(O, /obj/item/book))
		if(reac_volume >= 5)
			var/obj/item/book/affectedbook = O
			affectedbook.dat = null
			O.visible_message("<span class='notice'>[O]'s writing is washed away by [name]!</span>")
		else
			O.visible_message("<span class='warning'>[O]'s ink is smeared by [name], but doesn't wash away!</span>")
	return

/datum/reagent/consumable/ethanol/reaction_mob(mob/living/M, method=TOUCH, reac_volume)//Splashing people with ethanol isn't quite as good as fuel.
	if(!isliving(M))
		return

	if(method in list(TOUCH, VAPOR, PATCH))
		M.adjust_fire_stacks(reac_volume / 15)

	return ..()
