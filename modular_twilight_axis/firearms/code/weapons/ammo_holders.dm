/obj/item/quiver/twilight_bullet
	name = "ammo bag"
	desc = "Небольшой мешочек, в котором можно хранить пули для огнестрельного оружия."
	icon = 'modular_twilight_axis/firearms/icons/ammo.dmi'
	icon_state = "pouch1"
	item_state = "pouch1"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_NECK
	max_storage = 30
	var/ammo_type = /obj/item/ammo_casing/caseless/rogue/twilight_lead
	var/list/extra_ammo_types = list(/obj/item/ammo_casing/caseless/rogue/crow_lead)

/obj/item/quiver/twilight_bullet/proc/accepts_ammo(obj/A)
	if(istype(A, ammo_type))
		return TRUE
	for(var/path in extra_ammo_types)
		if(istype(A, path))
			return TRUE
	return FALSE

/obj/item/quiver/twilight_bullet/update_icon()
	if(arrows.len)
		icon_state = "pouch1"
	else
		icon_state = "pouch0"

/obj/item/quiver/twilight_bullet/attack_turf(turf/T, mob/living/user)
	if(arrows.len >= max_storage)
		to_chat(user, span_warning("My [src.name] is full!"))
		return
	to_chat(user, span_notice("I begin to gather the ammunition..."))
	for(var/obj/item/ammo_casing/caseless/rogue/arrow in T.contents)
		if(!accepts_ammo(arrow))
			continue
		if(do_after(user, 5))
			if(!eatarrow(arrow, T))
				break

/obj/item/quiver/twilight_bullet/eatarrow(obj/A, loc)
	if(accepts_ammo(A))
		if(arrows.len < max_storage)
			if(ismob(loc))
				var/mob/M = loc
				M.doUnEquip(A, TRUE, src, TRUE, silent = TRUE)
			else
				A.forceMove(src)
			arrows += A
			update_icon()
			return TRUE
		else
			return FALSE

/obj/item/quiver/twilight_bullet/attack_self(mob/living/user)
	..()

	if (!arrows.len)
		return
	to_chat(user, span_warning("I begin to take out the ammo from [src], one by one..."))
	for(var/obj/item/ammo_casing/caseless/rogue/arrow in arrows)
		if(!do_after(user, 0.5 SECONDS))
			return
		arrow.forceMove(user.loc)
		arrows -= arrow

	update_icon()

/obj/item/quiver/twilight_bullet/attackby(obj/A, loc, params)
	if(accepts_ammo(A))
		if(!eatarrow(A, loc))
			to_chat(loc, span_warning("My [src.name] is full!"))
		return
	..()

/obj/item/quiver/twilight_bullet/attack_right(mob/user)
	if(!arrows.len)
		return FALSE
	var/obj/item/ammo_casing/caseless/rogue/O = pick_ammo()
	if(!O)
		O = arrows[arrows.len]
	arrows -= O
	O.forceMove(user.loc)
	user.put_in_hands(O)
	update_icon()
	return TRUE

/obj/item/quiver/twilight_bullet/runed/Initialize()
	. = ..()
	for(var/i in 1 to 10)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock/R = new()
		arrows += R
	update_icon()

/obj/item/quiver/twilight_bullet/blessed/Initialize()
	. = ..()
	for(var/i in 1 to 7)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock/blessed/R = new()
		arrows += R
	update_icon()

/obj/item/quiver/twilight_bullet/lead/Initialize()
	. = ..()
	for(var/i in 1 to max_storage)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/B = new()
		arrows += B
	update_icon()

/obj/item/quiver/twilight_bullet/lead_ten/Initialize()
	. = ..()
	for(var/i in 1 to 10)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/B = new()
		arrows += B
	update_icon()

/obj/item/quiver/twilight_bullet/silver/Initialize()
	. = ..()
	for(var/i in 1 to 10)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/silver/B = new()
		arrows += B
	update_icon()

/obj/item/quiver/twilight_bullet/cannonball
	name = "cannonball bag"
	desc = "Небольшой мешочек, в котором можно хранить ядра и картечь."
	icon_state = "cpouch1"
	item_state = "cpouch1"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_CLOAK|ITEM_SLOT_BELT
	max_storage = 20
	ammo_type = /obj/item/ammo_casing/caseless/rogue/twilight_cannonball
	extra_ammo_types = null

/obj/item/quiver/twilight_bullet/cannonball/update_icon()
	if(arrows.len)
		icon_state = "cpouch1"
	else
		icon_state = "cpouch0"

/obj/item/quiver/twilight_bullet/cannonball/attack_turf(turf/T, mob/living/user)
	if(arrows.len >= max_storage)
		to_chat(user, span_warning("My [src.name] is full!"))
		return
	to_chat(user, span_notice("I begin to gather the ammunition..."))
	for(var/obj/item/ammo_casing/caseless/rogue/twilight_cannonball/arrow in T.contents)
		if(do_after(user, 5))
			if(!eatarrow(arrow))
				break

