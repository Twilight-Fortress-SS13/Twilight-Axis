// Винтовка Мосина обр. 1891 г., примыкаемый штык, патроны 7.62x54R и подсумок

#define TA_MOSIN_RIFLE_ICON 'modular_twilight_axis/red_army_1918/icons/mosin.dmi'
#define TA_MOSIN_ITEMS_ICON 'modular_twilight_axis/red_army_1918/icons/items.dmi'

// === Боеприпасы 7.62x54 мм R ===

/obj/projectile/bullet/ta_mosin_762
	name = "7.62mm rifle bullet"
	desc = "Остроконечная винтовочная пуля в мельхиоровой оболочке."
	damage = TA_MOSIN_BULLET_DAMAGE
	damage_type = BRUTE
	icon = TA_MOSIN_ITEMS_ICON
	icon_state = "mosin_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mosin_762
	range = 16
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	embedchance = 85
	woundclass = BCLASS_PIERCE
	flag = "bullet"
	armor_penetration = PEN_NONE
	speed = 0.1
	critfactor = 0.75
	intdamfactor = 1.5
	secondary_damage = TA_MOSIN_BULLET_BURN
	secondary_damage_type = BURN

/obj/item/ammo_casing/caseless/rogue/ta_mosin_762
	name = "7.62x54mm R cartridge"
	desc = "Унитарный винтовочный патрон 7,62х54 мм с закраиной для \
		трёхлинейной винтовки Мосина."
	projectile_type = /obj/projectile/bullet/ta_mosin_762
	caliber = TA_MOSIN_CALIBER
	icon = TA_MOSIN_ITEMS_ICON
	icon_state = "mosin_round"
	dropshrink = 0.6
	max_integrity = 0.1
	ammo_weight = 1
	breech_loaded = TRUE

/obj/item/ta_mosin_spent_casing
	name = "spent 7.62mm brass casing"
	desc = "Стреляная латунная гильза с запахом бездымного пороха."
	icon = TA_MOSIN_ITEMS_ICON
	icon_state = "mosin_casing"
	w_class = WEIGHT_CLASS_TINY
	dropshrink = 0.5
	sellprice = 0

/obj/item/ta_mosin_spent_casing/Initialize(mapload)
	. = ..()
	pixel_x = rand(-8, 8)
	pixel_y = rand(-8, 8)

/obj/item/ammo_box/magazine/internal/ta_mosin
	name = "Mosin internal magazine"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mosin_762
	caliber = TA_MOSIN_CALIBER
	max_ammo = TA_MOSIN_MAG_SIZE
	start_empty = FALSE

// === Кожаный патронный подсумок ===

/obj/item/quiver/twilight_bullet/ta_mosin_pouch
	name = "Mosin cartridge pouch"
	desc = "Двухсекционный кожаный подсумок для патронов 7,62х54 мм R. \
		Используйте по винтовке Мосина для быстрой дозарядки."
	icon = TA_MOSIN_ITEMS_ICON
	icon_state = "mosin_pouch1"
	item_state = "mosin_pouch1"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BELT
	max_storage = TA_MOSIN_POUCH_MAX
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mosin_762
	var/start_ammo = TA_MOSIN_POUCH_START

/obj/item/quiver/twilight_bullet/ta_mosin_pouch/Initialize(mapload)
	. = ..()
	for(var/i in 1 to min(start_ammo, max_storage))
		var/obj/item/ammo_casing/caseless/rogue/ta_mosin_762/round = new(src)
		arrows += round
	update_icon()

/obj/item/quiver/twilight_bullet/ta_mosin_pouch/Destroy()
	QDEL_LIST(arrows)
	return ..()

/obj/item/quiver/twilight_bullet/ta_mosin_pouch/update_icon()
	icon_state = length(arrows) ? "mosin_pouch1" : "mosin_pouch0"
	item_state = icon_state

/obj/item/quiver/twilight_bullet/ta_mosin_pouch/examine(mob/user)
	. = ..()
	. += span_notice("Внутри патронов: [length(arrows)]/[max_storage].")

