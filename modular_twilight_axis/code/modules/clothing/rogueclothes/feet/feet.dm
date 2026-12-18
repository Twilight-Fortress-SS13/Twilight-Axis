/obj/item/clothing/shoes/roguetown/boots/armor/iron/twilight_elven
	name = "elven rider boots"
	desc = "Comfortable leather boots, reinforced with metal plates for extra protection. Crafted by elven masters, based on a design lost to ages."
	icon_state = "elven_boots"
	item_state = "elven_boots"
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'

/obj/item/clothing/shoes/roguetown/boots/hammerhold_boots
	name = "hammerhold boots"
	desc = ""
	icon_state = "boots"
	item_state = "boots"
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'

/obj/item/clothing/shoes/roguetown/hammerhold_shoes
	name = "hammerhold shoes"
	desc = ""
	icon_state = "shoes"
	item_state = "shoes"
	allowed_race = NON_DWARVEN_RACE_TYPES
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'

/obj/item/clothing/shoes/roguetown/boots/leather/twilight_etruscan_boots
	name = "etruscan jackboots"
	//dropshrink = 0.75
	desc = "High boots that are both beautiful and comfortable."
	icon_state = "etrboots"
	item_state = "etrboots"
	sewrepair = TRUE
	armor = ARMOR_CLOTHING
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	allowed_sex = list(FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/shoes/roguetown/boots/leather/twilight_etruscan_boots/heavy
	max_integrity = 100
	armor = ARMOR_LEATHER
	color = null
	allowed_sex = list(FEMALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/shoes/roguetown/boots/leather/etrbootsm
	name = "wanderer's boots"
	desc = "A comfortable pair of boots for traveling and attending court events."
	icon_state = "etrbootsm"
	item_state = "etrbootsm"
	sewrepair = TRUE
	armor = ARMOR_LEATHER
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	allowed_sex = list(MALE)
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/shoes/roguetown/boots/armor/twilight_drow
	name = "scourge plated boots"
	desc = "Sabatons forged of blessed avantyne, to be donned by those who would be Her vanguard in the End of Times. Whether they actually are is another matter entirely."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	icon_state = "shadowboots"
	item_state = "shadowboots"
	allowed_race = NON_DWARVEN_RACE_TYPES
	smeltresult = /obj/item/ingot/drow

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/darksteel
	name = "darksteel sabatons"
	desc = "Heavy sabatons of overlapping darksteel plates, forged in the deep forges of the Underdark for those who march to war \
	in the Spider Queen's name. Every step rings against the stone like the tolling of a bell."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	icon_state = "bloodplateboots"
	item_state = "bloodplateboots"

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/darksteel/light
	name = "darksteel boots"
	desc = "Boots of darksteel splints laced over spidersilk, jointed like a spider's legs and fitted to the long stride of the \
	Underdark's hunters. They have climbed cavern walls that the sun has never touched."
	icon_state = "bloodboots"
	item_state = "bloodboots"
	armor = ARMOR_PLATE
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/shoes/roguetown/boots/armor/blacksteel/legate
	name = "legate's caligae"
	desc = "Сделанные в форме сандалий сабатоны, выкованные из ценной черной стали. Когда-то это были шлемы гордых рыцарей Грензельхофта, теперь же в них маршируют по горячему песку Зибантии. \
	</br>‎  </br>Символы чужой гордости и былого величия ныне стали лишь грязью под ногами победителей. Помни об этом, когда будешь воздвигать свой собственный монумент."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	icon_state = "lplateboots"
	item_state = "lplateboots"

/obj/item/clothing/shoes/roguetown/boots/armor/legion
	name = "elyrian greaves"
	desc = "Сегментированные стальные поножи, обеспечивающие полноценную защиту ног и ступней. Пластины фиксируются кожаными ремешками, что позволяет быстро их снять. В годы войны плохая защита ног дорого обошлась легионерам наместника - ошибки были учтены и исправлены."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	icon_state = "legionboots"
	item_state = "legionboots"

/obj/item/clothing/shoes/roguetown/boots/elven_boots/druidic
	allowed_race = null
	name = "blessed druid boots"
	desc = "Living-wood boots hallowed by the Treefather."
	armor = ARMOR_BLACKOAK
	max_integrity = ARMOR_INT_SIDE_IRON

/obj/item/clothing/shoes/roguetown/boots/elven_boots/druidic/Initialize(mapload)
	. = ..()
	set_light(1, 1, 2, l_color = "#58C86A")
	add_filter("druid_blessed_glow", 2, list("type" = "outline", "color" = "#58C86A", "alpha" = 95, "size" = 1))

/obj/item/clothing/shoes/roguetown/boots/elven_boots/druidic/pickup(mob/user)
	. = ..()
	if(!istype(user, /mob/living/carbon/human))
		return
	var/mob/living/carbon/human/H = user
	if(H.patron?.type == /datum/patron/divine/dendor)
		return
	H.electrocute_act(30, src)
	H.mob_timers["kneestinger"] = world.time
	to_chat(H, span_warning("[name] rejects my grasp — only the Treefather's faithful may bear such a gift!"))

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/hrtboots
	name = "heartfelt boots"
	desc = "A pair of comfortable black boots, a style often found in Heartfelt."
	icon_state = "hrtboots"
	item_state = "hrtboots"
	sewrepair = TRUE
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	allowed_race = NON_DWARVEN_RACE_TYPES

/obj/item/clothing/shoes/roguetown/boots/manticore
	name = "manticore riding boots"
	desc = "Tall dark leather witcher boots with folded cuffs and reddish-brown instep straps."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/boots.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/boots.dmi'
	icon_state = "manticore_boots"
	item_state = "manticore_boots"
	allowed_race = NON_DWARVEN_RACE_TYPES
	armor = ARMOR_LEATHER_NPC
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM

/obj/item/clothing/shoes/roguetown/boots/manticore/grandmaster
	name = "grandmaster manticore boots"
	desc = "Reinforced dark leather witcher boots fitted with steel toe caps and heavy instep straps."
	icon_state = "manticore_gm_boots"
	item_state = "manticore_gm_boots"
	armor = ARMOR_MAILLE
	max_integrity = ARMOR_INT_SIDE_STEEL
