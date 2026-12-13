

/obj/effect/proc_holder/spell/invoked/eora_blessing
	recharge_time = 2 MINUTES

/datum/action/cooldown/spell/miracle/eoran_curse
	name = "Eora's Curse"
	desc = "Cast a curse on the living, punishing them for every hit they make!"
	background_icon = 'icons/mob/actions/eoramiracles.dmi'
	button_icon = 'icons/mob/actions/eoramiracles.dmi'
	button_icon_state = "curse2"
	charge_time = 0.5 SECONDS
	cast_range = 5
	cooldown_time = 45 SECONDS
	spell_color = "#b74ae2"
	invocations = list("Eora, stop the violence!")
	sound = 'sound/magic/whiteflame.ogg'
	invocation_type = INVOCATION_WHISPER
	click_to_activate = TRUE
	self_cast_possible = FALSE
	primary_resource_cost = SPELLCOST_MIRACLE_MINOR
	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_ANTIMAGIC

/datum/action/cooldown/spell/miracle/eoran_curse/cast(atom/cast_on)
	. = ..()
	if(!istype(owner, /mob/living/carbon/human))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if(!isliving(spelltarget))
		return FALSE

	if(HAS_TRAIT(spelltarget, TRAIT_PSYDONITE))
		spelltarget.visible_message(span_info("[spelltarget] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		playsound(spelltarget, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return TRUE

	if(spelltarget.has_status_effect(/datum/status_effect/debuff/eoran_curse))
		return FALSE

	spelltarget.apply_status_effect(/datum/status_effect/debuff/eoran_curse)
	to_chat(spelltarget, span_eora("EORA is WATCHING over YOU... IF YOU HURT SOMEONE, it WILL be WORSE!"))
	return TRUE

/datum/status_effect/debuff/eoran_curse
	id = "eoran_curse"
	status_type = STATUS_EFFECT_UNIQUE
	alert_type = /atom/movable/screen/alert/status_effect/debuff/eoran_curse
	duration = 20 SECONDS
	var/hit_amount = 0

/datum/status_effect/debuff/eoran_curse/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_ITEM_ATTACK, PROC_REF(on_item_attack))
	RegisterSignal(owner, COMSIG_MOB_ATTACK_HAND, PROC_REF(on_hand_attack))

/datum/status_effect/debuff/eoran_curse/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_MOB_ITEM_ATTACK)
	UnregisterSignal(owner, COMSIG_MOB_ATTACK_HAND)
	if(hit_amount > 0)
		owner.apply_status_effect(/datum/status_effect/debuff/eoran_curse_stage_two, hit_amount)
		to_chat(owner, span_eora("YOU'VE BEEN TOO EVIL.. THE WEIGHT OF YOUR VIOLENCE IS NOW YOUR PROBLEM!"))

/datum/status_effect/debuff/eoran_curse/proc/on_item_attack(mob/living/source, mob/living/target, mob/living/user, obj/item/weapon)
	SIGNAL_HANDLER
	if(!isliving(target) || target == owner || target.stat == DEAD)
		return

	hit_amount += 1
	to_chat(owner, span_eora("EORA is WATCHING over YOU... the MORE YOU ATTACK, the HEAVIER WEIGHT!"))
	playsound(owner, 'sound/magic/baotha_blessdrink.ogg', 100, FALSE, -1)

/datum/status_effect/debuff/eoran_curse/proc/on_hand_attack(mob/living/carbon/human/source, mob/living/carbon/human/attacker, mob/living/carbon/human/target, datum/martial_art/attacker_style)
	SIGNAL_HANDLER
	if(!isliving(target) || target == owner || target.stat == DEAD)
		return

	hit_amount += 1
	to_chat(owner, span_eora("EORA is WATCHING over YOU... the MORE YOU ATTACK, the HEAVIER WEIGHT!"))
	playsound(owner, 'sound/magic/baotha_blessdrink.ogg', 100, FALSE, -1)

/atom/movable/screen/alert/status_effect/debuff/eoran_curse
	name = "Eora's Curse"
	desc = "EORA is WATCHING over YOU... IF YOU HURT SOMEONE, it WILL be WORSE!"

/datum/status_effect/debuff/eoran_curse_stage_two
	id = "eoran_curse"
	status_type = STATUS_EFFECT_UNIQUE
	alert_type = /atom/movable/screen/alert/status_effect/debuff/eoran_curse_stage_two
	duration = 60 SECONDS
	var/hit_amount = 0