/obj/item/quiver/twilight_bullet/ta_mosin_pouch/attack_turf(turf/T, mob/living/user)
	if(!T || !user)
		return
	if(length(arrows) >= max_storage)
		to_chat(user, span_warning("Подсумок полон!"))
		return
	to_chat(user, span_notice("Начинаю собирать патроны в подсумок..."))
	for(var/obj/item/ammo_casing/caseless/rogue/ta_mosin_762/round in T.contents)
		if(!do_after(user, 0.5 SECONDS, T))
			break
		if(!eatarrow(round, T))
			break

// === Четырёхгранный игольчатый штык ===

/obj/item/rogueweapon/huntingknife/idagger/steel/ta_mosin_bayonet
	name = "Mosin spike bayonet"
	desc = "Четырёхгранный игольчатый штык к винтовке Мосина. Пригоден как \
		колющий клинок в руке или для примыкания к стволу винтовки."
	icon = TA_MOSIN_ITEMS_ICON
	icon_state = "mosin_bayonet"
	item_state = "bone_dagger"
	sheathe_icon = null
	force = 14
	throwforce = 12
	wdefense = 3
	max_blade_int = 220
	max_integrity = 200
	possible_item_intents = list(
		/datum/intent/dagger/thrust,
		/datum/intent/dagger/cut,
	)
	slot_flags = ITEM_SLOT_HIP
	sellprice = 25

// === Винтовка Мосина обр. 1891 года ===

/obj/item/gun/ballistic/twilight_firearm/ta_mosin
	name = "Mosin-Nagant M1891 rifle"
	desc = "Трёхлинейная магазинная винтовка обр. 1891 года с \
		продольно-скользящим затвором на пять патронов калибра 7,62х54 мм R."
	icon = TA_MOSIN_RIFLE_ICON
	icon_state = "mosin"
	item_state = "mosin"
	mag_type = /obj/item/ammo_box/magazine/internal/ta_mosin
	internal_magazine = TRUE
	spawnwithmagazine = TRUE
	semi_auto = FALSE
	casing_ejector = FALSE
	bolt_type = BOLT_TYPE_STANDARD
	locktype = LOCKTYPE_BREECH
	cartridge_wording = "cartridge"
	force = TA_MOSIN_FORCE_BASE
	force_wielded = TA_MOSIN_FORCE_WIELDED
	wdefense = 3
	max_integrity = 240
	max_blade_int = 220
	effective_range = TA_MOSIN_EFFECTIVE_RANGE
	damfactor = 1
	accfactor = 1.15
	critfactor = 1
	npcdamfactor = 2
	load_time = TA_MOSIN_LOAD_TIME
	associated_skill = /datum/skill/combat/staves
	possible_item_intents = list(/datum/intent/mace/strike/wood)
	gripped_intents = list(
		/datum/intent/shoot/twilight_firearm,
		/datum/intent/arc/twilight_firearm,
		INTENT_GENERIC,
	)
	fire_sound = 'modular_twilight_axis/firearms/sound/arquefire.ogg'
	load_sound = 'modular_twilight_axis/firearms/sound/insert.ogg'
	rack_sound = 'modular_twilight_axis/firearms/sound/musketcock.ogg'
	sellprice = 120
	var/bolt_open = FALSE
	var/bolt_busy = FALSE
	var/firing_single_shot = FALSE
	var/spent_casing_pending = FALSE
	var/start_with_bayonet = TRUE
	var/obj/item/rogueweapon/huntingknife/idagger/steel/ta_mosin_bayonet/attached_bayonet
	// Внутренняя пороховница нужна для совместимости с twilight_firearm/on_hit
	var/obj/item/twilight_powderflask/internal_powder
	var/static/list/mosin_fire_sounds = list(
		"modular_twilight_axis/firearms/sound/arquefire.ogg",
		"modular_twilight_axis/firearms/sound/arquefire2.ogg",
		"modular_twilight_axis/firearms/sound/arquefire3.ogg",
		"modular_twilight_axis/firearms/sound/arquefire4.ogg",
		"modular_twilight_axis/firearms/sound/arquefire5.ogg",
	)

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/Initialize(mapload)
	. = ..()
	internal_powder = new /obj/item/twilight_powderflask(src)
	restoreInternalPowder()
	if(chambered && chambered.BB)
		reloaded = TRUE
	if(start_with_bayonet)
		attached_bayonet = new /obj/item/rogueweapon/huntingknife/idagger/steel/ta_mosin_bayonet(src)
	applyBayonetState()
	update_icon()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/Destroy()
	QDEL_NULL(attached_bayonet)
	QDEL_NULL(internal_powder)
	actual_gunpowder = null
	return ..()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/restoreInternalPowder()
	gunpowder = TA_MOSIN_POWDER_NAME
	actual_gunpowder = internal_powder
	powder_fire_sounds = mosin_fire_sounds
	powder_smoke = /obj/effect/particle_effect/smoke/arquebus

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/applyBayonetState()
	if(attached_bayonet && !QDELETED(attached_bayonet))
		force = TA_MOSIN_FORCE_BAYONET
		force_wielded = TA_MOSIN_FORCE_BAYONET_WIELDED
		sharpness = IS_SHARP
		wdefense = 5
		associated_skill = /datum/skill/combat/polearms
		gripped_intents = list(
			/datum/intent/shoot/twilight_firearm,
			/datum/intent/arc/twilight_firearm,
			/datum/intent/spear/thrust,
			/datum/intent/spear/thrust/militia,
			INTENT_GENERIC,
		)
	else
		attached_bayonet = null
		force = TA_MOSIN_FORCE_BASE
		force_wielded = TA_MOSIN_FORCE_WIELDED
		sharpness = IS_BLUNT
		wdefense = 3
		associated_skill = /datum/skill/combat/staves
		gripped_intents = list(
			/datum/intent/shoot/twilight_firearm,
			/datum/intent/arc/twilight_firearm,
			INTENT_GENERIC,
		)

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/update_icon()
	if(QDELETED(src))
		return
	cut_overlays()
	if(attached_bayonet)
		icon_state = bolt_open ? "mosin_bayonet_open" : "mosin_bayonet"
	else
		icon_state = bolt_open ? "mosin_open" : "mosin"
	item_state = icon_state
	if(ismob(loc))
		var/mob/holder = loc
		holder.update_inv_hands()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/can_shoot()
	if(!reloaded || bolt_open || !chambered || QDELETED(chambered) || !chambered.BB)
		return FALSE
	return TRUE

