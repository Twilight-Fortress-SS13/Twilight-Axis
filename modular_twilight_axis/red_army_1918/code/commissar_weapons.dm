// Вооружение Комиссара: пистолет Маузер К-96, патроны 7.63x25 мм, подсумок и Финка НКВД

#define TA_COMMISSAR_ITEMS_ICON 'modular_twilight_axis/red_army_1918/icons/items.dmi'
#define TA_MAUSER_CALIBER "mauser_763x25"
#define TA_MAUSER_MAG_SIZE 10

// === Финка НКВД ===

/obj/item/rogueweapon/huntingknife/idagger/steel/ta_finka_nkvd
	name = "Финка НКВД"
	desc = "Легендарный боевой нож с узким клинком, долом, S-образной \
		латунной гардой и наборной чёрно-алой рукоятью. Безупречно \
		сбалансирован для смертоносных уколов и стремительной резни вплотную."
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "finka_nkvd"
	item_state = "finka_nkvd"
	sheathe = TA_COMMISSAR_ITEMS_ICON
	sheathe_icon = "finka"
	experimental_inhand = TRUE
	experimental_onhip = TRUE
	// Чуть сильнее топового кинжала игры (Eclipsum: force 30, throwforce 33, blade_int 333, integrity 222)
	force = 32
	throwforce = 35
	throw_speed = 3
	wdefense = 6
	max_integrity = 280
	max_blade_int = 360
	armor_penetration = PEN_HEAVY
	embedding = list(
		"embedded_pain_multiplier" = 1.2,
		"embed_chance" = 40,
		"embedded_fall_chance" = 0,
	)
	sellprice = 250

// === Наградные гравированные ножны Финки НКВД ===

/obj/item/rogueweapon/scabbard/sheath/ta_finka_nkvd
	name = "ножны финки НКВД"
	desc = "Наградные чёрные ножны с гравированным серебряным устьем, \
		орнаментом из колосьев, кожаным хлястиком на кнопке и звездой на \
		наконечнике. Подогнаны точно под клинок Финки НКВД."
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "finka_sheath"
	item_state = "finka_sheath"
	holster_empty_item_state = "finka_sheath"
	holster_sheathed_item_state = "finka_sheath_finka"
	valid_blade = /obj/item/rogueweapon/huntingknife/idagger/steel/ta_finka_nkvd
	valid_blades = list(/obj/item/rogueweapon/huntingknife/idagger/steel/ta_finka_nkvd)
	cant_strip = TRUE
	sellprice = 80
	var/start_sheathed = TRUE

/obj/item/rogueweapon/scabbard/sheath/ta_finka_nkvd/Initialize(mapload)
	. = ..()
	if(start_sheathed && hol_comp && !hol_comp.sheathed)
		var/obj/item/rogueweapon/huntingknife/idagger/steel/ta_finka_nkvd/finka = new(src)
		hol_comp.sheathed = finka
		hol_comp.update_icon()

/obj/item/rogueweapon/scabbard/sheath/ta_finka_nkvd/MiddleClick(mob/user)
	if(user)
		to_chat(user, span_warning("Эти наградные ножны не переделать в ремешок."))
	return FALSE

// === Боеприпасы 7.63x25 мм Mauser ===

/obj/projectile/bullet/ta_mauser_763
	name = "7.63mm Mauser bullet"
	desc = "Высокоскоростная пистолетная пуля калибра 7,63х25 мм Маузер."
	damage = 45
	damage_type = BRUTE
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "mauser_proj"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mauser_763
	range = 13
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	embedchance = 65
	woundclass = BCLASS_PIERCE
	flag = "bullet"
	armor_penetration = PEN_NONE
	speed = 0.1
	critfactor = 0.65
	intdamfactor = 1.2
	secondary_damage = 6
	secondary_damage_type = BURN

/obj/item/ammo_casing/caseless/rogue/ta_mauser_763
	name = "7.63x25mm Mauser cartridge"
	desc = "Бутылочный пистолетный патрон 7,63х25 мм для самозарядного \
		пистолета Маузер К-96."
	projectile_type = /obj/projectile/bullet/ta_mauser_763
	caliber = TA_MAUSER_CALIBER
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "mauser_round"
	dropshrink = 0.55
	max_integrity = 0.1
	ammo_weight = 1
	breech_loaded = TRUE

