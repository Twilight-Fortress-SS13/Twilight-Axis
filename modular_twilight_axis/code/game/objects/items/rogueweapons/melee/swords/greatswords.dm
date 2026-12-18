/obj/item/rogueweapon/greatsword/psygsword
	wdefense_wbonus = 3
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/cleave, /datum/intent/sword/cut/zwei/sweep)
	alt_grips = list(/datum/alt_grip/mordhau/greatsword, /datum/alt_grip/halfsword/greatsword)
	special = /datum/special_intent/wave_swing/greatsword

/obj/item/rogueweapon/greatsword/bsword/psy/relic
	wdefense_wbonus = 3
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/cleave, /datum/intent/sword/cut/zwei/sweep)
	alt_grips = list(/datum/alt_grip/mordhau/greatsword, /datum/alt_grip/halfsword/greatsword)
	special = /datum/special_intent/wave_swing/greatsword

/obj/item/rogueweapon/greatsword/bsword/psy/unforgotten
	wdefense_wbonus = 3
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/cleave, /datum/intent/sword/cut/zwei/sweep)
	alt_grips = list(/datum/alt_grip/mordhau/greatsword, /datum/alt_grip/halfsword/greatsword)
	special = /datum/special_intent/wave_swing/greatsword

/obj/item/rogueweapon/greatsword/miaodao
	name = "miaodao"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/swords64.dmi'
	icon_state = "odachi"
	sheathe_icon = "odachi"
	desc = "An unusually long saber of Kazengunese origin. The lighter blade lends itself to one-handed use better than a zweihander, but maintaining edge alignment is tricky and requires experience."
	force = 25
	force_wielded = 30
	minstr = 8
	wdefense = 5
	wdefense_wbonus = 2
	max_blade_int = 150
	wbalance = WBALANCE_SWIFT
	possible_item_intents = list(/datum/intent/sword/cut/miaodao, /datum/intent/sword/cut/zwei/cleave, /datum/intent/sword/strike)
	gripped_intents = list(/datum/intent/sword/cut/miaodao/fast, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/sweep, /datum/intent/sword/cut/rend)
	special = /datum/special_intent/ta_melee/greatsword/flowing_blade
	alt_grips = null

/obj/item/rogueweapon/greatsword/miaodao/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list(
					"shrink" = 0.55,
					"sx" = 7,
					"sy" = -8,
					"nx" = -7,
					"ny" = -9,
					"wx" = -16,
					"wy" = -9,
					"ex" = 10,
					"ey" = -8,
					"northabove" = 0,
					"southabove" = 1,
					"eastabove" = 1,
					"westabove" = 0,
					"nturn" = -70,
					"sturn" = 65,
					"wturn" = -68,
					"eturn" = 66,
					"nflip" = 8,
					"sflip" = 0,
					"wflip" = 8,
					"eflip" = 0,
				)
			if("wielded")
				return list(
					"shrink" = 0.65,
					"sx" = 10,
					"sy" = 0,
					"nx" = -12,
					"ny" = 2,
					"wx" = -10,
					"wy" = 8,
					"ex" = 14,
					"ey" = 4,
					"northabove" = 0,
					"southabove" = 1,
					"eastabove" = 1,
					"westabove" = 0,
					"nturn" = 27,
					"sturn" = -21,
					"wturn" = 46,
					"eturn" = -46,
					"nflip" = 8,
					"sflip" = 0,
					"wflip" = 8,
					"eflip" = 0,
				)
			if("onback")
				return list("shrink" = 0.5, "sx" = -1, "sy" = 2, "nx" = 0, "ny" = 2, "wx" = 2, "wy" = 1, "ex" = 0, "ey" = 1, "nturn" = 0, "sturn" = 0, "wturn" = 70, "eturn" = 15, "nflip" = 1, "sflip" = 1, "wflip" = 1, "eflip" = 1, "northabove" = 1, "southabove" = 0, "eastabove" = 0, "westabove" = 0)

/obj/item/rogueweapon/greatsword/grenz/flamberge/darksteel
	name = "darksteel flamberge"
	desc = "A greatblade of darksteel, its flame-shaped edge wrought in the deep forges of the Underdark. It is said to have been \
	quenched in the blood of the Spider Queen's sacrifices, and it is swung only by those who have sworn themselves to Her in vitae."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/swords64.dmi'
	icon_state = "bloodflamberge"
	force = 20
	force_wielded = 45
	max_blade_int = 350
	max_integrity = 400
	smeltresult = /obj/item/ingot/component/zizo

/obj/item/rogueweapon/greatsword/grenz/flamberge/darksteel/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "FLAMBERGE")

/obj/item/rogueweapon/greatsword/grenz/flamberge/darksteel/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/greatsword/grenz/flamberge/spiderflamberge
	name = "spider flamberge"
	desc = "The grave wounds caused by flame-bladed swords make them a highly sought-after weapon among the Drow - the charges of dishonorable warfare notwithstanding. \
	Consequently, these weapons are often wielded by both sides of the Underdark Feud Wars."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/swords64.dmi'
	icon_state = "spiderflamberge"
	wdefense_wbonus = 4
	max_blade_int = 350
	smeltresult = /obj/item/ingot/drow
