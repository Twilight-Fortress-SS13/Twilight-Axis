/datum/action/cooldown/spell/undivided/TAundivided_spellpack
	name = "Divine Inspiration"
	desc = "Allows you to pick out 3 miracles from other Divine Gods"
	fluff_desc = "They protect against the encroaching darkness, when He abandoned us we wept a thousand tears in His name. They liberated us from the sorrow, gave us a path to absolution denied to us - for this we will be grateful and obedient to Their machinations."
	button_icon_state = "inspiration"
	sound = 'sound/magic/undivided_bless.ogg'
	glow_intensity = 0

	click_to_activate = FALSE
	primary_resource_cost = SPELLCOST_MIRACLE
	secondary_resource_cost = SPELLCOST_UTILITY_BUFF
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 5 SECONDS
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	var/list/undivided_spell_choice = list(
		// Noc
		/datum/action/cooldown/spell/noc/TAenlightenment::name		=/datum/action/cooldown/spell/noc/TAenlightenment,
		/datum/action/cooldown/spell/noc/TAblindness::name			=/datum/action/cooldown/spell/noc/TAblindness,
		/datum/action/cooldown/spell/noc/invisibility::name			=/datum/action/cooldown/spell/noc/invisibility,
		/datum/action/cooldown/spell/noc/TAhidden_rune::name		=/datum/action/cooldown/spell/noc/TAhidden_rune,
		/datum/action/cooldown/spell/projectile/nite_owl::name		=/datum/action/cooldown/spell/projectile/nite_owl,
		// Eora
		/obj/effect/proc_holder/spell/invoked/heartweave::name		=/obj/effect/proc_holder/spell/invoked/heartweave,
		/datum/action/cooldown/spell/summon_bed/eora::name			=/datum/action/cooldown/spell/summon_bed/eora,
		/obj/effect/proc_holder/spell/invoked/bless_food::name		=/obj/effect/proc_holder/spell/invoked/bless_food,
		/obj/effect/proc_holder/spell/invoked/eora_blessing::name	=/obj/effect/proc_holder/spell/invoked/eora_blessing,
		// Abyssor
		/obj/effect/proc_holder/spell/invoked/aquatic_compulsion::name	= /obj/effect/proc_holder/spell/invoked/aquatic_compulsion,
		/obj/effect/proc_holder/spell/invoked/abyssheal::name		=/obj/effect/proc_holder/spell/invoked/abyssheal,
		/obj/effect/proc_holder/spell/self/abyssor_wind::name		=/obj/effect/proc_holder/spell/self/abyssor_wind,
		/obj/effect/proc_holder/spell/invoked/abyssor_bends::name	=/obj/effect/proc_holder/spell/invoked/abyssor_bends,
		/obj/effect/proc_holder/spell/invoked/abyssor_undertow::name 	=/obj/effect/proc_holder/spell/invoked/abyssor_undertow,
		/datum/action/cooldown/spell/ink_presence::name				=/datum/action/cooldown/spell/ink_presence,
		/datum/action/cooldown/spell/dreamwakers_bow::name			=/datum/action/cooldown/spell/dreamwakers_bow,
		// Malum
		/datum/action/cooldown/spell/malum/hammerfall::name			=/datum/action/cooldown/spell/malum/hammerfall,
		/obj/effect/proc_holder/spell/self/TArepair::name			=/obj/effect/proc_holder/spell/self/TArepair,
		/obj/effect/proc_holder/spell/invoked/TAheatmetal::name		=/obj/effect/proc_holder/spell/invoked/TAheatmetal,
		/datum/action/cooldown/spell/arcyne_forge/miracle::name		=/datum/action/cooldown/spell/arcyne_forge/miracle,
		// Dendor
		/obj/effect/proc_holder/spell/targeted/beasttame::name		=/obj/effect/proc_holder/spell/targeted/beasttame,
		/obj/effect/proc_holder/spell/targeted/blesscrop::name		=/obj/effect/proc_holder/spell/targeted/blesscrop,
		/datum/action/cooldown/spell/wood_emergence::name	=/datum/action/cooldown/spell/wood_emergence,
		/obj/effect/proc_holder/spell/targeted/conjure_vines::name	=/obj/effect/proc_holder/spell/targeted/conjure_vines,
		/datum/action/cooldown/spell/conjure_arcyne_ward/druid::name =/datum/action/cooldown/spell/conjure_arcyne_ward/druid,
		// Pestra
		/obj/effect/proc_holder/spell/invoked/attach_bodypart::name	=/obj/effect/proc_holder/spell/invoked/attach_bodypart,
		/obj/effect/proc_holder/spell/invoked/pestilent_blade::name	=/obj/effect/proc_holder/spell/invoked/pestilent_blade,
		/obj/effect/proc_holder/spell/invoked/infestation::name		=/obj/effect/proc_holder/spell/invoked/infestation,
		/obj/effect/proc_holder/spell/invoked/diagnose::name		=/obj/effect/proc_holder/spell/invoked/diagnose,
		// Ravox
		/obj/effect/proc_holder/spell/self/TAbalance_immune::name	=/obj/effect/proc_holder/spell/self/TAbalance_immune,
		/obj/effect/proc_holder/spell/self/TAprovocation::name		=/obj/effect/proc_holder/spell/self/TAprovocation,
		/obj/effect/proc_holder/spell/self/TAbalance_immune::name	=/obj/effect/proc_holder/spell/self/TAbalance_immune,
		/obj/effect/proc_holder/spell/self/TAdivine_strike::name	=/obj/effect/proc_holder/spell/self/TAdivine_strike,
		/obj/effect/proc_holder/spell/invoked/TAchallenge::name		=/obj/effect/proc_holder/spell/invoked/TAchallenge,
		/obj/effect/proc_holder/spell/self/TAcall_to_arms::name		=/obj/effect/proc_holder/spell/self/TAcall_to_arms,
		// Necra
		/obj/effect/proc_holder/spell/self/locate_dead::name			=/obj/effect/proc_holder/spell/self/locate_dead,
		/obj/effect/proc_holder/spell/invoked/avert::name				=/obj/effect/proc_holder/spell/invoked/avert,
		/obj/effect/proc_holder/spell/invoked/raise_spirits_vengeance::name		= /obj/effect/proc_holder/spell/invoked/raise_spirits_vengeance,
		// Xylix
		/obj/effect/proc_holder/spell/invoked/xylixlian_luck::name	=/obj/effect/proc_holder/spell/invoked/xylixlian_luck,
		/obj/effect/proc_holder/spell/invoked/mimicry::name			=/obj/effect/proc_holder/spell/invoked/mimicry,
		/obj/effect/proc_holder/spell/invoked/ventriloquism::name	=/obj/effect/proc_holder/spell/invoked/ventriloquism,
		/obj/effect/proc_holder/spell/self/xylixslip::name			=/obj/effect/proc_holder/spell/self/xylixslip,
		/obj/effect/proc_holder/spell/self/mastersillusion::name	=/obj/effect/proc_holder/spell/self/mastersillusion,
		/obj/effect/proc_holder/spell/invoked/tipscales::name		=/obj/effect/proc_holder/spell/invoked/tipscales,
		/obj/effect/proc_holder/spell/invoked/vendetta::name		=/obj/effect/proc_holder/spell/invoked/vendetta,
		// Astrata
		/datum/action/cooldown/spell/projectile/sacred_flame::name	=/datum/action/cooldown/spell/projectile/sacred_flame,
		/obj/effect/proc_holder/spell/self/TAastrata_fireresist::name	= /obj/effect/proc_holder/spell/self/TAastrata_fireresist,
		/obj/effect/proc_holder/spell/invoked/TAastrataspark::name	=/obj/effect/proc_holder/spell/invoked/TAastrataspark,
		/datum/action/cooldown/spell/astrata/miracle_pyre::name		=/datum/action/cooldown/spell/astrata/miracle_pyre,
	)
	var/currently_choosing = FALSE
	var/choose_remain = 3

