/datum/customizer/organ/wings/aasimar
	customizer_choices = list(/datum/customizer_choice/organ/wings/aasimar)
	allows_disabling = TRUE
	default_disabled = TRUE

/datum/customizer_choice/organ/wings/aasimar
	name = "Angel Wings"
	organ_type = /obj/item/organ/wings/angel
	sprite_accessories = list(
		/datum/sprite_accessory/wings/feathery,
		/datum/sprite_accessory/wings/wide/featheralt1,
		/datum/sprite_accessory/wings/wide/featheralt2,
		/datum/sprite_accessory/wings/huge/angel,
		/datum/sprite_accessory/wings/bat,
		/datum/sprite_accessory/wings/featheryv2,
		/datum/sprite_accessory/wings/wide/succubus,
		/datum/sprite_accessory/wings/fairy,
		/datum/sprite_accessory/wings/bee,
		/datum/sprite_accessory/wings/wide/dragon_alt1,
		/datum/sprite_accessory/wings/wide/dragon_alt2,
		/datum/sprite_accessory/wings/wide/harpywings,
		/datum/sprite_accessory/wings/wide/harpywingsalt1,
		/datum/sprite_accessory/wings/wide/harpywingsalt2,
		/datum/sprite_accessory/wings/wide/harpywings_top,
		/datum/sprite_accessory/wings/wide/harpywingsalt1_top,
		/datum/sprite_accessory/wings/wide/harpywingsalt2_top,
		/datum/sprite_accessory/wings/wide/low_wings,
		/datum/sprite_accessory/wings/wide/low_wings_top,
		/datum/sprite_accessory/wings/wide/spider,
		/datum/sprite_accessory/wings/huge/dragon,
		/datum/sprite_accessory/wings/large/harpyswept,
		/datum/sprite_accessory/wings/sciss,
		/datum/sprite_accessory/wings/sciss2,
		/datum/sprite_accessory/wings/sciss3,
		/datum/sprite_accessory/wings/huge/sciss4
		)

/datum/sprite_accessory/wings/wide/featheralt1
	name = "Feathery Alt"
	icon_state = "featheryalt1"

/datum/sprite_accessory/wings/wide/featheralt2
	name = "Feathery Alt 2"
	icon_state = "featheryalt2"

/datum/sprite_accessory/wings/sciss
	name = "wretched"
	icon = 'modular_twilight_axis/icons/mob/wings_clipped.dmi'
	icon_state = "sciss"

/datum/sprite_accessory/wings/sciss2
	name = "torned"
	icon = 'modular_twilight_axis/icons/mob/wings_clipped.dmi'
	icon_state = "sciss2"

/datum/sprite_accessory/wings/sciss3
	name = "torned"
	icon = 'modular_twilight_axis/icons/mob/wings_clipped.dmi'
	icon_state = "sciss3"

/datum/sprite_accessory/wings/huge/sciss4
	name = "torned angel"
	icon = 'modular_twilight_axis/icons/mob/wings_clipped_huge.dmi'
	relevant_layers = list(BODY_BEHIND_LAYER, BODY_ADJ_LAYER, BODY_FRONT_LAYER)
	icon_state = "sciss4"
	can_hide = TRUE