// Защита 5-зарядного магазина от get_ammo_list(FALSE, TRUE) в twilight_firearm
/obj/item/gun/ballistic/twilight_firearm/ta_mosin/get_ammo_list(
	countchambered = TRUE,
	drop_all = FALSE,
)
	if(firing_single_shot)
		if(chambered && !QDELETED(chambered) && chambered.BB)
			return list(chambered)
		return list()
	return ..()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/process_fire(
	atom/target,
	mob/living/user,
	message = TRUE,
	params = null,
	zone_override = "",
	bonus_spread = 0,
)
	if(!user)
		return
	restoreInternalPowder()
	firing_single_shot = TRUE
	. = ..()
	firing_single_shot = FALSE
	if(!chambered || QDELETED(chambered) || !chambered.BB)
		spent_casing_pending = TRUE
	// Возвращаем ссылку на порох для следующего выстрела без пороховницы
	restoreInternalPowder()
	update_icon()

// ЛКМ в руке: двуручный хват без перехвата логикой LOCKTYPE_BREECH
/obj/item/gun/ballistic/twilight_firearm/ta_mosin/attack_self(mob/living/user)
	if(!user)
		return
	if(altgripped || wielded)
		ungrip(user)
	else if(gripped_intents)
		wield(user)
	update_icon()

