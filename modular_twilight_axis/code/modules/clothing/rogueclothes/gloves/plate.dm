/obj/item/clothing/gloves/roguetown/plate/legion
	name = "elyrian manica"
	desc = "Segmented steel guards crafted to shield the arms. Once considered the armor of pit-fighters and gladiators, its status shifted drastically during the Twilight War, when soldiers desperately needed defense against the devastating zweihander strikes of the Grenzelhoft barbarians."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/gloves.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/gloves.dmi'
	icon_state = "legiongloves"

/obj/item/clothing/gloves/roguetown/plate/zizo/darksteel
	name = "darksteel gauntlets"
	desc = "Plate gauntlets of darksteel, their fingertips ground into talons like a spider's pedipalps. Whatever they close \
	upon is held fast until the Queen's hunger is sated."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	sleeved = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	icon_state = "bloodgauntlets"
	item_state = "bloodgauntlets"
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE
	smeltresult = /obj/item/ingot/darksteel

/obj/item/clothing/gloves/roguetown/plate/zizo/darksteel/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/darksteel_rejection)
