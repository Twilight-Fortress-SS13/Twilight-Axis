#define PSYDONITE_SERMON_STAMINA_COST 25

/mob/living/carbon/human/Initialize(mapload)
	. = ..()
	RegisterSignal(src, SIGNAL_ADDTRAIT(TRAIT_INQUISITION), PROC_REF(on_inquisition_trait_gained))

/mob/living/carbon/human/proc/on_inquisition_trait_gained(datum/source)
	SIGNAL_HANDLER
	grant_psydonite_sermon()

/mob/living/carbon/human/proc/grant_psydonite_sermon()
	add_verb(src, /mob/living/carbon/human/proc/psydonite_sermon)

/mob/living/carbon/human/proc/psydonite_sermon()
	set name = "Preach"
	set category = "RoleUnique.Cleric"

	if(!can_preach_psydonite_sermon())
		return

	var/list/listeners = list()
	for(var/mob/living/carbon/human/listener in view(1, src))
		if(listener == src || !listener.Adjacent(src))
			continue
		var/listener_name = listener.name
		if(listeners[listener_name])
			listener_name = "[listener_name] ([length(listeners) + 1])"
		listeners[listener_name] = listener

	if(!length(listeners))
		to_chat(src, span_warning("No one stands close enough to hear my sermon."))
		return

	var/chosen_name = tgui_input_list(src, "Who will hear the word of PSYDON?", "SERMON", listeners)
	if(!chosen_name)
		return

	var/mob/living/carbon/human/listener = listeners[chosen_name]
	preach_psydonite_sermon(listener)

/mob/living/carbon/human/proc/can_preach_psydonite_sermon()
	if(!istype(patron, /datum/patron/old_god))
		to_chat(src, span_warning("I do not walk PSYDON's path. I have nothing to preach."))
		return FALSE

	if(stat != CONSCIOUS || incapacitated(ignore_restraints = TRUE))
		return FALSE

	if(cmode)
		to_chat(src, span_warning("I cannot preach with a weapon raised. I must lower my guard first."))
		return FALSE

	if(!can_speak_vocal())
		to_chat(src, span_warning("I cannot preach without a voice."))
		return FALSE

	if(stamina + PSYDONITE_SERMON_STAMINA_COST > max_stamina)
		to_chat(src, span_warning("I am too exhausted to preach."))
		return FALSE

	return TRUE

/mob/living/carbon/human/proc/can_hear_psydonite_sermon(mob/living/carbon/human/listener)
	if(!istype(listener) || listener == src)
		return FALSE

	if(!listener.Adjacent(src))
		to_chat(src, span_warning("I need to be closer to [listener] for them to hear me."))
		return FALSE

	if(listener.stat != CONSCIOUS || listener.IsSleeping())
		to_chat(src, span_warning("[listener] cannot hear my sermon in such a state."))
		return FALSE

	if(istype(listener.patron, /datum/patron/old_god))
		to_chat(src, span_info("[listener] already walks PSYDON's path."))
		return FALSE

	if(!listener.client || !listener.mind || HAS_TRAIT(listener, TRAIT_UNCONVERTIBLE) || HAS_TRAIT(listener, TRAIT_POSSESSED) || HAS_TRAIT(listener, TRAIT_RECENT_CONVERT))
		to_chat(src, span_info("They don't seem like they'll be receptive to my proselytizing..."))
		return FALSE

	if(istype(listener.patron, /datum/patron/vheslyn))
		to_chat(src, span_warning("Whatever [listener] serves, it does not listen to the word of men."))
		return FALSE

	if(listener.mind?.has_spell(/datum/action/cooldown/spell/mending/lesser))
		to_chat(src, span_info("Their faith is manifest as armor, bound to their very flesh... what could I possibly hope to accomplish here?"))
		return FALSE

	return TRUE

