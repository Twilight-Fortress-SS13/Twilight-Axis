#define TRANQUILITY_SHROUD_DURATION 10 MINUTES
#define TRANQUILITY_SHROUD_APPLY_TIME 2 SECONDS
#define TRANQUILITY_SHROUD_FORGET_RANGE 14
#define TRANQUILITY_SHROUD_TRAIT_SOURCE "tranquility_shroud"
#define TRANQUILITY_SHROUD_MODE_RESTLESS "restless"
#define TRANQUILITY_SHROUD_MODE_DEADITE "deadite"
#define TRANQUILITY_SHROUD_MODE_VAMPIRE "vampire"
#define TRANQUILITY_SHROUD_SUN_BURN_DAMAGE 3
#define TRANQUILITY_SHROUD_REMOVAL_HALLOWED "hallowed_ground"
#define TRANQUILITY_SHROUD_VAMPIRE_SKIN_TONE "c9d3de"
#define TRANQUILITY_SHROUD_DEADITE_SKIN_TONE "78a060"
#define TRANQUILITY_SHROUD_RETALIATION_FIRE_STACKS 6
#define TRANQUILITY_SHROUD_RETALIATION_DURATION 5 SECONDS

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility
	name = "Shroud of Tranquility"
	desc = "Lays a shroud upon the target that hides them from the gaze of the undead. It lasts until it expires; violence and the touch of the undead will not tear it."

	background_icon = 'icons/mob/actions/necramiracles.dmi'
	button_icon = 'modular_twilight_axis/icons/mob/actions/necramiracles.dmi'
	button_icon_state = "shroud"

	draw_message = span_notice("I gather mist around my hand, slowly wreathing it in a biting chill.<br>What do I wish to ask of them?")
	drop_message = span_notice("I wave my hand, and the mist dissolves into the air.")

	hand_path = /obj/item/melee/new_touch_attack/shroud
	can_cast_on_self = TRUE
	ignore_armor_penalty = TRUE

	primary_resource_type = SPELL_COST_DEVOTION
	primary_resource_cost = SPELLCOST_MIRACLE_MINOR

	secondary_resource_type = SPELL_COST_STAMINA
	secondary_resource_cost = SPELLCOST_CANTRIP

	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_tier = CLERIC_T0
	spell_impact_intensity = SPELL_IMPACT_NONE

	point_cost = 0
	required_items = list(/obj/item/clothing/neck/roguetown/psicross)
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	cooldown_time = 30 SECONDS
	attunement_school = null
	sound = 'sound/magic/necra_sight.ogg'

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/on_hand_deleted(datum/source)
	remove_hand(null, FALSE)

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/on_hand_dropped(datum/source, mob/living/dropper)
	remove_hand(dropper, FALSE)

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/cast(mob/living/carbon/cast_on)
	if(!QDELETED(attached_hand) && (attached_hand in cast_on.held_items))
		remove_hand(cast_on, FALSE)
		return FALSE
	return ..()

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/proc/get_available_shroud_tier(mob/living/carbon/caster)
	var/applied_shroud_tier = spell_tier
	if(ishuman(caster))
		var/mob/living/carbon/human/human_caster = caster
		if(human_caster.devotion)
			applied_shroud_tier = max(applied_shroud_tier, human_caster.devotion.level)
	return applied_shroud_tier

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/proc/choose_tranquility_shroud_mode(mob/living/carbon/caster, mob/living/living_target, applied_shroud_tier)
	var/restless_choice = "Restless Veil"
	var/deadite_choice = "Deadite Guise"
	var/vampire_choice = "Vampire Guise"
	var/list/options = list(restless_choice)
	var/list/descriptions = list()
	var/list/shroud_modes_by_choice = list()
	descriptions[restless_choice] = "T0: Hides the target from the gaze of the undead. T1: adds a one-time retaliation against an undead attack."
	shroud_modes_by_choice[restless_choice] = TRANQUILITY_SHROUD_MODE_RESTLESS

	if(applied_shroud_tier >= CLERIC_T2)
		options += deadite_choice
		descriptions[deadite_choice] = "T2: The body takes on a green tint, running becomes impossible, the heartbeat falls silent, and the flesh is protected from turning undead."
		shroud_modes_by_choice[deadite_choice] = TRANQUILITY_SHROUD_MODE_DEADITE
	if(applied_shroud_tier >= CLERIC_T3)
		options += vampire_choice
		descriptions[vampire_choice] = "T3: The body takes on a pale tint and vampires do not sense an intruder; in return, the light of Astrata sears the flesh."
		shroud_modes_by_choice[vampire_choice] = TRANQUILITY_SHROUD_MODE_VAMPIRE

	var/choice = tgui_input_list(caster, "Which mist shall I pass to [living_target]?", "Shroud of Tranquility", options, options[1], descriptions = descriptions)
	return shroud_modes_by_choice[choice]

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/proc/canShroudTarget(mob/living/carbon/caster, mob/living/living_target)
	if(QDELETED(living_target) || living_target.stat != CONSCIOUS)
		to_chat(caster, span_warning("The mist will not settle on those who are not aware."))
		return FALSE

	if((living_target.mob_biotypes & MOB_UNDEAD) || living_target.mind?.has_antag_datum(/datum/antagonist/zombie))
		to_chat(caster, span_warning("The mist recoils from [living_target] and returns to my hand."))
		return FALSE

	if(living_target.has_tranquility_shroud())
		to_chat(caster, span_notice("[living_target] is already wreathed in mist."))
		return FALSE

	if(get_dist(caster, living_target) > 1)
		to_chat(caster, span_warning("The mist disperses before it can settle."))
		return FALSE

	return TRUE