/obj/item/ta_mauser_spent_casing
	name = "spent 7.63mm brass casing"
	desc = "Стреляная латунная гильза от пистолета Маузер."
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "mauser_casing"
	w_class = WEIGHT_CLASS_TINY
	dropshrink = 0.45
	sellprice = 0

/obj/item/ta_mauser_spent_casing/Initialize(mapload)
	. = ..()
	pixel_x = rand(-8, 8)
	pixel_y = rand(-8, 8)

/obj/item/ammo_box/magazine/internal/ta_mauser
	name = "Mauser internal magazine"
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mauser_763
	caliber = TA_MAUSER_CALIBER
	max_ammo = TA_MAUSER_MAG_SIZE
	start_empty = FALSE

// === Кожаный подсумок для обойм Маузера ===

/obj/item/quiver/twilight_bullet/ta_mauser_pouch
	name = "Mauser cartridge pouch"
	desc = "Чёрный кожаный офицерский подсумок под патроны 7,63х25 мм \
		Маузер. Используйте по Маузеру для быстрой дозарядки обоймой."
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "mauser_pouch1"
	item_state = "mauser_pouch1"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_BELT
	max_storage = 30
	ammo_type = /obj/item/ammo_casing/caseless/rogue/ta_mauser_763
	var/start_ammo = 20

/obj/item/quiver/twilight_bullet/ta_mauser_pouch/Initialize(mapload)
	. = ..()
	for(var/i in 1 to min(start_ammo, max_storage))
		var/obj/item/ammo_casing/caseless/rogue/ta_mauser_763/round = new(src)
		arrows += round
	update_icon()

/obj/item/quiver/twilight_bullet/ta_mauser_pouch/Destroy()
	QDEL_LIST(arrows)
	return ..()

/obj/item/quiver/twilight_bullet/ta_mauser_pouch/update_icon()
	icon_state = length(arrows) ? "mauser_pouch1" : "mauser_pouch0"
	item_state = icon_state

/obj/item/quiver/twilight_bullet/ta_mauser_pouch/examine(mob/user)
	. = ..()
	. += span_notice("Внутри патронов: [length(arrows)]/[max_storage].")

/obj/item/quiver/twilight_bullet/ta_mauser_pouch/attack_turf(turf/T, mob/living/user)
	if(!T || !user)
		return
	if(length(arrows) >= max_storage)
		to_chat(user, span_warning("Подсумок полон!"))
		return
	to_chat(user, span_notice("Начинаю собирать патроны в подсумок..."))
	for(var/obj/item/ammo_casing/caseless/rogue/ta_mauser_763/round in T.contents)
		if(!do_after(user, 0.4 SECONDS, T))
			break
		if(!eatarrow(round, T))
			break

