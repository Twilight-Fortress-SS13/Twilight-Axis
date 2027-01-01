/obj/item/enchantingkit/rosy/rosecollar
	name = "'Rosestone Clasped Collar' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Amulet of Eora."
	target_items = list(
		/obj/item/clothing/neck/roguetown/psicross/eora
	)
	result_item = /obj/item/clothing/neck/roguetown/psicross/eora/rosecollar

/obj/item/enchantingkit/kumie_boots
	name = "'Aristocratic boots' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Leather Boots"
	target_items = list(
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/aristocratic,
		/obj/item/clothing/shoes/roguetown/boots/nobleboot = /obj/item/clothing/shoes/roguetown/boots/nobleboot/aristocratic)
	icon_loadout = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/aristocratic

//Kumie donator item - Aristocratic gloves
/obj/item/enchantingkit/kumie_gloves
	name = "'Aristocratic gloves' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Fingerless Leather Gloves"
	target_items = list(
		/obj/item/clothing/gloves/roguetown/fingerless_leather = /obj/item/clothing/gloves/roguetown/fingerless_leather/aristocratic,
		/obj/item/clothing/gloves/roguetown/angle = /obj/item/clothing/gloves/roguetown/angle/aristocratic)
	icon_loadout = /obj/item/clothing/gloves/roguetown/fingerless_leather/aristocratic

//Kumie donator item - Aristocratic shirt
/obj/item/enchantingkit/kumie_shirt
	name = "'Aristocratic Shirt' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Gambeson"
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson = /obj/item/clothing/suit/roguetown/armor/gambeson/aristocratic,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy = /obj/item/clothing/suit/roguetown/armor/gambeson/aristocratic/heavy)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/gambeson/aristocratic

//Kumie donator item - Aristocratic coat
/obj/item/enchantingkit/kumie_coat
	name = "'Aristocratic Coat' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Coat or Lightweight Brigandine"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/aristocratic,
	/obj/item/clothing/suit/roguetown/armor/brigandine/light = /obj/item/clothing/suit/roguetown/armor/brigandine/light/aristocratic,
	/obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue = /obj/item/clothing/suit/roguetown/armor/brigandine/light/aristocratic)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/aristocratic

/obj/item/enchantingkit/ravoxhelm_oldrw
	name = "'Plumed Ravox Helmet' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Helmet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/oldrw

/obj/item/enchantingkit/necranhelm_oldrw
	name = "'Hooded Necra Helmet' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Helmet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/necran/oldrw

/obj/item/enchantingkit/astratanhelm_oldrw
	name = "'Plumed Astrata Helmet' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Helmet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/astratan/oldrw

/obj/item/enchantingkit/eoran_helm_resprite
	name = "'Flower Eora Helmet' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Helmet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/eoran/resprite

//Jägerbüchse - Arquebus
/obj/item/enchantingkit/jagerrifle
	name = "'Jägerbüchse' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Arquebus"
	target_items = list(
		/obj/item/gun/ballistic/twilight_firearm/arquebus/bayonet = /obj/item/gun/ballistic/twilight_firearm/arquebus/bayonet/jagerrifle,
		/obj/item/gun/ballistic/twilight_firearm/arquebus = /obj/item/gun/ballistic/twilight_firearm/arquebus/jagerrifle)
	icon_loadout = /obj/item/gun/ballistic/twilight_firearm/arquebus/jagerrifle

//Her Verdict - Kriegmesser
/obj/item/enchantingkit/weapon/herverdict
	name = "'Her Verdict' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Kriegmesser or Longsword"
	target_items = list(
		/obj/item/rogueweapon/sword/long/kriegmesser,
		/obj/item/rogueweapon/sword/long)
	result_item = /obj/item/rogueweapon/sword/long/kriegmesser/donat_astrata

/obj/item/enchantingkit/anthraxi_helmet
	replaces_item = TRUE
	name = "'Anthraxi Helm' morphing elixir"
	desc = "Changes the appearance of a heavy helmet. Choose between the Scourge Barbute and the Razormaw Helm."
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	icon_loadout = /obj/item/clothing/head/roguetown/helmet/heavy/twilight_drow

