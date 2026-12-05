GLOBAL_LIST_EMPTY(loadout_items)
GLOBAL_LIST_EMPTY(loadout_items_by_name)
GLOBAL_LIST_EMPTY(loadout_items_by_category)

/datum/loadout_item
	var/name = "Parent loadout datum"
	var/desc
	var/atom/movable/path
	var/donoritem			//autoset on new if null
	var/donatitem = FALSE
	var/donat_tier = 0
	var/list/ckeywhitelist
	var/list/donat_ignore
	var/triumph_cost = 0
	var/category = "Разное"

/datum/loadout_item/New()
	if(isnull(donoritem))
		if(ckeywhitelist)
			donoritem = TRUE

	if(!path)
		desc = desc || ""
		return

	var/obj/targetitem = path
	// TA EDIT
	desc = targetitem?.desc || desc || ""

/datum/loadout_item/proc/donator_ckey_check(key)
	key = ckey(key)
	if(ckeywhitelist && ckeywhitelist.Find(key))
		return TRUE
	return FALSE

/datum/loadout_item/proc/donat_ignore_ckey_check(key)
	key = ckey(key)
	if(donat_ignore && donat_ignore.Find(key))
		return TRUE
	return FALSE

/datum/loadout_item/proc/get_loadout_lock_reason(mob/user)
	if(!user?.ckey)
		return "Недоступно."

	if(ckeywhitelist && !donator_ckey_check(user.ckey))
		return "Недоступно."

	if(donat_ignore_ckey_check(user.ckey))
		return null

	var/donat_level = check_patreon_lvl(user.ckey)

	// TA EDIT START
	if(donat_tier > 0 && donat_level < donat_tier)
		return "Требуется донат-статус уровня [donat_tier]."

	if(donatitem && !donat_level)
		return "Требуется донат-статус."
	// TA EDIT END

	return null

/proc/get_donator_triumph_discount(key)
	key = ckey(key)
	if(!key)
		return 0

	switch(check_patreon_lvl(key))
		if(1)
			return 3
		if(2)
			return 5
		if(3)
			return 7
		if(4)
			return 10
		if(5)
			return 15

	if(is_donator(key))
		return 3

	return 0

// Miscellaneous
/datum/loadout_item/card_deck
	name = "Card Deck"
	category = list("Разное")
	path = /obj/item/deck/playing_cards

/datum/loadout_item/farkle_dice
	name = "Farkle Dice Container"
	category = list("Разное")
	path = /obj/item/storage/pill_bottle/dice/farkle

/datum/loadout_item/tarot_deck
	name = "Tarot Deck"
	category = list("Разное")
	path = /obj/item/deck/tarot/includes_minor_arcana

/datum/loadout_item/tarot_deck_majorarcana
	name = "Tarot Deck (Major Arcana)"
	category = list("Разное")
	path = /obj/item/deck/tarot

/datum/loadout_item/bibble
	name = "The Verses and Acts of the Ten"
	category = list("Разное")
	path = /obj/item/book/rogue/bibble

/datum/loadout_item/bibble_psy
	name = "Psy Bible"
	category = list("Разное")
	path = /obj/item/book/rogue/bibble/psy

/datum/loadout_item/custom_book
	name = "Custom Book"
	category = list("Разное")
	path = /obj/item/book/rogue/loadoutbook

// Tools
/datum/loadout_item/paper_parasol
	name = "Paper Parasol"
	category = list("Разное")
	path = /obj/item/rogueweapon/mace/parasol

/datum/loadout_item/broom
	name = "Broom"
	category = list("Разное", "Триумфы")
	path = /obj/item/broom
	triumph_cost = 3

/datum/loadout_item/bucket
	name = "Bucket"
	category = list("Разное", "Триумфы")
	path = /obj/item/reagent_containers/glass/bucket
	triumph_cost = 3

/datum/loadout_item/needle
	name = "Sewing Needle"
	category = list("Разное", "Триумфы")
	path = /obj/item/needle/thorn
	triumph_cost = 2

/datum/loadout_item/whetstone
	name = "Whetstone"
	category = list("Разное", "Триумфы")
	path = /obj/item/natural/whetstone
	triumph_cost = 2

/datum/loadout_item/hammer
	name = "Wood Mallet"
	category = list("Разное", "Триумфы")
	path = /obj/item/rogueweapon/hammer/wood
	triumph_cost = 4

/datum/loadout_item/axe
	name = "Stone Axe"
	category = list("Разное", "Триумфы")
	path = /obj/item/rogueweapon/stoneaxe
	triumph_cost = 4

/datum/loadout_item/knife
	name = "Stone Knife"
	category = list("Разное", "Триумфы")
	path = /obj/item/rogueweapon/huntingknife/stoneknife
	triumph_cost = 3

/datum/loadout_item/hoe
	name = "Stone Hoe"
	category = list("Разное", "Триумфы")
	path = /obj/item/rogueweapon/hoe/stone
	triumph_cost = 4

/datum/loadout_item/spade
	name = "Wood Spade"
	category = list("Разное", "Триумфы")
	path = /obj/item/rogueweapon/shovel/small
	triumph_cost = 4

/datum/loadout_item/mirror
	name = "Hand Mirror"
	category = list("Разное", "Триумфы")
	path = /obj/item/handmirror
	triumph_cost = 6

// Hats

/datum/loadout_item/chaperon
	name = "Chaperon (Normal)"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/chaperon

/datum/loadout_item/chaperon/alt
	name = "Chaperon (Alt)"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/chaperon/greyscale

/datum/loadout_item/shalal
	name = "Keffiyeh"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood/shalal

/datum/loadout_item/tricorn
	name = "Tricorn Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/helmet/tricorn

/datum/loadout_item/nurseveil
	name = "Nurse's Veil"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/veiled

/datum/loadout_item/archercap
	name = "Archer's Cap"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/archercap

/datum/loadout_item/strawhat
	name = "Straw Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/strawhat

/datum/loadout_item/eaststrawhat
	name = "Worn Rice Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/eaststrawhat

/datum/loadout_item/tw_d_horns
	name = "Horns Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_horns
	triumph_cost = 20

/datum/loadout_item/tw_d_basic
	name = "Helm's Chaperon"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_basic

/datum/loadout_item/tw_d_castle_red
	name = "Castle Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_castle_red
	triumph_cost = 20

/datum/loadout_item/tw_d_graggar
	name = "Bloodied Star Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_graggar
	triumph_cost = 20

/datum/loadout_item/tw_d_efreet
	name = "Afreet Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_efreet
	triumph_cost = 15

/datum/loadout_item/tw_d_feathers
	name = "Feathers Accessory"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_feathers
	triumph_cost = 15