// === Самозарядный пистолет Маузер К-96 ===

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96
	name = "Mauser C96 pistol"
	desc = "Самозарядный пистолет Маузер К-96 на 10 патронов калибра \
		7,63х25 мм — верный спутник революционного комиссара."
	icon = TA_COMMISSAR_ITEMS_ICON
	icon_state = "mauser"
	item_state = "mauser"
	// Отключаем advanced_icon родителя, чтобы не перетирать свой спрайт
	advanced_icon = null
	advanced_icon_r = null
	advanced_icon_norod = null
	advanced_icon_r_norod = null
	mag_type = /obj/item/ammo_box/magazine/internal/ta_mauser
	internal_magazine = TRUE
	spawnwithmagazine = TRUE
	semi_auto = TRUE
	casing_ejector = FALSE
	bolt_type = BOLT_TYPE_STANDARD
	locktype = LOCKTYPE_BREECH
	cartridge_wording = "cartridge"
	force = 11
	wdefense = 2
	max_integrity = 200
	effective_range = 6
	damfactor = 1
	accfactor = 1.05
	critfactor = 1
	npcdamfactor = 1.8
	load_time = 0.4 SECONDS
	fire_sound = 'modular_twilight_axis/firearms/sound/arquefire.ogg'
	load_sound = 'modular_twilight_axis/firearms/sound/insert.ogg'
	rack_sound = 'modular_twilight_axis/firearms/sound/musketcock.ogg'
	sellprice = 140
	var/bolt_open = FALSE
	var/firing_single_shot = FALSE
	// Внутренняя пороховница нужна для совместимости с twilight_firearm/on_hit
	var/obj/item/twilight_powderflask/internal_powder
	var/static/list/mauser_fire_sounds = list(
		"modular_twilight_axis/firearms/sound/arquefire.ogg",
		"modular_twilight_axis/firearms/sound/arquefire2.ogg",
		"modular_twilight_axis/firearms/sound/arquefire3.ogg",
		"modular_twilight_axis/firearms/sound/arquefire4.ogg",
		"modular_twilight_axis/firearms/sound/arquefire5.ogg",
	)

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/Initialize(mapload)
	. = ..()
	internal_powder = new /obj/item/twilight_powderflask(src)
	restoreInternalPowder()
	if(chambered && chambered.BB)
		reloaded = TRUE
		bolt_open = FALSE
	else
		reloaded = FALSE
		bolt_open = TRUE
	update_icon()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/Destroy()
	QDEL_NULL(internal_powder)
	actual_gunpowder = null
	return ..()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/restoreInternalPowder()
	gunpowder = "smokeless powder"
	actual_gunpowder = internal_powder
	powder_fire_sounds = mauser_fire_sounds
	powder_smoke = /obj/effect/particle_effect/smoke/arquebus

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/update_icon()
	if(QDELETED(src))
		return
	cut_overlays()
	icon_state = bolt_open ? "mauser_open" : "mauser"
	item_state = icon_state
	if(ismob(loc))
		var/mob/holder = loc
		holder.update_inv_hands()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/can_shoot()
	if(!reloaded || bolt_open || !chambered || QDELETED(chambered) || !chambered.BB)
		return FALSE
	return TRUE

// Защита 10-зарядного магазина от get_ammo_list(FALSE, TRUE) в twilight_firearm
/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/get_ammo_list(
	countchambered = TRUE,
	drop_all = FALSE
)
	if(firing_single_shot)
		if(chambered && !QDELETED(chambered) && chambered.BB)
			return list(chambered)
		return list()
	return ..()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/getLiveAmmoCount()
	var/total = magazine ? magazine.ammo_count() : 0
	if(chambered && !QDELETED(chambered) && chambered.BB)
		total++
	return total

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/canLoadMore()
	return getLiveAmmoCount() < TA_MAUSER_MAG_SIZE

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/clearSpentChambered()
	if(chambered && (QDELETED(chambered) || !chambered.BB))
		if(!QDELETED(chambered))
			qdel(chambered)
		chambered = null

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/chamberNextRound()
	clearSpentChambered()
	if(!chambered && magazine && magazine.ammo_count())
		chamber_round()
	if(chambered && !QDELETED(chambered) && chambered.BB)
		bolt_open = FALSE
		reloaded = TRUE
		restoreInternalPowder()
		return TRUE
	bolt_open = TRUE
	reloaded = FALSE
	return FALSE

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/process_fire(
	atom/target,
	mob/living/user,
	message = TRUE,
	params = null,
	zone_override = "",
	bonus_spread = 0
)
	if(!user)
		return
	restoreInternalPowder()
	firing_single_shot = TRUE
	. = ..()
	firing_single_shot = FALSE
	// Самозарядный цикл: выбрасываем гильзу и сразу досылаем следующий патрон
	var/turf/drop_turf = get_turf(src)
	if(drop_turf)
		new /obj/item/ta_mauser_spent_casing(drop_turf)
	if(!chamberNextRound())
		to_chat(user, span_warning("Затвор [src] встал на задержку — магазин пуст!"))
	update_icon()

