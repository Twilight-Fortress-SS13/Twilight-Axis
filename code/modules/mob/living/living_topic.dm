/mob/living/Topic(href, href_list)
	var/observer_privilege = isobserver(usr)
	if(href_list["check_hb"] && (observer_privilege || usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY)))
		if(!observer_privilege)
			usr.visible_message(span_info("[usr] tries to hear [src]'s heartbeat."))
			if(!do_after(usr, 2 SECONDS, needhand = TRUE, target = src))
				return
		var/list/following_my_heart = check_heartbeat(usr)
		if(following_my_heart)
			to_chat(usr, span_info("[following_my_heart.Join("\n")]"))

	return ..()

/mob/living/proc/check_heartbeat(mob/user)
	var/list/message = list()
	if(!HAS_TRAIT(src, TRAIT_IRONMAN)) // more sovl
		if(stat >= DEAD || HAS_TRAIT(src, TRAIT_FAKEDEATH) || HAS_TRAIT(src, TRAIT_ROTMAN))
			message += "<B>No heartbeat...</B>"
		else
			message += "<B>The heart is still beating.</B>"
	else
		if(stat >= DEAD || HAS_TRAIT(src, TRAIT_FAKEDEATH))
			message += "<B>Their core lies silent...</B>"
		else
			message += "<B>Their core hums with lyfe.</B>"

	if(ishuman(src) && user.get_skill_level(/datum/skill/misc/medicine) >= SKILL_LEVEL_EXPERT) ///ВО ИМЯ СОХРАНЕНИЯ СРЕДНЕВЕКОВЫХ ВАЙБОВ
		var/mob/living/carbon/human/patient = src
		if(stat >= DEAD || HAS_TRAIT(patient, TRAIT_FAKEDEATH) || HAS_TRAIT(patient, TRAIT_NOBREATH))
			message += "<B>I'm listening to their chest, but I can't hear any breathing...</B>"
		else if(!patient.getorganslot(ORGAN_SLOT_LUNGS))
			message += "<B>[patient] has no lungs!</B>"
		else
			var/breathing_description
			if(patient.blood_volume <= BLOOD_VOLUME_BAD)
				breathing_description = "Their breathing is labored and fading."
			else if(patient.blood_volume < BLOOD_VOLUME_OKAY)
				breathing_description = "Their breathing is quick and uneven."
			else if(isdwarfmountain(patient))
				breathing_description = "Their breathing is deep and rumbling."
			else if(iself(patient))
				breathing_description = "Their breathing is quiet and measured."
			else if(isgoblinp(patient))
				breathing_description = "Their breathing sounds puerile."
			else if(isdracon(patient) || iskobold(patient))
				breathing_description = "I cannot pick their breathing through their thick scales!"
			else if(isaxian(patient))
				breathing_description = "Their breaths are so weak, I could barely hear them."
			else if(isconstruct(patient))
				breathing_description = "I hear no breathing, only the faint ticking of their wicked machinery."
			else if(isooze(patient))
				breathing_description = "Their breathing is faint and accompanied by loud wet wheezing."

			if(breathing_description)
				message += "<B>[breathing_description]</B>"
			else
				message += "<B>Even vesicular breath sounds are heard over the entire surface of their chest.</B>"

			if(patient.has_flaw(/datum/charflaw/addiction/smoker))
				message += "<B>I could also catch a dry, buzzing wheezing in their lungs...</B>"
			if(patient.has_status_effect(/datum/status_effect/buff/ozium))
				message += "<B>[patient]'s breathing is abnormally slow and calm.</B>"
			if(patient.has_status_effect(/datum/status_effect/buff/moondust) || patient.has_status_effect(/datum/status_effect/buff/moondust_purest))
				message += "<B>[patient]'s breathing is abnormally fast!</B>"
			if(patient.has_status_effect(/datum/status_effect/buff/druqks))
				message += "<B>[patient]'s breathing is irregular, both in pace and depth.</B>"
			if(patient.get_stress_amount() >= 11)
				message += "<B>[patient]'s breathing is fast and deep under heavy stress.</B>"
	var/list/soul_message = soul_examine(user)
	if(length(soul_message))
		message += soul_message
	return message

/mob/living/proc/soul_examine(mob/user)
	var/list/message = list()
	if(stat >= DEAD || HAS_TRAIT(src, TRAIT_FAKEDEATH) || HAS_TRAIT(src, TRAIT_ROTMAN))
		if(suiciding)
			message += "<span class='deadsay'>[p_they(TRUE)] commited suicide... Nothing can be done..."
		if(HAS_TRAIT(src, TRAIT_DNR))
			message += "<span class='deadsay'>[p_their(TRUE)] heart will never beat again...</span>"
		if(isobserver(user) || HAS_TRAIT(user, TRAIT_SOUL_EXAMINE) || HAS_TRAIT(user, TRAIT_ZIZOSIGHT) || (user.get_skill_level(/datum/skill/misc/medicine) >= SKILL_LEVEL_EXPERT))
			if(!key && !get_ghost(FALSE, TRUE))
				message += span_deadsay("[p_their(TRUE)] soul has departed...")
			else
				message += span_deadsay("[p_they(TRUE)] [p_are()] still earthbound.")
	return message

//Vrell - Moved this here
/mob/living/proc/has_penis()
	return gender == MALE

/mob/living/proc/has_testicles()
	return gender == MALE

/mob/living/proc/has_vagina()
	return gender == FEMALE

/mob/living/proc/has_breasts()
	return gender == FEMALE