/datum/action/cooldown/spell/undivided/TAundivided_spellpack/cast(atom/cast_on)
	. = ..()
	if(currently_choosing)
		return FALSE
	if(choose_remain <= 0)
		owner.mind?.RemoveSpell(src.type)
		return FALSE
	add_spells(owner, undivided_spell_choice)
	return TRUE

/datum/action/cooldown/spell/undivided/TAundivided_spellpack/proc/add_spells(mob/owner, list/spells)
	currently_choosing = TRUE
	var/mob/living/carbon/human/H = owner
	for(var/spell_type in spells)
		if(H?.mind.has_spell(spells[spell_type]))
			spells.Remove(spell_type)
	var/choice = tgui_input_list(H, "Choose a spell! Choices remaining: [choose_remain]", "make your choice", spells)
	if(!isnull(choice))
		var/picked_spell = spells[choice]
		if(ispath(picked_spell, /obj/effect/proc_holder/spell))
			var/obj/effect/proc_holder/spell/new_spell = picked_spell
			H?.AddSpell(new new_spell)
			spells.Remove(choice)
		else if(ispath(picked_spell, /datum/action/cooldown/spell))
			var/datum/action/cooldown/spell/new_spell = picked_spell
			H?.mind.AddSpell(new new_spell)
			spells.Remove(choice)
		choose_remain--
		currently_choosing = FALSE
		if(choose_remain < 1)
			owner.mind?.RemoveSpell(src.type)
	else
		currently_choosing = FALSE
		return FALSE