/mob/living/carbon/human/proc/preach_psydonite_sermon(mob/living/carbon/human/listener)
	if(!can_hear_psydonite_sermon(listener))
		return FALSE

	if(alert(src, "Do you wish to preach to [listener] and bring them to PSYDON? THIS IS NOT SOMETHING TO BE DONE LIGHTLY. THIS IS ONLY TO BE USED AFTER A CONVERSION IN ROLEPLAY.", "THE SERMON", "Yes", "No") != "Yes")
		return FALSE

	if(!can_preach_psydonite_sermon() || !can_hear_psydonite_sermon(listener))
		return FALSE

	stamina_add(PSYDONITE_SERMON_STAMINA_COST)

	visible_message(span_info("[src] speaks to [listener] in a low, steady voice, recounting the scripture of PSYDON..."), span_info("I recount the scripture to [listener], word by word, as I was taught."))

	var/convert_message = "[real_name] is preaching to you of PSYDON. Will you take up His path, and forswear any lesser 'gods'? THIS WILL CHANGE YOUR PATRON."
	var/list/result = list()
	var/list/poll_done = list()
	INVOKE_ASYNC(src, PROC_REF(poll_conversion), listener, convert_message, result, poll_done)

	if(!do_mob(src, listener, 10 SECONDS, can_move = FALSE) || cmode || listener.cmode)
		to_chat(src, span_warning("I lose my train of thought. The sermon falls apart."))
		return FALSE

	UNTIL(length(poll_done))
	if(!length(result))
		to_chat(src, span_warning("[listener] hears me out, but remains unmoved."))
		return FALSE

	if(!can_hear_psydonite_sermon(listener))
		return FALSE

	say("Embrace the truth!!")
	apply_psydonite_conversion(listener)
	return TRUE

/mob/living/carbon/human/proc/apply_psydonite_conversion(mob/living/carbon/human/new_convert)
	var/datum/patron/old_patron = new_convert.patron
	var/datum/patron/old_display_patron = new_convert.get_display_patron()

	if(istype(old_patron, /datum/patron/inhumen))
		REMOVE_TRAIT(new_convert, TRAIT_HERESIARCH, TRAIT_GENERIC)

	if(HAS_TRAIT(src, TRAIT_CLERGY))
		if(new_convert.real_name in GLOB.excommunicated_players)
			GLOB.excommunicated_players -= new_convert.real_name
		REMOVE_TRAIT(new_convert, TRAIT_EXCOMMUNICATED, TRAIT_GENERIC)
		new_convert.remove_stress(/datum/stressevent/excommunicated)

	var/was_cleric = FALSE
	if(new_convert.devotion)
		was_cleric = TRUE

		for(var/granted_spell in new_convert.devotion.granted_spells)
			new_convert.mind.RemoveSpell(granted_spell)

		var/datum/action/cooldown/spell/mark = new_convert.mind.get_spell(/datum/action/cooldown/spell/minion_mark, TRUE)
		if(mark && !mark.source_aspect)
			new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/minion_mark)
			new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/minion_order)

		new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_bolt)
		new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_bolt/inhumen)
		new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_blast)
		new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/projectile/divine_blast/inhumen)

		qdel(new_convert.devotion)

	new_convert.patron_culture = patron_culture
	new_convert.regional_patron = null
	var/datum/patron/display_patron = get_patron_aspect(/datum/patron/old_god)
	if(display_patron)
		new_convert.set_patron(display_patron)
	else
		new_convert.set_patron(/datum/patron/old_god)

	new_convert.mind.RemoveSpell(/datum/action/cooldown/spell/convert_heretic)

	if(was_cleric)
		new_convert.grant_psydonite_discipline(CLERIC_T0)

	add_stress(/datum/stressevent/convert/psydon)
	new_convert.add_stress(/datum/stressevent/convert/recipient)

	message_admins("CONVERSION (SERMON): [real_name] ([ckey]) has converted [new_convert.real_name] ([new_convert.ckey]) to PSYDON")
	log_game("CONVERSION (SERMON): [real_name] ([ckey]) converted [new_convert.real_name] ([new_convert.ckey]) to PSYDON")

	to_chat(src, span_notice("[new_convert.name] has taken up PSYDON's path."))
	to_chat(new_convert, span_danger("I turn my back on [get_god_name(old_display_patron || old_patron)]. From now on, I walk PSYDON's path."))

	GLOB.dominant_faith_tracker.handle_conversion(new_convert, old_patron)
	ADD_TRAIT(new_convert, TRAIT_RECENT_CONVERT, TRAIT_GENERIC)

#undef PSYDONITE_SERMON_STAMINA_COST