/obj/item/enchantingkit/anthraxi_helmet/pre_attack(obj/item/I, mob/user, params)
	if(!user || !can_morph_item(I))
		return ..()

	var/static/list/helmets = list(
		"Scourge Barbute" = /obj/item/clothing/head/roguetown/helmet/heavy/twilight_drow,
		"Razormaw Helm" = /obj/item/clothing/head/roguetown/helmet/heavy/twilight_drow/volf,
	)
	var/choice = tgui_input_list(user, "Choose a helmet style.", "Anthraxi Helm", helmets)
	if(!choice || QDELETED(src) || QDELETED(I) || QDELETED(user))
		return TRUE
	if(user.incapacitated() || !user.is_holding(src) || !user.CanReach(I))
		return TRUE
	return ..(I, user, params, helmets[choice])

/obj/item/enchantingkit/anthraxi_helmet/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	copy_item_var(source_item, result_item, "smeltresult")
	copy_item_var(source_item, result_item, "smelt_bar_num")

/obj/item/enchantingkit/weapon/relevement
	name = "'Relevement' morphing elixir"
	desc = "Changes the appearance of a flamberge to that of the Relevement."
	target_items = list(/obj/item/rogueweapon/greatsword/grenz/flamberge)
	result_item = /obj/item/rogueweapon/greatsword/grenz/flamberge/relevement

//Zydras donator item - bathmatron padded dress
/obj/item/enchantingkit/zydras
	name = "'Gold-Black silky dress morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Silky Dress"
	target_items = list(/obj/item/clothing/suit/roguetown/shirt/dress/silkydress)
	result_item = /obj/item/clothing/suit/roguetown/shirt/dress/silkydress/zydrasdress

// Hammerhold
/obj/item/enchantingkit/hammerhold_robe
	name = "'Hammerhold Robe' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Coat or Lightweight Brigandine"
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/robe/light,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/robe/heavy)
	icon_loadout = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/robe/heavy

/obj/item/enchantingkit/hammerhold_coat
	name = "'Hammerhold Mage Coat' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Coat"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat)
	result_item = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/furcoat/heavy

// Sanguine Set

/obj/item/enchantingkit/sanguine_vest
	name = "'Sanguine Vest' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Gambeson or Padded Gambeson"
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson = /obj/item/clothing/suit/roguetown/shirt/courtphysician,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy = /obj/item/clothing/suit/roguetown/shirt/courtphysician,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan = /obj/item/clothing/suit/roguetown/shirt/courtphysician,
		/obj/item/clothing/suit/roguetown/shirt/freifechter = /obj/item/clothing/suit/roguetown/shirt/courtphysician)
	icon_loadout = /obj/item/clothing/suit/roguetown/shirt/courtphysician

/obj/item/enchantingkit/sanguine_heels
	name = "'Sanguine Heels' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Heavy Leather Boots"
	target_items = list(
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced = /obj/item/clothing/shoes/roguetown/courtphysician/female,
		/obj/item/clothing/shoes/roguetown/boots/leather = /obj/item/clothing/shoes/roguetown/courtphysician/female,
		/obj/item/clothing/shoes/roguetown/boots/otavan = /obj/item/clothing/shoes/roguetown/courtphysician/female)
	icon_loadout = /obj/item/clothing/shoes/roguetown/courtphysician/female

/obj/item/enchantingkit/sanguine_trousers
	name = "'Sanguine Trousers' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Trousers or Fencing Breeches"
	target_items = list(
		/obj/item/clothing/under/roguetown/heavy_leather_pants = /obj/item/clothing/under/roguetown/trou/leather/courtphysician,
		/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan = /obj/item/clothing/under/roguetown/trou/leather/courtphysician,
		/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic = /obj/item/clothing/under/roguetown/trou/leather/courtphysician)
	icon_loadout = /obj/item/clothing/under/roguetown/trou/leather/courtphysician

/obj/item/enchantingkit/sanguine_jacket
	name = "'Sanguine Jacket' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Jacket or Fencing Jacket"
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female,
		/obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female

/obj/item/enchantingkit/sanguine_coat
	name = "'Sanguine Coat' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Hardened Leather Coat"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat)
	result_item = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician

