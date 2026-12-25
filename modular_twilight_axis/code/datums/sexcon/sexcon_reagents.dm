/datum/reagent/consumable/ethanol/beer/emberwine
	name = "Emberwine"
	boozepwr = 10
	taste_description = "searing sweetness"
	taste_mult = 0.5
	quality = DRINK_VERYGOOD
	metabolization_rate = 0.02 * REAGENTS_METABOLISM
	overdose_threshold = 16
	addiction_threshold = 48 //Five sips, or a full goblet (and then some, because it metabolizes while you're drinking)
	var/addiction_permanent = TRUE
	color = "#721a46"

/datum/reagent/consumable/ethanol/beer/emberwine/on_mob_metabolize(mob/living/carbon/human/C)
	..()
	var/datum/component/arousal/arc = C.GetComponent(/datum/component/arousal)
	if(arc)
		arc.aphrodisiac++

/datum/reagent/consumable/ethanol/beer/emberwine/on_mob_end_metabolize(mob/living/carbon/human/C)
	var/datum/component/arousal/arc = C.GetComponent(/datum/component/arousal)
	if(arc)
		arc.aphrodisiac--
	..()

/datum/reagent/consumable/ethanol/beer/emberwine/on_mob_life(mob/living/carbon/human/C)
	switch(current_cycle)
		if(0 to 19)
			current_cycle++
			return //Dormant
		if(20)
			if(!HAS_TRAIT(C, TRAIT_DETACHED))
				to_chat(C, "<span class='aphrodisiac'>You feel a warm glow spreading through your stomach.</span>")
		if(21 to 25)
			var/list/arousal_data = list()
			SEND_SIGNAL(C, COMSIG_SEX_GET_AROUSAL, arousal_data)
			if(arousal_data["arousal"] < 50)
				SEND_SIGNAL(C, COMSIG_SEX_ADJUST_AROUSAL, 3)
		if(26 to INFINITY)
			var/detached = HAS_TRAIT(C, TRAIT_DETACHED)
			if(overdosed || !detached)
				C.apply_status_effect(/datum/status_effect/debuff/emberwine)

			SEND_SIGNAL(C, COMSIG_SEX_FREEZE_AROUSAL, FALSE)
			var/list/arousal_data = list()
			SEND_SIGNAL(C, COMSIG_SEX_GET_AROUSAL, arousal_data)
			if(arousal_data["arousal"] < 50)
				SEND_SIGNAL(C, COMSIG_SEX_SET_AROUSAL, 50)

			if(!detached && prob(8))
				var/high_message = pick("Your stomach feels hot.", "Your skin feels prickly to the touch.", "Your loins throb involuntarily.", "Your heart beats irregularly.", "You feel cold sweat running down your neck.")
				C.emote("blush", forced = TRUE)
				to_chat(C, "<span class='love_high'>[high_message]</span>")
	return ..()

/datum/reagent/consumable/ethanol/beer/emberwine/overdose_start(mob/living/carbon/human/C)
	if(current_cycle < 26)
		C.apply_status_effect(/datum/status_effect/debuff/emberwine)

	var/detached = HAS_TRAIT(C, TRAIT_DETACHED)
	var/skipped_warmup = current_cycle < 20
	if(skipped_warmup)
		current_cycle = 20
		if(!detached)
			to_chat(C, "<span class='aphrodisiac'>You feel a warm glow spreading through your stomach.</span>")

	if(!detached)
		if(skipped_warmup)
			addtimer(CALLBACK(src, PROC_REF(show_overdose_flush), C), 1 SECONDS)
		else
			show_overdose_flush(C)

	metabolization_rate = 0.1 * REAGENTS_METABOLISM //Purges faster while overdosing because this is really debilitating
	var/datum/component/arousal/arc = C.GetComponent(/datum/component/arousal)
	if(arc)
		arc.aphrodisiac++

/datum/reagent/consumable/ethanol/beer/emberwine/proc/show_overdose_flush(mob/living/carbon/human/C)
	if(QDELETED(C))
		return

	to_chat(C, "<span class='aphrodisiac'>The glow in your stomach spreads, rushing to your head and warming your face.</span>")
	C.emote("shiver", forced = TRUE)

/datum/reagent/consumable/ethanol/beer/emberwine/overdose_process(mob/living/carbon/human/C)
	if(prob(5) && !HAS_TRAIT(C, TRAIT_DETACHED))
		C.emote("shiver", forced = TRUE)

/datum/reagent/consumable/ethanol/beer/emberwine/addiction_act_stage3(mob/living/carbon/human/C)
	if(prob(20))
		to_chat(C, span_danger("I have an intense craving for [name]."))
		var/list/arousal_data = list()
		SEND_SIGNAL(C, COMSIG_SEX_GET_AROUSAL, arousal_data)
		if(arousal_data["arousal"] < 50)
			SEND_SIGNAL(C, COMSIG_SEX_ADJUST_AROUSAL, 3)
	if(istype(C, /mob/living/carbon/human))
		var/mob/living/carbon/human/H = C
		if(!H.has_flaw(/datum/charflaw/addiction/lovefiend))
			var/datum/charflaw/addiction/lovefiend/F = new
			H.charflaws += F
			F.on_mob_creation(H)
	return

/datum/reagent/consumable/ethanol/beer/emberwine/addiction_act_stage4(mob/living/carbon/human/C)
	SEND_SIGNAL(C, COMSIG_SEX_FREEZE_AROUSAL, TRUE)
	SEND_SIGNAL(C, COMSIG_SEX_SET_AROUSAL, 40)
	var/datum/component/arousal/arc = C.GetComponent(/datum/component/arousal)
	if(arc && arc.aphrodisiac < 1.5)
		arc.aphrodisiac = 1.5
	if(prob(10))
		to_chat(C, span_boldannounce("The feeling in your loins has subsided to a dull ache. Only more [name] would scratch the itch..."))
	return
