/datum/preferences
	var/enslavement_preference = FALSE

/mob/living/carbon/human
	var/enslavement_preference = null

/proc/dt_enslavement_preference_enabled()
	return SSmapping?.config?.map_name == "Desert Town"

/mob/living/carbon/human/proc/enslavement_preference_description()
	if(!dt_enslavement_preference_enabled() || isnull(enslavement_preference))
		return null
	return enslavement_preference ? "This character is willing to be enslaved." : "This character does not wish to be enslaved."