// Etrusca
/obj/item/enchantingkit/etruscan_boots
	name = "'Etruscan jackboots' morphing elixer (Only woman, no small races)"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Leather Boots or Heavy Leather Boots"
	target_items = list(/obj/item/clothing/shoes/roguetown/boots/leather/reinforced = /obj/item/clothing/shoes/roguetown/boots/leather/twilight_etruscan_boots/heavy,
	/obj/item/clothing/shoes/roguetown/boots/leather = /obj/item/clothing/shoes/roguetown/boots/leather/twilight_etruscan_boots)
	icon_loadout = /obj/item/clothing/shoes/roguetown/boots/leather/twilight_etruscan_boots

// NIGHTMARE SET START

/obj/item/enchantingkit/nightmare_armet
	name = "Nightmare Tears Helmet morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Armet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet, /obj/item/clothing/head/roguetown/helmet/heavy/knight)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/nightmare

/obj/item/enchantingkit/nightmare_scales
	name = "Nightmare Tears Scales morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Scalemail"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/plate/scale)
	result_item = /obj/item/clothing/suit/roguetown/armor/plate/scale/nightmare

/obj/item/enchantingkit/nightmare_gauntlets
	name = "Nightmare Tears Gauntlets morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Plate Gauntlets"
	target_items = list(/obj/item/clothing/gloves/roguetown/plate)
	result_item = /obj/item/clothing/gloves/roguetown/plate/nightmare

/obj/item/enchantingkit/nightmare_chausses
	name = "Nightmare Tears Chausses morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Steel Chain or Steel plate Chausses"
	target_items = list(/obj/item/clothing/under/roguetown/chainlegs, /obj/item/clothing/under/roguetown/platelegs)
	result_item = /obj/item/clothing/under/roguetown/chainlegs/nightmare

/obj/item/enchantingkit/nightmare_boots
	name = "Nightmare Tears Boots morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Steel Boots"
	target_items = list(/obj/item/clothing/shoes/roguetown/boots/armor)
	result_item = /obj/item/clothing/shoes/roguetown/boots/armor/nightmare

// NIGHTMARE SET END

/obj/item/enchantingkit/weapon/triumph_weaponkit_wodao
	name = "'Wodao' sabre morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Sabre, a Steel Sabre, a Cutlass, or a Falchion."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/sabre,
		/obj/item/rogueweapon/sword/cutlass
		)
	result_item = /obj/item/rogueweapon/example/wodao

/obj/item/enchantingkit/weapon/triumph_weaponkit_dadao
	name = "'Dadao' messer morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of an Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, a Falchion, or a Falx."
	target_items = list(
		/obj/item/rogueweapon/sword/short/falchion,
		/obj/item/rogueweapon/sword/short/messer/iron/virtue,
		/obj/item/rogueweapon/sword/short/messer/iron,
		/obj/item/rogueweapon/sword/short/messer/alt,
		/obj/item/rogueweapon/sword/short/messer,
		/obj/item/rogueweapon/sword/falx
		)
	result_item = /obj/item/rogueweapon/example/dadao

/obj/item/enchantingkit/weapon/triumph_weaponkit_gdadao
	name = "'Greatdadao' longsword morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Kriegmesser, or a Rhomphaia."
	target_items = list(
		/obj/item/rogueweapon/sword/long/rhomphaia,
		/obj/item/rogueweapon/sword/long/kriegmesser
		)
	result_item = /obj/item/rogueweapon/example/gdadao

/obj/item/rogueweapon/example/wodao
	name = "wodao"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A slightly curved blade that has been proliferated everywhere from Naledian allspice caravans to \
	Kazengunite diplomat-militants. While less durable compared to other arming swords, it's swift balance and unique design \
	makes it great for unleashing precise strikes."
	icon_state = "wodao"
	sheathe_icon = "wodao"

/obj/item/rogueweapon/example/dadao
	name = "dadao"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A heavier alternative to the 'Wodao' sabre, this well-balanced cleaver is informally known amongst Ranensheni pikemen as \
	the 'Saigachopper'; termed such for its purported ability to decapitate a calvaryman's steed in but a single blow."
	icon_state = "dadao"
	sheathe_icon = "dadao"

/obj/item/rogueweapon/example/gdadao
	name = "greatdadao"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/legacy_64.dmi'
	desc = "Larger than the 'Wodao' sabre, sharper than the 'Dadao' cleaver, and nastier than the sum of its parts. A single stroke dares to \
	part even the thickest-of-foes into gorey halves."
	icon_state = "gdadao"
	sheathe_icon = "dadao"

