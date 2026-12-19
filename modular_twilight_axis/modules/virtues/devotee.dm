/datum/virtue/combat/devotee/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()

	if(istype(recipient.patron, /datum/patron/old_god))
		recipient.adjust_skillrank_up_to(/datum/skill/misc/medicine, SKILL_LEVEL_NOVICE, TRUE)
		recipient.mind?.AddSpell(new /datum/action/cooldown/spell/touch/asperges)