// ПКМ по винтовке: передёрнуть продольно-скользящий затвор
/obj/item/gun/ballistic/twilight_firearm/ta_mosin/attack_right(mob/user)
	if(!user || bolt_busy)
		return
	cycleBolt(user)

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/cycleBolt(mob/user)
	if(!user || QDELETED(src) || bolt_busy)
		return
	if(reloaded && chambered && chambered.BB && !bolt_open)
		to_chat(user, span_notice("Затвор уже взведён, патрон в патроннике."))
		return

	var/firearm_skill = 1
	if(user.mind)
		firearm_skill = user.get_skill_level(/datum/skill/combat/twilight_firearms)
	var/cycle_time = max(
		TA_MOSIN_BOLT_MIN,
		TA_MOSIN_BOLT_BASE - (firearm_skill * TA_MOSIN_BOLT_SKILL_STEP),
	)

	bolt_busy = TRUE
	bolt_open = TRUE
	update_icon()
	playsound(src, rack_sound, 75, TRUE)

	if(!do_after(user, cycle_time, src))
		bolt_busy = FALSE
		update_icon()
		return

	ejectSpentChambered()

	if(!chambered && magazine && magazine.ammo_count())
		chamber_round()

	if(chambered && chambered.BB)
		bolt_open = FALSE
		reloaded = TRUE
		restoreInternalPowder()
		playsound(src, rack_sound, 75, TRUE)
		user.visible_message(
			span_notice("[user] передёргивает затвор [src]."),
			span_notice(
				"Затвор досылает патрон. Осталось: \
				[getLiveAmmoCount()]/[TA_MOSIN_MAG_SIZE].",
			),
		)
	else
		bolt_open = TRUE
		reloaded = FALSE
		to_chat(user, span_warning("Затвор щёлкает впустую — магазин пуст!"))

	bolt_busy = FALSE
	update_icon()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/getLiveAmmoCount()
	var/total = magazine ? magazine.ammo_count() : 0
	if(chambered && !QDELETED(chambered) && chambered.BB)
		total++
	return total

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/canLoadMore()
	return getLiveAmmoCount() < TA_MOSIN_MAG_SIZE

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/ejectSpentChambered()
	var/had_spent = spent_casing_pending
	if(chambered && (QDELETED(chambered) || !chambered.BB))
		had_spent = TRUE
		if(!QDELETED(chambered))
			qdel(chambered)
		chambered = null
	if(!had_spent)
		return
	spent_casing_pending = FALSE
	var/turf/drop_turf = get_turf(src)
	if(drop_turf)
		new /obj/item/ta_mosin_spent_casing(drop_turf)

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/loadSingleRound(obj/item/ammo_casing/caseless/rogue/ta_mosin_762/round, mob/user)
	if(!round || !user || !magazine)
		return FALSE
	if(!canLoadMore())
		to_chat(user, span_warning("Магазин [src] уже полон!"))
		return FALSE
	ejectSpentChambered()
	var/loaded = magazine.attackby(round, user, null, TRUE)
	if(loaded)
		playsound(src, load_sound, 70, TRUE)
		bolt_open = TRUE
		reloaded = FALSE
		update_icon()
		return TRUE
	return FALSE

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/attackby(obj/item/A, mob/user, params)
	if(!A || !user)
		return

	// Примыкание игольчатого штыка
	if(istype(A, /obj/item/rogueweapon/huntingknife/idagger/steel/ta_mosin_bayonet))
		if(attached_bayonet)
			to_chat(user, span_warning("К [src] уже примкнут штык!"))
			return TRUE
		user.visible_message(
			span_notice("[user] начинает примыкать штык к [src]."),
		)
		if(!do_after(user, TA_MOSIN_BAYONET_ATTACH_TIME, src))
			return TRUE
		if(attached_bayonet || QDELETED(A))
			return TRUE
		if(user.transferItemToLoc(A, src))
			attached_bayonet = A
			applyBayonetState()
			playsound(src, rack_sound, 80, TRUE)
			user.visible_message(
				span_notice("[user] со щелчком примыкает штык к [src]."),
			)
			update_icon()
		return TRUE

	// Зарядка одиночным патроном 7.62x54R
	if(istype(A, /obj/item/ammo_casing/caseless/rogue/ta_mosin_762))
		if(!canLoadMore())
			to_chat(user, span_warning("Магазин [src] уже полон!"))
			return TRUE
		if(!do_after(user, TA_MOSIN_LOAD_TIME, src))
			return TRUE
		if(loadSingleRound(A, user))
			to_chat(
				user,
				span_notice(
					"Вставлен патрон ([getLiveAmmoCount()]/[TA_MOSIN_MAG_SIZE]). \
					ПКМ — закрыть затвор.",
				),
			)
		return TRUE

	// Быстрая дозарядка прямо из подсумка Мосина
	if(istype(A, /obj/item/quiver/twilight_bullet/ta_mosin_pouch))
		var/obj/item/quiver/twilight_bullet/ta_mosin_pouch/pouch = A
		if(!length(pouch.arrows))
			to_chat(user, span_warning("В подсумке нет патронов!"))
			return TRUE
		if(!canLoadMore())
			to_chat(user, span_warning("Магазин [src] уже полон!"))
			return TRUE
		user.visible_message(
			span_notice("[user] начинает снаряжать магазин [src] из подсумка."),
		)
		var/loaded_count = 0
		while(canLoadMore() && length(pouch.arrows))
			if(!do_after(user, TA_MOSIN_LOAD_TIME, src))
				break
			if(QDELETED(src) || QDELETED(pouch) || !length(pouch.arrows))
				break
			var/round_idx = length(pouch.arrows)
			var/obj/item/ammo_casing/caseless/rogue/ta_mosin_762/round = pouch.arrows[round_idx]
			pouch.arrows -= round
			pouch.update_icon()
			if(!loadSingleRound(round, user))
				pouch.arrows += round
				pouch.update_icon()
				break
			loaded_count++
		if(loaded_count)
			to_chat(
				user,
				span_notice(
					"Снаряжено патронов: [loaded_count] \
					([getLiveAmmoCount()]/[TA_MOSIN_MAG_SIZE]). \
					ПКМ — закрыть затвор.",
				),
			)
		return TRUE

	return ..()