/obj/item/enchantingkit/etrpants
	name = "'Wanderer's pants' morphing elixer'"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Leather Trousers, Splinted Chausses Or Brigandine Chausses"
	target_items = list(
		/obj/item/clothing/under/roguetown/trou/leather = /obj/item/clothing/under/roguetown/trou/leather/etrpants,
		/obj/item/clothing/under/roguetown/brigandinelegs = /obj/item/clothing/under/roguetown/trou/leather/etrpants,
		/obj/item/clothing/under/roguetown/splintlegs = /obj/item/clothing/under/roguetown/trou/leather/etrpants)
	icon_loadout = /obj/item/clothing/under/roguetown/trou/leather/etrpants

/obj/item/rogueweapon/sword/rapier/aisu
	base_implement_name = "crystalline rapier"
	name = "crystalline rapier"
	desc = "A crystalline rapier, born from a single tear and weeks of prayers and enchantments, Oh my guiding Moonlight!"
	icon_state = "aisuwand"
	icon = 'modular_twilight_axis/icons/obj/items/donor_weapons.dmi'

// COMMANDANT SET START

/obj/item/enchantingkit/commandant_helmet
	name = "commandant's helmet morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Heavy Helmet."
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/commandant
	icon_loadout = /obj/item/clothing/head/roguetown/helmet/heavy/commandant

/obj/item/enchantingkit/commandant_coat
	name = "commandant's coat morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Hardened Leather Coat or Lightweight Brigandine."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/commandant,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light = /obj/item/clothing/suit/roguetown/armor/brigandine/light/commandant,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light/retinue = /obj/item/clothing/suit/roguetown/armor/brigandine/light/commandant)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/commandant

/obj/item/enchantingkit/commandant_pistol
	name = "elegant pistol morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Arquebus Pistol."
	target_items = list(
		/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/commandant
	)
	icon_loadout = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/commandant

/obj/item/enchantingkit/commandant_blade
	replaces_item = TRUE
	name = "commandant's blade morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Rapier or Sabre."
	target_items = list(
		/obj/item/rogueweapon/sword/rapier = /obj/item/rogueweapon/sword/rapier/commandant,
		/obj/item/rogueweapon/sword/sabre = /obj/item/rogueweapon/sword/sabre/commandant)
	icon_loadout = /obj/item/rogueweapon/sword/rapier/commandant

/obj/item/enchantingkit/commandant_blade/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	result_item.bigboy = FALSE

/obj/item/enchantingkit/commandant_cane
	replaces_item = TRUE
	name = "commandant's cane morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Any Sword Scabbard."
	target_items = list(/obj/item/rogueweapon/scabbard/sword)
	result_item = /obj/item/rogueweapon/scabbard/sword/commandant
	icon_loadout = /obj/item/rogueweapon/scabbard/sword/commandant

/obj/item/enchantingkit/commandant_cane/pre_attack(obj/item/I, mob/user)
	if(can_morph_item(I) && length(I.contents))
		to_chat(user, span_warning("The scabbard must be empty before it can be morphed."))
		return TRUE
	return ..()

/obj/item/enchantingkit/commandant_cane/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	result_item.bigboy = FALSE

// COMMANDANT SET END

/obj/item/enchantingkit/crowcane_blade
	replaces_item = TRUE
	name = "'Crow Cane Blade' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Decorated Rapier or Decorated Sabre."
	target_items = list(
		/obj/item/rogueweapon/sword/rapier/dec = /obj/item/rogueweapon/sword/rapier/crowcane,
		/obj/item/rogueweapon/sword/sabre/dec = /obj/item/rogueweapon/sword/sabre/crowcane)
	exact_type = TRUE
	icon_loadout = /obj/item/rogueweapon/sword/rapier/crowcane

/obj/item/enchantingkit/crowcane_blade/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	result_item.bigboy = FALSE

/obj/item/enchantingkit/crowcane_scabbard
	replaces_item = TRUE
	name = "'Crow Cane Scabbard' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Decorated Scabbard, Golden."
	target_items = list(/obj/item/rogueweapon/scabbard/sword/royal)
	result_item = /obj/item/rogueweapon/scabbard/sword/crowcane
	exact_type = TRUE
	icon_loadout = /obj/item/rogueweapon/scabbard/sword/crowcane

