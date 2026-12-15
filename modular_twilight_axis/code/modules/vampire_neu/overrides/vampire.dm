// Late-include TA vampire supplement.
// Requires upstream code/modules/vampire_neu/vampire.dm to already be included.
// THRALLS_* are provided by ./vampires_defines.dm and cleaned up by
// ./TA_Vampires_uniclude.dm when using TA_Vampires_include.dm.

/datum/antagonist/vampire
	var/datum/antagonist/vampire/sire_vampire
	var/ta_minimum_strength = 12
	var/ta_minimum_speed = 12
	var/ta_minimum_willpower = 12
	var/ta_minimum_constitution = 12
	var/ta_minimum_perception = 12

/datum/outfit/job/vamplord/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	if(visualsOnly || !istype(H))
		return
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(ta_force_vampire_lord_slot_patron), WEAKREF(H), H.client?.prefs?.selected_patron), 3 MINUTES)

/proc/ta_force_vampire_lord_slot_patron(datum/weakref/lord_ref, datum/patron/slot_patron)
	var/mob/living/carbon/human/lord_body = lord_ref?.resolve()
	if(!istype(lord_body) || QDELETED(lord_body))
		return
	if(!lord_body.mind?.has_antag_datum(/datum/antagonist/vampire/lord))
		return
	if(!istype(slot_patron))
		slot_patron = lord_body.client?.prefs?.selected_patron
	if(!istype(slot_patron) || lord_body.patron == slot_patron)
		return
	lord_body.set_patron(slot_patron)

/mob/living/carbon/human/proc/ta_remove_vampire_transfix()
	mind?.RemoveSpell(/obj/effect/proc_holder/spell/targeted/transfix_neu)
	mind?.RemoveSpell(/obj/effect/proc_holder/spell/targeted/TA_transfix_neu)
	RemoveSpell(/obj/effect/proc_holder/spell/targeted/transfix_neu)
	RemoveSpell(/obj/effect/proc_holder/spell/targeted/TA_transfix_neu)

/datum/component/ta_vampire_transfix_cleanup/Initialize()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE

	RegisterSignal(parent, COMSIG_HUMAN_LIFE, PROC_REF(on_human_life))

/datum/component/ta_vampire_transfix_cleanup/Destroy()
	UnregisterSignal(parent, COMSIG_HUMAN_LIFE)
	return ..()

/datum/component/ta_vampire_transfix_cleanup/proc/on_human_life(mob/living/carbon/human/source)
	SIGNAL_HANDLER

	if(!istype(source) || !source.mind?.has_antag_datum(/datum/antagonist/vampire))
		qdel(src)
		return

	source.ta_remove_vampire_transfix()
	if(source.clan)
		qdel(src)

/proc/ta_vampire_species_blocked(mob/candidate)
	if(isnewplayer(candidate))
		return istype(candidate.client?.prefs?.pref_species, /datum/species/construct)
	return is_species(candidate, /datum/species/construct)

/datum/antagonist/vampire/can_be_owned(datum/mind/new_owner)
	. = ..()
	if(. && ta_vampire_species_blocked(new_owner?.current || owner?.current))
		return FALSE

/datum/antagonist/vampire/on_gain()
	. = ..()

	research_points += 2 // Part of Transfix exeperents, delete it

	var/mob/living/carbon/human/H = owner?.current
	if(!istype(H) || !H.mind)
		return

	if(generation == GENERATION_ANCILLAE)
		H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, 4, TRUE)
		reset_stats()

	if(generation == GENERATION_THINNERBLOOD)
		H.ta_apply_vagabond_vampire_rules()
	else
		H.ta_remove_vampire_transfix()
		if(!H.clan && !H.GetComponent(/datum/component/ta_vampire_transfix_cleanup))
			H.AddComponent(/datum/component/ta_vampire_transfix_cleanup)
//	H.AddSpell(new /obj/effect/proc_holder/spell/targeted/TA_transfix_neu) // Part of Transfix exeperents, delete it

	var/static/list/thrall_caps = alist(
		GENERATION_METHUSELAH = THRALLS_METHUSELAH,
		GENERATION_ANCILLAE  = THRALLS_ANCILLAE,
		GENERATION_NEONATE   = THRALLS_NEONATE,
		GENERATION_THINBLOOD = THRALLS_THINBLOOD,
	)

	var/cap = thrall_caps[generation]
	if(isnull(cap))
		cap = THRALLS_DEFAULT

	max_thralls = cap
	ta_configure_personal_servant_access(H)

/datum/antagonist/vampire/proc/reset_stats()
	var/mob/living/carbon/human/H = owner?.current
	if(!istype(H))
		return

	H.STASTR = max(H.STASTR, ta_minimum_strength)
	H.STASPD = max(H.STASPD, ta_minimum_speed)
	H.STAWIL = max(H.STAWIL, ta_minimum_willpower)
	H.STACON = max(H.STACON, ta_minimum_constitution)
	H.STAPER = max(H.STAPER, ta_minimum_perception)



/datum/antagonist/vampire/on_removal()
	var/mob/living/carbon/human/H = owner?.current
	if(istype(H))
		H.ta_remove_vampire_transfix()

	return ..()

/datum/antagonist/vampire/Destroy()
	sire_vampire = null
	for(var/datum/antagonist/vampire/thrall in GLOB.antagonists)
		if(thrall.sire_vampire == src)
			thrall.sire_vampire = null
	return ..()

/datum/antagonist/vampire/proc/get_thrall_owner()
	if(sire_vampire && !QDELETED(sire_vampire) && !QDELETED(sire_vampire.owner))
		return sire_vampire.get_thrall_owner()
	return src

/datum/antagonist/vampire/proc/can_sire_thrall()
	if(generation <= GENERATION_THINBLOOD)
		return FALSE

	var/datum/antagonist/vampire/owner_vamp = get_thrall_owner()
	return owner_vamp.thrall_count < owner_vamp.max_thralls

/datum/antagonist/vampire/proc/register_thrall(datum/antagonist/vampire/new_thrall)
	var/datum/antagonist/vampire/owner_vamp = get_thrall_owner()
	new_thrall.sire_vampire = src
	owner_vamp.thrall_count++

/datum/antagonist/vampire/examine_friendorfoe(datum/antagonist/examined_datum, mob/examiner, mob/examined)
	if(istype(examined_datum, /datum/antagonist/vampire))
		var/datum/antagonist/vampire/target_vamp = examined_datum

		if(examined != examiner && (examined in GLOB.coven_breakers_list) && !istype(target_vamp, /datum/antagonist/vampire/lord))
			return span_userdanger("Нарушитель Маскарада. ПОЗОР!!!")

		switch(target_vamp.generation)
			if(GENERATION_METHUSELAH)
				return span_boldnotice("Первенец Каина!")
			if(GENERATION_ANCILLAE)
				return span_boldnotice("Древнее дитя Каина.")
			if(GENERATION_NEONATE)
				return span_boldnotice("Дитя Каина.")
			if(GENERATION_THINBLOOD)
				return span_boldnotice("Слабокровное дитя Каина.")
			if(GENERATION_THINNERBLOOD)
				return span_boldnotice("Едва затронутое кровью дитя Каина.")

	if(istype(examined_datum, /datum/antagonist/zombie) || istype(examined_datum, /datum/antagonist/skeleton))
		return span_boldnotice("Ещё один неживой.")

/datum/clan/New()
	. = ..()
	clane_traits += TRAIT_BREADY
