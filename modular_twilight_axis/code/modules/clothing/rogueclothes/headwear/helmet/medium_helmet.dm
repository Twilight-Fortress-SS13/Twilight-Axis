/obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet
	name = "raneshi jar helmet"
	desc = "a jar-shaped helmet used by Empire light warriors."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/32х48/helmets.dmi'
	icon_state = "jar_helmet"
	item_state = "jar_helmet"
	adjustable = CAN_CADJUST
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR
	flags_cover = HEADCOVERSEYES
	body_parts_covered = HEAD|EARS|HAIR|NOSE|EYES
	block2add = FOV_BEHIND
	armor = ARMOR_PLATE
	stack_fovs = TRUE
	smeltresult = /obj/item/ingot/steel
	max_integrity = ARMOR_INT_HELMET_STEEL + 20 //В стандартном шлеме юзается ARMOR_INT_HELMET_STEEL, дающий 300 очков ХП, но поскольку тут крафт 1 сталь 1 бронза, то 20 интегрити сверху так же вряд-ли сильно повлияют на баланс.

/obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)

/obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/cloth) && !detail_tag)
		var/choice = input(user, "Choose a color.", "Orle") as anything in COLOR_MAP
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/raneshi_jarhelmet/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon(icon, "[icon_state][detail_tag]"))
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/helmet/sallet/morion/ComponentInitialize()
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_FENCERDEXTERITY)
	AddComponent(/datum/component/armour_filtering/positive, TRAIT_HONORBOUND)

/obj/item/clothing/head/roguetown/helmet/sallet/morion
	name = "etruscan morion"
	desc = "The famous Etruscan morion, which can often be seen on sailors and ordinary infantry."
	icon_state = "morion"
	item_state = "morion"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/head.dmi'
	resistance_flags = FIRE_PROOF
	var/picked = FALSE
	color = "#FFFFFF"
	max_integrity = ARMOR_INT_HELMET_STEEL + 15
	worn_y_dimension = 30

/obj/item/clothing/head/roguetown/helmet/sallet/morion/attackby(obj/item/W, mob/living/user, params)
	..()
	if(istype(W, /obj/item/natural/feather) && !detail_tag)
		var/choice = input(user, "Choose a color.", "Plume") as anything in COLOR_MAP
		user.visible_message(span_warning("[user] adds [W] to [src]."))
		user.transferItemToLoc(W, src, FALSE, FALSE)
		detail_color = COLOR_MAP[choice]
		detail_tag = "_detailalt"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/sallet/morion/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon(icon, "[icon_state][detail_tag]"))
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/darksteel
	name = "darksteel bascinet"
	desc = "A darksteel bascinet that leaves the wearer's sight unobstructed, a single sharp horn swept forward from the brow. \
	Fine strands of the dark metal are said to seek out living flesh, feeding the Queen's hunger through those who wear it."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	icon_state = "bloodhelmet"
	item_state = "bloodhelmet"
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_HELMET_ANTAG - 300
	flags_inv = HIDEEARS|HIDEFACE|HIDESNOUT|HIDEFACIALHAIR
	unenchantable = FALSE
	var/active_item = FALSE
	smeltresult = /obj/item/ingot/darksteel

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/darksteel/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/darksteel_rejection)

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/darksteel/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_HEAD)
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
		to_chat(user, span_red("Unholy strands of darksteel worm into your flesh as the visor chitters. Her symbiotic malice tightens your jaw with predatory intent.."))
	return

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/darksteel/dropped(mob/living/user)
	..()
	if(!active_item)
		return
	active_item = FALSE
	REMOVE_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
	to_chat(user, span_red("..and like that, the darksteel strands recede back into the helmet. Her oppressive grip releases your jaw, leaving a cold, hollow ache."))

/obj/item/clothing/head/roguetown/helmet/sallet/hussarhelm
	name = "hussar's steel szyszak"
	desc = "A brand new kind of helmet based on Ranesheni çiçeks, fitted with a sliding nasal protector, cheekpieces, and a neck guard. This ornate szyszak was made from high-quality Vyšvou steel, clearly intended for the Potentate's own cavalrymen."
	body_parts_covered = HEAD|EARS|HAIR|NECK|NOSE //Notice how it doesn't protect eyes!!!
	max_integrity = ARMOR_INT_HELMET_STEEL
	icon_state = "hussarhelm"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/head.dmi'

/obj/item/clothing/head/roguetown/helmet/kettle/republican
	name = "republican kettle hat"
	desc = "A kettle helmet covered with a traditional hat straight from Heartfelt"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/head.dmi'
	icon_state = "republicanhat"
	item_state = "republicanhat"