/datum/loadout_item/tw_d_oathtaker
	name = "Oathtaker Symbol"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_oathtaker
	triumph_cost = 15

/datum/loadout_item/tw_d_windmill
	name = "Windmill Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_windmill
	triumph_cost = 15

/datum/loadout_item/tw_d_swan
	name = "Swan on Lake"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_swan
	triumph_cost = 15

/datum/loadout_item/tw_d_dragon_red
	name = "Dragon's Dread"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_dragon_red
	triumph_cost = 15

/datum/loadout_item/antlers
	name = "Old Antlers"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/antlers

/datum/loadout_item/headscarf
	name = "Head Scarf"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/hscarf

/datum/loadout_item/tengai
	name = "Tengai"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/tengai

/datum/loadout_item/burgerhood
	name = "Noble Hood"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood/burgerhood

/datum/loadout_item/gasa
	name = "Gasa"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/gasa

/datum/loadout_item/torioigasa
	name = "Torioigasa"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/torioigasa

/datum/loadout_item/roningasa
	name = "Roningasa"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roningasa

/datum/loadout_item/witchhat
	name = "Witch Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/witchhat

/datum/loadout_item/bardhat
	name = "Bard Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/bardhat

/datum/loadout_item/fancyhat
	name = "Fancy Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/fancyhat

/datum/loadout_item/furhat
	name = "Fur Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/hatfur

/datum/loadout_item/smokingcap
	name = "Smoking Cap"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/smokingcap

/datum/loadout_item/headband
	name = "Headband"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/headband

/datum/loadout_item/buckled_hat
	name = "Buckled Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/puritan

/datum/loadout_item/folded_hat
	name = "Folded Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/bucklehat

/datum/loadout_item/duelist_hatc
	name = "Duelist's Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/duelhat

/datum/loadout_item/hood
	name = "Hood"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood

/datum/loadout_item/hijab
	name = "Hijab"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab

/datum/loadout_item/heavyhood
	name = "Heavy Hood"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood/shalal/heavyhood

/datum/loadout_item/nunveil
	name = "Nun Veil"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/nun

/datum/loadout_item/papakha
	name = "Papakha"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/papakha

/datum/loadout_item/rosa_crown
	name = "Rosa Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/rosa

/datum/loadout_item/salvia_crown
	name = "Salvia Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/salvia

/datum/loadout_item/matricaria_crown
	name = "Matricaria Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/matricaria

/datum/loadout_item/calendula_crown
	name = "Calendula Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/calendula

/datum/loadout_item/manabloom_crown
	name = "Manabloom Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/manabloom

/datum/loadout_item/briar_crown
	name = "Briar Thorn Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/briar

/datum/loadout_item/briarthorns
	name = "Briar Thorns"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/briarthorns

/datum/loadout_item/loudmouth_headgear
	name = "Loudmouth's Headcover"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/veiled/loudmouth
	donat_tier = 2

// Cloaks
/datum/loadout_item/tabard
	name = "Tabard"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard

/datum/loadout_item/surcoat
	name = "Surcoat"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/stabard

/datum/loadout_item/jupon
	name = "Jupon"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat

/datum/loadout_item/bandolier
	name = "Bandolier"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/bandolier

/datum/loadout_item/jupon_short
	name = "Short Jupon"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat/short

/datum/loadout_item/cape
	name = "Cape"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/cape

/datum/loadout_item/halfcloak
	name = "Halfcloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/half

/datum/loadout_item/ridercloak
	name = "Rider Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/half/rider

/datum/loadout_item/raincloak
	name = "Rain Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/raincloak

/datum/loadout_item/furcloak
	name = "Fur Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/raincloak/furcloak

/datum/loadout_item/wickercloak
	name = "Wicker Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/wickercloak

/datum/loadout_item/direcloak
	name = "Direbear Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/darkcloak/bear

/datum/loadout_item/lightdirecloak
	name = "Light Direbear Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/darkcloak/bear/light

/datum/loadout_item/volfmantle
	name = "Volf Mantle"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/volfmantle

/datum/loadout_item/eastcloak2
	name = "Leather Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/eastcloak2

/datum/loadout_item/thief_cloakc
	name = "Rapscallion's Shawl"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/thief_cloak

/datum/loadout_item/tabardscarlet
	name = "Tabard, Scarlet"
	category = list("Плащи")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardscarlet

/datum/loadout_item/shroudscarlet
	name = "Tabard's Shroud, Scarlet"
	category = list("Плащи")
	path = /obj/item/clothing/head/roguetown/roguehood/shroudscarlet

/datum/loadout_item/tabardblack
	name = "Tabard, Black"
	category = list("Плащи")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardblack

/datum/loadout_item/shroudblack
	name = "Tabard's Shroud, Black"
	category = list("Плащи")
	path = /obj/item/clothing/head/roguetown/roguehood/shroudblack

/datum/loadout_item/tabardwhite
	name = "Tabard, White"
	category = list("Плащи")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardwhite

/datum/loadout_item/shroudwhite
	name = "Tabard's Shroud, White"
	category = list("Плащи")
	path = /obj/item/clothing/head/roguetown/roguehood/shroudwhite

/datum/loadout_item/aproncook
	name = "Apron, Cooking"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/apron/cook

/datum/loadout_item/surcoatheavy
	name = "Surcoat, Overvestments"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/overvestments
	triumph_cost = 3

/datum/loadout_item/surcoatgoldenorder
	name = "Surcoat, Golden Order"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader
	triumph_cost = 3

/datum/loadout_item/surcoatsilverorder
	name = "Surcoat, Silver Order"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader/t
	triumph_cost = 3

/datum/loadout_item/surcoatgoldenorderast
	name = "Surcoat, Golden Order, Astratan"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader/astrata
	triumph_cost = 3

/datum/loadout_item/surcoatsilverorderast
	name = "Surcoat, Silver Order, Astratan"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader/t/astrata
	triumph_cost = 3

/datum/loadout_item/surcoatgoldenorderuni
	name = "Surcoat, Golden Order, Undivided"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader/undivided
	triumph_cost = 3

/datum/loadout_item/surcoatsilverorderuni
	name = "Surcoat, Silver Order, Undivided"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/tabard/stabard/crusader/t/undivided
	triumph_cost = 3

/datum/loadout_item/ranger_cloak
	name = "Ranger Cloak, Forest Green"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/rangercloak
	triumph_cost = 5

/datum/loadout_item/ranger_cloak_gray
	name = "Ranger Cloak, Neutral Gray"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/cloak/rangercloak/gray
	triumph_cost = 5