/obj/item/enchantingkit/crowcane_scabbard/pre_attack(obj/item/I, mob/user)
	if(can_morph_item(I) && length(I.contents))
		to_chat(user, span_warning("The scabbard must be empty before it can be morphed."))
		return TRUE
	return ..()

/obj/item/enchantingkit/crowcane_scabbard/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	result_item.bigboy = FALSE

/obj/item/enchantingkit/jezail
	name = "'Jezail' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Arquebus, Hakenbüchse, or Barker."
	target_items = list(
		/obj/item/gun/ballistic/twilight_firearm/arquebus = /obj/item/gun/ballistic/twilight_firearm/arquebus/jezail,
		/obj/item/gun/ballistic/twilight_firearm/flintgonne = /obj/item/gun/ballistic/twilight_firearm/flintgonne/jezail,
		/obj/item/gun/ballistic/twilight_firearm/barker = /obj/item/gun/ballistic/twilight_firearm/barker/jezail)
	exact_type = TRUE
	icon_loadout = /obj/item/gun/ballistic/twilight_firearm/arquebus/jezail

/obj/item/enchantingkit/teppo
	name = "'Teppo' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Arquebus, Hakenbüchse, or Barker."
	target_items = list(
		/obj/item/gun/ballistic/twilight_firearm/arquebus = /obj/item/gun/ballistic/twilight_firearm/arquebus/teppo,
		/obj/item/gun/ballistic/twilight_firearm/flintgonne = /obj/item/gun/ballistic/twilight_firearm/flintgonne/teppo,
		/obj/item/gun/ballistic/twilight_firearm/barker = /obj/item/gun/ballistic/twilight_firearm/barker/teppo)
	exact_type = TRUE
	icon_loadout = /obj/item/gun/ballistic/twilight_firearm/arquebus/teppo

/obj/item/enchantingkit/donator_overseer_gold_mask
	name = "'Golden Confessor Mask' morphing elixir"
	desc = "A small container of special morphing dust. It can be used to alter the appearance of any armor mask."
	target_items = list(/obj/item/clothing/mask/rogue/facemask)
	result_item = /obj/item/clothing/mask/rogue/overseer_gold

/obj/item/enchantingkit/donator_overseer_silver_mask
	name = "'Silver Confessor Mask' morphing elixir"
	desc = "A small container of special morphing dust. It can be used to alter the appearance of any armor mask."
	target_items = list(/obj/item/clothing/mask/rogue/facemask)
	result_item = /obj/item/clothing/mask/rogue/overseer_silver

/obj/item/enchantingkit/hussar_protective_coat
	name = "hussar protective coat morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Hardened Leather Coat."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/hussar)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/hussar

/obj/item/enchantingkit/hussar_shirt
	name = "hussar shirt morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Gambeson or Padded Gambeson."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/gambeson = /obj/item/clothing/suit/roguetown/armor/gambeson/hussar,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hussar)
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/gambeson/hussar

/obj/item/enchantingkit/hussar_breeches
	name = "hussar breeches morphing elixir"
	desc = "A small container of special morphing dust. Required: Brigandine Chausses or Hardened Leather Trousers."
	target_items = list(
		/obj/item/clothing/under/roguetown/brigandinelegs = /obj/item/clothing/under/roguetown/trou/leather/hussar,
		/obj/item/clothing/under/roguetown/heavy_leather_pants = /obj/item/clothing/under/roguetown/trou/leather/hussar)
	icon_loadout = /obj/item/clothing/under/roguetown/trou/leather/hussar

/obj/item/enchantingkit/hussar_pistol
	name = "hussar pistol morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Arquebus Pistol."
	target_items = list(
		/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/hussar)
	icon_loadout = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/hussar

/obj/item/enchantingkit/hussar_sabre
	replaces_item = TRUE
	name = "hussar officer's sabre morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Longsword or Sabre."
	target_items = list(
		/obj/item/rogueweapon/sword/long = /obj/item/rogueweapon/sword/sabre/hussar,
		/obj/item/rogueweapon/sword/sabre = /obj/item/rogueweapon/sword/sabre/hussar)
	icon_loadout = /obj/item/rogueweapon/sword/sabre/hussar

