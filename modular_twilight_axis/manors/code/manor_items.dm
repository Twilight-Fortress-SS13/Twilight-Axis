/obj/item/manor_delivery
	name = "package"
	desc = "A package from a faraway land. Stamped with the Trade Company's seal, which implies it was properly processed and taxed upon arrival."
	icon = 'icons/roguetown/clothing/storage.dmi'
	icon_state = "deliverypackage3"
	item_state = "deliverypackage"
	var/manor_income
	var/obj/item/paper/manor_note

/obj/item/manor_delivery/attack_self(mob/user)
	user.temporarilyRemoveItemFromInventory(src, TRUE)
	if(manor_income)
		budget2change(manor_income, user, null, TRUE, FALSE)
	playsound(src.loc, 'sound/blank.ogg', 50, TRUE)
	user.visible_message(span_warning("[user] opens [src]."))
	if(manor_note)
		manor_note.forceMove(user.loc)
	qdel(src)

/obj/item/natural/cloth/bandage/lyfeblood
	name = "lyfeblood-soaked bandage"
	desc = "A bandage soaked in lyfeblood, ready to be applied to a wound."
	medicine_quality = 1
	medicine_amount = 10
	detail_color = "#ff0000"

/obj/item/natural/cloth/bandage/lyfeblood/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/reagent_containers/glass/bottle/rogue/healthpot/manor
	name = "bottle of lyfeblood"

/obj/item/reagent_containers/glass/bottle/rogue/healthpot/zarum/manor
	name = "bottle of zarum"

/obj/item/reagent_containers/glass/bottle/rogue/antidote/manor
	name = "antidote"
