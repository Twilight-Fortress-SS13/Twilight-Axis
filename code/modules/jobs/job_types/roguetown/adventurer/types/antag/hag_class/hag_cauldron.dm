/obj/structure/roguemachine/hag_cauldron
	name = "Hag's Cauldron"
	desc = "A rusted, iron pot caked in ancient grime. It smells of wet earth and copper."
	icon = 'icons/roguetown/misc/alchemy.dmi'
	icon_state = "hagdron0"
	density = TRUE
	anchored = TRUE

	var/mode = null
	/// The item used to prime the cauldron
	var/obj/item/stored_core = null
	var/list/item_values = list(
		/obj/item/rogueweapon = 10,
		/obj/item/clothing = 5,
		/obj/item/reagent_containers = 5
	)

	/// Synthesis recipe list
	var/list/synth_recipes = list(
		// GILDED ITEMS
		// TA ADDITION START
		/obj/item/rogueweapon/sword/rapier/dec = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/arquebus = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/arquebus/decorated = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/barker = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/mortar = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/hunt_arquebus = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/gun/ballistic/twilight_firearm/handgonne = /obj/item/hag_catalyst/synth_base/gilded,
		// TA ADDITION END
		/obj/item/rogueweapon/sword/decorated = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/rogueweapon/huntingknife/idagger/steel/decorated = /obj/item/hag_catalyst/synth_base/gilded,
		// REGULAR STEEL - SWORDS
		/obj/item/rogueweapon/sword = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/sword/long = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/sword/long/broadsword/steel = /obj/item/hag_catalyst/synth_base,
		// TA ADDITION START - REGULAR STEEL - RAPIER
		/obj/item/rogueweapon/sword/rapier = /obj/item/hag_catalyst/synth_base,
		// TA ADDITION END
		// REGULAR STEEL - DAGGERS
		/obj/item/rogueweapon/huntingknife/chefknife = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/chefknife/cleaver = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/combat = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/idagger/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/idagger/steel/parrying = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/idagger/steel/rondel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/throwingknife/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/huntingknife/scissors/steel = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - BLUNT WEAPONS
		/obj/item/rogueweapon/mace/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/mace/steel/morningstar = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/mace/cudgel/flanged = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/mace/warhammer/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/mace/goden/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/mace/maul/grand = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - FLAILS
		/obj/item/rogueweapon/flail/sflail = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/flail/peasantwarflail/iron = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/flail/militia = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - GREATSWORDS
		/obj/item/rogueweapon/greatsword = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greatsword/iron = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greatsword/zwei = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greatsword/grenz = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greatsword/grenz/flamberge = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - ESTOC
		/obj/item/rogueweapon/estoc = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - POLEARMS
		/obj/item/rogueweapon/spear = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/spear/partizan = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/spear/boar = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/spear/billhook = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/halberd = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/halberd/glaive = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/halberd/bardiche = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/eaglebeak = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/eaglebeak/lucerne = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - QUARTERSTAFFS (Steel-tipped variants)
		/obj/item/rogueweapon/woodstaff/quarterstaff/steel = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - FISHING SPEARS (Steel variants)
		/obj/item/rogueweapon/fishspear = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/spear/trident = /obj/item/hag_catalyst/synth_base,
		// REGULAR STEEL - AXES
		/obj/item/rogueweapon/stoneaxe/woodcut = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/woodcut/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/woodcut/steel/woodcutter = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/woodcut/pick = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/woodcut/wardenpick = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/battle = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/handaxe = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/stoneaxe/hurlbat = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greataxe = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greataxe/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greataxe/steel/knight = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/greataxe/steel/doublehead = /obj/item/hag_catalyst/synth_base,
		// TA ADDITION - REGULAR STEEL AND LEATHER - ARMOR
		/obj/item/rogueweapon/scabbard/sheath/royal = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/scabbard/sword/royal = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/scabbard/sword = /obj/item/hag_catalyst/synth_base,
		/obj/item/rogueweapon/scabbard/sheath = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/plate = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/plate/full = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/brigandine/light = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/brigandine/heavy = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/leather/druid = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/chainmail = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/heavy = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/leather/studded/warden = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/corset = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/gambeson/shadowrobe = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/inq = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/leather/druid = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/confessor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/jester = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/kazengun_jacket = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/abyssor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/abyssor_leader = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/abyssor_painter_sea = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/astrata = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/dendor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/necra = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/noc = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/noc/stargazer = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/undivided = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/ravox = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/eora = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/eora/resprite = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/eora/resprite/pink = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/dress/velvetdress = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/dress/amiradress = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/dress/nobledress = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/dress/silkydress = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/two = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/three = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/four = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/five = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosa/six = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/two = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/three = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/four = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/suit/roguetown/shirt/robe/hag = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/wrists/roguetown/bracers/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/wrists/roguetown/bracers/chain = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/wrists/roguetown/bracers/armharness = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/wrists/roguetown/bracers = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/wrists/roguetown/bracers/psythorns = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/plate = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/chain = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/fingerless_leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/fingerless_leather/aristocratic = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/bandages = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/knuckles = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/otavan = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/otavan/psygloves = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/two = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/three = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/four = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/five = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/six = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/seven = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/eight = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/nine = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/gloves/roguetown/rosa/ten = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/boots/armor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/boots/leather/reinforced = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/boots/nobleboot = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/boots/otavan = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/jester = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/two = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/three = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/four = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/five = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/six = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/seven = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/eight = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/nine = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/shoes/roguetown/rosa/ten = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/kettle = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/heavy = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/heavy/barbute/visor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/bascinet/antler = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/sallet/warden/rat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/sallet/warden/bear = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/sallet/warden/goat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/sallet/warden/wolf = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/sallet/beastskull = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/headcage = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/skullcap = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/skullcap/old = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/heavy/pestran = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/helmet/heavy/pestran/keeper = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/abyssor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/abyssor_painter = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/astrata = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/eora = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/eorahood = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/nochood = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/psydon = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/psydon/black = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/psydon/confessor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/undivided = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/stargazer = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/warden = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/roguehood/warden/antler = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/crown/fakecrown = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/jester = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/necrahood = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/crown_hat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/head/roguetown/dendormask/armored = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/mask/rogue/facemask/steel/confessor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/mask/rogue/facemask/steel/owlmask = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/mask/rogue/facemask/steel/maille/birdmask = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/mask/rogue/facemask/psydonmask = /obj/item/hag_catalyst/synth_base,
		/obj/item/flowercrown/briar = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/brigandinelegs = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/skirt/gambeson = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/heavy_leather_pants = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/heavy_leather_pants/otavan = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/gambeson/heavy = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/trou/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/chainlegs = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/brayette = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/under/roguetown/tights = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/bevor = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/chaincoif = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/gorget/steel = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/coif/padded = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/leather = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/neck/roguetown/skullamulet = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/wardencloak = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/stabard/guardhood = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/cape/guard = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/stabard/surcoat/guard = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/stabard/surcoat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/retinue = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/stabard/guard = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/psydontabard = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/tabard/psydontabard/black = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/poncho/fancycoat = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/pestran = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/astratan = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/ravox = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/malumite = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/eoran = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/eoran/alt = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/necran = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/necrancleric = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/undivided = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/templar/xylixian = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/rosa = /obj/item/hag_catalyst/synth_base,
		/obj/item/clothing/cloak/rosa/two = /obj/item/hag_catalyst/synth_base,
		// GILDED ITEMS - RINGS
		/obj/item/clothing/ring/statonyx = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/clothing/ring/statamythortz = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/clothing/ring/statrontz = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/clothing/ring/statgemerald = /obj/item/hag_catalyst/synth_base/gilded,
		/obj/item/clothing/ring/diamond = /obj/item/hag_catalyst/synth_base/gilded,
		// TA ADDITION END
	)