// ЛКМ в руке: закрыть затвор и дослать патрон (без логики LOCKTYPE_BREECH)
/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/attack_self(mob/living/user)
	if(!user)
		return
	rackBolt(user)

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/attack_right(mob/user)
	if(!user)
		return
	rackBolt(user)

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/rackBolt(mob/user)
	if(!user || QDELETED(src))
		return
	if(reloaded && !bolt_open && chambered && chambered.BB)
		to_chat(
			user,
			span_notice("Патрон уже в патроннике ([getLiveAmmoCount()]/[TA_MAUSER_MAG_SIZE]).")
		)
		return
	playsound(src, rack_sound, 75, TRUE)
	if(chamberNextRound())
		user.visible_message(
			span_notice("[user] со щелчком досылает патрон в [src]."),
			span_notice("Затвор закрыт, патрон в патроннике ([getLiveAmmoCount()]/[TA_MAUSER_MAG_SIZE]).")
		)
	else
		to_chat(user, span_warning("Магазин [src] пуст!"))
	update_icon()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/proc/loadSingleRound(
	obj/item/ammo_casing/caseless/rogue/ta_mauser_763/round,
	mob/user
)
	if(!round || !user || !magazine)
		return FALSE
	if(!canLoadMore())
		to_chat(user, span_warning("Магазин [src] уже полон!"))
		return FALSE
	clearSpentChambered()
	var/loaded = magazine.attackby(round, user, null, TRUE)
	if(loaded)
		playsound(src, load_sound, 70, TRUE)
		update_icon()
		return TRUE
	return FALSE

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/attackby(obj/item/A, mob/user, params)
	if(!A || !user)
		return

	// Зарядка одиночным патроном 7.63x25
	if(istype(A, /obj/item/ammo_casing/caseless/rogue/ta_mauser_763))
		if(!canLoadMore())
			to_chat(user, span_warning("Магазин [src] уже полон!"))
			return TRUE
		if(!do_after(user, load_time, src))
			return TRUE
		if(loadSingleRound(A, user))
			if(bolt_open)
				chamberNextRound()
				playsound(src, rack_sound, 65, TRUE)
			to_chat(
				user,
				span_notice("Вставлен патрон ([getLiveAmmoCount()]/[TA_MAUSER_MAG_SIZE]).")
			)
			update_icon()
		return TRUE

	// Быстрая дозарядка из офицерского подсумка Маузера
	if(istype(A, /obj/item/quiver/twilight_bullet/ta_mauser_pouch))
		var/obj/item/quiver/twilight_bullet/ta_mauser_pouch/pouch = A
		if(!length(pouch.arrows))
			to_chat(user, span_warning("В подсумке нет патронов!"))
			return TRUE
		if(!canLoadMore())
			to_chat(user, span_warning("Магазин [src] уже полон!"))
			return TRUE
		user.visible_message(
			span_notice("[user] начинает снаряжать [src] из подсумка.")
		)
		var/loaded_count = 0
		while(canLoadMore() && length(pouch.arrows))
			if(!do_after(user, load_time, src))
				break
			if(QDELETED(src) || QDELETED(pouch) || !length(pouch.arrows))
				break
			var/round_idx = length(pouch.arrows)
			var/obj/item/ammo_casing/caseless/rogue/ta_mauser_763/round = pouch.arrows[round_idx]
			pouch.arrows -= round
			pouch.update_icon()
			if(!loadSingleRound(round, user))
				pouch.arrows += round
				pouch.update_icon()
				break
			loaded_count++
		if(loaded_count)
			if(bolt_open || !reloaded)
				chamberNextRound()
				playsound(src, rack_sound, 75, TRUE)
			to_chat(
				user,
				span_notice("Снаряжено патронов: [loaded_count] \
					([getLiveAmmoCount()]/[TA_MAUSER_MAG_SIZE]). Пистолет готов к бою.")
			)
			update_icon()
		return TRUE

	return ..()

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/examine(mob/user)
	. = ..()
	. += span_notice("Патронов в пистолете: [getLiveAmmoCount()]/[TA_MAUSER_MAG_SIZE].")
	if(bolt_open)
		. += span_warning("Затвор на задержке — магазин пуст.")
	else if(reloaded && chambered && chambered.BB)
		. += span_notice("Самозарядный механизм взведён, патрон в патроннике.")

/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Самозарядный пистолет на 10 патронов — стреляет с одной руки \
		и автоматически досылает следующий патрон после выстрела.")
	. += span_info("Клик патроном 7,63х25 мм или подсумком Маузера — \
		снарядить магазин до 10 патронов.")

#undef TA_COMMISSAR_ITEMS_ICON
#undef TA_MAUSER_CALIBER
#undef TA_MAUSER_MAG_SIZE
