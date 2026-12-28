/obj/item/clothing/under/roguetown/platelegs/zizo/darksteel
	name = "darksteel chausses"
	desc = "Plated darksteel chausses, forged in the deep forges of the Underdark and fitted to the wearer's stride. Each plate \
	is edged like the joint of a spider's leg, for those who would march through the Spider Queen's wars on foot."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	sleeved = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	icon_state = "bloodplatelegs"
	item_state = "bloodplatelegs"
	smeltresult = /obj/item/ingot/darksteel

/obj/item/clothing/under/roguetown/platelegs/zizo/darksteel/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/darksteel_rejection)

/obj/item/clothing/under/roguetown/platelegs/zizo/darksteel/light
	name = "darksteel splinted leggings"
	desc = "Splints of darksteel riveted over a backing of spidersilk, built for scaling cavern walls and giving ground to no one. \
	They are lighter than they look, as befits those who raid the surface and are gone before the alarm is raised."
	icon_state = "bloodsplintlegs"
	item_state = "bloodsplintlegs"
	max_integrity = ARMOR_INT_CHEST_LIGHT_ANTAG
	armor = ARMOR_MAILLE
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE
	resistance_flags = null