/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/cast_on_hand_hit(obj/item/melee/new_touch_attack/hand, atom/victim, mob/living/carbon/caster, list/modifiers)
	if(QDELETED(hand) || QDELETED(caster))
		return FALSE

	if(!isliving(victim))
		to_chat(caster, span_warning("The mist will not settle on those who are not aware."))
		return FALSE

	var/mob/living/living_target = victim
	if(get_dist(caster, living_target) > 1)
		to_chat(caster, span_warning("I must be beside [living_target] to pass the mist to [living_target.p_them()]!"))
		return FALSE

	if(!canShroudTarget(caster, living_target))
		return FALSE

	var/applied_shroud_tier = get_available_shroud_tier(caster)
	var/selected_shroud_mode = choose_tranquility_shroud_mode(caster, living_target, applied_shroud_tier)
	if(!selected_shroud_mode)
		return FALSE

	if(QDELETED(hand) || QDELETED(caster) || QDELETED(living_target) || !canShroudTarget(caster, living_target))
		return FALSE

	caster.visible_message(span_notice("[caster] holds [caster.p_their()] palm out to [living_target]."), span_notice("I hold my palm out, urging the mist to pass from my hand to [living_target]."))
	if(living_target != caster)
		to_chat(living_target, span_notice("Mist begins to swirl around me."))

	if(!do_after(caster, TRANQUILITY_SHROUD_APPLY_TIME, target = living_target))
		return FALSE

	if(QDELETED(hand) || QDELETED(caster) || QDELETED(living_target) || !canShroudTarget(caster, living_target))
		return FALSE

	var/datum/status_effect/tranquility_shroud/shroud = living_target.apply_status_effect(/datum/status_effect/tranquility_shroud, caster, caster.get_skill_level(/datum/skill/magic/holy), applied_shroud_tier, selected_shroud_mode)
	if(!shroud)
		to_chat(caster, span_warning("The mist disperses before it can settle."))
		return FALSE

	playsound(get_turf(living_target), sound, 50, TRUE)
	caster.visible_message(span_notice("The mist settles over [living_target] and begins to swirl around [living_target.p_them()]."), span_notice("The mist settles over [living_target] and begins to swirl around [living_target.p_them()]."))
	if(living_target != caster)
		to_chat(living_target, span_notice("The mist settles over me and begins to swirl around."))

	hand.remove_hand_with_no_refund(caster)
	return TRUE

/obj/item/melee/new_touch_attack/shroud
	name = "Faint Mist"
	desc = "Mist woven of many spirits wreathes the hand and may pass to another person."
	icon = 'modular_twilight_axis/icons/roguetown/misc/miraclestuff.dmi'
	icon_state = "necri"
	possible_item_intents = list(/datum/intent/use)
	parrysound = list('sound/magic/magic_nulled.ogg')
	swingsound = list('sound/magic/churn.ogg')
	associated_skill = /datum/skill/magic/holy
	experimental_inhand = FALSE
	w_class = WEIGHT_CLASS_TINY

/obj/item/melee/new_touch_attack/shroud/afterattack(atom/target, mob/living/carbon/user, proximity)
	if(!proximity)
		return
	var/datum/action/cooldown/spell/touch/TAshroud_of_tranquility/spell = spell_which_made_us?.resolve()
	if(spell)
		spell.cast_on_hand_hit(src, target, user)
