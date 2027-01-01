/datum/action/cooldown/spell/murkling_shapeshift
	name = "Murkling Shapeshift"
	desc = "Reshape your body, molding your outer layer of ooze anew."
	button_icon = 'icons/mob/actions/mage_augmentation.dmi'
	button_icon_state = "mirror"
	click_to_activate = FALSE
	primary_resource_type = SPELL_COST_NONE
	primary_resource_cost = 0
	sound = null
	invocations = list()
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 0
	spell_requirements = SPELL_REQUIRES_HUMAN

/datum/action/cooldown/spell/murkling_shapeshift/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/murkling = owner
	if(!istype(murkling) || !istype(murkling.dna?.species, /datum/species/ooze))
		return FALSE
	ADD_TRAIT(murkling, TRAIT_MIRROR_MAGIC, TRAIT_MIRACLE)
	perform_mirror_transform(murkling) //TA EDIT
	REMOVE_TRAIT(murkling, TRAIT_MIRROR_MAGIC, TRAIT_MIRACLE)
	return TRUE

//тут было много кода, но он бесполезен..