/obj/item/enchantingkit/hussar_sabre/inherit_item_mechanics(obj/item/source_item, obj/item/result_item)
	. = ..()
	result_item.bigboy = FALSE
	result_item.gripsprite = FALSE
	result_item.experimental_inhand = TRUE
	result_item.experimental_onhip = FALSE
	result_item.experimental_onback = TRUE
	result_item.pixel_x = 0
	result_item.pixel_y = 0
	result_item.dropshrink = null

/obj/item/enchantingkit/dasfox_helm
	name = "'archaic valkyrhelm' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Armet"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/dasfox

/obj/item/enchantingkit/dasfox_cuirass
	name = "'archaic cermonial cuirass' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Fluted Cuirass"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted)
	result_item = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/dasfox

/obj/item/enchantingkit/hellpossum_grandmaster_helm
	name = "'Grandmaster's Burgeonet' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or its Aventailed \
	variant."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/grandmaster,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/grandmaster,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/grandmaster,
		/obj/item/clothing/head/roguetown/helmet/heavy/aventail					= /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/aventail/grandmaster
	)
	result_item = null
	icon_loadout = /obj/item/clothing/head/roguetown/helmet/bascinet/apostle/grandmaster
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_grandmaster_habit
	name = "'Grandmaster's Habit' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet, or its Aventailed \
	variant."
	target_items = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/roundface		= /obj/item/clothing/head/roguetown/helmet/grandmaster_habit,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull		= /obj/item/clothing/head/roguetown/helmet/grandmaster_habit,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface				= /obj/item/clothing/head/roguetown/helmet/grandmaster_habit,
		/obj/item/clothing/head/roguetown/helmet/heavy/aventail					= /obj/item/clothing/head/roguetown/helmet/grandmaster_habit/aventail
	)
	result_item = null
	icon_loadout = /obj/item/clothing/head/roguetown/helmet/grandmaster_habit
	exact_type = TRUE

/obj/item/enchantingkit/hellpossum_grandmaster_armor
	name = "'Grandmaster's Armor' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. It can be used to alter the appearance of a set of Steel Plate Armor, or a set of Steel Plate-and-Maille, alongside \
	its Fluted variants."
	target_items = list(
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/ornate		= /obj/item/clothing/suit/roguetown/armor/plate/full/robed/grandmaster,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/ornate		= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed/grandmaster,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted		= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed/grandmaster,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy			= /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted/robed/grandmaster,
		/obj/item/clothing/suit/roguetown/armor/plate/full/fluted				= /obj/item/clothing/suit/roguetown/armor/plate/full/robed/grandmaster,
		/obj/item/clothing/suit/roguetown/armor/plate/full						= /obj/item/clothing/suit/roguetown/armor/plate/full/robed/grandmaster
	)
	result_item = null
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/plate/full/robed/grandmaster
	exact_type = TRUE

/obj/item/enchantingkit/sabatons
	icon_loadout = /obj/item/clothing/shoes/roguetown/boots/armor/bare

/obj/item/enchantingkit/gothicornatecuirass
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/ornate/donator_gothic

/obj/item/enchantingkit/dominion_cestus
	icon_loadout = /obj/item/clothing/gloves/roguetown/bandages/weighted/dominion_cestus

/obj/item/enchantingkit/dasfox_ranger_woadsleeve
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/plate/elven_plate/dasfox_ranger

/obj/item/enchantingkit/dasfox_ranger_undersuit
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/dasfox_ranger

/obj/item/enchantingkit/dasfox_ranger_demigaunts
	icon_loadout = /obj/item/clothing/gloves/roguetown/elven_gloves/dasfox_ranger

/obj/item/enchantingkit/dasfox_ranger_schynbalds
	icon_loadout = /obj/item/clothing/shoes/roguetown/boots/elven_boots/dasfox_ranger

/obj/item/enchantingkit/triumph_armorkini_steel
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/plate/full/corslet

/obj/item/enchantingkit/triumph_armorkini_iron
	icon_loadout = /obj/item/clothing/suit/roguetown/armor/plate/full/iron/corslet

/obj/item/enchantingkit/morto_staff
	name = "'Frozen Vow' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/woodstaff/implement/grand/magos		=	/obj/item/rogueweapon/woodstaff/implement/grand/magos/morto,
		/obj/item/rogueweapon/woodstaff/implement/					=	/obj/item/rogueweapon/woodstaff/implement/morto
	)
	result_item = null
	icon_loadout = /obj/item/rogueweapon/woodstaff/implement/grand/magos/morto