/datum/status_effect/debuff/eoran_curse_stage_two/on_creation(mob/living/new_owner, new_hit_amount)
	hit_amount = new_hit_amount
	if(hit_amount > 8)
		hit_amount = 8
	var/stat = round(hit_amount * 0.5)
	effectedstats = list(STATKEY_SPD = -stat, STATKEY_STR = -stat)
	return ..()

/datum/status_effect/debuff/eoran_curse_stage_two/on_apply()
	. = ..()
	owner.stamina_add(hit_amount * 5)

/atom/movable/screen/alert/status_effect/debuff/eoran_curse_stage_two
	name = "Eora's Curse"
	desc = "Eora has punished you for your violence..."

// MASS BOND
/datum/status_effect/buff/mass_eora_bond
	id = "twilight_eoranaura"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_creation
	duration = -1
	effectedstats = list(STATKEY_CON = 3, STATKEY_WIL = 3) // We gain big amount of con and wil, cuz we gonna SUFFER
	var/debuffing = FALSE
	var/heal_amount = 1.35

/datum/status_effect/buff/mass_eora_bond/on_creation(mob/living/new_owner, debuffing_effect)
	debuffing = debuffing_effect
	return ..()

/datum/status_effect/buff/mass_eora_bond/tick()
	if(!HAS_TRAIT(owner, TRAIT_PACIFISM))
		qdel(src)
		return
	if(owner.stat == DEAD)
		qdel(src)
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
	owner.updatehealth()

	if(owner.stat != CONSCIOUS)
		return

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
		H.apply_status_effect(/datum/status_effect/buff/mass_eora_bond_effect, owner, debuffing)

/atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_creation
	name = "Eora's Aura"
	desc = "The warmth of friendship and love heals any wounds!"

// Eoran Aura
/datum/status_effect/buff/mass_eora_bond_effect
	id = "eoran_aura"
	duration = 4 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_effect
	var/mob/living/carbon/human/caster

/datum/status_effect/buff/mass_eora_bond_effect/on_creation(mob/living/new_owner, new_caster, debuffing)
	if(debuffing)
		effectedstats = list(STATKEY_STR = -4, STATKEY_PER = -2)
	caster = new_caster
	return ..()

/datum/status_effect/buff/mass_eora_bond_effect/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOB_APPLY_DAMGE_BLOCKED, PROC_REF(on_damage))

/datum/status_effect/buff/mass_eora_bond_effect/proc/on_damage(datum/source, damage, damagetype, def_zone, blocked)
	if(!isliving(owner) || !isliving(caster))
		return

	if(blocked >= 100)
		return

	var/mob/living/carbon/L = owner
	var/mob/living/carbon/C = caster
	var/shared_damage = damage * 0.5

	if(damagetype == BRUTE)
		var/list/wCount = L.get_wounds()
		if(wCount.len > 0)
			L.heal_wounds(shared_damage)
			L.update_damage_overlays()
			L.blood_volume = min(L.blood_volume + 10, BLOOD_VOLUME_NORMAL)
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
			L.blood_volume = min(L.blood_volume + 5, BLOOD_VOLUME_NORMAL)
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
	UnregisterSignal(owner, COMSIG_MOB_APPLY_DAMGE_BLOCKED)

/atom/movable/screen/alert/status_effect/buff/healing/eoran_aura_effect
	name = "Eora's Aura Effect"
	desc = "I'm protected by her love..."

/datum/component/eora_bond/on_damage(datum/source, damage, damagetype, def_zone, blocked)
	if( !isliving(partner) || !ispartner)
		return

	if(blocked >= 100)
		return

	var/mob/living/carbon/L = caster
	var/shared_damage = damage * damage_share

	if(damagetype == BRUTE)
		//Heal our buddy <3
		var/list/wCount = partner.get_wounds()
		if(wCount.len > 0)
			partner.heal_wounds(shared_damage)
			partner.update_damage_overlays()
		partner.adjustBruteLoss(-shared_damage, 0)

		var/obj/item/bodypart/BP = null
		BP = L.get_bodypart(check_zone(def_zone))
		if(!BP)
			BP = L.get_bodypart(BODY_ZONE_CHEST)
		BP.receive_damage(shared_damage, 0)
		L.update_damage_overlays()
		//Potentially bite ourselves :(
		if(prob(wound_chance))
			L.visible_message(span_danger("[L]'s wounds bleed profusely!"))
			BP.add_wound(/datum/wound/bite/small)