/datum/loadout_item/scaledcloak
	name = "Scaled Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/scaledcloak

/datum/loadout_item/sleevedtabard
	name = "Tabard, Sleeved"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/sleevedtabard

/datum/loadout_item/toga
	name = "Toga"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/toga

/datum/loadout_item/toga_dress
	name = "Toga, Dress"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/toga/dress

// Shoes
/datum/loadout_item/leatherboots
	name = "Leather Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/loadout_item/classicsandals
	name = "Classical Sandals"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/sandals/toga

/datum/loadout_item/darkboots
	name = "Dark Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots

/datum/loadout_item/babouche
	name = "Babouche"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/shalal

/datum/loadout_item/nobleboots
	name = "Noble Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots/nobleboot

/datum/loadout_item/sandals
	name = "Sandals"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/sandals

/datum/loadout_item/shortboots
	name = "Short Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/shortboots

/datum/loadout_item/gladsandals
	name = "Gladiatorial Sandals"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/gladiator

/datum/loadout_item/ridingboots
	name = "Riding Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/ridingboots

/datum/loadout_item/ankletscloth
	name = "Cloth Anklets"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots/clothlinedanklets

/datum/loadout_item/ankletsfur
	name = "Fur Anklets"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots/furlinedanklets

/datum/loadout_item/silkanklets
	name = "Silk Anklets"
	category = list("Обувь", "Триумфы")
	path = /obj/item/clothing/shoes/roguetown/anklets
	triumph_cost = 4

/datum/loadout_item/rumaclanshoes
	name = "Raised Sandals"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/armor/rumaclan/shitty

// Clothing
/datum/loadout_item/longcoat
	name = "Longcoat"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/armor/longcoat

/datum/loadout_item/slit_dress
	name = "Slitted Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/slit

/datum/loadout_item/robe
	name = "Robe"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/robe

/datum/loadout_item/phys_robe
	name = "Physicker's Robe"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/phys

/datum/loadout_item/feld_robe
	name = "Feldsher's Robe"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/feld

/datum/loadout_item/formalsilks
	name = "Formal Silks"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/puritan

/datum/loadout_item/longshirt
	name = "Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/black

/datum/loadout_item/shortshirt
	name = "Short-sleeved Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/shortshirt

/datum/loadout_item/sailorshirt
	name = "Striped Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/sailor

/datum/loadout_item/sailorjacket
	name = "Leather Jacket"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor

/datum/loadout_item/priestrobe
	name = "Undervestments"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/priest

