/datum/class_choice/cantrip
	name = "Cantrip"
	desc = "Arcyne Awakening"
	options = list(
		"Spitfire" = list("spells" = list(/datum/action/cooldown/spell/projectile/spitfire)),
		"Frost Bolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/frostbolt)),
		"Thunderbolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/thunderbolt)),
		"Greater Arcyne Bolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/greater_arcyne_bolt)),
		"Arcyne Lance" = list("spells" = list(/datum/action/cooldown/spell/projectile/arcyne_lance)),
	)

/datum/class_choice/cantrip/witch
	requires = list("Witch Type" = "Mystagogue")

/datum/class_choice/cantrip/maestro
	requires = list("Genre" = "Cipher")

/datum/class_choice/cantrip/refugee
	requires = list("Past" = "Wandering Yogi (Vizier)")

// TA EDIT START
/proc/grant_poke_spell(mob/living/carbon/human/user)
	if(!user?.mind)
		return
	var/datum/class_choice/cantrip/choice = new
	var/list/options = choice.get_options(user)
	var/selected = tgui_input_list(user, "Choose your cantrip.", "Arcyne Progress", options)
	if((selected in options) && !QDELETED(user) && user.mind)
		choice.apply(user, null, selected)
	qdel(choice)
// TA EDIT END
