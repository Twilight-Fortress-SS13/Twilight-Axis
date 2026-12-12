// Scaling: No storyteller slot caps or solo event. Gnoll slots come from:
//	- The Gnoll job's gnollslot_update() (storyteller-driven job slot scaling)
//	- Migrant waves (+2 slots, capped by storyteller maxcap)
/datum/antagonist/gnoll
	name = "Gnoll"
	roundend_category = "Gnolls"
	antagpanel_category = "Gnolls"
	job_rank = ROLE_GNOLL
	storyteller_antag_flags = STORYTELLER_ANTAG_SOFT

/datum/antagonist/gnoll/on_gain()
	owner.special_role = "Gnoll"
	if(ishuman(owner.current))
		ADD_TRAIT(owner.current, TRAIT_OUTLAW, TRAIT_GENERIC)

	return ..()

/datum/antagonist/gnoll/on_removal()
	. = ..()
	if(owner)
		owner.special_role = null

/mob/living/carbon/human/proc/gnoll_feed(mob/living/carbon/human/target, healing_amount = 10)
	if(!istype(target))
		return
	if(has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder) || has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder/blessed))
		to_chat(src, span_notice("My power is weakened, I cannot heal!"))
		return
	if(target.mind)
		if(target.mind.has_antag_datum(/datum/antagonist/zombie))
			to_chat(src, span_warning("I should not feed on rotten flesh."))
			return
		if(target.mind.has_antag_datum(/datum/antagonist/vampire))
			to_chat(src, span_warning("I should not feed on corrupted flesh."))
			return
		if(target.mind.has_antag_datum(/datum/antagonist/gnoll))
			to_chat(src, span_warning("I should not feed on my kin's flesh."))
			return

	to_chat(src, span_warning("I feed on succulent flesh. I feel reinvigorated."))
	return src.reagents.add_reagent(/datum/reagent/medicine/healthpot, healing_amount)

/datum/intent/simple/werewolf/gnoll

/obj/item/rogueweapon/werewolf_claw/gnoll
	name = "Gnoll Claw"
	// We are smarter, we can use our solid, steel-like claws to defend ourselves.
	wdefense = 5 // TA EDIT - ORIGINAL: 6
	force = 30 // TA EDIT - ORIGINAL: 27
	possible_item_intents = list(/datum/intent/simple/gnoll_cut, /datum/intent/simple/werewolf/gnoll, /datum/intent/mace/smash/werewolf/gnoll, /datum/intent/mace/strike/gnoll)
	special = /datum/special_intent/shin_swipe

/obj/item/rogueweapon/werewolf_claw/gnoll/right
	icon_state = "claw_r"
	wlength = WLENGTH_SHORT

/obj/item/rogueweapon/werewolf_claw/gnoll/left
	icon_state = "claw_l"
	wlength = WLENGTH_SHORT

/datum/intent/simple/werewolf/gnoll
	name = "claw"
	icon_state = "inchop"
	blade_class = BCLASS_CHOP
	attack_verb = list("claws", "mauls", "eviscerates")
	animname = "chop"
	hitsound = list('sound/combat/hits/bladed/genchop (1).ogg', 'sound/combat/hits/bladed/genchop (2).ogg', 'sound/combat/hits/bladed/genchop (3).ogg')
	hitsound = "genslash"
	penfactor = PEN_LIGHT // TA EDIT - ORIGINAL: PEN_MEDIUM
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	item_d_type = "slash"
	damfactor = 1.2 // TA EDIT - ORIGINAL: 1.4
	// TA REMOVAL START
	/*
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_CHARGED
	*/
	// TA REMOVAL END

/datum/intent/mace/smash/werewolf/gnoll
	name = "thrash"
	desc = "A powerful, smash of lycan muscle that deals normal damage but can throw a standing opponent back and slow them down, based on your strength. Ineffective below 10 strength. Slowdown & Knockback scales to your Strength up to 15 (1 - 5 tiles). Cannot be used consecutively more than every 5 seconds on the same target. Prone targets halve the knockback distance."
	icon_state = "insmash"
	maxrange = 5
	chargetime = 1
	penfactor = PEN_NONE

/datum/intent/simple/gnoll_cut
	name = "cutting claw"
	hitsound = "genslash"
	penfactor = PEN_MEDIUM // TA EDIT - ORIGINAL: PEN_LIGHT
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	icon_state = "incut"
	attack_verb = list("cuts", "slashes")
	animname = "cut"
	blade_class = BCLASS_CUT
	item_d_type = "slash"

/datum/intent/mace/strike/gnoll
	name = "armor rending strike"
	miss_text = "strikes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("punches", "strikes", "tears")

/obj/item/storage/backpack/rogue/satchel/gnoll
	name = "stained satchel"
	desc = "A fetid sack fashioned into a storage accessory. Whatever's put there inevitably comes out twice the bloody."
	mob_overlay_icon = null

// TA ADDITION START
/obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor
	slot_flags = null
	name = "gnoll skin"
	desc = "an impenetrable hide of graggar's fury"
	mob_overlay_icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon_state = "berserker"
	body_parts_covered = FULL_BODY
	body_parts_inherent = FULL_BODY
	//slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	armor = ARMOR_GNOLL_STANDARD
	blocksound = SOFTHIT
	blade_dulling = DULLING_BASHCHOP
	sewrepair = FALSE
	max_integrity = 475
	item_flags = DROPDEL

	auto_repair_mode = TRUE
	relative_repair_interval = 15 SECONDS
	interrupt_damount = 15
	blue_to_integ_ratio = 0.6

