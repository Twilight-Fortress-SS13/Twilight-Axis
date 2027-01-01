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
	desc = targetitem?.desc || desc || ""
	if(triumph_cost)
		if(length(desc))
			desc += " "
		desc += "<b>Стоит [triumph_cost] ТРИУМФОВ.</b>"
	if(donat_tier > 0)
		if(length(desc))
			desc += " "
		desc += "<b>Доступно для меценатов уровня: [donat_tier]</b>"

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

	if(donatitem && !donat_level)
		return "Требуется донат-статус."

	if(donat_tier > 0 && donat_level < donat_tier)
		return "Требуется уровень мецената: [donat_tier]."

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

//Miscellaneous
/datum/loadout_item/card_deck
	name = "Card Deck"
	category = "Разное"
	path = /obj/item/deck/playing_cards

/datum/loadout_item/farkle_dice
	name = "Farkle Dice Container"
	category = "Разное"
	path = /obj/item/storage/pill_bottle/dice/farkle

/datum/loadout_item/tarot_deck
	name = "Tarot Deck"
	category = "Разное"
	path = /obj/item/deck/tarot/includes_minor_arcana

/datum/loadout_item/tarot_deck_majorarcana
	name = "Tarot Deck (Major Arcana)"
	category = "Разное"
	path = /obj/item/deck/tarot

/datum/loadout_item/hankerchief
	name = "Hankerchief"
	category = "Разное"
	path = /obj/item/tablecloth/hankerchief

/datum/loadout_item/hankerchieffancy
	name = "Hankerchief, Fancy"
	category = list("Разное", "Триумфы")
	path = /obj/item/tablecloth/hankerchief/fancy
	triumph_cost = 2

/datum/loadout_item/hankerchiefpsy
	name = "Hankerchief, Psydonic"
	category = list("Разное", "Триумфы")
	path = /obj/item/tablecloth/hankerchief/psy
	triumph_cost = 2

/datum/loadout_item/hankerchiefrosa
	name = "Hankerchief, Rosa"
	category = list("Разное", "Триумфы")
	path = /obj/item/tablecloth/hankerchief/rosa
	triumph_cost = 2

/datum/loadout_item/hankerchiefazurosa
	name = "Hankerchief, Azurosa"
	category = list("Разное", "Триумфы")
	path = /obj/item/tablecloth/hankerchief/azurosa
	triumph_cost = 2

/datum/loadout_item/bibble
	name = "The Verses and Acts of the Ten"
	category = "Разное"
	path = /obj/item/book/rogue/bibble

/datum/loadout_item/bibble_psy
	name = "Psy Bible"
	category = "Разное"
	path = /obj/item/book/rogue/bibble/psy

/datum/loadout_item/custom_book
	name = "Custom Book"
	category = "Разное"
	path = /obj/item/book/rogue/loadoutbook

//TOOLS
/datum/loadout_item/paper_parasol
	name = "Paper Parasol"
	category = "Разное"
	path = /obj/item/rogueweapon/mace/parasol

/datum/loadout_item/fine_parasol
	name = "Fine Parasol"
	category = list("Разное", "Донат")
	path = /obj/item/rogueweapon/mace/parasol/noble
	donatitem = TRUE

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

//HATS

/datum/loadout_item/chaperon
	name = "Chaperon (Normal)"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/chaperon

/datum/loadout_item/chaperon/alt
	name = "Chaperon (Alt)"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/chaperon/greyscale

/datum/loadout_item/chaperon/burgherc
	name = "Noble's Chaperon"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/chaperon/noble
	donatitem = TRUE

/datum/loadout_item/shalal
	name = "Keffiyeh"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood/shalal

/datum/loadout_item/tricorn
	name = "Tricorn Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/helmet/tricorn

/datum/loadout_item/nurseveil
	name = "Nurse Veil"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/veiled

/datum/loadout_item/archercap
	name = "Archer's Cap"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/archercap

/datum/loadout_item/strawhat
	name = "Straw Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/strawhat

/datum/loadout_item/eaststrawhat
	name = "Worn rice hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/eaststrawhat

/datum/loadout_item/tw_d_horns
	name = "Horns Helmkleinod"
	category = list("Головные уборы", "Триумфы")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_horns
	triumph_cost = 20

/datum/loadout_item/tw_d_basic
	name = "Helm's Chaperon"
	category = "Головные уборы"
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
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/antlers

/datum/loadout_item/headscarf
	name = "Head Scarf"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/hscarf

/datum/loadout_item/tengai
	name = "Tengai"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/tengai

/datum/loadout_item/burgerhood
	name = "Noble Hood"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood/burgerhood

/datum/loadout_item/gasa
	name = "Gasa"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/gasa

/datum/loadout_item/torioigasa
	name = "Torioigasa"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/torioigasa

/datum/loadout_item/roningasa
	name = "Roningasa"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roningasa

/datum/loadout_item/witchhat
	name = "Witch Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/witchhat

/datum/loadout_item/bardhat
	name = "Bard Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/bardhat

/datum/loadout_item/fancyhat
	name = "Fancy Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/fancyhat

/datum/loadout_item/furhat
	name = "Fur Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/hatfur

/datum/loadout_item/smokingcap
	name = "Smoking Cap"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/smokingcap

/datum/loadout_item/headband
	name = "Headband"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/headband

/datum/loadout_item/buckled_hat
	name = "Buckled Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/puritan

/datum/loadout_item/folded_hat
	name = "Folded Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/bucklehat

/datum/loadout_item/duelist_hatc
	name = "Duelist's Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/duelhat

/datum/loadout_item/hood
	name = "Hood"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood

/datum/loadout_item/hijab
	name = "Hijab"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood/shalal/hijab

/datum/loadout_item/heavyhood
	name = "Heavy Hood"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood/shalal/heavyhood

/datum/loadout_item/nunveil
	name = "Nun Veil"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/nun

/datum/loadout_item/papakha
	name = "Papakha"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/papakha

/datum/loadout_item/rosa_crown
	name = "Rosa Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/rosa

/datum/loadout_item/salvia_crown
	name = "Salvia Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/salvia

/datum/loadout_item/matricaria_crown
	name = "Matricaria Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/matricaria

/datum/loadout_item/calendula_crown
	name = "Calendula Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/calendula

/datum/loadout_item/manabloom_crown
	name = "Manabloom Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/manabloom

/datum/loadout_item/briar_crown
	name = "Briar Thorn Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/briar

/datum/loadout_item/briarthorns
	name = "Briar Thorns"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/briarthorns

/datum/loadout_item/loudmouth_headgear
	name = "Loudmouth's Headcover"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/veiled/loudmouth
	donat_tier = 2

//CLOAKS
/datum/loadout_item/tabard
	name = "Tabard"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard

/datum/loadout_item/surcoat
	name = "Surcoat"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/stabard

/datum/loadout_item/jupon
	name = "Jupon"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat

/datum/loadout_item/bandolier
	name = "Bandolier"
	category = "Плащи"
	path = /obj/item/clothing/cloak/bandolier

/datum/loadout_item/jupon_short
	name = "Short Jupon"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat/short

/datum/loadout_item/cape
	name = "Cape"
	category = "Плащи"
	path = /obj/item/clothing/cloak/cape

/datum/loadout_item/halfcloak
	name = "Halfcloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/half

/datum/loadout_item/ridercloak
	name = "Rider Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/half/rider

/datum/loadout_item/raincloak
	name = "Rain Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/raincloak

/datum/loadout_item/furcloak
	name = "Fur Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/raincloak/furcloak

/datum/loadout_item/wickercloak
	name = "Wicker Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/wickercloak

/datum/loadout_item/direcloak
	name = "Direbear Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/darkcloak/bear

/datum/loadout_item/lightdirecloak
	name = "Light Direbear Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/darkcloak/bear/light

/datum/loadout_item/volfmantle
	name = "Volf Mantle"
	category = "Плащи"
	path = /obj/item/clothing/cloak/volfmantle

/datum/loadout_item/eastcloak2
	name = "Leather Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/eastcloak2

/datum/loadout_item/thief_cloakc
	name = "Rapscallion's Shawl"
	category = "Плащи"
	path = /obj/item/clothing/cloak/thief_cloak

/datum/loadout_item/tabardscarlet
	name = "Tabard, Scarlet"
	category = "Плащи"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardscarlet

/datum/loadout_item/shroudscarlet
	name = "Tabard Shroud, Scarlet"
	category = "Плащи"
	path = /obj/item/clothing/head/roguetown/roguehood/shroudscarlet

/datum/loadout_item/tabardblack
	name = "Tabard, Black"
	category = "Плащи"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardblack

/datum/loadout_item/shroudblack
	name = "Tabard Shroud, Black"
	category = "Плащи"
	path = /obj/item/clothing/head/roguetown/roguehood/shroudblack

/datum/loadout_item/tabardwhite
	name = "Tabard, White"
	category = "Плащи"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/tabardwhite

/datum/loadout_item/shroudwhite
	name = "Tabard's Shroud, White"
	category = "Плащи"
	path = /obj/item/clothing/head/roguetown/roguehood/shroudwhite

/datum/loadout_item/aproncook
	name = "Apron, Cooking"
	category = "Плащи"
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
	category = "Плащи"
	path = /obj/item/clothing/cloak/scaledcloak

/datum/loadout_item/sleevedtabard
	name = "Tabard, Sleeved"
	category = "Плащи"
	path = /obj/item/clothing/cloak/sleevedtabard

/datum/loadout_item/toga_dress
	name = "Toga, Dress"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/toga/dress

/datum/loadout_item/gronncoat
	name = "Snowcloak"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/snowcoat
	triumph_cost = 2