/obj/item/hag_catalyst/varnish_base
	name = "Strange Varnish"
	icon = 'icons/roguetown/items/hag/hag_items.dmi'
	icon_state = "varnish"
	desc = "The label depicts dipping a sword into a cauldron."

/obj/item/hag_catalyst/synth_base
	name = "Odd Catalyst"
	icon = 'icons/roguetown/items/hag/hag_items.dmi'
	icon_state = "catalyst"
	desc = "The label depicts dipping a bundle of sticks into a cauldron."

/obj/item/hag_catalyst/synth_base/gilded
	name = "Wyrd Catalyst"
	icon = 'icons/roguetown/items/hag/hag_items.dmi'
	icon_state = "catalyst_gold"
	desc = "The label depicts dipping a bundle of sticks into a cauldron."

/obj/structure/roguemachine/hag_cauldron/proc/update_icon_overlaps()
	cut_overlays()
	if(mode)
		var/mutable_appearance/filling = mutable_appearance(icon, "cauldron_boiling")
		if(mode == "varnish")
			filling.color = "#4b0082"
		else
			filling.color = "#1a3616"
		add_overlay(filling)

/obj/structure/roguemachine/hag_cauldron/attackby(obj/item/I, mob/user, params)
	if(!iscarbon(user))
		return ..()

	var/mob/living/carbon/C = user
	if(!C.cmode)
		if(!mode)
			return prime_cauldron(I, user)

		if(mode == "varnish")
			return handle_varnish(I, user)

		if(mode == "synthesis")
			return handle_synthesis(I, user)

	return ..()

