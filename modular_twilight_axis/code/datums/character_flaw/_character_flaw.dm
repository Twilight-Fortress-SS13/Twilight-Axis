/datum/charflaw/nude_sleeper
	name = "Nude Sleeper"
	desc = "You just can't seem to fall asleep unless you're <i>truly</i> comfortable..."
	ui_fa_icon = "shirt"
	needs_extra_vice = TRUE

/datum/charflaw/nude_sleeper/on_mob_creation(mob/user)
	..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		ADD_TRAIT(H, TRAIT_NUDE_SLEEPER, TRAIT_GENERIC)

/datum/charflaw/addiction
	var/sated_buff

/datum/charflaw/addiction/alcoholic
	sated_buff = /datum/status_effect/buff/vice_sated/alcoholic

/datum/charflaw/addiction/junkie
	sated_buff = /datum/status_effect/buff/vice_sated/junkie

/datum/charflaw/addiction/smoker
	sated_buff = /datum/status_effect/buff/vice_sated/smoker

/datum/charflaw/addiction/caffiend
	sated_buff = /datum/status_effect/buff/vice_sated/caffiend

/datum/charflaw/addiction/godfearing
	sated_buff = /datum/status_effect/buff/vice_sated/godfearing

/datum/charflaw/addiction/sadist
	sated_buff = /datum/status_effect/buff/vice_sated/sadist

/datum/charflaw/addiction/lovefiend
	sated_buff = /datum/status_effect/buff/vice_sated/lovefiend

/datum/charflaw/addiction/masochist
	sated_buff = /datum/status_effect/buff/vice_sated/masochist

/mob/living/carbon/human/sate_addiction(datum/charflaw/addiction/adc_vice)
	var/datum/charflaw/addiction/mob_vice
	if(adc_vice)
		for(var/datum/charflaw/addiction/vice in charflaws)
			if(vice.type == adc_vice.type)
				mob_vice = vice
				break
	var/was_unsated = mob_vice && !mob_vice.sated
	. = ..()
	if(was_unsated && mob_vice.sated && mob_vice.sated_buff)
		apply_status_effect(mob_vice.sated_buff)

/datum/status_effect/buff/vice_sated
	id = "vice_sated"
	duration = 8 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/vice_sated

/atom/movable/screen/alert/status_effect/buff/vice_sated
	name = "Vice Sated"
	desc = "My craving is quelled. I feel like myself again."
	icon_state = "buff"

/datum/status_effect/buff/vice_sated/alcoholic
	id = "vice_sated_alcoholic"
	effectedstats = list(STATKEY_WIL = 1)

/datum/status_effect/buff/vice_sated/junkie
	id = "vice_sated_junkie"
	effectedstats = list(STATKEY_CON = 1)

/datum/status_effect/buff/vice_sated/smoker
	id = "vice_sated_smoker"
	effectedstats = list(STATKEY_CON = 1)

/datum/status_effect/buff/vice_sated/caffiend
	id = "vice_sated_caffiend"
	effectedstats = list(STATKEY_INT = 1)

/datum/status_effect/buff/vice_sated/godfearing
	id = "vice_sated_godfearing"
	effectedstats = list(STATKEY_WIL = 1)

/datum/status_effect/buff/vice_sated/sadist
	id = "vice_sated_sadist"
	effectedstats = list(STATKEY_WIL = 1)

/datum/status_effect/buff/vice_sated/lovefiend
	id = "vice_sated_lovefiend"
	effectedstats = list(STATKEY_WIL = 1)

/datum/status_effect/buff/vice_sated/masochist
	id = "vice_sated_masochist"
	effectedstats = list(STATKEY_CON = 1)