/datum/loadout_item/gronndress
	name = "Snowdress"
	category = list("Плащи", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/snowdress
	triumph_cost = 2

//SHOES
/datum/loadout_item/leatherboots
	name = "Leather Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots/leather

/datum/loadout_item/classicsandals
	name = "Classical Sandals"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/sandals/toga

/datum/loadout_item/darkboots
	name = "Dark Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots

/datum/loadout_item/babouche
	name = "Babouche"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/shalal

/datum/loadout_item/nobleboots
	name = "Noble Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots/nobleboot

/datum/loadout_item/sandals
	name = "Sandals"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/sandals

/datum/loadout_item/shortboots
	name = "Short Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/shortboots

/datum/loadout_item/gladsandals
	name = "Gladiatorial Sandals"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/gladiator

/datum/loadout_item/ridingboots
	name = "Riding Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/ridingboots

/datum/loadout_item/ankletscloth
	name = "Cloth Anklets"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots/clothlinedanklets

/datum/loadout_item/ankletsfur
	name = "Fur Anklets"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots/furlinedanklets

/datum/loadout_item/silkanklets
	name = "Silk Anklets"
	category = list("Обувь", "Триумфы")
	path = /obj/item/clothing/shoes/roguetown/anklets
	triumph_cost = 4

/datum/loadout_item/rumaclanshoes
	name = "Raised Sandals"
	path = /obj/item/clothing/shoes/roguetown/armor/rumaclan/shitty
	category = "Обувь"

//SHIRTS
/datum/loadout_item/longcoat
	name = "Longcoat"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/armor/longcoat

/datum/loadout_item/slit_dress
	name = "Slitted dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/slit

/datum/loadout_item/robe
	name = "Robe"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/robe

/datum/loadout_item/phys_robe
	name = "Physicker's Robe"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/phys

/datum/loadout_item/feld_robe
	name = "Feldsher's Robe"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/feld

/datum/loadout_item/formalsilks
	name = "Formal Silks"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/puritan

/datum/loadout_item/longshirt
	name = "Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/black

/datum/loadout_item/shortshirt
	name = "Short-sleeved Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/shortshirt

/datum/loadout_item/sailorshirt
	name = "Striped Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/sailor

/datum/loadout_item/sailorjacket
	name = "Leather Jacket"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/armor/leather/vest/sailor

/datum/loadout_item/priestrobe
	name = "Undervestments"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/priest

/datum/loadout_item/silkbra
	name = "Giltsilk Bra"
	category = list("Одежда", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/silkbra
	triumph_cost = 4

/datum/loadout_item/desertbra
	name = "Desert Bra"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/desertbra

/datum/loadout_item/kimono2
	name = "Long Sleeved Kimono"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/kimono2

/datum/loadout_item/haori
	name = "Haori"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/haori

/datum/loadout_item/yoroihitatare
	name = "Yoroihitatare"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/yoroihitatare

/datum/loadout_item/kamishimo
	name = "Kamishimo"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/kamishimo

/datum/loadout_item/kazengun_jacket
	name = "Kazengun Jacket"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/kazengun_jacket

/datum/loadout_item/deserthood
	name = "Desert Hood"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/deserthood

/datum/loadout_item/bandithood
	name = "Bandit Hood"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/menacing/bandit

/datum/loadout_item/desertskirt
	name = "Desert Skirt"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/skirt/desert

/datum/loadout_item/explorerhat
	name = "Explorer Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/explorerhat

/datum/loadout_item/explorervest
	name = "Explorer Vest"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/explorer

/datum/loadout_item/fancycoat
	name = "Fancy Coat"
	category = "Одежда"
	path = /obj/item/clothing/cloak/poncho/fancycoat

/datum/loadout_item/explorerpants
	name = "Explorer Pants"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/explorerpants

/datum/loadout_item/formaltrousers
	name = "Formal Trousers"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/tights/formalfancy
	donatitem = TRUE

/datum/loadout_item/bottomtunic
	name = "Low-cut Tunic"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/lowcut

/datum/loadout_item/tunic
	name = "Tunic"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic

/datum/loadout_item/stripedtunic
	name = "Striped Tunic"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/armor/workervest

/datum/loadout_item/dress
	name = "Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen

/datum/loadout_item/bardress
	name = "Bar Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress

/datum/loadout_item/chemise
	name = "Chemise"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress

/datum/loadout_item/sexydress
	name = "Sexy Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/sexy

/datum/loadout_item/straplessdress
	name = "Strapless Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/strapless

/datum/loadout_item/straplessdress/alt
	name = "Strapless Dress, alt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gen/strapless/alt

/datum/loadout_item/gown
	name = "Spring Gown"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown

/datum/loadout_item/gown/summer
	name = "Summer Gown"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/summergown

/datum/loadout_item/gown/fall
	name = "Fall Gown"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/fallgown

/datum/loadout_item/gown/winter
	name = "Winter Gown"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/gown/wintergown

/datum/loadout_item/gown/silkydress
	name = "Silky Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkydress

/datum/loadout_item/noblecoat
	name = "Fancy Coat"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/noblecoat

/datum/loadout_item/leathervest
	name = "Leather Vest"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/armor/leather/vest

/datum/loadout_item/nun_habit
	name = "Nun Habit"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/nun

/datum/loadout_item/eastshirt1
	name = "Black Foreign Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1

/datum/loadout_item/formalskirt
	name = "Knee-High Skirt"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/skirt/formal

/datum/loadout_item/eastshirt2
	name = "White Foreign Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2

/datum/loadout_item/baredrobe
	name = "Bared Robe"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/bared

/datum/loadout_item/velvetdress
	name = "Velvet Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/velvetdress
	donatitem = TRUE

/datum/loadout_item/nobledress
	name = "Noble's Pinafore"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/nobledress
	donatitem = TRUE

/datum/loadout_item/formalshirt
	name = "formal shirt"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal
	donatitem = TRUE

/datum/loadout_item/fancymaiddress
	name = "Valorian Maid Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/maidfancy
	donatitem = TRUE

/datum/loadout_item/wedding_dress
	name = "Wedding Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/weddingdress
	donatitem = TRUE

/datum/loadout_item/maiddress
	name = "Maid Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/maid
	donatitem = TRUE

//PANTS
/datum/loadout_item/tights
	name = "Cloth Tights"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/black

/datum/loadout_item/hosen
	name = "Cloth Hosen"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/hose

/datum/loadout_item/leathertights
	name = "Leather Tights"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/trou/leathertights

/datum/loadout_item/hakama
	name = "Hakama Pants"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/trou/leather/hakama

/datum/loadout_item/trou
	name = "Work Trousers"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/trou

/datum/loadout_item/belt_trousers
	name = "Belt-Buckled Trousers"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/trou/beltpants

/datum/loadout_item/leathertrou
	name = "Leather Trousers"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/trou/leather

/datum/loadout_item/leathershorts
	name = "Leather Shorts"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/shorts

/datum/loadout_item/sailorpants
	name = "Seafaring Pants"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/sailor

/datum/loadout_item/skirt
	name = "Skirt"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/skirt

//ACCESSORIES
/datum/loadout_item/wrappings
	name = "Handwraps"
	category = "Аксессуары"
	path = /obj/item/clothing/wrists/roguetown/wrappings

/datum/loadout_item/allwrappings
	name = "Cloth Wrappings"
	category = "Аксессуары"
	path = /obj/item/clothing/wrists/roguetown/allwrappings

/datum/loadout_item/loincloth
	name = "Loincloth"
	category = "Аксессуары"
	path = /obj/item/clothing/under/roguetown/loincloth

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

/datum/loadout_item/spectacles
	name = "Spectacles"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles

/datum/loadout_item/thinspectacles
	name = "Thin Spectacles"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/spectacles/thin

/datum/loadout_item/fingerless
	name = "Fingerless Gloves"
	category = "Аксессуары"
	path = /obj/item/clothing/gloves/roguetown/fingerless

/datum/loadout_item/bandages
	name = "Bandages, Gloves"
	category = "Аксессуары"
	path = /obj/item/clothing/gloves/roguetown/bandages

/datum/loadout_item/silkbelt
	name = "Giltsilk Belt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/silkbelt
	triumph_cost = 5

/datum/loadout_item/ragmask
	name = "Rag Mask"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/ragmask

/datum/loadout_item/halfmask
	name = "Halfmask"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/shepherd

/datum/loadout_item/dendormask
	name = "Briar Mask"
	category = "Аксессуары"
	path = /obj/item/clothing/head/roguetown/dendormask

/datum/loadout_item/tutorialbook
	name = "A Tutorialeer's Handbook"
	category = "Аксессуары"
	path = /obj/item/recipe_book/survival

/datum/loadout_item/ball
	name = "Ball"
	category = "Аксессуары"
	path = /obj/item/ball

/datum/loadout_item/eorahood
	name = "Opera Mask - Eoran Hood"
	category = list("Аксессуары", "Донат")
	donatitem = TRUE
	path = /obj/item/clothing/head/roguetown/roguehood/eorahood

/datum/loadout_item/silkmask
	name = "Giltsilk Mask"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/clothing/mask/rogue/silkmask
	triumph_cost = 4

/datum/loadout_item/duelmaskc
	name = "Duelist's Mask"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/duelmask

/datum/loadout_item/pipe
	name = "Pipe"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/cigarette/pipe

/datum/loadout_item/pipewestman
	name = "Westman Pipe"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/cigarette/pipe/westman

/datum/loadout_item/feather
	name = "Feather"
	category = "Аксессуары"
	path = /obj/item/natural/feather

/datum/loadout_item/collar
	name = "Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/leather

/datum/loadout_item/forlon_collar
	name = "Light Forlorn Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/forlorn

/datum/loadout_item/catbell_collar
	name = "Catbell Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/bell/catbell

/datum/loadout_item/bell_collar
	name = "Cowbell Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/bell/cowbell

/datum/loadout_item/cursed_collar
	name = "Cursed Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/gorget/cursed_collar

/datum/loadout_item/rope_leash
	name = "Rope Leash"
	category = "Аксессуары"
	path = /obj/item/leash

/datum/loadout_item/leather_leash
	name = "Leather Leash"
	category = "Аксессуары"
	path = /obj/item/leash/leather

/datum/loadout_item/chain_leash
	name = "Chain Leash"
	category = "Аксессуары"
	path = /obj/item/leash/chain

/datum/loadout_item/cloth_blindfold
	name = "Cloth Blindfold"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/blindfold

/datum/loadout_item/fake_blindfold
	name = "Fake Blindfold"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/blindfold/fake

/datum/loadout_item/bases
	name = "Cloth military skirt"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt
	triumph_cost = 3

/datum/loadout_item/fauldedbelt
	name = "Belt with faulds"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/storage/belt/rogue/leather/battleskirt/faulds
	triumph_cost = 3

/datum/loadout_item/doublebelt
	name = "Paired belts"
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
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross

/datum/loadout_item/psicross/reform
	name = "Reformist Psydonian Cross"
	path = /obj/item/clothing/neck/roguetown/psicross/reform

/datum/loadout_item/psicross/astrata
	name = "Amulet of Astrata"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/astrata

/datum/loadout_item/psicross/noc
	name = "Amulet of Noc"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/noc

/datum/loadout_item/psicross/abyssor
	name = "Amulet of Abyssor"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/abyssor

/datum/loadout_item/psicross/xylix
	name = "Amulet of Xylix"
	path = /obj/item/clothing/neck/roguetown/psicross/xylix

/datum/loadout_item/psicross/dendor
	name = "Amulet of Dendor"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/dendor

/datum/loadout_item/psicross/necra
	name = "Amulet of Necra"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/necra

/datum/loadout_item/psicross/pestra
	name = "Amulet of Pestra"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/pestra

/datum/loadout_item/psicross/ravox
	name = "Amulet of Ravox"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/ravox

/datum/loadout_item/psicross/malum
	name = "Amulet of Malum"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/malum

/datum/loadout_item/psicross/eora
	name = "Amulet of Eora"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/eora

/datum/loadout_item/psicross/undivided
	name = "Amulet of Ten"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/undivided

/datum/loadout_item/psicross/zizo
	name = "Decrepit Zcross"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy

/datum/loadout_item/zcross_iron
	name = "Iron Zcross"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/iron

/datum/loadout_item/psicross/matthios
	name = "Amulet of Matthios"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios

/datum/loadout_item/psicross/graggar
	name = "Amulet of Graggar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar

/datum/loadout_item/psicross/baotha
	name = "Amulet of Baotha"
	category = "Аксессуары"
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
	name = "silver wedding band"
	category = "Аксессуары"
	path = /obj/item/clothing/ring/band

/datum/loadout_item/jesterhatc
	name = "Jester's Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/jester

/datum/loadout_item/jestertunickc
	name = "Jester's Tunick"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/jester

/datum/loadout_item/jestershoess
	name = "Jester's Shoes"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/jester

/datum/loadout_item/cotehardie
	name = "Fitted Coat"
	category = "Одежда"
	path = /obj/item/clothing/cloak/cotehardie

//CAPARISONS

/datum/loadout_item/caparison
	name = "Caparison"
	category = "Разное"
	path = /obj/item/caparison

/datum/loadout_item/caparison/psy
	name = "Psydonite Caparison"
	category = list("Разное", "Донат")
	path = /obj/item/caparison/psy
	donatitem = TRUE

/datum/loadout_item/caparison/astrata
	name = "Astratan Caparison"
	category = list("Разное", "Донат")
	path = /obj/item/caparison/astrata
	donatitem = TRUE

/datum/loadout_item/caparison/eora
	name = "Eoran Caparison"
	category = list("Разное", "Донат")
	path = /obj/item/caparison/eora
	donatitem = TRUE

/datum/loadout_item/caparison/fogbeast
	name = "Fogbeast Caparison"
	category = list("Разное", "Донат")
	path = /obj/item/caparison/fogbeast
	donatitem = TRUE

//////////////////
//  TRIUMPHS !  //
//////////////////

//Everything in this section costs TRI. Very rudimentary, but it should help us gradually realign some sense of value to this otherwise-neglected system.
//When it comes to equipment, avoid adding anything that an Adventurer - or non-combative Noble - couldn't spawn with, or otherwise acquire within the first dae of the week.
//If adding more items, ensure they're a Triumph-exclusive child. If they can be smelted down, reduce the sum to one ingot. If they can be sold, blacklist it from the Stockpile.

// -3 TRI Minisection.
// Nearly all characters can comfortably earn +3-5 TRI per week, assuming they sleep ever-so-often.

/datum/loadout_item/triumph_knife
	name = "Laborer's Knife"
	path = /obj/item/rogueweapon/huntingknife/throwingknife/triumph
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_necklace
	name = "Golden Necklace, Ornate"
	path = /obj/item/clothing/neck/roguetown/ornateamulet/noble/triumph
	category = list("Триумфы")
	triumph_cost = 7

/datum/loadout_item/triumph_ring
	name = "Golden Ring, Ornate"
	path = /obj/item/clothing/ring/gold/triumph
	category = list("Триумфы")
	triumph_cost = 7

/datum/loadout_item/triumph_circlet
	name = "Golden Circlet, Ornate"
	path = /obj/item/clothing/head/roguetown/circlet/triumph
	category = list("Триумфы")
	triumph_cost = 7

/datum/loadout_item/triumph_weaponkit_fancymace
	name = "Triumph Kit - Rungu-Shishpar Mace - Required: Iron Mace, an Iron Warhammer, a Steel Mace, a Steel Warhammer, or a Silver Mace"
	path = /obj/item/enchantingkit/triumph_weaponkit_fancymace
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_krisdagger
	name = "Triumph Kit - Kris - Required: Bauernwehr, a Combat Knife, an Iron Dagger, or a Steel Dagger"
	path = /obj/item/enchantingkit/triumph_weaponkit_kris
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_njoradagger
	name = "Triumph Kit - Njora - Required: Steel Dagger, an Iron Dagger, a Hunting Knife, or a Combat Knife"
	path = /obj/item/enchantingkit/triumph_weaponkit_njora
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_alloywhip
	name = "Triumph Kit - Alloytip Whip - Required: Bronze Whip, a Whip, or a Silver Whip"
	path = /obj/item/enchantingkit/triumph_weaponkit_whip
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_kaskara
	name = "Triumph Kit - Kaskara - Required: Iron Arming Sword, a Steel Arming Sword, or a Rapier"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_kaskara
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ida
	name = "Triumph Kit - Ida - Required: Iron Shortsword or a Steel Shortsword"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ida
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_hwi
	name = "Triumph Kit - Hwi - Required: Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_hwi
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ngombe
	name = "Triumph Kit - Ngombe - Required: Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ngombe
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_ada
	name = "Triumph Kit - Ada - Required: Iron Sabre, a Steel Sabre, a Falx, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ada
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_sengese
	name = "Triumph Kit - Sengese - Required: Iron Sabre, a Steel Sabre, a Falx, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_sengese
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_clericsword
	name = "Triumph Kit - Clerical Longsword - Required: Long Sword"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_clericsword
	category = list("Триумфы")
	triumph_cost = 6

// -5 TRI Minisection.

/datum/loadout_item/triumph_shortsatchel
	name = "Short Satchel"
	path = /obj/item/storage/backpack/rogue/satchel/short
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_waterskin
	name = "Waterskin"
	path = /obj/item/reagent_containers/glass/bottle/waterskin
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_messkit
	name = "Mess Kit"
	path = /obj/item/storage/gadget/messkit
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_foldtable
	name = "Folding Table"
	path = /obj/item/folding_table_stored
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_bedroll
	name = "Bedroll"
	path = /obj/item/bedroll
	category = list("Триумфы")
	triumph_cost = 5

/datum/loadout_item/triumph_scabbardnoble
	name = "Decorated Scabbard, Silver"
	path = /obj/item/rogueweapon/scabbard/sword/noble
	category = list("Триумфы")
	triumph_cost = 10

/datum/loadout_item/triumph_sheathnoble
	name = "Decorated Sheath, Silver"
	path = /obj/item/rogueweapon/scabbard/sheath/noble
	category = list("Триумфы")
	triumph_cost = 10

/datum/loadout_item/triumph_psycross
	name = "Golden Psycross, Ornate"
	path = /obj/item/clothing/neck/roguetown/psicross/g/triumph
	category = list("Триумфы")
	triumph_cost = 11

/datum/loadout_item/triumph_zcross
	name = "Golden Zizote Amulet, Ornate"
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/g/triumph
	category = list("Триумфы")
	triumph_cost = 12

/datum/loadout_item/triumph_astcross
	name = "Golden Astratan Amulet, Ornate"
	path = /obj/item/clothing/neck/roguetown/psicross/astrata/g/triumph
	category = list("Триумфы")
	triumph_cost = 13

/datum/loadout_item/triumph_signet
	name = "Golden Signet Ring, Ornate"
	path = /obj/item/clothing/ring/signet/triumph
	category = list("Триумфы")
	triumph_cost = 13

/datum/loadout_item/triumph_gildedshirt
	name = "Gilded Dress Shirt"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_pristinedress
	name = "Pristine Dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/princess
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_royalsleeves
	name = "Royal Sleeves"
	path = /obj/item/clothing/wrists/roguetown/royalsleeves
	category = list("Триумфы")
	triumph_cost = 6

/datum/loadout_item/triumph_goldhalfmask
	name = "Golden Halfmask, Ornate"
	path = /obj/item/clothing/mask/rogue/lordmask/triumph
	category = list("Триумфы")
	triumph_cost = 10

/datum/loadout_item/triumph_goldfullmask
	name = "Golden Mask, Ornate"
	path = /obj/item/clothing/mask/rogue/facemask/goldmask/triumph
	category = list("Триумфы")
	triumph_cost = 13

/datum/loadout_item/triumph_goldfullmaskc
	name = "Crestless Golden Mask, Ornate"
	path = /obj/item/clothing/mask/rogue/facemask/goldmaskc/triumph
	category = list("Триумфы")
	triumph_cost = 13

/datum/loadout_item/triumph_weaponkit_estoc
	name = "Triumph Kit - Azurian Estoc - Required: Estoc or Stecher"
	path = /obj/item/enchantingkit/triumph_weaponkit_estoc
	category = list("Триумфы")
	triumph_cost = 6

//////////////////
//  PERFUMES !  //
//////////////////

/datum/loadout_item/triumph_perfume_lavender
	name = "Lavender Perfume"
	path = /obj/item/perfume/lavender
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_cherry
	name = "Cherry Perfume"
	path = /obj/item/perfume/cherry
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_rose
	name = "Rose Perfume"
	path = /obj/item/perfume/rose
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_jasmine
	name = "Jasmine Perfume"
	path = /obj/item/perfume/jasmine
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_mint
	name = "Mint Perfume"
	path = /obj/item/perfume/mint
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_vanilla
	name = "Vanilla Perfume"
	path = /obj/item/perfume/vanilla
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_pear
	name = "Pear Perfume"
	path = /obj/item/perfume/pear
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_strawberry
	name = "Strawberry Perfume"
	path = /obj/item/perfume/strawberry
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_cinnamon
	name = "Cinnamon Perfume"
	path = /obj/item/perfume/cinnamon
	category = list("Триумфы")
	triumph_cost = 2

/datum/loadout_item/triumph_perfume_frankincense
	name = "Frankincense Perfume"
	path = /obj/item/perfume/frankincense
	category = list("Триумфы")
	triumph_cost = 3

/datum/loadout_item/triumph_perfume_sandalwood
	name = "Sandalwood Perfume"
	path = /obj/item/perfume/sandalwood
	category = list("Триумфы")
	triumph_cost = 3

/datum/loadout_item/triumph_perfume_myrrh
	name = "Myrrh Perfume"
	path = /obj/item/perfume/myrrh
	category = list("Триумфы")
	triumph_cost = 3

/datum/loadout_item/triumph_fermented_crab
	name = "Fermented Crab"
	path = /obj/item/reagent_containers/glass/bottle/alchemical/fermented_crab
	category = list("Триумфы")
	triumph_cost = 5

// -7 TRI Minisection.
/*
/datum/loadout_item/triumph_buttpack
	name = "Belted Satchel"
	path = /obj/item/storage/backpack/rogue/satchel/beltpack
	category = list("Триумфы")
	triumph_cost = 7
*/
/datum/loadout_item/triumph_lunchpouch
	name = "Pouch of Luncheons"
	path = /obj/item/storage/belt/rogue/pouch/triumphlunch
	category = list("Триумфы")
	triumph_cost = 8

/* /datum/loadout_item/triumph_grenzhat
	name = "Grenzelhoftian Beret"
	path = /obj/item/clothing/head/roguetown/grenzelhofthat/triumph
	category = list("Триумфы")
	triumph_cost = 7 */

/datum/loadout_item/triumph_lordcloak
	name = "Lordly Cloak"
	path = /obj/item/clothing/cloak/lordcloak
	category = list("Триумфы")
	triumph_cost = 10

/datum/loadout_item/triumph_ladycloak
	name = "Ladylike Cloak"
	path = /obj/item/clothing/cloak/lordcloak/ladycloak
	category = list("Триумфы")
	triumph_cost = 12

/datum/loadout_item/triumph_gdorpelring
	name = "Golden Dorpel Ring, Ornate"
	path = /obj/item/clothing/ring/diamond/triumph
	category = list("Триумфы")
	triumph_cost = 16


/datum/loadout_item/triumph_metalrepairkit
	name = "Repair Kit, Metal"
	path = /obj/item/repair_kit/metal/bad
	category = list("Триумфы")
	triumph_cost = 15

/datum/loadout_item/triumph_clothrepairkit
	name = "Repair Kit, Cloth"
	path = /obj/item/repair_kit/bad
	category = list("Триумфы")
	triumph_cost = 15

/datum/loadout_item/triumph_armorkit_valorianiron
	name = "Donator Kit - Valorian Iron Armor - Required: Iron Breastplate, Iron Halfplate or Iron Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_iron
	donatitem = TRUE

/datum/loadout_item/triumph_weaponkit_classicleathers
	name = "Donator Kit - Classic Leather Armor - Required: Leather Coat, Leather Armor or Hardened Leather Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_classicleather
	donatitem = TRUE

/datum/loadout_item/triumph_weaponkit_classicironbreastplate
	name = "Donator Kit - Aged Iron Breastplate - Required: Iron Breastplate"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_classiciron
	donatitem = TRUE

/datum/loadout_item/triumph_transmutekit_armorkinis
	name = "Donator Kit - Armorkinis - Required: Hide Armor, Leather Armor, Studded Leather Armor, Haubergeon or Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_transmutekit_armorkinis
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator_armored_shorts
	name = "Donator Kit - Armored Shorts - Required: Hardened Leather Trousers or Steel Chain Chausses"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_armored_shorts
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/triumph_armorkit_valoriansteelhelm
	name = "Donator Kit - Valorian Steel Helmet - Required: Steel Sallet, Steel Visored Sallet, Steel Kettlehelm or Steel Knight's Armet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_oldhelmets
	donatitem = TRUE

/datum/loadout_item/triumph_armorkit_valorianironhelm
	name = "Donator Kit - Valorian Iron Helmet - Required: Iron Sallet, Iron Visored Sallet, Iron Kettlehelm or Iron Knight's Armet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_ironoldhelmets
	donatitem = TRUE

/datum/loadout_item/triumph_armorkit_agedskullcap
	name = "Donator Kit - Aged Skull Cap - Required: Skull Cap"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_agedskullcap
	donatitem = TRUE

/datum/loadout_item/triumph_shoulderguardstandalone
	name = "Standalone Decoration, Shoulderguard"
	category = list("Броня", "Донат")
	path = /obj/item/clothing/cloak/tabard/stabard/donator_shoulderguard
	donatitem = TRUE

//Donator Section
//All these items are stored in the donator_fluff.dm in the azure modular folder for simplicity.
//All should be subtypes of existing weapons/clothes/armor/gear, whatever, to avoid balance issues I guess. Idk, I'm not your boss.

// Энчант киты
/datum/loadout_item/donator_plex
	name = "Donator Kit - Rapier di Aliseo - Required: Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/plexiant
	donatitem = TRUE

/datum/loadout_item/donator_sru
	name = "Donator Kit - Emerald Dress - Required: Dress(No Small Races)"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/srusu
	donatitem = TRUE

/datum/loadout_item/donator_strudel
	name = "Donator Kit - Grenzelhoftian Mage Vest - Required: Robe(No Small Races)"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/strudel1
	donatitem = TRUE

/datum/loadout_item/donator_strudel2
	name = "Donator Kit - Xylixian Fasching Leotard - Required: Xylixian Cloak(Only woman, no small races)"
	category = list("Плащи", "Донат")
	path = /obj/item/enchantingkit/strudel2
	donatitem = TRUE

/datum/loadout_item/donator_bat
	name = "Donator Kit - Handcarved Harp - Required: Harp"
	category = list("Разное", "Донат")
	path = /obj/item/enchantingkit/bat
	donatitem = TRUE

/datum/loadout_item/donator_mansa
	name = "Donator Kit - Wortträger - Required: Estoc"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/ryebread
	donatitem = TRUE

/datum/loadout_item/donator_rebel
	name = "Donator Kit - Gilded Sallet - Required: Visored Sallet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/rebel
	donatitem = TRUE

/datum/loadout_item/donator_bigfoot
	name = "Donator Kit - Gilded Knight Helm - Required: Knight Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/bigfoot
	donatitem = TRUE

/datum/loadout_item/donator_ravoxhelm_oldrw
	name = "Donator Kit - Plumed Ravox Helmet - Required: Heavy Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/ravoxhelm_oldrw
	donatitem = TRUE

/datum/loadout_item/donator_necranhelm_oldrw
	name = "Donator Kit - Hooded Necra Helmet - Required: Heavy Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/necranhelm_oldrw
	donatitem = TRUE

/datum/loadout_item/donator_eoran_helm
	name = "Donator Kit - Flower Eora Helmet - Required: Heavy Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/eoran_helm_resprite
	donatitem = TRUE

/datum/loadout_item/donator_astratanhelm_oldrw
	name = "Donator Kit - Plumed Astrata Helmet - Required: Heavy Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/astratanhelm_oldrw
	donatitem = TRUE

/datum/loadout_item/donator_dakken
	name = "Donator Kit - Armoured Avantyne Barbute - Required: Armet or Hounskull Bascinet"
	path = /obj/item/enchantingkit/dakken_zizhelm
	category = list("Броня", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_strudel3
	name = "Donator Kit - Etruscan Design Cloak - Required: Poncho (No Small Races)"
	category = list("Плащи", "Донат")
	path = /obj/item/enchantingkit/strudel3_etruscan
	donatitem = TRUE

/datum/loadout_item/donator_strudel3_fellowshippe
	name = "Donator Kit - Experimental Azurian Fellowshippe Staff - Required: Mage Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/strudel3
	donatitem = TRUE

/datum/loadout_item/donator/ollanius_sword
	name = "Donator Kit - Azurosa-Wrapped Sword - Required: Simple Sword, Sabre, Short Sword or Messer "
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/ollanius
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/spaz_helm
	name = "Donator Kit - Hound-Nosed Bascinet - Required: Armet, Hounskull Or Barbute"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/spaz_helm
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/shoulderguardstandalone
	name = "Donator Kit - Standalone Decoration, Shoulderguard"
	category = list("Броня", "Донат")
	path = /obj/item/clothing/cloak/tabard/stabard/donator_shoulderguard
	donatitem = TRUE

/datum/loadout_item/donator/universal/armor_triheartfelt
	name = "Donator Kit - Kit, Azurian Plate Armor - Required: Any Full Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triheartfelt
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_strudel4
	name = "Donator Kit - Form-fitting Padded Gambeson - Required: Padded Gambeson (Only Woman, No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/strudel4
	donatitem = TRUE

/datum/loadout_item/donator_bigfoot_axe
	name = "Donator Kit - Gilded GreatAxe - Required: Steel Greataxe"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/bigfoot_axe
	donatitem = TRUE

/datum/loadout_item/donator/aisurapier
	name = "Donator Kit - Crystalline Rapier - Required: Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/aisuwand
	donatitem = TRUE

/datum/loadout_item/donator/regnum
	name = "Donator Kit - Regnum - Required: Longsword Or Judgement"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/regnum
	donatitem = TRUE

/datum/loadout_item/donator/aeternum
	name = "Donator Kit - Aeternum - Required: Greatsword, Claymore, Or Zweihander"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/aeternum
	donatitem = TRUE

/datum/loadout_item/donator/darling
	name = "Donator Kit - Darling - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/darling
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/sumquoderis
	name = "Donator Kit - Sum Quod Eris - Required: Executioners sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/sumquoderis
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/euthanasia
	name = "Donator Kit - Euthanasia - Required: Dagger or Seax"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/euthanasia
	donatitem = TRUE


/*
/datum/loadout_item/donator_zydrasiconocrown
	name = "Donator Kit - Iconoclast Crown - Required: Barred Helmet(Only men, no small races)"
	path = /obj/item/enchantingkit/zydrasiconocrown
	category = list("Броня", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_zydrasiconopauldrons
	name = "Donator Kit - Iconoclast Pauldrons - Required: Lightweight Brigandine(Only men, no small races)"
	path = /obj/item/enchantingkit/zydrasiconopauldrons
	category = list("Броня", "Донат")
	donatitem = TRUE
*/

/datum/loadout_item/donator_eiren4
	name = "Donator Kit - Darkwood's Embrace"
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/eiren
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_eiren5
	name = "Donator Kit - Glintstone Longsword - Required: Longsword"
	path = /obj/item/enchantingkit/weapon/eiren_m
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_silver_kukri
	name = "Donator Kit - Psydonic Leachwhacker - Required: Psydonic Dagger"
	path = /obj/item/enchantingkit/weapon/koruu_kukri_silver
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_longsword
	name = "Donator Kit - Excaliber - Required: Longsword"
	path = /obj/item/enchantingkit/weapon/koruu_longsword
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_etrusc
	name = "Donator Kit - Colada - Required: Longsword Or Judgement"
	path = /obj/item/enchantingkit/weapon/koruu_etrusca
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_judgement
	name = "Donator Kit - A Durthurian Tale - Required: Longsword"
	path = /obj/item/enchantingkit/weapon/koruu_judgement
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_eiren6
	name = "Donator Kit - Stygian Longsword - Required: Longsword"
	path = /obj/item/enchantingkit/weapon/eirensword
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/gdhatsirdon
	name = "Donator Kit - Gravedigger's Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/duelhat/pretzel
	donatitem = TRUE

/datum/loadout_item/donator/porcelainmask
	name = "Donator Item - Porcelain Mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/iamcrystalclear
	donatitem = TRUE

/datum/loadout_item/donator_zydrashauberk
	name = "Donator Kit - Mailled Cuirass - Required: Iron Plate-and-Maille"
	path = /obj/item/enchantingkit/zydrashauberk
	category = list("Броня", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_zydrasgreataxe
	name = "Donator Kit - Bourreau - Required: Greataxe"
	path = /obj/item/enchantingkit/zydrasgreataxe
	category = list("Оружие", "Донат")
	donatitem = TRUE

/*
/datum/loadout_item/donator_zydrasiconosash
	name = "Donator Kit - Iconoclast Sash - Required: Hauberk(Only men, no small races)"
	path = /obj/item/enchantingkit/zydrasiconosash
	category = list("Броня", "Донат")
	donatitem = TRUE
*/
/datum/loadout_item/donator_zydras
	name = "Donator Kit - Padded silky dress - Required: Silky Dress(No Small Races)"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/zydras
	donatitem = TRUE

/datum/loadout_item/donator_eiren
	name = "Donator Kit - Regret - Required: Any Zweihander"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/eiren
	donatitem = TRUE

/datum/loadout_item/donator_eiren2
	name = "Donator Kit - Lunae - Required: Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/eirensabre
	donatitem = TRUE

/datum/loadout_item/donator_eiren3
	name = "Donator Kit - Cinis - Required: Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/eirensabre2
	donatitem = TRUE

/datum/loadout_item/donator_waff
	name = "Donator Kit - Weeper Lathe - Required: Kriegmesser or Greatsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/waff
	donatitem = TRUE

/datum/loadout_item/donator_xenolalia
	name = "Donator Kit - Xenolalia - Required: Flamberge"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/wafflamberge
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_inverserun
	name = "Donator Kit - Votive Thorns - Required: Any Zweihander"
	path = /obj/item/enchantingkit/weapon/inverserun
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_zoe
	name = "Donator Kit - Shroud of the Undermaiden - Required: Direbear Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/enchantingkit/zoe
	donatitem = TRUE

/datum/loadout_item/donator/magi1138
	name = "Donator Kit - Stolen Xylix Cloak"
	path = /obj/item/clothing/cloak/magi1138
	category = list("Плащи", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/magi1138/specs
	name = "Donator Kit - Modified Nocshade Lens-pair"
	path = /obj/item/clothing/mask/rogue/spectacles/magi1138
	category = list("Одежда", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_zoe_shovel
	name = "Donator Kit - Silence - Required: Shovel"
	path = /obj/item/enchantingkit/zoe_shovel
	category = list("Разное", "Донат")
	donatitem = TRUE

/datum/loadout_item/donat_scabbardroyal
	name = "Donator Kit - Decorated Scabbard, Golden"
	path = /obj/item/rogueweapon/scabbard/sword/royal/donat
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donat_sheathroyal
	name = "Donator Kit - Decorated Sheath, Golden"
	path = /obj/item/rogueweapon/scabbard/sheath/royal/donat
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donat_gildedshirt
	name = "Gilded Dress Shirt"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donat_pristinedress
	name = "Pristine Dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal/princess
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_willmbrink
	name = "Royal Gown"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_willmbrink/sleeves
	name = "Donator Item - Royal Sleeves"
	path = /obj/item/clothing/wrists/roguetown/royalsleeves
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator/willmbrink/padded_dress
	name = "Donator Item - Padded Dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/willmbrink
	category = list("Одежда", "Донат")
	donatitem = TRUE

/datum/loadout_item/donat_ornatesilkdress
	name = "Donator Item - Ornate Silk Dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/steward
	category = list("Одежда", "Донат")
	donat_tier = 2

/datum/loadout_item/donator_dasfox
	name = "Donator Kit - Archaic Ceremonial Valkyrhelm - Required: Armet"
	path = /obj/item/enchantingkit/dasfox_helm
	category = list("Броня", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_dasfox/cuirass
	name = "Donator Kit - Archaic Ceremonial Cuirass - Required: Fluted Cuirass(No Small Races)"
	path = /obj/item/enchantingkit/dasfox_cuirass
	category = list("Броня", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_dasfox/lance
	name = "Donator Kit - Decorated Lance - Required: Lance"
	path = /obj/item/enchantingkit/dasfox_lance
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donat_armorkit
	name = "Donator Kit - 'Valorian Steel Armor' - Required: Steel Cuirass, Steel Halfplate, Steel Plate Armor or Fluted Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit
	donatitem = TRUE

/datum/loadout_item/donat_weaponkittri
	name = "Donator Kit - 'Valorian Longsword' - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/triumph_weaponkit_tri
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitwide
	name = "Donator Kit - 'Wideguard Longsword' - Required: Longsword or Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/triumph_weaponkit_wide
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitrock
	name = "Donator Kit - 'Rockhillian Longsword' - Required: Broadsword or Executioner Sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_rock
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitsword
	name = "Donator Kit - 'Valorian Sword' - Required: Iron Arming Sword, an Iron Dueling Sword, or a Maciejowski"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_sword
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitgreatval
	name = "Donator Kit - 'Valorian Greatsword' - Required: Greatsword, a Claymore, or a Flamberge"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_greatval
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitsabre
	name = "Donator Kit - 'Sabreguard Longsword' - Required: Longsword or Kriegmesser"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/triumph_weaponkit_sabre
	donatitem = TRUE

/datum/loadout_item/donat_weaponkitpsy
	name = "Donator Kit - 'Psycrucifix Longsword' - Required: Psydonic or default longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/triumph_weaponkit_psy
	donatitem = TRUE
/*
/datum/loadout_item/donator_nerocavalier
	name = "Donator Kit - Blacksteel Longsword - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/noire_flsword
	donatitem = TRUE
*/
/datum/loadout_item/donator/nero_sword
	name = "Donator Kit - Sylvan Longsword - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/nero_lsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/nero_dagger
	name = "Donator Kit - Sylvan Dagger - Required: Dagger"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/nero_dagger
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/nero_sabre
	name = "Donator Kit - Sylvan Sabre - Required: Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/nero_sabre
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/des_gaebolg
	name = "Donator Kit - Gae Bolg - Required: Spear, Partizan, Halberd, Glaive Or Eagle's Beak"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/des_gaebolg
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/sakuyzo
	name = "Donator Kit - Hævatein - Required: Kriegmesser"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/sakuyzo
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/arra_amdir
	name = "Donator Kit - Amdir - Required: Greataxe"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/arra_amdir
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_dasfox/periapt
	name = "Donator Item - Defiled Astratan Periapt"
	path = /obj/item/clothing/neck/roguetown/psicross/astrata/dasfox
	category = list("Аксессуары", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_ryan
	name = "Donator Item - Western Estates Caparison"
	path = /obj/item/caparison/ryan
	category = list("Разное", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_estoc
	name = "Donator Kit - Azurian Estoc - Required: Estoc Or Stecher"
	path = /obj/item/enchantingkit/triumph_weaponkit_estoc
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_fancymace
	name = "Donator Kit - Rungu-Shishpar Mace - Required: Iron Mace, an Iron Warhammer, a Steel Mace, a Steel Warhammer, or a Silver Mace"
	path = /obj/item/enchantingkit/triumph_weaponkit_fancymace
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_krisdagger
	name = "Donator Kit - Kris - Required: Bauernwehr, a Combat Knife, an Iron Dagger, or a Steel Dagger"
	path = /obj/item/enchantingkit/triumph_weaponkit_kris
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_njoradagger
	name = "Donator Kit - Njora - Required: Steel Dagger, an Iron Dagger, a Hunting Knife, or a Combat Knife"
	path = /obj/item/enchantingkit/triumph_weaponkit_njora
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_alloywhip
	name = "Donator Kit - Alloytip Whip - Required: Bronze Whip, a Whip, or a Silver Whip"
	path = /obj/item/enchantingkit/triumph_weaponkit_whip
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_kaskara
	name = "Donator Kit - Kaskara - Required: Iron Arming Sword, a Steel Arming Sword, or a Rapier"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_kaskara
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_ida
	name = "Donator Kit - Ida - Required: Iron Shortsword or a Steel Shortsword"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ida
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_hwi
	name = "Donator Kit - Hwi - Required: Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_hwi
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_ngombe
	name = "Donator Kit - Ngombe - Required: Iron Hunting Sword, an Iron Dueling Messer, a Steel Messer, a Steel Hunting Sword, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ngombe
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_ada
	name = "Donator Kit - Ada - Required: Iron Sabre, a Steel Sabre, a Falx, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_ada
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkit_sengese
	name = "Donator Kit - Sengese - Required: Iron Sabre, a Steel Sabre, a Falx, or a Falchion"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_sengese
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_drow_armorkit
	name = "Donator Kit - Drowcraft Armor - Required: Hardened Leather Armor, Studded Leather Armor, Lightweight Brigandine, Cuirass or Scalemail"
	path = /obj/item/enchantingkit/triumph_armorkit_drow
	category = list("Броня", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_ryan/psy_helm
	name = "Donator Kit - Unorthodoxist Psydonite Helm - Required: Psydonic Helmet(Armet,Barbute,Bucket Helmet or Sallet)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/ryan_psyhelm
	donatitem = TRUE

/datum/loadout_item/donator_kumie
	name = "Donator Kit - Aristocratic Boots - Required: Heavy Leather Boots or Noble Boots"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/kumie_boots
	donatitem = TRUE

/datum/loadout_item/donator_kumie2
	name = "Donator Kit - Aristocratic Gloves - Required: Fingerless Leather Gloves or Heavy Leather Gloves"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/kumie_gloves
	donatitem = TRUE

/datum/loadout_item/donator_kumie3
	name = "Donator Kit - Aristocratic Shirt - Required: Gambeson or Padded Gambeson(No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/kumie_shirt
	donatitem = TRUE

/datum/loadout_item/donator/universal/armor_gothic_psydonic
	name = "Donator Kit - Gothic Psydonic Cuirass - Required: Psydonic Cuirass"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicpsydoniccuirass
	donatitem = TRUE

/datum/loadout_item/donator_kumie4
	name = "Donator Kit - Aristocratic Coat - Required: Hardened Leather Coat or Lightweight Brigandine(No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/kumie_coat
	donatitem = TRUE

/datum/loadout_item/donator_hammerhold_robe
	name = "Donator Kit - Hammerhold Robe - Required: Gambeson or Padded Gambeson(No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hammerhold_robe
	donatitem = TRUE

/datum/loadout_item/donator_hammerhold_coat
	name = "Donator Kit - Hammerhold Mage Coat - Required: Hardened Leather Coat(No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hammerhold_coat
	donatitem = TRUE

/datum/loadout_item/donator_jagerrifle
	name = "Donator Kit - Jägerbüchse - Required: Arquebus"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/jagerrifle
	donatitem = TRUE

/datum/loadout_item/donator_stinketh_shashka
	name = "Donator Kit - Fencer's Shashka - Required: Szöréndnížine Sabre Or Aavnic Shashka"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/stinketh_shashka
	donatitem = TRUE

/datum/loadout_item/donator_stinketh_pike
	name = "Donator Kit - Kindness of Ravens Standard - Required: Banner Of Szöréndnížina"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/stinketh_pike
	donatitem = TRUE

/datum/loadout_item/donator_koruu_glaive
	name = "Donator Kit - Sixty Five Yils - Required: Glaive Or Naginata"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/koruu_glaive
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_drd_lsword
	name = "Donator Kit - Ornate Longsword - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/drd_lsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_weaponkitaxe
	name = "Donator Kit - Valorian Axe - Required: Iron Axe or an Iron Hatchet"
	path = /obj/item/enchantingkit/triumph_weaponkit_axe
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkitaxealt
	name = "Donator Kit - Doubleheaded Axe - Required: Iron Axe, Bronze Axe, Steel Axe, Battle Axe, Silver War Axe or a Psydonic War Axe."
	path = /obj/item/enchantingkit/triumph_weaponkit_axedouble
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkitwodao
	name = "Donator Kit - Wodao - Required: Sabre"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_wodao
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator/aticius_fls
	name = "Donator Kit - For Love's Sake - Required: Longsword"
	path = /obj/item/enchantingkit/aticius_fls
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_athena_solace
	name = "Donator Kit - Solace - Required: Rapier"
	path = /obj/item/enchantingkit/weapon/athena_solace
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_weaponkitdadao
	name = "Donator Kit - Dadao - Required: Iron Hunting Sword, Iron Dueling Messer, Steel Messer, Steel Hunting Sword Or Falx"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_dadao
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkitgdadao
	name = "Donator Kit - Greatdadao - Required: Kriegmesser or Rhomphaia"
	path = /obj/item/enchantingkit/weapon/triumph_weaponkit_gdadao
	category = list("Оружие", "Донат")
	donatitem = TRUE

/datum/loadout_item/donator_weaponkitdakkenalloybsword
	name = "Donator Kit - Avantyne-Threaded Sword - Required: Longsword"
	path = /obj/item/enchantingkit/dakken_alloybsword
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_eoranspike
	name = "Donator Kit - Eoran Spike - Required: Steel Dagger"
	path = /obj/item/enchantingkit/shudderfly_dagger
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/sci_flamesword
	name = "Donator Kit - Flametongue - Required: Shamshir"
	path = /obj/item/enchantingkit/sci_flame
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/sci_sandsword
	name = "Donator Kit - Sandlash - Required: Shamshir"
	path = /obj/item/enchantingkit/sci_sand
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dark_delight
	name = "Donator Kit - Dark Delight - Required: Ssangsudo or Longsword"
	path = /obj/item/enchantingkit/weapon/nicksonessang
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

// Разное
/datum/loadout_item/donat
	name = "Музыкальная коробка"
	category = list("Разное", "Донат")
	path = /obj/item/dmusicbox
	donatitem = TRUE

/datum/loadout_item/donat/lute
	name = "Музыкальный инструмент: Лютня"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/lute
	donatitem = TRUE

/datum/loadout_item/donat/accord
	name = "Музыкальный инструмент: Аккордеон"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/accord
	donatitem = TRUE

/datum/loadout_item/donat/guitar
	name = "Музыкальный инструмент: Гитара"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/guitar
	donatitem = TRUE

/datum/loadout_item/donat/harp
	name = "Музыкальный инструмент: Арфа"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/harp
	donatitem = TRUE

/datum/loadout_item/donat/flute
	name = "Музыкальный инструмент: Флейта"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/flute
	donatitem = TRUE

/datum/loadout_item/donat/drum
	name = "Музыкальный инструмент: Барабан"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/drum
	donatitem = TRUE

/datum/loadout_item/donat/shamisen
	name = "Музыкальный инструмент: Сямисэн"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/shamisen
	donatitem = TRUE

/datum/loadout_item/donat/vocals
	name = "Музыкальный инструмент: Талисман Вокалиста"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/vocals
	donatitem = TRUE

/datum/loadout_item/donat/viola
	name = "Музыкальный инструмент: Виола"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/viola
	donatitem = TRUE

/datum/loadout_item/donat/beer
	name = "Пиво"
	category = list("Разное", "Донат")
	path = /obj/item/reagent_containers/glass/bottle/rogue/beer/blackgoat
	donatitem = TRUE

/datum/loadout_item/donat/wine
	name = "Вино"
	category = list("Разное", "Донат")
	path = /obj/item/reagent_containers/glass/bottle/rogue/wine
	donatitem = TRUE

// Одежда для донатеров

/datum/loadout_item/stargazer
	name = "Мантия звездочета"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/noc/stargazer
	donatitem = TRUE

/datum/loadout_item/donator_maesune
	name = "Donator Item - Mercantile Union's Garb"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/maesune
	donatitem = TRUE

/datum/loadout_item/donator_funky
	name = "Trimmed down padded dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/funkydress
	donatitem = TRUE

/datum/loadout_item/donat/corset
	name = "Корсет"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/armor/corset
	donatitem = TRUE

/datum/loadout_item/donat/elven_suit
	name = "Эльфийский костюм"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_elven
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_shirt
	name = "Хаммерхолдская рубашка"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_dress
	name = "Хаммерхолдское платье"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress
	donatitem = TRUE

/datum/loadout_item/donat/elven_coat
	name = "Эльфийское пальто"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_elven/coat
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_coat
	name = "Боярское пальто"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/coat
	donatitem = TRUE

/datum/loadout_item/donat/elven_coat_alt
	name = "Эльфийское меховое пальто"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_elven/coat/alt
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_furcoat
	name = "Одеяние хаммерхолдского мага"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/furcoat
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_robe
	name = "Роба хаммерхолдского мага"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/twilight_hammerhold/dress/robe
	donatitem = TRUE

/datum/loadout_item/donat/shirt_formal
	name = "Строгая рубашка"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/formal
	donatitem = TRUE

/datum/loadout_item/donat/tights_shorts
	name = "Строгие короткие штаны"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/tights/shorts
	donatitem = TRUE

/datum/loadout_item/donat/tights_fancy
	name = "Строгие штаны"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/tights/formalfancy
	donatitem = TRUE

/datum/loadout_item/donat/maid_dress_fancy
	name = "Платье горничной (новое)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/maidfancy
	donatitem = TRUE

/datum/loadout_item/donat/maid_servant
	name = "Servant Gown"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/maidservant
	donatitem = TRUE

/datum/loadout_item/donat/maid_dress
	name = "Платье горничной"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/maid
	donatitem = TRUE

/datum/loadout_item/donat/nun_dress
	name = "Роба монашки (только для женщин)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/nunTA
	donatitem = TRUE

/datum/loadout_item/donat/kimono
	name = "Кимоно (только для женщин)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/kimono
	donatitem = TRUE

/datum/loadout_item/slitteddress
	name = "Slitted dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/slit
	donatitem = TRUE

// Табарды и плащи

/datum/loadout_item/donat/matron
	name = "Плащ матроны"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/matron
	donatitem = TRUE

/datum/loadout_item/donator/wyrd_cloak
	name = "Wyrd Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/wyrd_cloak
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donat/capeblkknight
	name = "Кровавая мантия"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/cape/blkknight
	donatitem = TRUE

/datum/loadout_item/donator/longest_night
	name = "Donator Item - Longest Night Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/longest_night
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donat/snowcloak
	name = "Снежный плащ"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/forrestercloak/snow
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/undivided
	name = "Табард Десяти"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/undivided
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/undivided/alt
	name = "Плащ Десяти"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/undivided
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/astrata
	name = "Табард Астраты"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/astrata
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/astrata
	name = "Табард-плащ Астраты"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/astratan
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/noc
	name = "Табард-плащ Нок"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/noc
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/dendor
	name = "Табард Дендора"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/dendor
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/pestra
	name = "Табард-плащ Пестры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/pestra
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/pestra
	name = "Табард-плащ Пестры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/pestran
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/malum
	name = "Табард Малума"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/malum
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/malum
	name = "Табард-плащ Малума"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/malumite
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/abyssor
	name = "Табард Абиссора"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/abyssor
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/abyssor
	name = "Табард-плащ Абиссора"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/abyssorite
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/ravox
	name = "Табард Равокса"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/ravox
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/ravox
	name = "Табард-плащ Равокса"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/ravox
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/xilyx
	name = "Табард Ксайликса"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/xylix
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/xilyx
	name = "Табард-плащ Ксайликса"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/xylixian
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/eora
	name = "Табард Эоры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/eora
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/eora/resprite
	name = "Табард-плащ Эоры (респрайт)"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/eoran/alt
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/eora
	name = "Табард-плащ Эоры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/eoran
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/necra
	name = "Табард Некры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/necra
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/necra
	name = "Табард-плащ Некры"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/necran
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/tabard/crusader/psydon
	name = "Табард Псайдона"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/devotee/psydon
	donatitem = TRUE

/datum/loadout_item/donat/tabard/templar/psydon
	name = "Табард-плащ Псайдона"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/psydontabard
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/poncho
	name = "Пончо"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/poncho
	donatitem = TRUE

/datum/loadout_item/donat/hammerholdcape
	name = "Хаммерхолдская накидка"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/twilight_cape
	donatitem = TRUE

/datum/loadout_item/donat/elvencloak
	name = "Эльфийский плащ"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/twilight_elven
	donatitem = TRUE

/datum/loadout_item/donat/elvencloak_short
	name = "Короткий эльфийский плащ"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/twilight_elven/short
	donatitem = TRUE

/datum/loadout_item/donat/maid_apron
	name = "Фартук горничной"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/apron/waist/maid
	donatitem = TRUE

/datum/loadout_item/donat/maid_apron_fancy
	name = "Фартук горничной (новый)"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/apron/waist/fancymaid
	donatitem = TRUE

/datum/loadout_item/donat/elven_burka
	name = "Эльфийская бурка"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/twilight_elven_hat

/datum/loadout_item/donat/cloak_twilight_desert
	name = "Зибантийская накидка"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/twilight_desert
	donatitem = TRUE

/datum/loadout_item/donat/cloak_etrusco
	name = "Этруский плащ"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/duelcape
	donatitem = TRUE

/datum/loadout_item/donat/cloak_jinbaori
	name = "Jinbaori"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/kazengun
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_vakiova
	name = "Donator Item - Gravetender Coat"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/vaki_gravetender
	donatitem = TRUE
	donat_tier = 2

// Маски

/datum/loadout_item/naledimask
	name = "Маска Наледи"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/lordmask/naledi/decorated

/datum/loadout_item/donat/eoramask
	name = "Эоранская маска"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/eoramask
	donatitem = TRUE

/datum/loadout_item/donat/xylixmask
	name = "Ксайликситская маска"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/xylixmask
	donatitem = TRUE

/datum/loadout_item/weatheredmask
	name = "Weathered Xylixian Mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/xylixmask/weathered
	donatitem = TRUE

/datum/loadout_item/donat/eyepatchfake
	name = "Повязка на правый глаз (ненастоящая)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/eyepatch/fake
	donatitem = TRUE

/datum/loadout_item/donat/eyepatchfakeleft
	name = "Повязка на левый глаз (ненастоящая)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/eyepatch/left/fake
	donatitem = TRUE

/datum/loadout_item/owlmask
	name = "Совиная маска"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/owlmask
	donatitem = TRUE

/datum/loadout_item/onimask
	name = "Oni mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/yoruku_oni
	donatitem = TRUE

/datum/loadout_item/kitsunemask
	name = "Kitsune mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/mask/rogue/yoruku_kitsune
	donatitem = TRUE

/datum/loadout_item/brassbeak
	name = "Donator Kit - Brass Beak Mask - Required: Head Physician's Mask Or Plague Mask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/lmwevil_brassbeak
	donatitem = TRUE

// Шляпы

/datum/loadout_item/stargazerhood
	name = "Капюшон звездочета"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/roguehood/stargazer
	donatitem = TRUE

/datum/loadout_item/donat/grenzelhofthat_decorated
	name = "Грензельхофтская шляпа (без брони, декоративная)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/grenzelhofthat/decorated
	donatitem = TRUE

/datum/loadout_item/donat/wizhat
	name = "Шляпа мага (синяя)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat
	donatitem = TRUE

/datum/loadout_item/donat/wizhatred
	name = "Шляпа мага (красная)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat/red
	donatitem = TRUE

/datum/loadout_item/donat/wizhatyellow
	name = "Шляпа мага (желтая)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat/yellow
	donatitem = TRUE

/datum/loadout_item/donat/wizhatgreen
	name = "Шляпа мага (зеленая)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat/green
	donatitem = TRUE

/datum/loadout_item/donat/wizhatblack
	name = "Шляпа мага (черная)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat/black
	donatitem = TRUE

/datum/loadout_item/donat/maid_headdress
	name = "Чепчик горничной"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/maidhead
	donatitem = TRUE

/datum/loadout_item/donat/maidband
	name = "Чепчик горничной (новый)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/maidband
	donatitem = TRUE

/datum/loadout_item/donat/kokoshnik
	name = "Кокошник"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/twilight_hammerhold_hat
	donatitem = TRUE

/datum/loadout_item/donat/hammerhold_hat
	name = "Хаммерхолдская шляпа"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/twilight_hammerhold_hat/peasant
	donatitem = TRUE

/datum/loadout_item/donat/nun_hood
	name = "Капюшон монашки"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/nunTA
	donatitem = TRUE

/datum/loadout_item/donat/flowers_crown_eora
	name = "Корона из цветов Эоры"
	category = list("Головные уборы", "Донат")
	path = /obj/item/flowercrown/rosa/resprite
	donatitem = TRUE

/datum/loadout_item/donat/etrusca_hat
	name = "Этруская шляпа"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/duelhat/etrusca
	donatitem = TRUE

/datum/loadout_item/donat/grenzberet
	name = "Grenzelhoftian Beret"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/grenzelhofthat/triumph
	donatitem = TRUE

/datum/loadout_item/tw_d_horns_donat
	name = "Horns Helmkleinod (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_horns
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_castle_red_donat
	name = "Castle Helmkleinod (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_castle_red
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_graggar_donat
	name = "Bloodied Star Helmkleinod (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_graggar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_efreet_donat
	name = "Afreet Helmkleinod (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_efreet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_feathers_donat
	name = "Feathers Accessory (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_feathers
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_oathtaker_donat
	name = "Oathtaker Symbol (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_oathtaker
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_windmill_donat
	name = "Windmill Helmkleinod (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_windmill
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_swan_donat
	name = "Swan on Lake (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_swan
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/tw_d_dragon_red_donat
	name = "Dragon's Dread (Донат - Т2)"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/onhelm/tw_d_dragon_red
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_koruu
	name = "Donator Kit - Well-Worn Bamboo Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/mentorhat/koruu
	donatitem = TRUE

/datum/loadout_item/donator_eekasqueak
	name = "Saffira encrusted tiara"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/circlet/saffiratiara
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/ketrai
	name = "Octopus hat"
	path = /obj/item/clothing/head/roguetown/octopus
	category = list("Головные уборы", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/shawl
	name = "Shawl"
	path = /obj/item/clothing/head/roguetown/shawl
	category = "Головные уборы"

/* /datum/loadout_item/maidband
	name = "Maid Headdress"
	path = /obj/item/clothing/head/roguetown/maidhead
	category = list("Головные уборы", "Донат")
	donatitem = TRUE */

/* /datum/loadout_item/maidbandfancy
	name = "Valorian Maid Headband"
	path = /obj/item/clothing/head/roguetown/maidband
	category = list("Головные уборы", "Донат")
	donatitem = TRUE */

// Обувь

/datum/loadout_item/hammerhold_shoes
	name = "Хаммерхолдская обувка"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/hammerhold_shoes
	donatitem = TRUE

/datum/loadout_item/hammerhold_boots
	name = "Хаммерхолдские сапоги"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/boots/hammerhold_boots
	donatitem = TRUE

/datum/loadout_item/etruscan_boots
	name = "Donator Kit - Этруские ботфорты - Required: Heavy Leather Boots (Only Woman)"
	category = list("Обувь", "Донат")
	path = /obj/item/enchantingkit/etruscan_boots
	donatitem = TRUE

// Аксессуары

/datum/loadout_item/donat/hammerhold_sash
	name = "Хаммерхолдский кушак"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/hammerhold_sash
	donatitem = TRUE

/datum/loadout_item/donat/suspenders
	name = "Подтяжки"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/suspenders
	donatitem = TRUE

/datum/loadout_item/woolencollar
	name = "Woolen Collar"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/neck/roguetown/collar/woolen
	donatitem = TRUE

/datum/loadout_item/chess
	name = "Набор с шахматами, шашками и нардами"
	category = list("Разное", "Донат")
	path = /obj/item/chessboard_folded
	donat_tier = 2
	donatitem = TRUE

/datum/loadout_item/donat/loveamulet
	name = "Амулет Слез Любви"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/neck/roguetown/loveamulet
	donatitem = TRUE

/datum/loadout_item/donat/scarf
	name = "Шарф"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/cloak/twilight_scarf
	donatitem = TRUE

/datum/loadout_item/donat/matthios_moneta
	name = "Амулет из проколотой монеты"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/moneta
	donatitem = TRUE
	ckeywhitelist = list("imony", "uedhighcommand")

// Aria Mrix Start

/datum/loadout_item/aria_bikini
	name = "Aria bikini"
	category = list("Донат")
	path = /obj/item/clothing/suit/roguetown/armor/gambeson/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_pants
	name = "Aria pants"
	category = list("Донат")
	path = /obj/item/clothing/under/roguetown/trou/leather/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_wrists
	name = "Aria wrists"
	category = list("Донат")
	path = /obj/item/clothing/wrists/roguetown/bracers/cloth/monk/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_necklace
	name = "Aria necklace"
	category = list("Донат")
	path = /obj/item/clothing/mask/rogue/facemask/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_gloves
	name = "Aria bondaged gloves"
	category = list("Донат")
	path = /obj/item/clothing/gloves/roguetown/bandages/pugilist/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_belt
	name = "Aria belt"
	category = list("Донат")
	path = /obj/item/storage/belt/rogue/leather/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

/datum/loadout_item/aria_bondage
	name = "Aria feet bondage"
	category = list("Донат")
	path = /obj/item/clothing/shoes/roguetown/boots/leather/aria
	donatitem = TRUE
	ckeywhitelist = list("mrix")

// Aria Mrix End

/datum/loadout_item/donat_sheathnoble
	name = "Decorated Sheath, Silver"
	category = list("Оружие", "Донат")
	path = /obj/item/rogueweapon/scabbard/sheath/noble
	donatitem = TRUE

/datum/loadout_item/donat_scabbardnoble
	name = "Decorated Scabbard, Silver"
	category = list("Оружие", "Донат")
	path = /obj/item/rogueweapon/scabbard/sword/noble
	donatitem = TRUE

/datum/loadout_item/donator_maesune_shield
	name = "Donator Kit - Silver Shield - Required: Kite Shield"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/maesune_shield
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_her_verdict
	name = "Donator Kit - Her Verdict - Required: Kriegmesser or Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/herverdict
	donatitem = TRUE
	donat_tier = 2
	donat_ignore = list("uedhighcommand","imony")

/datum/loadout_item/donator_maesune_sabre
	name = "Donator Kit - Decorated Sabre - Required: Falchion, Longsword, Sword, Silver Sword Or Kriegmesser"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/maesune_sabre
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_koruu_kukri
	name = "Donator Kit - Leachwhacker - Required: Any Dagger"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/koruu_kukri
	donatitem = TRUE

/datum/loadout_item/donator_koruu_kukri_warden
	name = "Donator Kit - Warden Leachwhacker - Required: Warden's Seax or Any Dagger"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/koruu_kukri/warden
	donatitem = TRUE

// Sanguine Set

/datum/loadout_item/sanguine_heels
	name = "Sanguine Heels"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/courtphysician/female
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_vest
	name = "Sanguine Vest"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/courtphysician
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_blouse
	name = "Sanguine Blouse"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/courtphysician/female
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_hat
	name = "Sanguine Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/courtphysician
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_cap
	name = "Sanguine Cap"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/courtphysician/female
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_gloves
	name = "Sanguine Gloves"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/gloves/roguetown/courtphysician
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_sleeves
	name = "Sanguine Sleeves"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/gloves/roguetown/courtphysician/female
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_trousers
	name = "Sanguine Trousers"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/trou/leather/courtphysician
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_skirt
	name = "Sanguine Skirt"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/skirt/courtphysician
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/sanguine_shoes
	name = "Sanguine Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/courtphysician
	donatitem = TRUE
	donat_tier = 2

// Sanguine Kits

/datum/loadout_item/donator_sanguine_vest
	name = "Donator Kit - Sanguine Vest - Required: Gambeson or Padded Gambeson"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sanguine_vest
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_sanguine_heels
	name = "Donator Kit - Sanguine Heels - Required: Heavy Leather Boots"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sanguine_heels
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_sanguine_trousers
	name = "Donator Kit - Sanguine Trousers - Required: Hardened Leather Trousers or Fencing Breeches"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sanguine_trousers
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_sanguine_jacket
	name = "Donator Kit - Sanguine Jacket - Required: Hardened Leather Jacket or Fencing Jacket"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sanguine_jacket
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_sanguine_coat
	name = "Donator Kit - Sanguine Coat - Required: Hardened Leather Coat"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sanguine_coat
	donatitem = TRUE
	donat_tier = 2

// Sanguine Kits End

// Nightmare Kit Start

/datum/loadout_item/donator_nightmare_armet
	name = "Donator Kit - Nightmare Tears Helmet - Required: Armet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nightmare_armet
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

/datum/loadout_item/donator_nightmare_scales
	name = "Donator Kit - Nightmare Tears Scales - Required: Scalemail (Only Woman, No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nightmare_scales
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

/datum/loadout_item/donator_nightmare_gauntlets
	name = "Donator Kit - Nightmare Tears Gauntlets - Required: Plate Gauntlets (Only Woman, No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nightmare_gauntlets
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

/datum/loadout_item/donator_nightmare_chausses
	name = "Donator Kit - Nightmare Tears Chausses - Required: Steel Chain Chausses (Only Woman, No Small Races)"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nightmare_chausses
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

/datum/loadout_item/donator_nightmare_boots
	name = "Donator Kit - Nightmare Tears Boots - Required: Steel Boots"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nightmare_boots
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

/datum/loadout_item/donator_nightmare_crown
	name = "Donator Kit - Nightmare Tears Crown"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/nightmare_crown
	donatitem = TRUE
	ckeywhitelist = list("wrvxth", "murken4ik")

// Nightmare Kit End

// COMMANDANT SET START

/datum/loadout_item/donator_commandant_helmet
	name = "Donator Kit - Commandant's Helmet - Required: Heavy Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/commandant_helmet
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_cloak
	name = "Donator Kit - Commandant's Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/commandant
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_coat
	name = "Donator Kit - Commandant's Coat - Required: Hardened Leather Coat/Lightweight Brigandine"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/commandant_coat
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_belt
	name = "Donator Kit - Officer's Belt"
	category = list("Одежда", "Донат")
	path = /obj/item/storage/belt/rogue/leather/twilight_holsterbelt/commandant
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_pistol
	name = "Donator Kit - Elegant Pistol - Required: Arquebus Pistol"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/commandant_pistol
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_blade
	name = "Donator Kit - Commandant's Blade - Required: Rapier or Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/commandant_blade
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/donator_commandant_cane
	name = "Donator Kit - Commandant's Cane - Required: Any Sword Scabbard"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/commandant_cane
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

// COMMANDANT SET END

// HUSSAR SET START

/datum/loadout_item/hussar_donator_fur_cap
	name = "Donator Item - Fur Hussar Cap"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/duelhat/hussar_cap
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_riding_jacket
	name = "Donator Item - Hussar Riding Jacket"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/hussar_riding_jacket
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_protective_coat
	name = "Donator Kit - Hussar Protective Coat - Required: Hardened Leather Coat"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hussar_protective_coat
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_shirt
	name = "Donator Kit - Hussar Shirt - Required: Gambeson or Padded Gambeson"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/hussar_shirt
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_sash
	name = "Donator Item - Hussar Sash"
	category = list("Одежда", "Донат")
	path = /obj/item/storage/belt/rogue/leather/twilight_holsterbelt/hussar
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_breeches
	name = "Donator Kit - Hussar Breeches - Required: Brigandine Chausses or Hardened Leather Trousers"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hussar_breeches
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_boots
	name = "Donator Item - Hussar Cavalry Boots"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/boots/leather/hussar
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_pistol
	name = "Donator Kit - Hussar Pistol - Required: Arquebus Pistol"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/hussar_pistol
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_sabre
	name = "Donator Kit - Hussar Officer's Sabre - Required: Longsword or Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/hussar_sabre
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/hussar_donator_scabbard
	name = "Donator Item - Hussar Officer's Scabbard"
	category = list("Оружие", "Донат")
	path = /obj/item/rogueweapon/scabbard/sword/hussar
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

// HUSSAR SET END

// Etruscan vol.3 Kit Start

/datum/loadout_item/etrhat
	name = "Wanderer's hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/duelhat/etrhat
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrdress
	name = "Low-cut dress - (only female, no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/etrdress
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrdress2
	name = "Embroidered dress - (only female, no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/etrdress2
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrshirt
	name = "Low-cut shirt - (only female, no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/etrshirt
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrdoublet
	name = "Wanderer's doublet - (only male, no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/etrdoublet
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrjacket
	name = "Wanderer's jacket - (no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/armor/leather/etrjacket
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/etrbootsm
	name = "Wanderer's boots - (only male, no small races)"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/boots/leather/etrbootsm
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donat/etrcape
	name = "Wanderer's cape - (no small races)"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/etrcape
	donatitem = TRUE
	donat_tier = 1


/datum/loadout_item/wicker
	name = "Wicker Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/wickercloak
	donatitem = TRUE

/datum/loadout_item/donat/etrpants
	name = "Wanderer's pants - (no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/trou/leather/etrpants/donat
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donat/etrpants_enchantingkit
	name = "Donator Kit - Wanderer's pants - Required: Leather Trousers, Splinted Chausses Or Brigandine Chausses (no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/etrpants
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/etrdress3
	name = "Strapless gown - (only female, no small races)"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/etrdress3
	donatitem = TRUE
	donat_tier = 1
// Etruscan vol.3 Kit End

//Tiara - Sprites made by G9ose and BolloTea
/datum/loadout_item/donat/tiara
	name = "Golden Tiara, Ornate"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/tiara
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/bobby
	name = "Donator Kit - Holy Astratan Bascinet - Required: Pigface Bascinet"
	path = /obj/item/enchantingkit/bobby_helm
	category = list("Броня", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/leathergloves
	name = "Leather Gloves"
	category = "Аксессуары"
	path = /obj/item/clothing/gloves/roguetown/leather

/datum/loadout_item/shadowmask
	name = "Purple Halfmask"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/shepherd/shadowmask

/datum/loadout_item/collar/collar
	name = "Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar

/datum/loadout_item/bell_collar/collar
	name = "Bell Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/bell_collar

/datum/loadout_item/faceveil
	name = "Face Veil"
	category = "Аксессуары"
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
	category = "Плащи"
	path = /obj/item/clothing/cloak/darkcloak

/datum/loadout_item/crusadercloak
	name = "Desert Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/cape/crusader

/datum/loadout_item/toga
	name = "Toga"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/toga

/datum/loadout_item/cloakgoldenorder
	name = "Cloak, Golden Order"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/cape/puritan/gold
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/cloaksilverorder
	name = "Cloak, Silver Order"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/cape/puritan/silver
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/azurosa
	name = "Donator Item - Azurosa Flower"
	category = list("Разное", "Донат")
	path = /obj/item/alch/rosa/azure
	donatitem = TRUE

/datum/loadout_item/donator/universal/azurosa_seeds
	name = "Donator Item - Azurosa Flower, Seeds"
	category = list("Разное", "Донат")
	path = /obj/item/storage/belt/rogue/pouch/azurosa_seeds
	donatitem = TRUE

/datum/loadout_item/donator/universal/azurosa_crown
	name = "Donator Item - Azurosa Flowers, Crown"
	category = list("Головные уборы", "Донат")
	path = /obj/item/flowercrown/rosa/azure
	donatitem = TRUE

/datum/loadout_item/donator/universal/azurosa_bouquet
	name = "Donator Item - Azurosa Flowers, Bouquet"
	category = list("Разное", "Донат")
	path = /obj/item/bouquet/rosa/azure
	donatitem = TRUE

/datum/loadout_item/donator/universal/tulip
	name = "Donator Item - Tulip Flower"
	category = list("Разное", "Донат")
	path = /obj/item/alch/tulip
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/tulip_seeds
	name = "Donator Item - Tulip Flower, Seeds"
	category = list("Разное", "Донат")
	path = /obj/item/storage/belt/rogue/pouch/tulip_seeds
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/tulip_bouquet
	name = "Donator Item - Tulip Flowers, Bouquet"
	category = list("Разное", "Донат")
	path = /obj/item/bouquet/tulip
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/tulip_black
	name = "Donator Item - Black Tulip Flower"
	category = list("Разное", "Донат")
	path = /obj/item/alch/tulip/black
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/tulip_black_seeds
	name = "Donator Item - Black Tulip Flower, Seeds"
	category = list("Разное", "Донат")
	path = /obj/item/storage/belt/rogue/pouch/tulip_seeds/black
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/tulip_black_bouquet
	name = "Donator Item - Black Tulip Flowers, Bouquet"
	category = list("Разное", "Донат")
	path = /obj/item/bouquet/tulip/black
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/universal/cackledagger
	name = "Donator Kit - Cackledagger - Required: Steel Dagger or Decorated Dagger"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/cackledagger
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/longsword
	name = "Donator Kit - Elegant Longsword - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_longsword
	donatitem = TRUE

/datum/loadout_item/donator/universal/longsword_imbued
	name = "Donator Kit - Imbued Longsword - Required: Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_imbuedlongsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/falling_star
	name = "Donator Kit - Falling Star - Required: Greatsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/falling_star
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/morto_staff
	name = "Donator Kit - Frozen Vow - Required: Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/morto_staff
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/cobb_conviction
	name = "Donator Kit - Conviction - Required: Long Sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/cobb_conviction
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/racobio_staff
	name = "Donator Kit - Obsidian Tower - Required: Grand Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/racobio_staff
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/cloak_goldmaillekini
	name = "Donator Item - Golden Maillekini"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/donator_goldmaillekini
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/maille_chainkini
	name = "Donator Kit - Maillekini - Required: Iron Hauberk or Steel Hauberk"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/maillekini
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/highheelshoes
	name = "Donator Item - High-Heeled Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels
	donatitem = TRUE

/datum/loadout_item/donator/universal/highheelshoes_gold
	name = "Donator Item - High-Heeled Shoes, Gold"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_gold
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/highheelshoes_silver
	name = "Donator Item - High-Heeled Shoes, Silver"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_silver
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/jadehalfmask_donator
	name = "Donator Kit - Jade Halfmask - Required: Iron Mask, Steel Mask, Bronze Mask or Carved Jade Mask"
	category = list("Аксессуары", "Донат")
	path = /obj/item/enchantingkit/jadehalfmask
	donatitem = TRUE

/datum/loadout_item/donator/universal/maille_cropped
	name = "Donator Kit - Cropped Haubergeon - Required: Iron Haubergeon or Steel Haubergeon"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/croppedhaubergeon
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/maille_throwback
	name = "Donator Kit - Elven Haubergeon - Required: Iron Haubergeon or Steel Haubergeon"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/elvenchainmail
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/cuirass_heartplate
	name = "Donator Kit - Heartplate - Required: Iron Breastplate, Steel Cuirass or Leather Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/heartplate
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/cuirass_plackart
	name = "Donator Kit - Plackart - Required: Iron Breastplate, Steel Cuirass or Leather Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/plackart
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armor_gothic_iron
	name = "Donator Kit - Gothic Iron Armor - Required: Iron Breastplate, Iron Halfplate or Iron Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicironarmor
	donatitem = TRUE

/datum/loadout_item/donator/universal/armor_gothic_steel
	name = "Donator Kit - Gothic Steel Armor - Required: Steel Cuirass, Steel Halfplate or Steel Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicsteelarmor
	donatitem = TRUE

/datum/loadout_item/donator/universal/cuirass_throwback
	name = "Donator Kit - Heroic Leather Cuirass - Required: Leather Armor, Heavy Leather Armor, Studded Heavy Armor or Psyaltrist's Cuirass"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/heroicleathercuirass
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt
	name = "Donator Kit - Belt of Caped Leather"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_fur
	name = "Donator Kit - Belt of Caped Fur"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_fur
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_iron
	name = "Donator Kit - Belt of Iron Maille"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_iron
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_steel
	name = "Donator Kit - Belt of Maille"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_steel
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/cloak_oathkeeperlong
	name = "Donator Item - Oathtaker's Noble Longcoat"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat/donator_oathkeeper
	donatitem = TRUE

/datum/loadout_item/donator/universal/cloak_oathkeepershort
	name = "Donator Item - Oathtaker's Noble Shortcoat"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/stabard/donator_oathkeeper
	donatitem = TRUE

/datum/loadout_item/donator/universal/doublet
	name = "Donator Item - Doublet"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/doublet
	donatitem = TRUE
/*
/datum/loadout_item/donator/universal/doublet_apoth
	name = "Donator Item - Doublet, Pale Green"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/apothshirt/donator
	donatitem = TRUE
*/
/datum/loadout_item/donator/universal/belt_bronze
	name = "Donator Kit - Belt of Bronze Maille"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_bronze
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_leathergirdle
	name = "Donator Kit - Belted Girdle of Leather"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_leathergirdle
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_bronzegirdle
	name = "Donator Kit - Belted Plackart of Bronze"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_bronzegirdle
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_irongirdle
	name = "Donator Kit - Belted Plackart of Iron"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_irongirdle
	donatitem = TRUE

/datum/loadout_item/donator/universal/belt_steelgirdle
	name = "Donator Kit - Belted Plackart of Steel"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/donator_steelgirdle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/finesash
	name = "Gift - Fine Sash"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/belt/rogue/leather/sash
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/drd/caparison
	name = "Donator Item - House Woerden Caparison"
	category = list("Разное", "Донат")
	path = /obj/item/caparison/drd
	donatitem = TRUE

/datum/loadout_item/donator/drd/shield
	name = "Donator Kit - House Woerden Shield - Required: Metal Tower Shield"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/drd_shield
	donatitem = TRUE

/datum/loadout_item/donator/pes_guitar
	name = "Donator Item - Red-Stained Guitar"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/guitar/pes_guitar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/jade_guitar
	name = "Donator Item - Gilbranzed Guitar"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/guitar/jade_guitar
	donatitem = TRUE

/datum/loadout_item/donator/olygsword
	name = "Donator Kit - Gre'as'anto d'Shar - Required: Greatsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/olygsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/ollanius_maille
	name = "Donator Kit - Shoulderless Haubergeon - Required: Steel Haubergeon"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/ollanius_maille
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/crown_hat
	name = "Donator Item - Crown Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/crown_hat
	donat_tier = 2

/datum/loadout_item/cap
	name = "Cap"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/cap

/datum/loadout_item/tiyon
	name = "Tiyon"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/tiyon

/datum/loadout_item/longveil
	name = "Long Veil"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/longveil

/datum/loadout_item/durag
	name = "Durag"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/durag

/datum/loadout_item/witchhat/old
	name = "Witch Hat (Old)"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/witchhat/old
	donatitem = TRUE

/datum/loadout_item/wizhat/gen
	name = "Wizard Hat (Generic)"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/wizhat/gen
	donatitem = TRUE

/datum/loadout_item/chefhat
	name = "Chef's Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/chef

/datum/loadout_item/psicross/decrepit
	name = "Decrepit Psycross"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/aalloy

/datum/loadout_item/psicross/naledi
	name = "Naledian Psy-Bracelet"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/psicross/naledi

/datum/loadout_item/psicross/tooth_necklace
	name = "Tooth Necklace"
	category = "Аксессуары"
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

/datum/loadout_item/donat/sagesbighat
	name = "Большая шляпа мудреца"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/sagesbighat
	donatitem = TRUE
	ckeywhitelist = list("somethingawful917")

/datum/loadout_item/beltshawl
	name = "Belt Shawl"
	category = "Аксессуары"
	path = /obj/item/storage/belt/rogue/leather/beltshawl

/datum/loadout_item/pouched_suspenders
	name = "Pouched Suspenders"
	category = "Плащи"
	path = /obj/item/clothing/cloak/suspenders

/datum/loadout_item/sash
	name = "Sash"
	category = "Плащи"
	path = /obj/item/clothing/cloak/sash

/datum/loadout_item/thorn_rosa_crown
	name = "Rosa Crown with Thorns"
	category = "Головные уборы"
	path = /obj/item/flowercrown/rosa/thorns

/datum/loadout_item/dyeable_crown
	name = "Gray Flower Crown"
	category = "Головные уборы"
	path = /obj/item/flowercrown/rosa/dyecrown

/datum/loadout_item/flamboyant
	name = "Flamboyant Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/flamboyant
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/dhoti
	name = "Dhoti"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/dhoti

/datum/loadout_item/gown/loudmouth_robes
	name = "Criers' Garb"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/loudmouth
	donatitem = TRUE

/datum/loadout_item/saree
	name = "Saree"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/saree

/datum/loadout_item/furboots
	name = "Fur Boots"
	category = "Обувь"
	path = /obj/item/clothing/shoes/roguetown/boots/furlinedboots

/datum/loadout_item/triumph_plaquegoldenbeltfancy
	name = "Belt of Plaque, Golden, Fancy"
	category = list("Триумфы")
	path = /obj/item/storage/belt/rogue/leather/plaquegold/noble
	triumph_cost = 7

/datum/loadout_item/triumph_armorkit_slimmedsteel
	name = "Triumph Kit - Slimfitted Steel Armor - Required: Steel Halfplate, Fluted Halfplate, Steel Plate Armor or Fluted Plate Armor"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_slimmedsteel
	triumph_cost = 8

/datum/loadout_item/triumph_weaponkit_classicdaggers
	name = "Triumph Kit - Classic Daggers - Required: Iron Dagger or Steel Dagger"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_classicdaggers
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_psyswords
	name = "Triumph Kit - Slimguarded Psydonic Longsword - Required: Psydonic Longsword or Enduring Longsword"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_psyswords
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_clasiscbeakhelm
	name = "Triumph Kit - Valorian Beak Helmet - Required: Sugarloaf Helmet or Ravoxian Templar Helmet"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_classicbeakhelm
	triumph_cost = 6

/datum/loadout_item/triumph_weaponkit_classicpsymace
	name = "Triumph Kit - Classic Psydonic Handmace - Required: Psydonic Handmace or Enduring Handmace"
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

/datum/loadout_item/triumph_noblecoat
	name = "Imperial Jacket"
	category = list("Триумфы")
	path = /obj/item/clothing/suit/roguetown/armor/leather/jacket/noble
	triumph_cost = 3

/datum/loadout_item/triumph_foldgrill
	name = "Folding Grill"
	category = list("Триумфы")
	path = /obj/item/folding_grill_stored
	triumph_cost = 5

/datum/loadout_item/donator/universal/elegant_armory
	name = "Donator Kit - Elegant Armory - Required: Steel Dagger, War Flail, Steel Warhammer, Steel or Silver Mace, Messer, Executioner's Sword, Decorated Longsword, Decorated Sabre, Decorated Rapier, Knuckles, Steel Handaxe, Steel Quarterstaff, Grenzel Greatsword, Rapier, Shortsword, Longsword, Sabre, Decorated Sword, Steel Flail, Steel Greataxe, Lance, Battle Axe, Boar Spear, Greatsword, Katar, Halberd, Eaglebeak or Arming Sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_universal_armory
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/elegant_whip
	name = "Donator Kit - Elegant Whip - Required: Whip"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_universal_whips
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/elegant_urumi
	name = "Donator Kit - Elegant Urumi - Required: Antique, Bronze, Blacksteel, Silver or Lesser Psydonic Whip"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_universal_urumi
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/elegant_shield
	name = "Donator Kit - Elegant Shield - Required: Metal Kite Shield"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_universal_shield
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/grenzshortsword
	name = "Donator Kit - Katzbalger Shortsword - Required: Steel Shortsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_universal_grenzshortsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/grenzrapier
	name = "Donator Kit - Smallsword-Style Rapier - Required: Steel Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_universal_grenzrapier
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armor_gothic_burgeonet
	name = "Donator Kit - Gothic Burgeonet - Required: Pigface Bascinet, Hounskull Bascinet or Roundface Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicburgeonet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/headpiece_featherplume
	name = "Donator Item - Helmet Cosmetic, Featherplume"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/featherplume
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/headpiece_crestplume
	name = "Donator Item - Helmet Cosmetic, Crestplume"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/crestplume
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/headpiece_orle
	name = "Donator Item - Helmet Cosmetic, Orle"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armorpiece_armharness
	name = "Donator Kit - Arm Harness - Required: Steel Bracers"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_universal_armharness
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/heelkit
	name = "Donator Kit - Heelification Elixir - Required: Any Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/heelkit
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_cropped_gambeson
	name = "Donator Kit - Cropped Gambeson - Required: Padded Gambeson or Gambeson"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_cropped_gambeson
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dasfox/tyesca_brigandine
	name = "Donator Kit - Fencer's Brigandine - Required: Fencing Cuirass or Light Brigandine"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/tyesca_brigandine
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dasfox/tyesca_montante
	name = "Donator Kit - Tyesca's Montante - Required: Szöréndnížine Montante"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/tyesca_sword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dasfox/tyesca_cloak
	name = "Donator Item - Tyesca's Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/raincloak/tyesca
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/dasfox/tyesca_scabbard
	name = "Donator Item - Tyesca's Scabbard"
	category = list("Оружие", "Донат")
	path = /obj/item/rogueweapon/scabbard/sword/tyesca
	donatitem = TRUE
	donat_tier = 2


/datum/loadout_item/donator/kadeguandao
	name = "Donator Kit - Dawn Cometh - Required: Halberd, Greataxe or Naginata"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/kadeguandao
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/walkthewaste
	name = "Donator Item - Worn Bamboo Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/mentorhat/walkthewaste
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lime_helm
	name = "Donator Kit - Serpentine Bascinet - Required: Visored Sallet or Abyssor Greathelm"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/limetease
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lime_dress
	name = "Donator Item - Noviciate Robe"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/limetease
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lime_dress_color
	name = "Donator Item - Colorable Noviciate Robe"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/limetease/color
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/gazelleskull
	name = "Donator Item - Gazelle Skull"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/gazelleskull
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/chivalre_aasimar
	name = "Donator Kit - Aasimari Equipment(Only Female, No Small Races) - Required: Steel Cuirass or Fluted Steel Cuirass, Visored Sallet, Steel Boots, Plate Chausses, Steel Bracers, Plate Gauntlets, Bevor, Partizan, Boar Spear, Longsword or Steel Mace"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/chivalre_aasimar
	donatitem = TRUE
	donat_tier = 1

/datum/loadout_item/donator/chivalre_aasimar_sack
	name = "Donator Kit - Aasimari Equipment(Only Female, No Small Races), Sackful"
	category = list("Разное", "Донат")
	path = /obj/item/storage/roguebag/donator_chivalre_elixirs
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/truill_flowerblade
	name = "Donator Kit - Beflowered Longsword - Required: Enduring Longsword, Psydonic Longsword or Anointed Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/truill_flowerblade
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_staff
	name = "Donator Kit - Celestial Staff - Required: Blacksteel Staff or Refined Blacksteel Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_staff
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_staff_crested
	name = "Donator Kit - Celestial Staff, Crested - Required: Blacksteel Staff or Refined Blacksteel Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_staff_crested
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_staff_winged
	name = "Donator Kit - Celestial Staff, Winged - Required: Blacksteel Staff or Refined Blacksteel Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_staff_winged
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_staff_solar
	name = "Donator Kit - Celestial Staff, Solar - Required: Blacksteel Staff or Refined Blacksteel Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_staff_solar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lamprey_stechhelm
	name = "Donator Kit - Stechhelm - Required: Iron Aventailed Bascinet or Steel Aventailed Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/lamprey_stechhelm
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/squidqueen_longcoat
	name = "Donator Kit - Ragged Longcoat - Required: Longcoat or Hardened Leather Coat"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/squidqueen_longcoat
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/squidqueen_longcoat_alt
	name = "Donator Kit - Frayed Longcoat - Required: Longcoat or Hardened Leather Coat"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/squidqueen_longcoat_alt
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/squidqueen_harlottoga
	name = "Donator Item - Harlotous Toga"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/tabard/donator_squidqueen_harlottoga
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_apostle_armor
	name = "Donator Kit - Apostle's Armor - Required: Steel Cuirass, Steel Full Plate or Steel Scale Armor, including Fluted or Ornate variants"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_apostle_armor
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_robed_apostle_armor
	name = "Donator Kit - Apostle's Armor, Robed - Required: Steel Cuirass, Steel Full Plate, Steel Scale Armor or Steel Hauberk, including Fluted or Ornate variants"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_robed_apostle_armor
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_apostle_helm
	name = "Donator Kit - Apostle's Burgeonet - Required: Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet or Aventailed Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_apostle_helm
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_apostle_winghelm
	name = "Donator Kit - Apostle's Burgeonet, Winged - Required: Pigface Bascinet, Hounskull Bascinet or Roundface Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_apostle_winghelm
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_apostle_wingsallet
	name = "Donator Kit - Apostle's Sallet, Winged - Required: Visored Sallet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_apostle_wingsallet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/hellpossum_grandmaster_armor
	name = "Donator Kit - Grandmaster's Armor, Robed - Required: Steel Full Plate or Steel Hauberk, including Fluted or Ornate variants"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_grandmaster_armor
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/hellpossum_grandmaster_helm
	name = "Donator Kit - Grandmaster's Burgeonet - Required: Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet or Aventailed Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_grandmaster_helm
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/hellpossum_grandmaster_helm_habit
	name = "Donator Kit - Grandmaster's Burgeonet, Habited - Required: Pigface Bascinet, Hounskull Bascinet, Roundface Bascinet or Aventailed Bascinet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/hellpossum_grandmaster_habit
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/rosy/birdmask
	name = "Donator Kit - Beaked Mask - Required: Steel Maille Mask or Fluted Steel Maille Mask"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/rosy/birdmask
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/flimsy_visor
	name = "Helmetless Visor"
	category = "Аксессуары"
	category = list("Аксессуары", "Триумфы")
	path = /obj/item/clothing/mask/rogue/facemask/steel/visor/flimsy
	triumph_cost = 4

/datum/loadout_item/furcollar
	name = "Fur Collar"
	category = "Аксессуары"
	path = /obj/item/clothing/neck/roguetown/collar/fur

/datum/loadout_item/scoutcloak
	name = "Scout Cloak"
	category = "Плащи"
	path = /obj/item/clothing/cloak/scout

/datum/loadout_item/traditionaltabard
	name = "Traditional Tabard, Psydonic"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/psydontabard/white

/datum/loadout_item/fancycoattrimmed
	name = "Trimmed Fancy Coat"
	category = "Плащи"
	path = /obj/item/clothing/cloak/poncho/fancycoat/trimmed


/datum/loadout_item/donator/universal/headpiece_decoration
	name = "Donator Item - Oathtaker's Orle"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/orle
	donatitem = TRUE

/datum/loadout_item/donator/universal/headpiece_oathkeeperdec
	name = "Donator Item - Oathtaker's Decoration, Shieldcrest"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper
	donatitem = TRUE

/datum/loadout_item/donator/universal/donator_jacketed_gambeson_short
	name = "Donator Kit - Short Jacketed Gambeson - Required: Padded Gambeson or Gambeson"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_jacketed_gambeson_short
	donatitem = TRUE

/datum/loadout_item/donator/universal/donator_jacketed_gambeson_long
	name = "Donator Kit - Long Jacketed Gambeson - Required: Padded Gambeson or Gambeson"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_jacketed_gambeson_long
	donatitem = TRUE

/datum/loadout_item/donator/moonlightdussack
	name = "Donator Kit - Moonlight Dussack - Required: Sabre or Steel Shortsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/moonlightdussack
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/nero_woodlandcloak
	name = "Donator Item - Woodland Mantle"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/furcloak/woodland
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/nero_woodlandhood
	name = "Donator Item - Woodland Shawl"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/roguehood/shawlhood/woodland
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/nero_woodlandbrigplackart
	name = "Donator Kit - Woodland Brigandine - Required: Light Brigandine, Studded Leather Armor, Steel Cuirass, Fluted Cuirass, Haubergeon or Hauberk"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/nero_woodlandbrigplackart
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lagomorphica_obligatoire
	name = "Donator Kit - Obligatoire - Required: Longsword, Sabre or Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_obligatoire
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lagomorphica_delirante
	name = "Donator Kit - Delirante - Required: Longsword, Sabre or Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_delirante
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lagomorphica_traitresse
	name = "Donator Kit - Traitresse - Required: Spear, Halberd or Greataxe"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_traitresse
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/stalkerino_drowsword
	name = "Donator Kit - Skikuldic Sword - Required: Steel Arming Sword, Longsword, Sabre or Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/donator_stalkerino_drowsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/stalkerino_drowcrossbow
	name = "Donator Kit - Skikuldic Crossbow - Required: Crossbow or Slurbow"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_stalkerino_drowcrossbow
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rivercadaver_tabis
	name = "Donator Item - Tabis - Required: Leather Boots, Psydonic Leather Boots, or Inquisitorial Boots"
	category = list("Обувь", "Донат")
	path = /obj/item/enchantingkit/donator_rivercadaver_tabis
	donatitem = TRUE

/datum/loadout_item/donator/stalkerino_drowhelmet
	name = "Donator Kit - Skikudic Savoyard - Required: Hounskull Bascinet, Pigface Bascinet, Visored Sallet or Savoyard"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_stalkerino_drowhelmet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/chivalre_drowmantle
	name = "Donator Kit - Scourge Mantle - Required: Hounskull Bascinet, Pigface Bascinet, Visored Sallet or Savoyard"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_chivalre_drowmantle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/chivalre_drowgreatflail
	name = "Donator Kit - Jagged Skikuldic Greatflail - Required: Greatflail"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_chivalre_drowgreatflail
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/chivalre_drowgreatflailalt
	name = "Donator Kit - Smooth Skikuldic Greatflail - Required: Greatflail"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_chivalre_drowgreatflailalt
	donatitem = TRUE
	donat_tier = 2


/datum/loadout_item/shawlhood
	name = "Shawl (Hijab Variant)"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/roguehood/shawlhood


/datum/loadout_item/shortskirt
	name = "Short Skirt"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/skirt/short


/datum/loadout_item/silkshirt
	name = "Silk Shirt"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/shadowshirt

/datum/loadout_item/darkjacket
	name = "Dark Jacket"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/fancyjacket/triumph_padded

/datum/loadout_item/shalwarpants
	name = "Shalwar Pants"
	category = "Одежда"
	path = /obj/item/clothing/under/roguetown/tights/shalwar

/datum/loadout_item/greendress
	name = "Light Green Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/green

/datum/loadout_item/bluedress
	name = "Light Blue Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/blue

/datum/loadout_item/taverndress
	name = "Tavern Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/tavern

/datum/loadout_item/courtesandress
	name = "Courtesan Dress"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/courtesan

/datum/loadout_item/nightgown
	name = "Nightgown"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/nightgown

/datum/loadout_item/wintercoat
	name = "Winter Coat"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/winter

/datum/loadout_item/tuniclight
	name = "Winter Tunic, Light"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/light

/datum/loadout_item/tunicheavy
	name = "Winter Tunic, Heavy"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/heavy

/datum/loadout_item/blouse
	name = "Blouse"
	category = "Одежда"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/blouse

/datum/loadout_item/triumph_armorkit_pleather
	name = "Triumph Kit - Padded Leather Armor - Required: Leather Armor, Leather Cuirass, Studded Leather Armor or Hardened Leather Armor"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_armorkit_pleather
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_khanda
	name = "Triumph Kit - Khanda - Required: Iron Arming Sword, Steel Arming Sword, Silver Arming Sword or Bronze Arming Sword"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_khanda
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_urumi
	name = "Triumph Kit - Urumi - Required: Whip, Bronze Whip, Silver Whip or Blacksteel Whip"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_urumi
	triumph_cost = 12

/datum/loadout_item/triumph_weaponkit_pata
	name = "Triumph Kit - Pata - Required: Steel Katar, Silver Katar or Bronze Katar"
	category = list("Триумфы")
	path = /obj/item/enchantingkit/triumph_weaponkit_pata
	triumph_cost = 12

/datum/loadout_item/donator_crowcane_blade
	name = "Donator Kit - Crow Cane Blade - Required: Decorated Rapier or Decorated Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/crowcane_blade
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_crowcane_scabbard
	name = "Donator Kit - Crow Cane Scabbard - Required: Decorated Scabbard, Golden"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/crowcane_scabbard
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_jezail
	name = "Donator Kit - Jezail - Required: Arquebus, Hakenbüchse, or Barker"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/jezail
	donatitem = TRUE

/datum/loadout_item/donator_teppo
	name = "Donator Kit - Teppo - Required: Arquebus, Hakenbüchse, or Barker"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/teppo
	donatitem = TRUE

/datum/loadout_item/triumph_thinwinterdress
	name = "Thin Winter Dress"
	category = list("Одежда", "Триумфы")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/thinwinterdress/triumph
	triumph_cost = 6

/datum/loadout_item/donator/ryan/naginata
	name = "Donator Kit - +5 Common Profane Naginata - Required: Spear or Halberd"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/ryan_naginata
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lime_swordspear
	name = "Donator Kit - Ornate Swordspear - Required: Greatsword or Halberd"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/limetease_swordspear
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/kadedao
	name = "Donator Kit - Spring Cometh - Required: Shortsword or Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/kadedao
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rosy/rosecollar
	name = "Donator Kit - Rosestone Clasped Collar - Required: Amulet of Eora"
	category = list("Аксессуары", "Донат")
	path = /obj/item/enchantingkit/rosy/rosecollar
	donatitem = TRUE

/datum/loadout_item/donator/glassfeddockterr_bighat
	name = "Donator Item - Wizard's Big Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/wizhat/bighat
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_cadwyncloak
	name = "Donator Item - Sefirot's Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/ravoxcleric/koruu
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/koruu_cadwynhelm
	name = "Donator Item - Gebura - Required: Justice Eagle"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_koruu_ravoxclerichelm
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/universal/greatcoat
	name = "Donator Item - Greatcoat"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/donator_greatcoat
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/universal/greatcoat_dyeable
	name = "Donator Item - Greatcoat, Dyeable"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/donator_greatcoat/dyeable
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/universal/shadedhat
	name = "Donator Item - Shaded Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/roguehood/shadedhat
	donatitem = TRUE

/datum/loadout_item/donator/universal/beltedbackpackkit
	name = "Donator Item - Belted Backpack - Required: Backpack"
	category = list("Аксессуары", "Донат")
	path = /obj/item/enchantingkit/beltedbackpack
	donatitem = TRUE

/datum/loadout_item/donator/drd/tiara
	name = "Donator Item - Ornate Coronet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/nyle/consortcrown/drd
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/drd/smallsword
	name = "Donator Kit - 'Mære' - Required: Steel Rapier"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/drd_rapier
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowparasol
	name = "Donator Item - Skikuldic Parasol"
	category = list("Оружие", "Донат")
	path = /obj/item/rogueweapon/mace/donator_flybrokenwings_parasol
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/naman_lance
	name = "Donator Kit - Noble Lance - Required: Steel Lance"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_naman_lance
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/naman_sabre
	name = "Donator Kit - Noble Sabre - Required: Steel Sabre"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/donator_naman_sabre
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/naman_tassetedbeltpack
	name = "Donator Kit - Tasseted Beltpack - Required: Steel Tasseted Belt or Beltpack"
	category = list("Аксессуары", "Донат")
	path = /obj/item/enchantingkit/donator_naman_tassetedbeltpack
	donatitem = TRUE
/*
/datum/loadout_item/donator/naman_triumph_tassetedbeltpack
	name = "Donator Item - Tasseted Beltpack"
	category = list("Аксессуары", "Донат")
	path = /obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman
	donatitem = TRUE
*/
/datum/loadout_item/donator/naman_deccoatofplates
	name = "Donator Kit - Decorated Coat Of Plates - Required: Steel Coat-Of-Plates"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_naman_deccoatofplates
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/naman_scarfedridercloak
	name = "Donator Item - Rider's Scarfed Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/half/rider/donator_naman
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/sanshoom_prowlerrobe
	name = "Donator Kit - Prowler Robe - Required: Stalker Robe or Heavy Stalker Robe"
	category = list("Одежда", "Донат")
	path = /obj/item/enchantingkit/donator_sanshoom_prowlerrobe
	donatitem = TRUE

/datum/loadout_item/donator/sanshoom_prowlermask
	name = "Donator Kit - Prowler Mask - Required: Purple Halfmask"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_sanshoom_prowlermask
	donatitem = TRUE

/datum/loadout_item/donator/trueterrydactyl_shibari
	name = "Donator Item - Smallclothes, Shibari (Underwear)"
	category = list("Одежда", "Донат")
	path = /obj/item/undies/bikini/shibari
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/guidesa_bonebuckler
	name = "Donator Kit - Bone Buckler - Required: Buckler"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/guidesa_bonebuckler
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/guidesa_bonesickle
	name = "Donator Kit - Bone Sickle - Required: Combat Knife"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/guidesa_bonesickle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/koruu_cadwyncloak_astrata
	name = "Donator Item - Cloak of the Order of the Sun"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/templar/astratancleric/koruu
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/koruu_cadwynhelm_astrata
	name = "Donator Item - Lux In Tenebris - Required: Astratan/Astrata Helmet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_koruu_astrataclerichelm
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/lief_friend
	name = "Donator Item - Aurum's Amulets"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/neck/roguetown/psicross/liefdonator
	donatitem = TRUE

/datum/loadout_item/donator/rezathedwarf
	name = "Donator Item - Glimmering Cloak (Only Male, No Small Races)"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/half/donator_rezathedwarf
	donatitem = TRUE

/datum/loadout_item/donator/rezathedwarf/blade
	name = "Donator Kit - The Enclave Blade - Required: Sabre"
	path = /obj/item/enchantingkit/weapon/donator_rezathedwarf_blade
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/scarlet_hat
	name = "Donator Item - Scarlet Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/rosa
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/velvet_hat
	name = "Donator Item - Velvet Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/rosa/three
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/obsidian_hat
	name = "Donator Item - Obsidian Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/rosa/four
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/sable_hat
	name = "Donator Item - Sable Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/rosa/five
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/maroon_cap
	name = "Donator Item - Maroon Cap"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/rosa/six
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/regal_cloak
	name = "Donator Item - Regal Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/rosa
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/courtly_cloak
	name = "Donator Item - Courtly Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/rosa/two
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/ivory_shoes
	name = "Donator Item - Ivory Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/scarlet_shoes
	name = "Donator Item - Scarlet Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/two
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/silvered_shoes
	name = "Donator Item - Silvered Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/three
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/obsidian_shoes
	name = "Donator Item - Obsidian Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/four
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/sable_shoes
	name = "Donator Item - Sable Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/five
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/maroon_shoes
	name = "Donator Item - Maroon Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/six
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/regal_shoes
	name = "Donator Item - Regal Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/seven
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/courtly_shoes
	name = "Donator Item - Courtly Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/eight
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/royal_shoes
	name = "Donator Item - Royal Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/nine
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/stately_shoes
	name = "Donator Item - Stately Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/rosa/ten
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("teoti")

/datum/loadout_item/ivory_gloves
	name = "Donator Item - Ivory Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/scarlet_gloves
	name = "Donator Item - Scarlet Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/two
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/silvered_gloves
	name = "Donator Item - Silvered Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/three
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/obsidian_gloves
	name = "Donator Item - Obsidian Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/four
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/sable_gloves
	name = "Donator Item - Sable Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/five
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/maroon_gloves
	name = "Donator Item - Maroon Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/six
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/regal_gloves
	name = "Donator Item - Regal Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/seven
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/courtly_gloves
	name = "Donator Item - Courtly Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/eight
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/royal_gloves
	name = "Donator Item - Royal Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/nine
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/stately_gloves
	name = "Donator Item - Stately Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/rosa/ten
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("teoti")

/datum/loadout_item/ivory_dress
	name = "Donator Item - Ivory Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/scarlet_dress
	name = "Donator Item - Scarlet Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/two
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/velvet_dress
	name = "Donator Item - Velvet Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/three
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/obsidian_dress
	name = "Donator Item - Obsidian Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/four
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/sable_dress
	name = "Donator Item - Sable Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/five
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/maroon_dress
	name = "Donator Item - Maroon Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosa/six
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/regal_coat
	name = "Donator Item - Regal Coat"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/courtly_coat
	name = "Donator Item - Courtly Coat"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/two
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/royal_coat
	name = "Donator Item - Royal Coat"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/three
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/stately_coat
	name = "Donator Item - Stately Coat"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/four
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("teoti")

/datum/loadout_item/donator/limetease/limesaber
	name = "Donator Kit - Malignant Blade - Required: Sabre"
	path = /obj/item/enchantingkit/weapon/limesaber
	category = list("Оружие", "Донат")
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/universal/overseer_gold_mask
	name = "Donator Kit - Golden Confessor Mask - Required: Any Armor Mask"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_overseer_gold_mask
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/overseer_silver_mask
	name = "Donator Kit - Silver Confessor Mask - Required: Any ArmorMask"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_overseer_silver_mask
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/mystogan_radiantmask
	name = "Donator Item - Radiant Golden Mask"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/mask/rogue/facemask/goldmask/radiant
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/taur_plate
	name = "Tauric Plate Armor Morphing Elixir - Required: Any Full Plate Armor"
	category = "Броня"
	path = /obj/item/enchantingkit/taur_armor_plate

/datum/loadout_item/taur_gambeson
	name = "Tauric Gambeson Morphing Elixir - Required: Heavy Padded Gambeson"
	category = "Броня"
	path = /obj/item/enchantingkit/taur_armor_gambeson

/datum/loadout_item/taur_tabard
	name = "feline taur tabard"
	category = "Плащи"
	path = /obj/item/clothing/cloak/t_tabard/taur

/datum/loadout_item/taur_t_tabard
	name = "feline tightened taur tabard"
	category = "Плащи"
	path = /obj/item/clothing/cloak/t_tabard/taur/tightened

/datum/loadout_item/taur_hauberk
	name = "Feline Taur Hauberk Morphing Elixir - Required: Any Hauberk"
	category = "Броня"
	path = /obj/item/enchantingkit/taur_armor_hauberk

/datum/loadout_item/taur_footwraps
	name = "feline taur footwraps"
	category = "Обувь"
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
	category = "Аксессуары"
	path = /obj/item/storage/belt/rogue/leather/battleskirt/loincloth

/datum/loadout_item/carapacedmask
	name = "Ceramic Mask"
	category = "Аксессуары"
	path = /obj/item/clothing/mask/rogue/xylixmask/ceramic

/datum/loadout_item/belthooks
	name = "Belt Hooks"
	category = "Аксессуары"
	path = /obj/item/storage/belt/rogue/leather/belthooks

/datum/loadout_item/sash_dupatta
	name = "Sash, Dupatta"
	category = "Плащи"
	path = /obj/item/clothing/cloak/sash/dupatta

/datum/loadout_item/duelistscloak
	name = "Duelist's Cape"
	category = "Плащи"
	path = /obj/item/clothing/cloak/half/duelcape

/datum/loadout_item/donator/universal/ilamellard
	name = "Donator Item - Iron Lamellar Armor decoration"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/ilamellar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/blamellard
	name = "Donator Item - Bronze Lamellar Armor decoration"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/blamellar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armor_gothic_sallet
	name = "Donator Kit - Gothic Sallet - Required: Steel Visored Sallet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/gothicsallet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/headpiece_oathkeeperdeclone
	name = "Donator Item - Oathtaker's Decoration, Standalone"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper/crest
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/brimmedhat
	name = "Donator Item - Brimmed Hat"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_heavybrig
	name = "Donator Kit - Brigandine with Plate - Required: Steel Coat of Plates"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkit_heavybrig
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armorpiece_decapauldron
	name = "Donator Kit - Decablessed Pauldrons - Required: Steel Bracers"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_universal_decapauldron
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armorpiece_steelpauldron
	name = "Donator Kit - Steel Pauldrons - Required: Steel Bracers"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_universal_steelpauldron
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_avantynehelm
	name = "Donator Kit - Avantyne-Threaded Barbute - Required: Barbute"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_avantynehelm
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_shawl
	name = "Donator Item - Scarfed Shawl"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/shawl/donator
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_rockhillarmet
	name = "Donator Kit - Knight-Errant's Armet - Required: Iron Knight's Armet or Steel Knight's Armet"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_rockhillarmet
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_rockhillmaile
	name = "Donator Kit - Jacketed Plate-and-Maille - Required: Iron Plate-and-Maille or Steel Plate-and-Maille"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/donator_rockhillmaille
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/donator_drowgoggles
	name = "Donator Item - Kit, Skikuldic Goggles"
	category = list("Разное", "Донат")
	path = /obj/item/clothing/mask/rogue/spectacles/iron/drow
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/mortosasye_deepcutdress
	name = "Donator Item - Deep Cut Dress"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/donator_mortosasye_deepcutdress
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/mortosasye_sunrisegown
	name = "Donator Item - Sunrise Gown"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/donator_mortosasye_sunrisegown
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/mortosasye_goldendiadem
	name = "Donator Item - Golden Diadem"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/circlet/donator_mortosasye_golddiadem
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/morto_crown
	name = "Donator Kit - Sun Crown - Required: Serpent Crown"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/morto_crown
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/forgefiend_wrench
	name = "Donator Kit - Forgefiend Wrench - Required: Massive Wrench"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/forgefiend_wrench
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_brigandine
	name = "Donator Kit - Jacketed Brigandine - Required: Lightweight Brigandine"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_brigandine
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_longcloak
	name = "Donator Item - Ladylike Longcloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/donator_rhynn
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_longcloak_broche
	name = "Donator Item - Ladylike Longcloak's Broche"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/head/roguetown/decoration/broche
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rhynnrhynn_staff_glow
	name = "Donator Kit - Celestial Staff, Glowing - Required: Blacksteel Staff or Refined Blacksteel Staff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/rhynnrhynn_staff_glow
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowpants
	name = "Donator Item - Underdweller's Trousers"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/under/roguetown/trou/artipants/donator_thistle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowshirt
	name = "Donator Item - Underdweller's Shirt"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/artificer/donator_thistle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowgloves
	name = "Donator Item - Underdweller's Gloves"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/gloves/roguetown/cloth/donator_thistle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowboots
	name = "Donator Item - Underdweller's Shoes"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/boots/leather/donator_thistle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowapron
	name = "Donator Item - Underdweller's Apron"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/apron/blacksmith/donator_thistle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_drowcloak
	name = "Donator Item - Underdweller's Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/poncho/donator_thisle
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/flybrokenwings_case
	name = "Donator Kit - Cased Satchel - Required: Satchel, Backpack or Rucksack"
	category = list("Аксессуары", "Донат")
	path = /obj/item/enchantingkit/donator_case
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/rosa_silveredguitar
	name = "Donator Item - Silvered Rosa Guitar"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/guitar/rosa_silveredguitar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/silvered_guitar
	name = "Donator Item - Silvered Guitar"
	category = list("Разное", "Донат")
	path = /obj/item/rogue/instrument/guitar/silveredguitar
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/lief_ring
	name = "Donator Item - Blortz Incrusted Blacksteel Ring"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/ring/lief_ring
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/yoshi_estoc
	name = "Donator Kit - Xylixian Estoc - Required: Estoc or Stecher"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/yoshi_estoc
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/furheadband
	name = "Fur Headband"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/headband/fur

/datum/loadout_item/turban
	name = "Turban"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/turban

/datum/loadout_item/duelisthat
	name = "Dashing Feathered Hat"
	category = "Головные уборы"
	path = /obj/item/clothing/head/roguetown/duelisthat

/datum/loadout_item/card_deck_triple
	name = "Card Deck (3x Cards)"
	category = "Разное"
	path = /obj/item/deck/playing_cards/triple

/datum/loadout_item/triumph_satcheltail
	name = "Tail Satchel"
	category = "Разное"
	path = /obj/item/storage/backpack/rogue/satchel/tailchel

/datum/loadout_item/triumph_blackshortsatchel
	name = "Short Satchel, Black"
	category = "Триумфы"
	path = /obj/item/storage/backpack/rogue/satchel/short/black
	triumph_cost = 5

//ЧАСЫ БЛЯДЬ

/datum/loadout_item/clock_g
	name = "gold handclock"
	category = list("Триумфы")
	path = /obj/item/clock_capped
	triumph_cost = 5

/datum/loadout_item/clock_s
	name = "silver handclock"
	category = list("Триумфы")
	path = /obj/item/clock_capped/silver
	triumph_cost = 5

/datum/loadout_item/clock_br
	name = "bronze handclock"
	category = list("Триумфы")
	path = /obj/item/clock
	triumph_cost = 2

/datum/loadout_item/clock_i
	name = "iron handclock"
	category = list("Триумфы")
	path = /obj/item/clock/iron
	triumph_cost = 2

/datum/loadout_item/clock_compas
	name = "compas"
	category = list("Донат")
	path = /obj/item/clock_capped/compas
	donatitem = TRUE
	ckeywhitelist = list("alex23116571")

/datum/loadout_item/saigatabard
	name = "Saiga Tabard"
	category = "Плащи"
	path = /obj/item/clothing/cloak/tabard/saiga

/datum/loadout_item/donator/universal/sabatons
	name = "Donator Kit - Foot Plates - Required: Steel Plated Boots"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/sabatons
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/armor_gothic_ornate
	name = "Donator Kit - Gothic Fluted Armor - Required: Fluted Cuirass, Ornate Fluted Cuirass or Fluted Plate Armor"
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
	name = "Donator Kit - Ranger's Woadmaille Bodysleeve - Required: Woad Elven Plate or Hauberk"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_woadsleeve
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_undersuit
	name = "Donator Kit - Ranger's Undersuit - Required: Padded Gambeson"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_undersuit
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_demigaunts
	name = "Donator Kit - Ranger's Woadwoven Demigaunts - Required: Woad Elven Gloves or Hardened Leather Gloves"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/dasfox_ranger_demigaunts
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/dasfox/ranger_schynbalds
	name = "Donator Kit - Ranger's Woadwoven Stirruped Schynbalds - Required: Woad Elven Boots or Hardened Leather Boots"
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
	name = "Donator Kit - Steel Full Plate Corslet - Required: Steel Full Plate Armor"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/triumph_armorkini_steel
	donatitem = TRUE
	donat_tier = 3

/datum/loadout_item/donator/boemanerds/iron
	name = "Donator Kit - Iron Full Plate Corslet - Required: Iron Full Plate Armor"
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
	name = "Donator Kit - Astratan Helmet - Required: Astratan Helmet"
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
	name = "Elixir - Dominion Sword - Required: Falchion, Falx, Arming Sword or Silver Sword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_sword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_knife
	name = "Elixir - Dominion Knife - Required: Steel Dagger, Iron Dagger, Iron Combat Knife, Steel Combat Knife, Parrying Dagger or Messer"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_knife
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_greatsword
	name = "Elixir - Dominion Greatsword - Required: Greatsword, Iron Greatsword, Zweihander, Grenzlander, Flamberge, Blacksteel Flamberge, Executioner's Sword, Silver Executioner's Sword or Terminus Est"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_greatsword
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_shotel
	name = "Elixir - Dominion Shotel - Required: Shotel or Iron Shotel"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_shotel
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_shield
	name = "Elixir - Dominion Shield - Required: Metal Tower Shield, Wooden Tower Shield, Heater Shield, Iron Shield, Buckler Shield, Hoplon Shield or Hoplon Greatshield"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/dominion_shield
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator/universal/dominion_cestus
	name = "Elixir - Dominion Cestus - Required: Weighted Bandages, Pugilistic Bandages, Leather Gloves, Hardened Leather Gloves, Chain Gauntlets, Plate Gauntlets, Steel Knuckles, Bronze Knuckles, Iron Knuckles, Silver Knuckles or Blacksteel Knuckles"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/dominion_cestus
	donatitem = TRUE
	donat_tier = 2

/datum/loadout_item/donator_white_knight_armour
	name = "Donator Kit - white-armored knight armor - Required: Iron, Steel or Blacksteel Plate/Half-Plate"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_armour
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_helmet
	name = "Donator Kit - white-armored knight helmet - Required: Barbute"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_helmet
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_gloves
	name = "Donator Kit - white-armored knight gauntlets - Required: Plate Gauntlets"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_gloves
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_greaves
	name = "Donator Kit - white-armored knight greaves - Required: Plated Boots"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/white_knight_greaves
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donator_white_knight_cape
	name = "Donator Kit - white-armored knight cape - Required: Cape"
	category = list("Плащи", "Донат")
	path = /obj/item/enchantingkit/white_knight_cape
	donatitem = TRUE
	ckeywhitelist = list("n1ght1ngale")

/datum/loadout_item/donat/anthraxi_helmet
	name = "Donator Kit - Anthraxi Helm"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/anthraxi_helmet
	donatitem = TRUE
	donat_tier = 2
	donat_ignore = list("uedhighcommand","imony")

/datum/loadout_item/donat/relevement
	name = "Donator Kit - Relevement"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/relevement
	donatitem = TRUE
	donat_tier = 2
	donat_ignore = list("uedhighcommand","imony")

/datum/loadout_item/donator/bloakplate
	name = "Donator kit - Woad Blessed Cuirass"
	category = list("Броня", "Донат")
	path = /obj/item/enchantingkit/bloakplate
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/bloakhelm
	name = "Donator kit - Woad Blessed Barbute"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/bloakbarbute
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/easternpipe
	name = "Donator Item - Ornate Eastern Pipe"
	category = list("Разное", "Донат")
	path = /obj/item/clothing/mask/cigarette/pipe/donator_eastern
	ckeywhitelist = list("eldritchlullaby", "ryan180602", "thestripes", "clemtheduck", "ceehaw")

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
	name = "Donator Kit, Visored Burgeonet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_burgeonet
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/norgi_burgeonetdec
	name = "Donator Kit, Decorated Burgeonet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/enchantingkit/donator_norgi_burgeonetdec
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/cmuzzle
	name = "Donator Item - Basic Muzzle"
	category = list("Аксессуары", "Донат")
	path = /obj/item/clothing/mask/rogue/cmuzzle
	ckeywhitelist = list("clemtheduck", "ryan180602")

/datum/loadout_item/donator/grasshand_gobstaff
	name = "Donator Kit, Goblin Warstaff"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/grasshand_gobstaff
	ckeywhitelist = list("grasshand")

/datum/loadout_item/donator/litepurple_longsword
	name = "Donator Kit, Swept-hilt Longsword"
	category = list("Оружие", "Донат")
	path = /obj/item/enchantingkit/weapon/litepurple_longsword
	ckeywhitelist = list("purplepineapple")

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


/datum/loadout_item/angelic_armor
	name = "Saint Robe"
	category = list("Одежда", "Донат")
	path = /obj/item/clothing/suit/roguetown/shirt/robe/lunar/angelic
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("lazurazur")

/datum/loadout_item/angelic_boots
	name = "Saint Boots"
	category = list("Обувь", "Донат")
	path = /obj/item/clothing/shoes/roguetown/angelic
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("lazurazur")

/datum/loadout_item/angelic_cloak
	name = "Saint Cloak"
	category = list("Плащи", "Донат")
	path = /obj/item/clothing/cloak/angelic
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("lazurazur")

/datum/loadout_item/angelic_coronet
	name = "Saint Coronet"
	category = list("Головные уборы", "Донат")
	path = /obj/item/clothing/head/roguetown/circlet/angelic
	donatitem = TRUE
	donat_tier = 3
	donat_ignore = list("lazurazur")