/obj/structure/roguemachine/hag_cauldron/proc/prime_cauldron(obj/item/I, mob/user)
	var/new_mode = null
	var/msg = ""

	if(istype(I, /obj/item/hag_catalyst/varnish_base))
		new_mode = "varnish"
		msg = span_notice("You swirl the varnish into the cauldron. It begins to shimmer with a predatory sheen.")
	else if(istype(I, /obj/item/hag_catalyst/synth_base))
		new_mode = "synthesis"
		msg = span_notice("The cauldron's contents turn thick and fibrous as you add the synthesis mulch.")

	if(new_mode && user.transferItemToLoc(I, src))
		mode = new_mode
		stored_core = I
		to_chat(user, msg)
		update_icon_overlaps()
		return TRUE
	return FALSE

/obj/structure/roguemachine/hag_cauldron/proc/handle_varnish(obj/item/I, mob/user)
	if(is_item_enchanted(I))
		to_chat(user, span_warning("[I] is already saturated with the Mossmother's power! To add more would shatter it."))
		return FALSE

	to_chat(user, span_notice("You begin dipping [I] into the viscous varnish..."))
	if(!do_after(user, 3 SECONDS, target = src))
		return FALSE

	var/points = 1
	for(var/path in item_values)
		if(istype(I, path))
			points = item_values[path]
			break

	I.AddComponent(/datum/component/hag_enchanted_item, points)
	to_chat(user, span_warning("You pull [I] from the sludge, now enchanted with a hag's boon."))
	consume_core()
	return TRUE

/obj/structure/roguemachine/hag_cauldron/proc/is_item_enchanted(obj/item/I)
	if(I.GetComponent(/datum/component/hag_enchanted_item))
		return TRUE
	return FALSE

/obj/structure/roguemachine/hag_cauldron/proc/handle_synthesis(obj/item/I, mob/user)
	if(!istype(I, /obj/item/natural/bundle/stick))
		return FALSE

	var/obj/item/natural/bundle/stick/S = I
	if(S.amount < 5)
		to_chat(user, span_warning("You need at least 5 sticks to bind a synthesis."))
		return FALSE

	var/list/name_to_path = list()
	for(var/path in synth_recipes)
		if(stored_core.type == synth_recipes[path])
			var/obj/item/temp = path
			name_to_path[initial(temp.name)] = path

	var/selection = tgui_input_list(user, "What shall you knit from the sticks?", "Synthesis", null|name_to_path)
	if(!selection)
		return FALSE

	var/res_path = name_to_path[selection]
	to_chat(user, span_notice("You begin knitting the sticks into a [selection] within the brew..."))

	if(!do_after(user, 5 SECONDS, target = src))
		return FALSE

	var/obj/item/artifact = new res_path(drop_location())

	// Point calculation
	var/points = 1
	for(var/path in item_values)
		if(istype(artifact, path))
			points = item_values[path]
			break
	points = (points > 1) ? CEILING(points / 2, 1) : 1

	artifact.AddComponent(/datum/component/hag_enchanted_item, points)

	if(S.amount == 6)
		new /obj/item/grown/log/tree/stick(get_turf(user))
	S.use(5)

	user.visible_message(span_warning("[user] pulls a freshly formed [artifact.name] from the cauldron!"))
	consume_core()
	return TRUE

/obj/structure/roguemachine/hag_cauldron/MiddleClick(mob/user, params)
	. = ..()
	if(!isliving(user))
		return
	if(!mode || !stored_core)
		return

	to_chat(user, span_notice("You begin scooping the core back out of the cauldron..."))
	if(do_after(user, 2 SECONDS, target = src))
		stored_core.forceMove(drop_location())
		if(!user.put_in_hands(stored_core))
			to_chat(user, span_notice("You set [stored_core] on the ground."))

		mode = null
		stored_core = null
		update_icon_overlaps()
		to_chat(user, span_notice("The cauldron returns to a dull, empty iron."))

/obj/structure/roguemachine/hag_cauldron/Destroy()
	if(stored_core)
		qdel(stored_core)
	return ..()

/obj/structure/roguemachine/hag_cauldron/proc/consume_core()
	if(stored_core)
		qdel(stored_core)
	mode = null
	update_icon_overlaps()