/obj/effect/proc_holder/spell/self/claws/gnoll/light
	claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/light

/obj/item/rogueweapon/werewolf_claw/gnoll/light
	wbalance = WBALANCE_SWIFT

/obj/item/rogueweapon/werewolf_claw/gnoll/light/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/light/left
	icon_state = "claw_l"

// mace

/datum/intent/mace/strike/gnoll_claw
	name = "claw strike"
	miss_text = "strikes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("clubs", "strikes", "bashes")

/datum/intent/mace/smash/gnoll_claw
	name = "claw smash"
	miss_text = "smashes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("smashes", "crushes", "pounds")

/obj/item/rogueweapon/werewolf_claw/gnoll/mace
	name = "Gnoll Bludgeon Claw"
	desc = "A blunt, heavy claw grown from lycan muscle and bone. Crushes plate and bone alike."
	possible_item_intents = list(/datum/intent/mace/strike/gnoll_claw, /datum/intent/mace/strike/dislocate)
	gripped_intents = list(/datum/intent/mace/strike/gnoll_claw, /datum/intent/mace/smash/gnoll_claw, /datum/intent/effect/daze, /datum/intent/mace/strike/dislocate)
	associated_skill = /datum/skill/combat/unarmed
	wdefense = 5
	wdefense_wbonus = 2
	force = 20
	force_wielded = 32
	sharpness = IS_BLUNT
	wbalance = WBALANCE_HEAVY
	special = /datum/special_intent/ground_smash

/obj/item/rogueweapon/werewolf_claw/gnoll/mace/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/mace/left
	icon_state = "claw_l"

// axe

/datum/intent/axe/cut/gnoll_claw
	name = "claw cut"
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("slashes", "cleaves", "rends")

/datum/intent/axe/chop/gnoll_claw
	name = "claw chop"
	miss_text = "chops the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("chops", "cleaves", "splits")

/obj/item/rogueweapon/werewolf_claw/gnoll/axe
	name = "Gnoll Cleaver Claw"
	desc = "A jagged, crystalline claw fit for anointed strength. Cuts through armour and flesh with savage efficiency."
	possible_item_intents = list(/datum/intent/axe/cut/gnoll_claw, /datum/intent/axe/chop/gnoll_claw)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/sweep)
	associated_skill = /datum/skill/combat/unarmed
	wdefense = 5
	wdefense_wbonus = 2
	force = 20
	force_wielded = 30
	wbalance = WBALANCE_HEAVY
	special = /datum/special_intent/wave_swing/vicious

/obj/item/rogueweapon/werewolf_claw/gnoll/axe/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/axe/left
	icon_state = "claw_l"

// longsword

/datum/intent/sword/cut/gnoll_claw
	name = "claw cut"
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("cuts", "slashes", "rends")

/datum/intent/sword/thrust/long/gnoll_claw
	name = "claw thrust"
	miss_text = "thrusts the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("pierces", "stabs", "skewers")

/datum/intent/sword/chop/long/gnoll_claw
	name = "claw chop"
	miss_text = "chops the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("chops", "cleaves")

/obj/item/rogueweapon/werewolf_claw/gnoll/longsword
	name = "Gnoll Longclaw"
	desc = "A long, balanced claw grown for duelling."
	possible_item_intents = list(/datum/intent/sword/cut/gnoll_claw, /datum/intent/sword/thrust/long/gnoll_claw)
	gripped_intents = list(/datum/intent/sword/cut/gnoll_claw, /datum/intent/sword/thrust/long/gnoll_claw, /datum/intent/sword/chop/long/gnoll_claw)
	associated_skill = /datum/skill/combat/unarmed
	wbalance = WBALANCE_NORMAL
	wdefense = 5
	wdefense_wbonus = 3
	force = 23
	force_wielded = 27
	special = /datum/special_intent/side_sweep

/obj/item/rogueweapon/werewolf_claw/gnoll/longsword/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/longsword/left
	icon_state = "claw_l"

// dagger

/datum/intent/dagger/thrust/gnoll_claw
	name = "claw thrust"
	miss_text = "thrusts the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("pierces", "stabs")

/datum/intent/dagger/cut/gnoll_claw
	name = "claw cut"
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("cuts", "slashes")

/obj/item/rogueweapon/werewolf_claw/gnoll/dagger
	name = "Gnoll Piercing Claw"
	desc = "A short, wicked claw built for rapid thrusts. Lightweight and well-balanced for shucking grapplers like oysters."
	possible_item_intents = list(/datum/intent/dagger/thrust/gnoll_claw, /datum/intent/dagger/thrust/pick, /datum/intent/dagger/cut/gnoll_claw, /datum/intent/dagger/sucker_punch)
	wbalance = WBALANCE_SWIFT
	wdefense = 4
	force = 22
	associated_skill = /datum/skill/combat/unarmed

/obj/item/rogueweapon/werewolf_claw/gnoll/dagger/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/dagger/left
	icon_state = "claw_l"

// spells

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/shaman
	icon_state = "shaman"
	max_integrity = 400
	auto_repair_mode_base = 90
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/templar
	icon_state = "templar"
	max_integrity = 600
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/knight
	icon_state = "knight"
	max_integrity = 800
	armor = ARMOR_GNOLL_STRONG
	// Stronger, so repair less armor when it repairs
	auto_repair_mode_base = 75
	relative_repair_interval = 25 SECONDS

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/gnoll_armor/impure
	icon_state = null
	max_integrity = 400
	auto_repair_mode_base = 90
	armor = ARMOR_GNOLL_WEAK

// TA ADDITION END
