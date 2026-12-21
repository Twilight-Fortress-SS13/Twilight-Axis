/obj/item/rogueweapon/flail/peasantwarflail/matthios
	wdefense = 9
	gripped_intents = list(/datum/intent/flail/strike/matthiosflail, /datum/intent/flail/smash/matthiosflail, /datum/intent/flail/bash, /datum/intent/flail/sweep)
	special = /datum/special_intent/ta_melee/flail/tyrants_fall

/datum/special_intent/ta_melee/flail
	parent_type = /datum/special_intent/ta_melee/pattern

/datum/special_intent/ta_melee/flail/tyrants_fall
	name = "Tyrant's Fall"
	desc = "Размашистый удар цепом по четырем клеткам перед владельцем и двум клеткам по бокам. Истощает стамину пораженных противников и замедляет их на 2 секунды. Отбрасывает всех, кроме последователей Маттиоса, на 3 клетки от владельца и еще на одну за каждый носимый символ власти, максимум на 6 клеток. При попадании на 4 секунды защищает владельца от замедления. Область удара следует за направлением взгляда и перемещением владельца."
	attack_offsets = list(list(-1,1), list(0,1), list(1,1), list(0,2), list(-1,0), list(1,0))
	delay = 0.8 SECONDS
	attack_lock_time = 0.9 SECONDS
	follows_owner = TRUE
	cooldown = 30 SECONDS
	stamcost = 30
	dam = 60
	special_armor_penetration = PEN_NONE
	allowed_movement = null
	sfx_pre_delay = 'sound/combat/flail_sweep.ogg'
	sfx_post_delay = 'sound/combat/flail_sweep_hit_minor.ogg'
	var/freedom_granted = FALSE
	var/targets_hit = 0
	var/astrata_targets_hit = 0

/datum/special_intent/ta_melee/flail/tyrants_fall/_reset()
	. = ..()
	freedom_granted = FALSE
	targets_hit = 0
	astrata_targets_hit = 0

/datum/special_intent/ta_melee/flail/tyrants_fall/npc_use_chance(mob/living/user, atom/target)
	return npc_pattern_chance(user)

/datum/special_intent/ta_melee/flail/tyrants_fall/proc/count_authority_symbols(mob/living/target)
	if(!ishuman(target))
		return 0
	var/mob/living/carbon/human/H = target
	var/symbols = 0
	for(var/obj/item/I in (H.get_equipped_items() | H.held_items))
		if(is_type_in_list(I, GLOB.ta_matthios_authority_symbols))
			symbols++
	return symbols

/datum/special_intent/ta_melee/flail/tyrants_fall/proc/get_worn_astrata_amulets(mob/living/target)
	var/list/amulets = list()
	if(!ishuman(target))
		return amulets
	var/mob/living/carbon/human/H = target
	for(var/slot in list(SLOT_NECK, SLOT_WRISTS, SLOT_HEAD))
		var/obj/item/I = H.get_item_by_slot(slot)
		if(istype(I, /obj/item/clothing/neck/roguetown/psicross/astrata) || istype(I, /obj/item/clothing/neck/roguetown/psicross/silver/astrata))
			amulets |= I
	return amulets

/datum/special_intent/ta_melee/flail/tyrants_fall/post_delay(list/turfs)
	targets_hit = 0
	astrata_targets_hit = 0
	. = ..()
	if(cancelled || !targets_hit || QDELETED(howner) || howner.stat == DEAD)
		return
	var/cry
	if(astrata_targets_hit)
		var/solar_cry = astrata_targets_hit == 1 ? "СГИНЬ, РАБ СОЛНЦЕЛИКОЙ!" : "СГИНЬТЕ, РАБЫ СОЛНЦЕЛИКОЙ!"
		cry = pick("Тиран Солнца будет свергнут!", solar_cry)
	else
		var/freedom_cry = targets_hit == 1 ? "Прочь с пути, враг Свободы!" : "Прочь с пути, враги Свободы!"
		var/bones_cry = targets_hit == 1 ? "Я сломаю оковы тиранов так же, как и твои кости!" : "Я сломаю оковы тиранов так же, как и ваши кости!"
		cry = pick(freedom_cry, bones_cry, "Я не остановлюсь, пока каждый тиран не сгинет!", "Каждый наш враг падет и будет осужден народом!")
	if(ishuman(howner))
		var/mob/living/carbon/human/speaker = howner
		speaker.say(cry, language = /datum/language/common, forced = "Tyrant's Fall", npc_speech = is_npc(speaker))
	else
		howner.say(cry, language = /datum/language/common, forced = "Tyrant's Fall")