/obj/item/enchantingkit/morto_crown
	name = "'Sun Crown' morphing elixir"
	target_items = list(
		/obj/item/clothing/head/roguetown/crown/serpcrown
	)
	result_item = /obj/item/clothing/head/roguetown/crown/serpcrown/mortosuncrown

/obj/item/enchantingkit/white_knight_armour
	name = "white-armored knight armor morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Plate armor"
	target_items = list(/obj/item/clothing/suit/roguetown/armor/plate)
	result_item = /obj/item/clothing/suit/roguetown/armor/plate/white_knight

/obj/item/enchantingkit/white_knight_helmet
	name = "white-armored knight helmet morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Barbute"
	target_items = list(/obj/item/clothing/head/roguetown/helmet/heavy)
	result_item = /obj/item/clothing/head/roguetown/helmet/heavy/white_knight

/obj/item/enchantingkit/white_knight_gloves
	name = "white-armored knight gauntlets morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Plate Gauntlets"
	target_items = list(/obj/item/clothing/gloves/roguetown/plate)
	result_item = /obj/item/clothing/gloves/roguetown/plate/white_knight

/obj/item/enchantingkit/white_knight_greaves
	name = "white-armored knight greaves morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Plated Boots"
	target_items = list(/obj/item/clothing/shoes/roguetown/boots/armor)
	result_item = /obj/item/clothing/shoes/roguetown/boots/armor/white_knight

/obj/item/enchantingkit/white_knight_cape
	name = "white-armored knight cape morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specific item. Required: Cape"
	target_items = list(/obj/item/clothing/cloak/cape)
	result_item = /obj/item/clothing/cloak/cape/white_knight

/obj/item/enchantingkit/weapon/eiren
	name = "'Regret' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Zweihander"
	target_items = list(
		/obj/item/rogueweapon/greatsword/grenz/flamberge,
		/obj/item/rogueweapon/greatsword/zwei,
		/obj/item/rogueweapon/greatsword
	)
	result_item = /obj/item/rogueweapon/example/eiren_greatsword
	icon_loadout = /obj/item/rogueweapon/example/eiren_greatsword

/obj/item/enchantingkit/weapon/eirensabre
	name = "'Lunae' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Sabre"
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/example/eiren_sabre

/obj/item/enchantingkit/weapon/eirensabre2
	name = "'Cinis' morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Sabre"
	target_items = list(/obj/item/rogueweapon/sword/sabre)
	result_item = /obj/item/rogueweapon/example/eiren_sabre_alt

/obj/item/enchantingkit/weapon/eirensword
	name = "'stygian longsword' morphing elixir"
	target_items = list(
		/obj/item/rogueweapon/sword/long
	)
	result_item = /obj/item/rogueweapon/eirenxiv/eirensword

/obj/item/enchantingkit/aisuwand
	name = "Crystalline Rapier morphing elixir"
	desc = "A small container of special morphing dust, perfect to make a specifc item. Required: Rapier"
	target_items = list(/obj/item/rogueweapon/sword/rapier)
	result_item = /obj/item/rogueweapon/sword/rapier/aisu

/obj/item/enchantingkit/donator_armored_shorts
	name = "'Armored Shorts' morphing elixir"
	desc = "A small container of special morphing dust. It can turn Hardened Leather Trousers into Hardened Leather Shorts or Steel Chain Chausses into a steel brayette without changing their protection."
	target_items = list(
		/obj/item/clothing/under/roguetown/heavy_leather_pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/donator_shorts,
		/obj/item/clothing/under/roguetown/chainlegs = /obj/item/clothing/under/roguetown/chainlegs/donator_brayette,
		/obj/item/clothing/under/roguetown/trou/leather = /obj/item/clothing/under/roguetown/heavy_leather_pants/donator_shorts
	)
	result_item = null
	icon_loadout = /obj/item/clothing/under/roguetown/heavy_leather_pants/donator_shorts

/obj/item/enchantingkit/weapon/koruu_etrusca
	parent_type = /obj/item/enchantingkit/weapon/pneumothorax_etrusc

/obj/item/enchantingkit/weapon/koruu_judgement
	parent_type = /obj/item/enchantingkit/weapon/pneumothorax_judgement
