/proc/arcyne_progress_spells()
	return list(
		"Spitfire" = /datum/action/cooldown/spell/projectile/spitfire,
		"Thunderbolt" = /datum/action/cooldown/spell/projectile/thunderbolt,
		"Arcyne Bolt" = /datum/action/cooldown/spell/projectile/arcyne_bolt,
	)

/proc/grant_poke_spell(mob/living/carbon/human/user)
	if(!user?.mind)
		return
	var/list/options = arcyne_progress_spells()
	var/selected = tgui_input_list(user, "Choose your cantrip.", "Arcyne Progress", options)
	if(QDELETED(user) || !user.mind || !(selected in options))
		return
	var/spell_type = options[selected]
	user.mind.AddSpell(new spell_type())

/proc/grant_poke_spell_zizo(mob/living/carbon/human/user)
	var/datum/mind/recipient = user?.mind
	if(!recipient)
		return
	var/list/attacks = arcyne_progress_spells()
	var/list/choices = list()
	for(var/label in attacks)
		if(!recipient.has_spell(attacks[label], TRUE))
			choices += label
	var/utility = "Arcyne Diagnosis + Arcyne Analyze"
	choices += utility
	var/selected = utility
	if(length(choices) > 1)
		selected = tgui_input_list(user, "Choose an attack or both utility spells. Closing this window grants the utility spells.", "Rituos", choices)
	if(QDELETED(user) || QDELETED(recipient) || user.mind != recipient)
		return
	if(selected && (selected in choices) && selected != utility)
		var/spell_type = attacks[selected]
		recipient.AddSpell(new spell_type())
		return
	recipient.AddSpell(new /obj/effect/proc_holder/spell/invoked/diagnose/secular/zizo)
	recipient.AddSpell(new /obj/effect/proc_holder/spell/invoked/engineeranalyze/zizo)