/datum/special_intent/ta_melee/flail/tyrants_fall/hit_target(mob/living/target)
	var/list/amulets = get_worn_astrata_amulets(target)
	var/symbols = count_authority_symbols(target)
	var/hit_damage = symbols ? 75 : dam
	var/push_dir = get_dir(howner, target)
	if(!apply_generic_weapon_damage(target, hit_damage, "blunt", BODY_ZONE_CHEST, BCLASS_BLUNT))
		return
	targets_hit++
	if(length(amulets))
		astrata_targets_hit++
		if(!QDELETED(target))
			for(var/obj/item/amulet in amulets)
				if(!QDELETED(amulet) && amulet.loc == target && (amulet in get_worn_astrata_amulets(target)))
					target.dropItemToGround(amulet, force = TRUE, silent = FALSE)
	if(!freedom_granted && !QDELETED(howner) && howner.stat != DEAD)
		freedom_granted = TRUE
		howner.apply_status_effect(/datum/status_effect/buff/ta_tyrants_fall)
	if(QDELETED(target) || target.stat == DEAD)
		return
	target.stamina_add(20, energy_loss_mult = 0)
	if(QDELETED(target) || target.stat == DEAD)
		return
	target.apply_slowdown(2 SECONDS)
	if(QDELETED(target) || target.stat == DEAD || QDELETED(howner) || howner.stat == DEAD || !push_dir || istype(target.patron, /datum/patron/inhumen/matthios))
		return
	var/push_distance = min(3 + symbols, 6)
	var/turf/destination = get_ranged_target_turf(target, push_dir, push_distance)
	if(destination && destination != get_turf(target))
		target.safe_throw_at(destination, push_distance, 2, howner, force = MOVE_FORCE_EXTREMELY_STRONG)

/datum/status_effect/buff/ta_tyrants_fall
	id = "ta_tyrants_fall"
	duration = 4 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/ta_tyrants_fall

/datum/status_effect/buff/ta_tyrants_fall/on_apply()
	if(!..())
		return FALSE
	update_owner_speed()
	return TRUE

/datum/status_effect/buff/ta_tyrants_fall/on_remove()
	. = ..()
	update_owner_speed()

/datum/status_effect/buff/ta_tyrants_fall/proc/update_owner_speed()
	if(QDELETED(owner))
		return
	owner.update_move_intent_slowdown()
	owner.update_movespeed(FALSE)

/datum/status_effect/buff/ta_tyrants_fall/proc/filter_movespeed_modifiers(list/considering)
	. = considering.Copy()
	for(var/id in considering)
		var/list/data = considering[id]
		if(data[MOVESPEED_DATA_INDEX_MULTIPLICATIVE_SLOWDOWN] <= 0)
			continue
		switch(id)
			if(MOVESPEED_ID_SLOWED, MOVESPEED_ID_ENVENOMED, MOVESPEED_ID_LIGHTNINGSTRUCK, MOVESPEED_ID_DAMAGE_SLOWDOWN, MOVESPEED_ID_DAMAGE_SLOWDOWN_FLYING, MOVESPEED_ID_LIVING_TURF_SPEEDMOD, MOVESPEED_ID_WINDSWEPT, "hamstring_slowdown", "movespeed_fog_slow")
				. -= id
			if(MOVESPEED_ID_ADMIN_VAREDIT)
				if(owner.has_status_effect(/datum/status_effect/buff/frostbite))
					. -= id

/datum/status_effect/buff/ta_tyrants_fall/proc/get_protected_speed(mob/living/carbon/human/H)
	var/compensation = 0
	for(var/datum/status_effect/effect in H.status_effects)
		if(QDELETED(effect))
			continue
		if(istype(effect, /datum/status_effect/stacking/hypothermia))
			var/datum/status_effect/stacking/hypothermia/cold = effect
			compensation -= min(0, cold.current_speed_penalty)
			continue
		switch(effect.id)
			if("hobbled", "staggered", "ravox_burden", "frost", "frostbite", "frosted1", "frosted2", "frosted3", "lightningstruck", "chilled", "Chilled", "Frozen", "withered", "twilight_weightofchains", "vampiric_slowdown", "deceleration", "runed_poison", "thunderpowder")
				if(length(effect.effectedstats))
					var/penalty = effect.effectedstats[STATKEY_SPD]
					if(isnum(penalty) && penalty < 0)
						compensation -= penalty
	if(!compensation)
		return H.STASPD
	return clamp(H.STASPD + H.BUFSPE + compensation, 1, 20)

/atom/movable/screen/alert/status_effect/buff/ta_tyrants_fall
	name = "Tyrant's Fall"
	desc = "Я временно защищен от боевых замедлений и штрафов скорости от поверхности и низкого здоровья."
	icon_state = "shacklebreaker_buff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/obj/item/rogueweapon/flail/sflail/spiderflail
	name = "spider flail"
	desc = "A fanged head on a length of braided chain, its haft wrapped in dried silk. It was never meant to kill quickly."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/blunt32.dmi'
	icon_state = "spiderflail"
	max_integrity = 200 // +50
	smeltresult = /obj/item/ingot/drow