/obj/item/quiver/twilight_bullet/cannonball/lead/Initialize()
	. = ..()
	for(var/i in 1 to max_storage)
		var/obj/item/ammo_casing/caseless/rogue/twilight_cannonball/B = new()
		arrows += B
	update_icon()

/obj/item/quiver/twilight_bullet/cannonball/grapeshot/Initialize()
	. = ..()
	for(var/i in 1 to max_storage)
		var/obj/item/ammo_casing/caseless/rogue/twilight_cannonball/grapeshot/B = new()
		arrows += B
	update_icon()

/obj/item/quiver/twilight_bullet/runicbag
	name = "pharetra"
	desc = "Кожаный подсумок, предназначенный для хранения рунических пуль. Нанесенная на металл замка руна привязывается к хранящимся внутри боеприпасам, и при активации возвращает уже отстреленные рунические пули в хранилище для повторного использования."
	icon_state = "runebag"
	item_state = "runebag"
	max_storage = 6
	ammo_type = /obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock
	extra_ammo_types = null
	var/list/linked_ammo_types = list()

/obj/item/quiver/twilight_bullet/runicbag/update_icon()
	icon_state = "runebag"

/obj/item/quiver/twilight_bullet/runicbag/attack_self(mob/living/user)
	if(linked_ammo_types)
		to_chat(user, span_notice("I begin recalling my ammunition..."))
		if(do_after(user, 15 SECONDS, src))
			playsound(src, 'sound/magic/blink.ogg', 80)
			for(var/B in linked_ammo_types)
				if(arrows.len < max_storage)
					var/obj/item/ammo_casing/new_boolet = new B()
					arrows += new_boolet
					linked_ammo_types -= B
					new_boolet.linked_bag = src
				else
					to_chat(user, span_notice("The [src.name] is full and can accept no more ammunition!"))
					break
	else
		to_chat(user, span_notice("There is no linked ammunition to recall!"))

/obj/item/quiver/twilight_bullet/runicbag/eatarrow(obj/A, loc)
	if(istype(A, /obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock))
		var/obj/item/ammo_casing/R = A
		if(arrows.len < max_storage)
			if(ismob(loc))
				var/mob/M = loc
				M.doUnEquip(R, TRUE, src, TRUE, silent = TRUE)
			else
				R.forceMove(src)
			arrows += R
			R.linked_bag = src
			update_icon()
			return TRUE
		else
			return FALSE

/obj/item/quiver/twilight_bullet/runicbag/runed/Initialize()
	. = ..()
	for(var/i in 1 to 6)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock/R = new()
		arrows += R
		R.linked_bag = src
	update_icon()

/obj/item/quiver/twilight_bullet/runicbag/blessed/Initialize()
	. = ..()
	for(var/i in 1 to 6)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/runelock/blessed/R = new()
		arrows += R
		R.linked_bag = src
	update_icon()

/obj/item/quiver/twilight_bullet/paper
	name = "cartridge bag"
	desc = "Поясная сумка для хранения бумажных патронов. Благодаря легко открывающемуся клапану и широкой горловине, весьма удобна для перезарядки одной рукой."
	icon_state = "merc_pouch1"
	item_state = "merc_pouch1"
	slot_flags = ITEM_SLOT_HIP|ITEM_SLOT_CLOAK|ITEM_SLOT_BELT
	max_storage = 20
	ammo_type = /obj/item/ammo_casing/caseless/rogue/twilight_lead/paper
	extra_ammo_types = null

/obj/item/quiver/twilight_bullet/paper/update_icon()
	if(arrows.len)
		icon_state = "merc_pouch1"
	else
		icon_state = "merc_pouch0"

/obj/item/quiver/twilight_bullet/paper/attackby(obj/A, loc, params)
	if(A.type in typesof(ammo_type))
		if(!eatarrow(A, loc))
			to_chat(loc, span_warning("My [src.name] is full!"))
		return
	if(istype(A, /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/puffer))
		var/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/puffer/B = A
		if(arrows.len && !B.chambered && B.breech_open)
			var/obj/item/ammo_casing/caseless/rogue/AR = pick_ammo(/obj/item/ammo_casing/caseless/rogue/twilight_lead/paper)
			if(AR)
				arrows -= AR
				B.attackby(AR, loc, params)
		return
	..()

/obj/item/quiver/twilight_bullet/paper/lead/Initialize()
	. = ..()
	for(var/i in 1 to max_storage)
		var/obj/item/ammo_casing/caseless/rogue/twilight_lead/paper/B = new()
		arrows += B
	update_icon()