// Снятие примкнутого штыка (Alt+ПКМ, Shift+ПКМ или контекстное меню ПКМ)
/obj/item/gun/ballistic/twilight_firearm/ta_mosin/proc/detachBayonet(mob/user)
	if(!user || QDELETED(src))
		return FALSE
	if(!attached_bayonet)
		return FALSE
	if(loc != user && !in_range(user, src))
		return FALSE
	user.visible_message(span_notice("[user] начинает снимать штык с [src]."))
	if(!do_after(user, TA_MOSIN_BAYONET_DETACH_TIME, src))
		return TRUE
	if(!attached_bayonet || QDELETED(src))
		return TRUE
	var/obj/item/bayo = attached_bayonet
	attached_bayonet = null
	applyBayonetState()
	bayo.forceMove(get_turf(user))
	user.put_in_hands(bayo)
	playsound(src, rack_sound, 75, TRUE)
	user.visible_message(span_notice("[user] снимает штык с [src]."))
	update_icon()
	return TRUE

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/AltRightClick(mob/user)
	if(attached_bayonet)
		return detachBayonet(user)
	return ..()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/ShiftRightClick(mob/user)
	if(attached_bayonet)
		return detachBayonet(user)
	return ..()

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/verb/detach_bayonet_verb()
	set name = "Detach Bayonet"
	set category = "Object"
	set src in usr
	if(!attached_bayonet)
		to_chat(usr, span_warning("К [src] не примкнут штык."))
		return
	detachBayonet(usr)

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/examine(mob/user)
	. = ..()
	. += span_notice("Патронов в винтовке: [getLiveAmmoCount()]/[TA_MOSIN_MAG_SIZE].")
	if(bolt_open)
		. += span_warning("Затвор открыт.")
	else if(reloaded && chambered && chambered.BB)
		. += span_notice("Затвор закрыт и взведён, патрон в патроннике.")
	else
		. += span_warning("Требуется передёрнуть затвор (ПКМ).")
	if(attached_bayonet)
		. += span_notice("К стволу примкнут четырёхгранный штык.")

/obj/item/gun/ballistic/twilight_firearm/ta_mosin/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info(
		"ПКМ по винтовке — передёрнуть затвор \
		(дослать следующий патрон и выбросить гильзу).",
	)
	. += span_info(
		"Клик патроном 7,62х54 мм R или подсумком — \
		снарядить магазин до 5 патронов.",
	)
	. += span_info(
		"Клик штыком Мосина — примкнуть штык; \
		Alt+ПКМ / Shift+ПКМ — снять штык в руку.",
	)

#undef TA_MOSIN_RIFLE_ICON
#undef TA_MOSIN_ITEMS_ICON
