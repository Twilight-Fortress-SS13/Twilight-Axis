/datum/action/cooldown/spell/gnoll/pack_tactics
	name = "Pack Tactics"
	desc = "Roar to lend +1 wil and spd to every gnoll in sight."
	button_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon_state = "vicious_roar"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = 2.5 MINUTES
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/pack_tactics/cast(atom/cast_on)
	. = ..()
	owner.emote("roar")
	for(var/mob/living/carbon/human/packmate in view(7, get_turf(owner)))
		if(packmate.stat == DEAD || !packmate.mind?.has_antag_datum(/datum/antagonist/gnoll))
			continue
		packmate.apply_status_effect(/datum/status_effect/buff/pack_tactics)
		to_chat(packmate, span_notice("Together in a pack, we stands stronger."))
	return TRUE

/atom/movable/screen/alert/status_effect/buff/pack_tactics
	name = "Pack Tactics"
	desc = "Together in a pack, we stands stronger."
	icon = 'icons/mob/actions/graggarmiracles.dmi'
	icon_state = "vicious_roar"

/datum/status_effect/buff/pack_tactics
	id = "pack_tactics"
	alert_type = /atom/movable/screen/alert/status_effect/buff/pack_tactics
	effectedstats = list(STATKEY_WIL = 1, STATKEY_SPD = 1)
	duration = 1 MINUTES