/datum/action/cooldown/spell/undivided/undivided_battlecry
	cooldown_time = 6 MINUTES
	charge_required = FALSE
	charge_time = 0
	charge_slowdown = 0
	charge_swingdelay_type = 1

/datum/action/cooldown/spell/projectile/gallows_humor
	name = "Gallows Humor"
	cooldown_time = 45 SECONDS
	projectile_type = /obj/projectile/magic/gallows

/obj/projectile/magic/gallows
	damage = 30
	nodamage = FALSE

/datum/status_effect/debuff/gallowshumor
	effectedstats = list(STATKEY_WIL = -2, STATKEY_INT = -2)

/datum/status_effect/debuff/gallowshumor/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_PSYCHOSIS, TRAIT_MIRACLE)

/datum/status_effect/debuff/gallowshumor/on_remove()
	REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, TRAIT_MIRACLE)
	return ..()

/datum/status_effect/buff/twinned_gaze/on_apply()
	// Reset base values because the miracle can
	// now actually be recast at high enough skill and during day time
	// This is a safeguard because buff code makes my head hurt
	duration = 20 SECONDS
	var/stat_to_buff = STATKEY_PER
	var/stat_buff_power = 0
	if(skill_level > SKILL_LEVEL_NOVICE)
		stat_buff_power++

	if(skill_level > SKILL_LEVEL_EXPERT)
		ADD_TRAIT(owner, TRAIT_NITEVISION, TRAIT_GAZE)
		stat_buff_power += 2
	else if(skill_level >= SKILL_LEVEL_APPRENTICE)
		ADD_TRAIT(owner, TRAIT_DARKVISION, TRAIT_GAZE)
		stat_buff_power += 1

	if(GLOB.tod == "dusk" || GLOB.tod == "night")
		duration *= 1.5
		stat_to_buff = STATKEY_INT
	if(GLOB.tod == "day" || GLOB.tod == "dawn")
		duration *= 2
		stat_to_buff = STATKEY_PER

	if(stat_to_buff == STATKEY_PER)
		effectedstats = list(STATKEY_PER = stat_buff_power)
	else
		effectedstats = list(STATKEY_INT = stat_buff_power)
	if(ishuman(owner))
		var/mob/living/carbon/human/H = owner
		H.viewcone_override = TRUE
		H.hide_cone()
		H.update_cone_show()

	return ..()

/datum/action/cooldown/spell/TAignition/undivided
	name = "Enkindle"
	background_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon_state = "enkindle"
	spell_color = PATRON_COLOR_UNDIVIDED
	required_items = list(/obj/item/clothing/neck/roguetown/psicross/undivided, /obj/item/clothing/neck/roguetown/psicross/silver/undivided)
