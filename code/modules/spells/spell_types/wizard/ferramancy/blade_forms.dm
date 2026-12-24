/obj/item/rogueweapon/sword/sabre/ferramancy
	name = "arcyne khopesh"
	desc = "A khopesh of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	icon_state = "akhopesh"
	sheathe_icon = "akhopesh"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE

/obj/item/rogueweapon/huntingknife/idagger/steel/ferramancy
	name = "arcyne dagger"
	desc = "A dagger of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE

/obj/item/rogueweapon/greatsword/ferramancy
	name = "arcyne greatsword"
	wdefense_wbonus = 3 // TA EDIT START
	special = /datum/special_intent/wave_swing/greatsword
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/sword/cut/zwei/cleave, /datum/intent/sword/cut/zwei/sweep)
	alt_grips = list(/datum/alt_grip/mordhau/greatsword, /datum/alt_grip/halfsword/greatsword) // TA EDIT END
	desc = "A greatsword of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE

/obj/item/rogueweapon/greataxe/steel/doublehead/ferramancy
	name = "arcyne greataxe"
	desc = "A twin-headed greataxe of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE

/obj/item/rogueweapon/halberd/ferramancy
	name = "arcyne halberd"
	desc = "A halberd of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE

/obj/item/rogueweapon/sword/rapier/ferramancy //TA EDIT
	name = "arcyne rapier"
	desc = "A rapier of condensed arcyne energy, conjured from raw mana by a Ferramancer's will."
	color = "#3b5bdb"
	minstr = 0
	unenchantable = TRUE
	anvilrepair = null
	smeltresult = null
	associated_skill = /datum/skill/combat/arcyne
	is_implement = TRUE