/datum/loadout_item/silkbra
	name = "Giltsilk Bra"
	category = list("Одежда", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/silkbra
	triumph_cost = 4

/datum/loadout_item/desertbra
	name = "Desert Bra"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/desertbra

/datum/loadout_item/kimono2
	name = "Long Sleeved Kimono"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/kimono2

/datum/loadout_item/haori
	name = "Haori"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/haori

/datum/loadout_item/yoroihitatare
	name = "Yoroihitatare"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/yoroihitatare

/datum/loadout_item/kamishimo
	name = "Kamishimo"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/kamishimo

/datum/loadout_item/kazengun_jacket
	name = "Kazengun Jacket"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/kazengun_jacket

/datum/loadout_item/deserthood
	name = "Desert Hood"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/deserthood

/datum/loadout_item/bandithood
	name = "Bandit Hood"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/menacing/bandit

/datum/loadout_item/desertskirt
	name = "Desert Skirt"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/skirt/desert

/datum/loadout_item/explorerhat
	name = "Explorer Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/explorerhat

/datum/loadout_item/explorervest
	name = "Explorer Vest"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/explorer

/datum/loadout_item/fancycoat
	name = "Fancy Cloak"
	category = list("Одежда")
	path = /obj/item/clothing/cloak/poncho/fancycoat

/datum/loadout_item/explorerpants
	name = "Explorer Pants"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/explorerpants

/datum/loadout_item/bottomtunic
	name = "Low-cut Tunic"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/lowcut

/datum/loadout_item/tunic
	name = "Tunic"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic

/datum/loadout_item/stripedtunic
	name = "Striped Tunic"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/armor/workervest

/datum/loadout_item/dress
	name = "Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen

/datum/loadout_item/bardress
	name = "Bar Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress

/datum/loadout_item/chemise
	name = "Chemise"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress

/datum/loadout_item/sexydress
	name = "Sexy Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/sexy

/datum/loadout_item/straplessdress
	name = "Strapless Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/strapless

/datum/loadout_item/straplessdress/alt
	name = "Strapless Dress, Alt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/strapless/alt

/datum/loadout_item/gown
	name = "Spring Gown"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown

/datum/loadout_item/gown/summer
	name = "Summer Gown"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/summergown

/datum/loadout_item/gown/fall
	name = "Fall Gown"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/fallgown

/datum/loadout_item/gown/winter
	name = "Winter Gown"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/wintergown

/datum/loadout_item/gown/silkydress
	name = "Silky Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkydress

/datum/loadout_item/noblecoat
	name = "Fancy Coat"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/noblecoat

/datum/loadout_item/leathervest
	name = "Leather Vest"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/armor/leather/vest

/datum/loadout_item/nun_habit
	name = "Nun Habit"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/nun

/datum/loadout_item/eastshirt1
	name = "Black Foreign Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1

/datum/loadout_item/formalskirt
	name = "Knee-High Skirt"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/skirt/formal

/datum/loadout_item/eastshirt2
	name = "White Foreign Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2

/datum/loadout_item/baredrobe
	name = "Bared Robe"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/bared

/datum/loadout_item/tights
	name = "Cloth Tights"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/black

/datum/loadout_item/hosen
	name = "Cloth Hosen"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/hose

/datum/loadout_item/leathertights
	name = "Leather Tights"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/trou/leathertights

/datum/loadout_item/hakama
	name = "Hakama Pants"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/trou/leather/hakama

/datum/loadout_item/trou
	name = "Work Trousers"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/trou

/datum/loadout_item/belt_trousers
	name = "Belt-Buckled Trousers"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/trou/beltpants

/datum/loadout_item/leathertrou
	name = "Leather Trousers"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/trou/leather

/datum/loadout_item/leathershorts
	name = "Leather Shorts"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/shorts

/datum/loadout_item/sailorpants
	name = "Seafaring Pants"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/sailor

/datum/loadout_item/skirt
	name = "Skirt"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/skirt

// Accessories
/datum/loadout_item/wrappings
	name = "Handwraps"
	category = list("Аксессуары")
	path = /obj/item/clothing/wrists/roguetown/wrappings

/datum/loadout_item/allwrappings
	name = "Cloth Wrappings"
	category = list("Аксессуары")
	path = /obj/item/clothing/wrists/roguetown/allwrappings

/datum/loadout_item/loincloth
	name = "Loincloth"
	category = list("Аксессуары")
	path = /obj/item/clothing/under/roguetown/loincloth
//TA EDIT START
/datum/loadout_item/spectacles_fancy
	name = "Fancy Spectacles"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles/fancy

/datum/loadout_item/spectacles_fancy_dark
	name = "Fancy Tinted Spectacles"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles/fancy/dark

/datum/loadout_item/spectacles_monocle
	name = "Silver Monocle"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles/monocle

/datum/loadout_item/spectacles_onyxa
	name = "Smokey Onyxa Spectacles"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles/sglasses
//TA EDIT END
/datum/loadout_item/spectacles
	name = "Spectacles"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/spectacles

/datum/loadout_item/thinspectacles
	name = "Thin Spectacles"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/spectacles/thin

/datum/loadout_item/fingerless
	name = "Fingerless Gloves"
	category = list("Аксессуары")
	path = /obj/item/clothing/gloves/roguetown/fingerless

/datum/loadout_item/bandages
	name = "Bandages, Gloves"
	category = list("Аксессуары")
	path = /obj/item/clothing/gloves/roguetown/bandages

/datum/loadout_item/silkbelt
	name = "Giltsilk Belt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/silkbelt
	triumph_cost = 5

/datum/loadout_item/ragmask
	name = "Rag Mask"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/ragmask

/datum/loadout_item/halfmask
	name = "Halfmask"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/shepherd

/datum/loadout_item/dendormask
	name = "Briar Mask"
	category = list("Аксессуары")
	path = /obj/item/clothing/head/roguetown/dendormask

/datum/loadout_item/tutorialbook
	name = "A Tutorialeer's Handbook"
	category = list("Аксессуары")
	path = /obj/item/recipe_book/survival

/datum/loadout_item/ball
	name = "Ball"
	category = list("Аксессуары")
	path = /obj/item/ball

/datum/loadout_item/silkmask
	name = "Giltsilk Mask"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/clothing/mask/rogue/silkmask
	triumph_cost = 4

/datum/loadout_item/duelmaskc
	name = "Duelist's Mask"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/duelmask

/datum/loadout_item/pipe
	name = "Pipe"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/cigarette/pipe

/datum/loadout_item/pipewestman
	name = "Westman Pipe"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/cigarette/pipe/westman

/datum/loadout_item/feather
	name = "Feather"
	category = list("Аксессуары")
	path = /obj/item/natural/feather

/datum/loadout_item/collar
	name = "Leather Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/leather

/datum/loadout_item/forlon_collar
	name = "Light Forlorn Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/forlorn

/datum/loadout_item/catbell_collar
	name = "Catbell Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/bell/catbell

/datum/loadout_item/bell_collar
	name = "Cowbell Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/bell/cowbell

/datum/loadout_item/cursed_collar
	name = "Cursed Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/gorget/cursed_collar

/datum/loadout_item/rope_leash
	name = "Rope Leash"
	category = list("Аксессуары")
	path = /obj/item/leash

/datum/loadout_item/leather_leash
	name = "Leather Leash"
	category = list("Аксессуары")
	path = /obj/item/leash/leather

/datum/loadout_item/chain_leash
	name = "Chain Leash"
	category = list("Аксессуары")
	path = /obj/item/leash/chain

/datum/loadout_item/cloth_blindfold
	name = "Cloth Blindfold"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/blindfold

/datum/loadout_item/fake_blindfold
	name = "Fake Blindfold"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/blindfold/fake

/datum/loadout_item/bases
	name = "Cloth Military Skirt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt
	triumph_cost = 3

/datum/loadout_item/fauldedbelt
	name = "Belt with Faulds"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt/faulds
	triumph_cost = 3

/datum/loadout_item/doublebelt
	name = "Paired Belts"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/double
	triumph_cost = 4

/datum/loadout_item/knifebelt // comes empty
	name = "Tossblade Belt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black
	triumph_cost = 4

/datum/loadout_item/psicross
	name = "Psydonian Cross"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross

/datum/loadout_item/psicross/reform
	name = "Reformist Psydonian Cross"
	path = /obj/item/clothing/neck/roguetown/psicross/reform

/datum/loadout_item/psicross/astrata
	name = "Amulet of Astrata"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/astrata

/datum/loadout_item/psicross/noc
	name = "Amulet of Noc"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/noc

/datum/loadout_item/psicross/abyssor
	name = "Amulet of Abyssor"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/abyssor

/datum/loadout_item/psicross/xylix
	name = "Amulet of Xylix"
	path = /obj/item/clothing/neck/roguetown/psicross/xylix

/datum/loadout_item/psicross/dendor
	name = "Amulet of Dendor"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/dendor

/datum/loadout_item/psicross/necra
	name = "Amulet of Necra"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/necra

/datum/loadout_item/psicross/pestra
	name = "Amulet of Pestra"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/pestra

/datum/loadout_item/psicross/ravox
	name = "Amulet of Ravox"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/ravox

/datum/loadout_item/psicross/malum
	name = "Amulet of Malum"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/malum

/datum/loadout_item/psicross/eora
	name = "Amulet of Eora"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/eora

/datum/loadout_item/psicross/undivided
	name = "Amulet of Ten"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/undivided

/datum/loadout_item/psicross/zizo
	name = "Decrepit Zcross"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy

/datum/loadout_item/zcross_iron
	name = "Iron Zcross"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/iron

/datum/loadout_item/psicross/matthios
	name = "Amulet of Matthios"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios

/datum/loadout_item/psicross/graggar
	name = "Amulet of Graggar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar

/datum/loadout_item/psicross/baotha
	name = "Amulet of Baotha"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha

/datum/loadout_item/psicross/gronnzizo
	name = "Wolf Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn

/datum/loadout_item/psicross/gronnspider
	name = "Spider Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/spider

/datum/loadout_item/psicross/gronnbaotha
	name = "Leopard Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn

/datum/loadout_item/psicross/gronnmatthios
	name = "Bear Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn

/datum/loadout_item/psicross/gronngraggar
	name = "Moose Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn

/datum/loadout_item/psicross/gronndendor
	name = "Volfskinned Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn

/datum/loadout_item/psicross/gronnabyssor
	name = "Hadal Talisman"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn

/datum/loadout_item/wedding_band
	name = "Wedding Band, Silver"
	category = list("Аксессуары")
	path = /obj/item/clothing/ring/band

/datum/loadout_item/jesterhatc
	name = "Jester's Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/jester

/datum/loadout_item/jestertunickc
	name = "Jester's Tunick"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/jester

/datum/loadout_item/jestershoess
	name = "Jester's Shoes"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/jester

/datum/loadout_item/cotehardie
	name = "Fitted Coat"
	category = list("Одежда")
	path = /obj/item/clothing/cloak/cotehardie

// Caparisons

/datum/loadout_item/caparison
	name = "Caparison"
	category = list("Разное")
	path = /obj/item/caparison

/datum/loadout_item/triumph_knife
	name = "Laborer's Knife"
	category = list("Триумфы")
	path = /obj/item/rogueweapon/huntingknife/throwingknife/triumph
	triumph_cost = 5

/datum/loadout_item/triumph_necklace
	name = "Golden Necklace, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/ornateamulet/noble/triumph
	triumph_cost = 7

/datum/loadout_item/triumph_ring
	name = "Golden Ring, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/ring/gold/triumph
	triumph_cost = 7

/datum/loadout_item/triumph_circlet
	name = "Golden Circlet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/head/roguetown/circlet/triumph
	triumph_cost = 7

/datum/loadout_item/triumph_weaponkit_fancymace
	name = "Triumph Kit - Rungu-Shishpar Mace"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_fancymace
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_krisdagger
	name = "Triumph Kit - Kris"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_kris
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_njoradagger
	name = "Triumph Kit - Njora"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_njora
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_alloywhip
	name = "Triumph Kit - Alloytip Whip"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_whip
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_kaskara
	name = "Triumph Kit - Kaskara"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_kaskara
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ida
	name = "Triumph Kit - Ida"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ida
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_hwi
	name = "Triumph Kit - Hwi"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_hwi
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ngombe
	name = "Triumph Kit - Ngombe"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ngombe
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ada
	name = "Triumph Kit - Ada"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ada
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_sengese
	name = "Triumph Kit - Sengese"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_sengese
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_clericsword
	name = "Triumph Kit - Clerical Longsword"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_clericsword
	triumph_cost = 6

/datum/loadout_item/triumph_shortsatchel
	name = "Short Satchel"
	category = list("Триумфы")
	path = /obj/item/storage/backpack/rogue/satchel/short
	triumph_cost = 5

/datum/loadout_item/triumph_waterskin
	name = "Waterskin"
	category = list("Триумфы")
	path = /obj/item/reagent_containers/glass/bottle/waterskin
	triumph_cost = 5

/datum/loadout_item/triumph_messkit
	name = "Mess Kit"
	category = list("Триумфы")
	path = /obj/item/storage/gadget/messkit
	triumph_cost = 5

/datum/loadout_item/triumph_foldtable
	name = "Folding Table"
	category = list("Триумфы")
	path = /obj/item/folding_table_stored
	triumph_cost = 5

/datum/loadout_item/triumph_bedroll
	name = "Bedroll"
	category = list("Триумфы")
	path = /obj/item/bedroll
	triumph_cost = 5

/datum/loadout_item/triumph_scabbardnoble
	name = "Decorated Scabbard, Silver"
	category = list("Триумфы")
	path = /obj/item/rogueweapon/scabbard/sword/noble
	triumph_cost = 10

/datum/loadout_item/triumph_sheathnoble
	name = "Decorated Sheath, Silver"
	category = list("Триумфы")
	path = /obj/item/rogueweapon/scabbard/sheath/noble
	triumph_cost = 10

/datum/loadout_item/triumph_psycross
	name = "Golden Psycross, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/g/triumph
	triumph_cost = 11

/datum/loadout_item/triumph_zcross
	name = "Golden Zizote Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/g/triumph
	triumph_cost = 12

/datum/loadout_item/triumph_astcross
	name = "Golden Astratan Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/astrata/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_signet
	name = "Golden Signet Ring, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/ring/signet/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_gildedshirt
	name = "Gilded Dress Shirt"
	category = list("Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince
	triumph_cost = 6

/datum/loadout_item/triumph_pristinedress
	name = "Pristine Dress"
	category = list("Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/princess
	triumph_cost = 6

/datum/loadout_item/triumph_royalsleeves
	name = "Royal Sleeves"
	category = list("Триумфы")
	path = /obj/item/clothing/wrists/roguetown/royalsleeves
	triumph_cost = 6

/datum/loadout_item/triumph_goldhalfmask
	name = "Golden Halfmask, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/mask/rogue/lordmask/triumph
	triumph_cost = 10

/datum/loadout_item/triumph_goldfullmask
	name = "Golden Mask, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/mask/rogue/facemask/goldmask/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_goldfullmaskc
	name = "Crestless Golden Mask, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/mask/rogue/facemask/goldmaskc/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_weaponkit_estoc
	name = "Triumph Kit - Azurian Estoc"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_estoc
	triumph_cost = 6

// Perfumes

/datum/loadout_item/triumph_perfume_lavender
	name = "Lavender Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/lavender
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_cherry
	name = "Cherry Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/cherry
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_rose
	name = "Rose Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/rose
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_jasmine
	name = "Jasmine Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/jasmine
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_mint
	name = "Mint Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/mint
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_vanilla
	name = "Vanilla Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/vanilla
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_pear
	name = "Pear Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/pear
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_strawberry
	name = "Strawberry Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/strawberry
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_cinnamon
	name = "Cinnamon Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/cinnamon
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_frankincense
	name = "Frankincense Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/frankincense
	triumph_cost = 3

/datum/loadout_item/triumph_perfume_sandalwood
	name = "Sandalwood Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/sandalwood
	triumph_cost = 3

/datum/loadout_item/triumph_perfume_myrrh
	name = "Myrrh Perfume"
	category = list("Триумфы")
	path = /obj/item/perfume/myrrh
	triumph_cost = 3

/datum/loadout_item/triumph_fermented_crab
	name = "Fermented Crab"
	category = list("Триумфы")
	path = /obj/item/reagent_containers/glass/bottle/alchemical/fermented_crab
	triumph_cost = 5

/datum/loadout_item/triumph_lunchpouch
	name = "Pouch of Luncheons"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/pouch/triumphlunch
	triumph_cost = 8

/datum/loadout_item/triumph_lordcloak
	name = "Lordly Cloak"
	category = list("Триумфы")
	path = /obj/item/clothing/cloak/lordcloak
	triumph_cost = 10

/datum/loadout_item/triumph_ladycloak
	name = "Ladylike Cloak"
	category = list("Триумфы")
	path = /obj/item/clothing/cloak/lordcloak/ladycloak
	triumph_cost = 12

/datum/loadout_item/triumph_gdorpelring
	name = "Golden Dorpel Ring, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/ring/diamond/triumph
	triumph_cost = 16

/datum/loadout_item/triumph_metalrepairkit
	name = "Repair Kit, Metal"
	category = list("Триумфы")
	path = /obj/item/repair_kit/metal/bad
	triumph_cost = 15

/datum/loadout_item/triumph_clothrepairkit
	name = "Repair Kit, Cloth"
	category = list("Триумфы")
	path = /obj/item/repair_kit/bad
	triumph_cost = 15

/datum/loadout_item/shawl
	name = "Shawl"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/shawl

// Accessories

/datum/loadout_item/leathergloves
	name = "Leather Gloves"
	category = list("Аксессуары")
	path = /obj/item/clothing/gloves/roguetown/leather

/datum/loadout_item/shadowmask
	name = "Purple Halfmask"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/shepherd/shadowmask

/datum/loadout_item/collar/collar
	name = "Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar

/datum/loadout_item/bell_collar/collar
	name = "Bell Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/bell_collar

/datum/loadout_item/faceveil
	name = "Face Veil"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/faceveil

/datum/loadout_item/breechclothbelt
	name = "Belt with Breechcloth"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt/breechcloth
	triumph_cost = 3

/datum/loadout_item/greatplumestandalone
	name = "Helmet Decoration, Greatplume"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/clothing/head/roguetown/decoration/greatplume
	triumph_cost = 3

/datum/loadout_item/breechclothbeltalt
	name = "Black Belt with Breechcloth"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt/breechcloth/blackbelt
	triumph_cost = 3

/datum/loadout_item/blackbelt
	name = "Black Belt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/black
	triumph_cost = 3

/datum/loadout_item/darkcloak
	name = "Dark Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/darkcloak

/datum/loadout_item/crusadercloak
	name = "Desert Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/cape/crusader

/datum/loadout_item/cap
	name = "Cap"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/cap

/datum/loadout_item/tiyon
	name = "Tiyon"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/tiyon

/datum/loadout_item/longveil
	name = "Long Veil"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/longveil

/datum/loadout_item/durag
	name = "Durag"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/durag

/datum/loadout_item/chefhat
	name = "Chef's Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/chef

/datum/loadout_item/psicross/decrepit
	name = "Decrepit Psycross"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/aalloy

/datum/loadout_item/psicross/naledi
	name = "Naledian Psy-Bracelet"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/loadout_item/psicross/tooth_necklace
	name = "Tooth Necklace"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn/generic

/datum/loadout_item/wedding_band_gold
	name = "Wedding Band, Gold"
	category = "Аксессуары"
	path = /obj/item/clothing/ring/band/gold
	donatitem = TRUE

/datum/loadout_item/wedding_band_bronze
	name = "Wedding Band, Bronze"
	category = "Аксессуары"
	path = /obj/item/clothing/ring/band/bronze
	donatitem = TRUE

/datum/loadout_item/wedding_band_ancient
	name = "Wedding Band, Ancient"
	category = "Аксессуары"
	path = /obj/item/clothing/ring/band/paalloy
	donatitem = TRUE

/datum/loadout_item/triumph_satchel
	name = "Satchel"
	category = list("Разное", "Триумфы")
	path = /obj/item/storage/backpack/rogue/satchel
	triumph_cost = 7

/datum/loadout_item/triumph_satchelalt
	name = "Black Satchel"
	category = list("Разное", "Триумфы")
	path = /obj/item/storage/backpack/rogue/satchel/black
	triumph_cost = 7

/datum/loadout_item/cloth
	name = "Cloth"
	category = list("Разное", "Триумфы")
	path = /obj/item/natural/cloth
	triumph_cost = 2

/datum/loadout_item/psicross/noc/bronze
	name = "Bronze Amulet of Noc"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/noc/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/ravox/bronze
	name = "Bronze Amulet of Ravox"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/ravox/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/astrata/bronze
	name = "Bronze Amulet of Astrata"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/astrata/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/malum/bronze
	name = "Bronze Amulet of Malum"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/malum/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/inhumen
	path = null

/datum/loadout_item/psicross/inhumen/graggar/bronze
	name = "Bronze Amulet of Graggar"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/bronze
	name = "Bronze Psycross"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/inhumen/bronze
	name = "Bronze Inverted Psycross"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/bronze
	triumph_cost = 2

/datum/loadout_item/psicross/paalloy
	name = "Ancient Psycross"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/paalloy
	triumph_cost = 2

/datum/loadout_item/psicross/inhumen/paalloy
	name = "Ancient Inverted Psycross"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/paalloy
	triumph_cost = 2

/datum/loadout_item/psicross/noc/paalloy
	name = "Ancient Amulet of Noc"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/noc/paalloy
	triumph_cost = 2

/datum/loadout_item/triumph_winterdress
	name = "Winter Dress"
	category = list("Триумфы")
	path = /obj/item/clothing/suit/roguetown/armor/armordress/winterdress
	triumph_cost = 4

/datum/loadout_item/triumph_steelbelt
	name = "Belt of Steel"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/steel
	triumph_cost = 5

/datum/loadout_item/triumph_plaquesilverbelt
	name = "Belt of Plaque, Silver"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/plaquesilver
	triumph_cost = 5

/datum/loadout_item/triumph_reformpsycross
	name = "Golden Reformist Psycross, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/reform/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_noccross
	name = "Golden Noccian Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/noc/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_abyssorcross
	name = "Golden Abyssorian Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/abyssor/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_dendorcross
	name = "Golden Dendorian Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/dendor/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_necracross
	name = "Golden Necran Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/necra/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_pestracross
	name = "Golden Pestran Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/pestra/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_ravoxcross
	name = "Golden Ravoxian Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/ravox/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_malumcross
	name = "Golden Malum Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/malum/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_eoracross
	name = "Golden Eoran Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/eora/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_xylixcross
	name = "Golden Xylixian Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/xylix/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_graggarcross
	name = "Golden Graggarite Amulet, Ornate"
	category = list("Триумфы")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/g/triumph
	triumph_cost = 13

/datum/loadout_item/triumph_tassetsteelbelt
	name = "Belt of Steel, Tasseted"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/steel/tasset
	triumph_cost = 7

/datum/loadout_item/triumph_plaquegoldenbelt
	name = "Belt of Plaque, Golden"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/plaquegold
	triumph_cost = 7

/datum/loadout_item/triumph_scabbardroyal
	name = "Decorated Scabbard, Golden"
	category = list("Триумфы")
	path = /obj/item/rogueweapon/scabbard/sword/royal
	triumph_cost = 13

/datum/loadout_item/triumph_sheathroyal
	name = "Decorated Sheath, Golden"
	category = list("Триумфы")
	path = /obj/item/rogueweapon/scabbard/sheath/royal
	triumph_cost = 13

/datum/loadout_item/beltshawl
	name = "Belt Shawl"
	category = list("Аксессуары")
	path = /obj/item/storage/belt/rogue/leather/beltshawl

/datum/loadout_item/pouched_suspenders
	name = "Pouched Suspenders"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/suspenders

/datum/loadout_item/sash
	name = "Sash"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/sash

/datum/loadout_item/thorn_rosa_crown
	name = "Rosa Crown with Thorns"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/rosa/thorns

/datum/loadout_item/dyeable_crown
	name = "Gray Flower Crown"
	category = list("Головные уборы")
	path = /obj/item/flowercrown/rosa/dyecrown

/datum/loadout_item/dhoti
	name = "Dhoti"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/dhoti

/datum/loadout_item/saree
	name = "Saree"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/saree

/datum/loadout_item/furboots
	name = "Fur Boots"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/boots/furlinedboots

/datum/loadout_item/triumph_plaquegoldenbeltfancy
	name = "Belt of Plaque, Golden, Fancy"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/plaquegold/noble
	triumph_cost = 7

/datum/loadout_item/triumph_armorkit_slimmedsteel
	name = "Triumph Kit - Slimfitted Steel Armor"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_slimmedsteel
	triumph_cost = 8

/datum/loadout_item/triumph_weaponkit_classicdaggers
	name = "Triumph Kit - Classic Daggers"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_classicdaggers
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_psyswords
	name = "Triumph Kit - Slimguarded Psydonic Longsword"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_psyswords
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_clasiscbeakhelm
	name = "Triumph Kit - Valorian Beak Helmet"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_classicbeakhelm
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_classicpsymace
	name = "Triumph Kit - Classic Psydonic Handmace"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_psymace
	triumph_cost = 6

/datum/loadout_item/featherplumestandalone
	name = "Standalone Decoration, Featherplume"
	category = list("Триумфы")
	path = /obj/item/clothing/head/roguetown/decoration/featherplume
	triumph_cost = 7

/datum/loadout_item/crestplumestandalone
	name = "Standalone Decoration, Crestplume"
	category = list("Триумфы")
	path = /obj/item/clothing/head/roguetown/decoration/crestplume
	triumph_cost = 7

/datum/loadout_item/orlestandalone
	name = "Standalone Decoration, Orle"
	category = list("Триумфы")
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable
	triumph_cost = 7

/datum/loadout_item/flimsy_visor
	name = "Helmetless Visor"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/clothing/mask/rogue/facemask/steel/visor/flimsy
	triumph_cost = 4

/datum/loadout_item/furcollar
	name = "Fur Collar"
	category = list("Аксессуары")
	path = /obj/item/clothing/neck/roguetown/collar/fur

/datum/loadout_item/scoutcloak
	name = "Scout Cloak"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/scout

/datum/loadout_item/traditionaltabard
	name = "Traditional Tabard, Psydonic"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/psydontabard/white

/datum/loadout_item/fancycoattrimmed
	name = "Trimmed Fancy Coat"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/poncho/fancycoat/trimmed

/datum/loadout_item/shawlhood
	name = "Shawl (Hijab Variant)"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/roguehood/shawlhood

/datum/loadout_item/shortskirt
	name = "Short Skirt"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/skirt/short

/datum/loadout_item/silkshirt
	name = "Silk Shirt"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/shadowshirt

/datum/loadout_item/darkjacket
	name = "Dark Jacket"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/fancyjacket/triumph_padded

/datum/loadout_item/shalwarpants
	name = "Shalwar Pants"
	category = list("Одежда")
	path = /obj/item/clothing/under/roguetown/tights/shalwar

/datum/loadout_item/greendress
	name = "Light Green Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/green

/datum/loadout_item/bluedress
	name = "Light Blue Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/blue

/datum/loadout_item/taverndress
	name = "Tavern Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/tavern

/datum/loadout_item/courtesandress
	name = "Courtesan Dress"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/courtesan

/datum/loadout_item/nightgown
	name = "Nightgown"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/nightgown

/datum/loadout_item/wintercoat
	name = "Winter Coat"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/winter

/datum/loadout_item/blouse
	name = "Blouse"
	category = list("Одежда")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/blouse

/datum/loadout_item/triumph_armorkit_pleather
	name = "Triumph Kit - Padded Leather Armor"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_pleather
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_khanda
	name = "Triumph Kit - Khanda"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_khanda
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_urumi
	name = "Triumph Kit - Urumi"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_urumi
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_pata
	name = "Triumph Kit - Pata"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_pata
	triumph_cost = 12

/datum/loadout_item/triumph_thinwinterdress
	name = "Thin Winter Dress"
	category = list("Одежда", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress/triumph
	triumph_cost = 6

/datum/loadout_item/taur_plate
	name = "Tauric Plate Armor Morphing Elixir"
	category = list("Броня")
	path = /obj/item/enchantingkit/taur_armor_plate

/datum/loadout_item/taur_gambeson
	name = "Tauric Gambeson Morphing Elixir"
	category = list("Броня")
	path = /obj/item/enchantingkit/taur_armor_gambeson

/datum/loadout_item/taur_tabard
	name = "Feline Taur Tabard"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/t_tabard/taur

/datum/loadout_item/taur_t_tabard
	name = "Feline Tightened Taur Tabard"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/t_tabard/taur/tightened

/datum/loadout_item/taur_hauberk
	name = "Feline Taur Hauberk Morphing Elixir"
	category = list("Броня")
	path = /obj/item/enchantingkit/taur_armor_hauberk

/datum/loadout_item/taur_footwraps
	name = "Feline Taur Footwraps"
	category = list("Обувь")
	path = /obj/item/clothing/shoes/roguetown/felinetaur

/datum/loadout_item/donator/dragontea_hat
	name = "Greathat, Dyeable"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/duelhat/dragontea
	triumph_cost = 5

/datum/loadout_item/donator/dragontea_featherhat
	name = "Etruscan Design Hat"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/duelisthat/dragontea

/datum/loadout_item/clothloincloth
	name = "Belt with Loincloth"
	category = list("Аксессуары")
	path = /obj/item/storage/belt/rogue/leather/battleskirt/loincloth

/datum/loadout_item/carapacedmask
	name = "Ceramic Mask"
	category = list("Аксессуары")
	path = /obj/item/clothing/mask/rogue/xylixmask/ceramic

/datum/loadout_item/belthooks
	name = "Belt Hooks"
	category = list("Аксессуары")
	path = /obj/item/storage/belt/rogue/leather/belthooks

/datum/loadout_item/sash_dupatta
	name = "Sash, Dupatta"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/sash/dupatta

/datum/loadout_item/duelistscloak
	name = "Duelist's Cape"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/half/duelcape

/datum/loadout_item/furheadband
	name = "Fur Headband"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/headband/fur

/datum/loadout_item/turban
	name = "Turban"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/turban

/datum/loadout_item/duelisthat
	name = "Dashing Feathered Hat"
	category = list("Головные уборы")
	path = /obj/item/clothing/head/roguetown/duelisthat

/datum/loadout_item/card_deck_triple
	name = "Card Deck (3x Cards)"
	category = list("Разное")
	path = /obj/item/deck/playing_cards/triple

/datum/loadout_item/triumph_satcheltail
	name = "Tail Satchel"
	category = list("Разное")
	path = /obj/item/storage/backpack/rogue/satchel/tailchel

/datum/loadout_item/triumph_blackshortsatchel
	name = "Short Satchel, Black"
	category = list("Триумфы")
	path = /obj/item/storage/backpack/rogue/satchel/short/black
	triumph_cost = 5

// Clocks

/datum/loadout_item/clock_g
	name = "Gold Handclock"
	category = list("Триумфы")
	path = /obj/item/clock_capped
	triumph_cost = 5

/datum/loadout_item/clock_s
	name = "Silver Handclock"
	category = list("Триумфы")
	path = /obj/item/clock_capped/silver
	triumph_cost = 5

/datum/loadout_item/clock_br
	name = "Bronze Handclock"
	category = list("Триумфы")
	path = /obj/item/clock
	triumph_cost = 2

/datum/loadout_item/clock_i
	name = "Iron Handclock"
	category = list("Триумфы")
	path = /obj/item/clock/iron
	triumph_cost = 2

/datum/loadout_item/saigatabard
	name = "Saiga Tabard"
	category = list("Плащи")
	path = /obj/item/clothing/cloak/tabard/saiga

/datum/loadout_item/donator/universal/sabatons
	name = "Donator Kit - Foot Plates"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sabatons
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armor_gothic_ornate
	name = "Donator Kit - Gothic Fluted Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicornatecuirass
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/fregian_mage
	name = "Donator Item - Violet Silk Gown"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/steward/donator_fregian_mage
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dasfox/ranger_woadsleeve
	name = "Donator Kit - Ranger's Woadmaille Bodysleeve"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_woadsleeve
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_undersuit
	name = "Donator Kit - Ranger's Undersuit"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_undersuit
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_demigaunts
	name = "Donator Kit - Ranger's Woadwoven Demigaunts"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_demigaunts
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_schynbalds
	name = "Donator Kit - Ranger's Woadwoven Stirruped Schynbalds"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_schynbalds
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_mantle
	name = "Donator Item - Black Oak Ranger's Mantle"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/dasfox_ranger
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/boemanerds
	name = "Donator Kit - Steel Full Plate Corslet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkini_steel
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/boemanerds/iron
	name = "Donator Kit - Iron Full Plate Corslet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkini_iron
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/limeastratatabard
	name = "Donator Item - Astratan Tabard"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/limeastratatabard
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/limetabard
	name = "Donator Item - Leathery Tabard"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/limetabard
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/limeastratahelm
	name = "Donator Kit - Astratan Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/limeastratahelm
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/guidress
	name = "Donator Item - Gilded Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/cloak/poncho/guidress
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/ulqbelt
	name = "Donator Item - Potionkeeper's Belt"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/ulqbelt
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/ulqsusbelt
	name = "Donator Item - Potionkeeper's Messy Belt"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/ulqsusbelt
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_sword
	name = "Donator Kit - Dominion Sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_sword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_knife
	name = "Donator Kit - Dominion Knife"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_knife
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_greatsword
	name = "Donator Kit - Dominion Greatsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_greatsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_shotel
	name = "Donator Kit - Dominion Shotel"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_shotel
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_shield
	name = "Donator Kit - Dominion Shield"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_shield
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_cestus
	name = "Donator Kit - Dominion Cestus"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/dominion_cestus
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_white_knight_armour
	name = "Donator Kit - white-armored knight armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_armour
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_helmet
	name = "Donator Kit - white-armored knight helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_helmet
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_gloves
	name = "Donator Kit - white-armored knight gauntlets"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_gloves
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_greaves
	name = "Donator Kit - white-armored knight greaves"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_greaves
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_cape
	name = "Donator Kit - white-armored knight cape"
	category = list("Плащи", "Донат")
	path = /obj/item/enchantingkit/white_knight_cape
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator/bloakplate
	name = "Donator Kit - Woad Blessed Cuirass"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/bloakplate
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/bloakhelm
	name = "Donator Kit - Woad Blessed Barbute"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/bloakbarbute
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/easternpipe
	name = "Donator Item - Ornate Eastern Pipe"
	category = list("Разное", "Донат")
	path = /obj/item/clothing/mask/cigarette/pipe/donator_eastern
	ckeywhitelist = list("eldritchlullaby", "ryan180602", "thestripes")

/datum/loadout_item/donator/forgefiendrobe
	name = "Donator Item - Forgefiend Robes"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/cloak/forgefiend
	ckeywhitelist = list("tamaya")

/datum/loadout_item/donator/universal/forgefiendhood
	name = "Donator Item - Forgefiend Hood"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/roguehood/forgefiend

/datum/loadout_item/donator/trueterrydactyl_rapier
	name = "Donator Kit - Fatalis"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/terry_rapier
	ckeywhitelist = list("trueterrydactyl")

/datum/loadout_item/donator/norgi_leaf_cloak
	name = "Donator Item - Leafed Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/raincloak/leaf
	ckeywhitelist = list("nooriginality", "zoetheorc", "bungofungo", "koruu") // Originally made with assets from ZoeTheOrc's cloak (with their permission).

/datum/loadout_item/donator/norgi_deccrossbow
	name = "Donator Kit - Decorated Crossbow"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_deccrossbow
	ckeywhitelist = list("nooriginality")

/datum/loadout_item/donator/norgi_burgeonet
	name = "Donator Kit - Visored Burgeonet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_burgeonet
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/norgi_burgeonetdec
	name = "Donator Kit - Decorated Burgeonet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_burgeonetdec
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/norgi_radiantmask
	name = "Donator Item - Radiant Naledian Mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/lordmask/naledi/radiant
	ckeywhitelist = list("mystoganzi", "nooriginality")

/datum/loadout_item/donator/norgi_radiantmask_kit
	name = "Donator Kit - Radiant Naledian Mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_mask
	ckeywhitelist = list("nooriginality")
