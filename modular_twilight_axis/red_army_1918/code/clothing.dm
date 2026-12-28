// Комплект обмундирования Красноармейца обр. 1918 года

#define TA_REDARMY_ICONS 'modular_twilight_axis/red_army_1918/icons/clothing_icons.dmi'
#define TA_REDARMY_ONMOB 'modular_twilight_axis/red_army_1918/icons/clothing_onmob.dmi'
#define TA_REDARMY_SLEEVES 'modular_twilight_axis/red_army_1918/icons/clothing_sleeves.dmi'

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/ta_redarmy_greatcoat
	name = "Red Army greatcoat"
	desc = "A heavy coarse-wool greatcoat of 1918 cut, stitched with crimson \
		collar tabs, chest bars, and a worn leather belt."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	sleeved = TA_REDARMY_SLEEVES
	icon_state = "redarmy_greatcoat"
	item_state = "redarmy_greatcoat"
	color = null
	boobed = FALSE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	cold_protection = 25
	sewrepair = TRUE
	sellprice = 35

/obj/item/clothing/suit/roguetown/armor/gambeson/ta_redarmy_gimnasterka
	name = "Red Army gimnasterka"
	desc = "A sturdy khaki pullover field tunic with a standing collar, \
		twin breast pockets, and a small red star pinned over the heart."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	sleeved = TA_REDARMY_SLEEVES
	icon_state = "redarmy_gimnasterka"
	item_state = "redarmy_gimnasterka"
	color = null
	boobed = FALSE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	cold_protection = 12
	shiftable = FALSE
	sellprice = 20

/obj/item/clothing/under/roguetown/heavy_leather_pants/ta_redarmy_pants
	name = "Red Army breeches"
	desc = "Thick khaki field breeches bound tight at the calves with \
		dusty cloth puttees."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "redarmy_pants"
	item_state = "redarmy_pants"
	color = null
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_LEG_HARDLEATHER
	sellprice = 18

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/ta_redarmy_boots
	name = "Red Army jackboots"
	desc = "High dark-leather military jackboots broken in by endless \
		forced marches through mud and frost."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "redarmy_boots"
	item_state = "redarmy_boots"
	color = null
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	sellprice = 18

/obj/item/clothing/gloves/roguetown/leather/ta_redarmy_gloves
	name = "Red Army field gloves"
	desc = "Sturdy brown leather rifleman's gloves lined with coarse \
		greatcoat wool at the cuffs to keep trigger fingers warm."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	sleeved = TA_REDARMY_SLEEVES
	icon_state = "redarmy_gloves"
	item_state = "redarmy_gloves"
	color = null
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_LEATHER
	cold_protection = 8
	sellprice = 14

/obj/item/clothing/head/roguetown/helmet/leather/ta_redarmy_budenovka
	name = "budenovka"
	desc = "A pointed grey-wool cloth helmet with fold-down earflaps and \
		a stitched crimson five-pointed star on the brow."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "redarmy_budenovka"
	item_state = "redarmy_budenovka"
	color = null
	body_parts_covered = HEAD|HAIR|EARS
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_HELMET_LEATHER
	cold_protection = 20
	flags_inv = HIDEHAIR
	sellprice = 15

/obj/item/clothing/head/roguetown/helmet/skullcap/ta_redarmy_adrian
	name = "Adrian M1915 steel helmet"
	desc = "An olive-painted steel infantry helmet with a riveted top \
		comb and a red star painted onto the brow."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "redarmy_adrian"
	item_state = "redarmy_adrian"
	color = null
	body_parts_covered = HEAD|HAIR
	armor = ARMOR_PLATE
	max_integrity = ARMOR_INT_HELMET_IRON
	flags_inv = HIDEHAIR
	sellprice = 30

/obj/item/clothing/head/roguetown/armingcap/ta_redarmy_cap
	name = "Red Army service cap"
	desc = "A khaki peaked soldier's cap with a lacquered black visor \
		and an enameled red star badge."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "redarmy_cap"
	item_state = "redarmy_cap"
	color = null
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_HIP
	body_parts_covered = HEAD|HAIR
	armor = ARMOR_CLOTHING
	max_integrity = ARMOR_INT_HELMET_CLOTH
	flags_inv = HIDEHAIR
	sellprice = 12

// === Комплект обмундирования Комиссара РККА ===

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/ta_commissar_coat
	name = "Commissar leather coat"
	desc = "A double-breasted black leather commissar's coat with crimson \
		collar tabs, a red star on the sleeve, and a russet Sam Browne belt."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	sleeved = TA_REDARMY_SLEEVES
	icon_state = "commissar_coat"
	item_state = "commissar_coat"
	color = null
	boobed = FALSE
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER
	cold_protection = 20
	sewrepair = TRUE
	sellprice = 45

/obj/item/clothing/under/roguetown/heavy_leather_pants/ta_commissar_pants
	name = "Commissar breeches"
	desc = "Dark navy-blue officer's riding breeches trimmed with sharp \
		crimson piping down the sides."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "commissar_pants"
	item_state = "commissar_pants"
	color = null
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_LEG_HARDLEATHER
	sellprice = 22

/obj/item/clothing/gloves/roguetown/leather/ta_commissar_gloves
	name = "Commissar leather gloves"
	desc = "Supple black leather officer's gloves cut for a firm grip on \
		both pistol and dagger."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	sleeved = TA_REDARMY_SLEEVES
	icon_state = "commissar_gloves"
	item_state = "commissar_gloves"
	color = null
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_SIDE_LEATHER
	cold_protection = 8
	sellprice = 18

/obj/item/clothing/head/roguetown/armingcap/ta_commissar_cap
	name = "Commissar peaked cap"
	desc = "A high-crowned navy officer's cap with crimson piping, a glossy \
		black visor, and a bold five-pointed red star."
	icon = TA_REDARMY_ICONS
	mob_overlay_icon = TA_REDARMY_ONMOB
	icon_state = "commissar_cap"
	item_state = "commissar_cap"
	color = null
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_HIP
	body_parts_covered = HEAD|HAIR
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_HELMET_LEATHER
	flags_inv = HIDEHAIR
	sellprice = 20

#undef TA_REDARMY_ICONS
#undef TA_REDARMY_ONMOB
#undef TA_REDARMY_SLEEVES
