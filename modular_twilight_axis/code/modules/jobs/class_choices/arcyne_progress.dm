/proc/grant_poke_spell(mob/living/carbon/human/user)
	if(!user?.mind)
		return
	var/static/list/options = list(
		"Spitfire" = /datum/action/cooldown/spell/projectile/spitfire,
		"Thunderbolt" = /datum/action/cooldown/spell/projectile/thunderbolt,
		"Arcyne Bolt" = /datum/action/cooldown/spell/projectile/arcyne_bolt,
	)
	var/selected = tgui_input_list(user, "Choose your cantrip.", "Arcyne Progress", options)
	if(QDELETED(user) || !user.mind || !(selected in options))
		return
	var/spell_type = options[selected]
	user.mind.AddSpell(new spell_type())
