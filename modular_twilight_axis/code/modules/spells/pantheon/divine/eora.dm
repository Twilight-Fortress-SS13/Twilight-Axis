

/obj/effect/proc_holder/spell/invoked/eora_blessing
	recharge_time = 2 MINUTES

/obj/effect/proc_holder/spell/invoked/eoracurse
	releasedrain = 25
	recharge_time = 15 SECONDS

/datum/status_effect/buff/druqks/eora
	duration = 25 SECONDS
	effectedstats = list(STATKEY_INT = -2,STATKEY_SPD = -2)

/datum/status_effect/buff/drunk/eora
	effectedstats = list(STATKEY_STR = -2)
	duration = 25 SECONDS

// MASS BOND
/datum/status_effect/buff/mass_eora_bond
	id = "twilight_eoranaura"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_creation
	duration = -1
	effectedstats = list(STATKEY_CON = 3, STATKEY_WIL = 3) // We gain big amount of con and wil, cuz we gonna SUFFER
	tick_interval = 2 SECONDS
	var/heal_amount = 1.2

/datum/status_effect/buff/mass_eora_bond/tick()
	if(!HAS_TRAIT(owner, TRAIT_PACIFISM))
		qdel(src)
		return
	if(owner.stat != CONSCIOUS)
		return
	if(QDELETED(owner))
		qdel(src)
		return

	// We getting healed really good
	var/obj/effect/temp_visual/heal/visual = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	visual.color = "#b74ae2"
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume+heal_amount, BLOOD_VOLUME_NORMAL)
	var/list/wCount = owner.get_wounds()
	if(length(wCount))
		owner.heal_wounds(heal_amount)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-heal_amount, 0)
	owner.adjustFireLoss(-heal_amount, 0)
	owner.adjustOxyLoss(-heal_amount, 0)
	owner.adjustToxLoss(-heal_amount, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -heal_amount)
	owner.adjustCloneLoss(-heal_amount, 0)
	owner.energy_add(2)
	var/stam_regen = 0.05 * owner.max_stamina
	owner.stamina_add(-stam_regen)
	owner.updatehealth()

	for(var/mob/living/carbon/human/H as anything in SSspatial_grid.orthogonal_range_search(owner, SPATIAL_GRID_CONTENTS_TYPE_CLIENTS, 2))
		if(!H.mind)
			continue
		if(H.stat != CONSCIOUS)
			continue
		if(H == owner)
			continue
		if(H.has_status_effect(/datum/status_effect/buff/mass_eora_bond))
			continue
		if(HAS_TRAIT(H, TRAIT_PSYDONITE))
			continue
		H.apply_status_effect(/datum/status_effect/buff/mass_eora_bond_effect, owner)

/atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_creation
	name = "Eora's Aura"
	desc = "The warmth of friendship and love heals any wounds!"

// Eoran Aura
/datum/status_effect/buff/mass_eora_bond_effect
	id = "eoran_aura"
	duration = 4 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_effect
	var/mob/living/carbon/human/caster

/datum/status_effect/buff/mass_eora_bond_effect/on_creation(mob/living/new_owner, new_caster)
	caster = new_caster
	return ..()

/datum/status_effect/buff/mass_eora_bond_effect/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_APPLY_DAMGE, PROC_REF(on_damage))

/datum/status_effect/buff/mass_eora_bond_effect/proc/on_damage(datum/source, damage, damagetype, def_zone)
	if(!isliving(owner) || !isliving(caster))
		return

	var/mob/living/carbon/L = owner
	var/mob/living/carbon/C = caster
	var/shared_damage = damage * 0.5

	if(damagetype == BRUTE)
		var/list/wCount = L.get_wounds()
		if(wCount.len > 0)
			L.heal_wounds(shared_damage)
			L.update_damage_overlays()
		L.adjustBruteLoss(-shared_damage, 0)

		var/obj/item/bodypart/BP = null
		BP = C.get_bodypart(check_zone(def_zone))
		if(!BP)
			BP = C.get_bodypart(BODY_ZONE_CHEST)
		BP.receive_damage(shared_damage, 0)
		C.update_damage_overlays()
		if(prob(damage))
			C.visible_message(span_danger("[C]'s wounds bleed profusely!"))
			BP.add_wound(/datum/wound/bite/small)

	if(damagetype == BURN)
		var/list/wCount = L.get_wounds()
		if(wCount.len > 0)
			L.heal_wounds(shared_damage)
			L.update_damage_overlays()
		L.adjustFireLoss(-shared_damage, 0)

		var/obj/item/bodypart/BP = null
		BP = C.get_bodypart(check_zone(def_zone))
		if(!BP)
			BP = C.get_bodypart(BODY_ZONE_CHEST)
		BP.receive_damage(shared_damage, 0)
		C.update_damage_overlays()
		if(prob(damage))
			C.visible_message(span_danger("[C]'s wounds bleed profusely!"))
			BP.add_wound(/datum/wound/dynamic/burn)

	if(damagetype == TOX)
		L.adjustToxLoss(-shared_damage, 0)
		C.adjustToxLoss(shared_damage, 0)
	if(damagetype == OXY)
		L.adjustOxyLoss(-shared_damage, 0)
		C.adjustOxyLoss(shared_damage, 0)

/datum/status_effect/buff/mass_eora_bond_effect/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_MOB_APPLY_DAMGE)

/atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_effect
	name = "Eora's Aura Effect"
	desc = "I'm protected by her love..."
