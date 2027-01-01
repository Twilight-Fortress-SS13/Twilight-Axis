/datum/intent/axe/cut
	clickcd = CLICK_CD_MELEE

/datum/intent/axe/cut/long
	damfactor = 1.2

/datum/intent/axe/chop/long
	damfactor = 1.4

/obj/item/rogueweapon/greataxe
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep, SPEAR_BASH)

/obj/item/rogueweapon/greataxe/bronze
	gripped_intents = list(/datum/intent/axe/cut/long/bronze, /datum/intent/axe/chop/long, /datum/intent/axe/sweep, SPEAR_BASH)

/obj/item/rogueweapon/greataxe/steel
	force_wielded = 32

/obj/item/rogueweapon/stoneaxe/woodcut/steel/graggar
	force_wielded = 32
	special = /datum/special_intent/ta_melee/axe/blood_tribute

/obj/item/rogueweapon/greataxe/steel/doublehead/graggar
	special = /datum/special_intent/ta_melee/axe/black_comet

/datum/special_intent/ta_melee/axe
	parent_type = /datum/special_intent/ta_melee/pattern
	sfx_pre_delay = 'sound/combat/rend_start.ogg'
	sfx_post_delay = 'sound/combat/sp_axe_swing1.ogg'

/datum/special_intent/ta_melee/axe/proc/apply_graggar_miss_penalty(brute_damage, blood_loss)
	if(QDELETED(howner) || howner.stat == DEAD)
		return
	var/miss_message = pick("СЛАБАК! НЕ ПОЗОРЬ МЕНЯ! ПОПАДИ УЖЕ ПО КОМУ-НИБУДЬ ЭТИМ ТОПОРОМ!", "ЖАЛКИЙ ЧЕРВЬ, ТВОЙ ТОПОР ДОЛЖЕН РАЗИТЬ ВРАГА, А НЕ ВОЗДУХ!", "ТЫ ВООБЩЕ ДОСТОИН ЭТОГО ОРУЖИЯ?!", "ДАЖЕ РАВОКСИТ ТАК НЕ ЖАЛОК, КАК ТЫ.")
	to_chat(howner, span_warning("После промаха вы слышите в голове осуждающий голос, а после чувствуете боль, что пронзает все ваше тело."))
	to_chat(howner, span_userdanger(miss_message))
	howner.bleed(blood_loss)
	howner.adjustBruteLoss(brute_damage)

/datum/special_intent/ta_melee/axe/blood_tribute
	name = "Blood Tribute"
	desc = "Мощный рубящий удар по выбранной части тела одного противника прямо перед собой. Нарушает его защиту на 3 секунды и замедляет на 2.5 секунды. При нанесении урона противнику восстанавливает часть выносливости владельца. Можно использовать в одноручном хвате. Область удара следует за направлением взгляда и перемещением владельца. При полном промахе владелец получает физический урон и теряет часть крови."
	requires_wielding = FALSE
	attack_offsets = list(list(0,1))
	delay = 0.6 SECONDS
	attack_lock_time = 0.7 SECONDS
	follows_owner = TRUE
	allowed_movement = null
	cooldown = 20 SECONDS
	stamcost = 25
	dam = 70
	special_armor_penetration = PEN_MEDIUM
	var/strike_spent = FALSE
	var/hit_confirmed = FALSE

/datum/special_intent/ta_melee/axe/blood_tribute/_reset()
	. = ..()
	strike_spent = FALSE
	hit_confirmed = FALSE

/datum/special_intent/ta_melee/axe/blood_tribute/npc_use_chance(mob/living/user, atom/target)
	return npc_pattern_chance(user)

/datum/special_intent/ta_melee/axe/blood_tribute/post_delay(list/turfs)
	. = ..()
	if(cancelled || hit_confirmed)
		return
	apply_graggar_miss_penalty(20, 40)

/datum/special_intent/ta_melee/axe/blood_tribute/hit_target(mob/living/target)
	if(strike_spent)
		return
	strike_spent = TRUE
	if(!apply_generic_weapon_damage(target, dam, "slash", get_aimed_zone(target), BCLASS_CHOP))
		return
	hit_confirmed = TRUE
	if(ta_last_hit_damaged && !QDELETED(howner) && howner.stat != DEAD)
		howner.calculate_stamina()
		howner.calculate_energy()
		howner.stamina_add(-howner.max_stamina * 0.4)
		howner.energy_add(howner.max_energy * 0.05)
		to_chat(howner, span_notice("Кровавая дань наполняет меня силой!"))
	if(!QDELETED(target) && target.stat != DEAD)
		target.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)
		target.apply_slowdown(2.5 SECONDS)

