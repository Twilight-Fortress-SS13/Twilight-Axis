/datum/virtue/combat/sharp
	name = "Sentinel of Wits"
	desc = "Whether it's by having an annoying sibling that kept prodding me with a stick, or years of study and observation, I've become adept at both parrying and dodging stronger opponents, by learning their moves and studying them."
	ui_fa_icon = "user-ninja"
	added_traits = list(TRAIT_SENTINELOFWITS)

/mob/living/carbon/human/proc/calculate_sentinel_bonus()
	if(STAINT <= 10)
		return 0
	var/effective_int = STAINT
	for(var/datum/status_effect/status as anything in status_effects)
		if(status.effectedstats?["intelligence"] > 0)
			effective_int -= status.effectedstats["intelligence"]
	if(effective_int <= 10)
		return 0
	var/bonus = round((effective_int - 10) / 2) * 10
	var/limited = HAS_TRAIT(src, TRAIT_HEAVYARMOR) || HAS_TRAIT(src, TRAIT_MEDIUMARMOR) || HAS_TRAIT(src, TRAIT_DODGEEXPERT) || HAS_TRAIT(src, TRAIT_CRITICAL_RESISTANCE)
	return min(bonus, limited ? 25 : 50)