/datum/special_intent/ta_melee/axe/black_comet
	name = "Black Comet"
	desc = "После тяжелого замаха обрушивает топор по шести клеткам перед собой. Две центральные клетки получают более сильный удар с повышенным бронепробитием и уроном прочности доспехов, нарушающий защиту противников на 3 секунды и замедляющий их на 3 секунды. Боковые удары замедляют на 2 секунды. Все удары направлены в грудь. Во время замаха владелец обездвижен. За каждую цель, получившую физический урон, восстанавливает часть физического здоровья и крови владельца. Если удар не поразил ни одной цели, владелец получает физический урон и теряет часть крови."
	attack_offsets = list(list(-1,1), list(0,1), list(1,1), list(-1,2), list(0,2), list(1,2))
	delay = 1 SECONDS
	commit_time = 1 SECONDS
	cooldown = 30 SECONDS
	stamcost = 35
	dam = 90
	special_armor_penetration = PEN_MEDIUM
	var/targets_hit = 0

/datum/special_intent/ta_melee/axe/black_comet/post_delay(list/turfs)
	targets_hit = 0
	. = ..()
	if(cancelled || targets_hit || QDELETED(howner) || howner.stat == DEAD)
		return
	apply_graggar_miss_penalty(30, 60)

/datum/special_intent/ta_melee/axe/black_comet/hit_target(mob/living/target)
	var/turf/front = get_step(start_turf, start_dir)
	var/turf/target_turf = get_turf(target)
	var/central = target_turf == front || (front && target_turf == get_step(front, start_dir))
	special_armor_penetration = central ? PEN_MEDIUM : PEN_LIGHT
	special_integrity_factor = central ? 1.5 : 1
	if(!apply_generic_weapon_damage(target, central ? dam : 55, "slash", BODY_ZONE_CHEST, BCLASS_CHOP))
		return
	targets_hit++
	if(ta_last_hit_damaged && !QDELETED(howner) && howner.stat != DEAD)
		howner.adjustBruteLoss(-15)
		if(ishuman(howner))
			var/mob/living/carbon/human/H = howner
			if(!(NOBLOOD in H.dna.species.species_traits) && H.blood_volume < BLOOD_VOLUME_NORMAL)
				H.blood_volume = min(H.blood_volume + 40, BLOOD_VOLUME_NORMAL)
	if(QDELETED(target) || target.stat == DEAD)
		return
	target.apply_slowdown(central ? 3 SECONDS : 2 SECONDS)
	if(central)
		target.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)

//raven's beak small axe
/obj/item/rogueweapon/stoneaxe/handaxe/raven
	name = "raven's beak"
	desc = "For those who can't decide between crushing skulls, piercing plate or just making a point."
	force = 25
	possible_item_intents = list(/datum/intent/axe/cut/handaxe/raven, /datum/intent/axe/chop/raven, /datum/intent/axe/thrust/raven, /datum/intent/axe/bash/raven)
	icon = 'modular_twilight_axis/icons/roguetown/weapons/axes32.dmi'
	icon_state = "raven"
	max_blade_int = 250
	max_integrity = 150
	smeltresult = /obj/item/ingot/steel
	wdefense = 4
	wlength = WLENGTH_SHORT
	w_class = WEIGHT_CLASS_SMALL
	wbalance = WBALANCE_NORMAL
	grid_height = 96 //Can be stowed in the belt as a larger - if slightly more intimidating - counterpart to the Hunting Knife.
	grid_width = 32
	throw_speed = 2

/datum/intent/axe/cut/handaxe/raven
	damfactor = 1.2
	clickcd = CLICK_CD_QUICK
	demolition_mod = 1.5

/datum/intent/axe/chop/raven
	damfactor = 1.3
	demolition_mod = 2
	clickcd = CLICK_CD_MELEE

/datum/intent/axe/thrust/raven
	penfactor = PEN_LIGHT
	clickcd = CLICK_CD_QUICK

/datum/intent/axe/bash/raven
	swingdelay = 0
	clickcd = CLICK_CD_MELEE

/datum/anvil_recipe/weapons/steel/ravenbeak
	name = "Raven's Beak Axe"
	category = "Steel"
	req_bar = /obj/item/ingot/steel
	created_item = /obj/item/rogueweapon/stoneaxe/handaxe/raven
	display_category = ITEM_CAT_WEAPONS_AXES
	additional_items = list(/obj/item/ingot/steel, /obj/item/grown/log/tree/stick)
