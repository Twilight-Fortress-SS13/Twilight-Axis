/obj/item/rogueweapon/spear/boar/kazengun
	name = "jūmonji yari"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	icon_state = "jumonjiyari"
	desc = "A spear with a long, straight head and a pair of curved blades pointing upward. A Kazengunese design, the side-blades parallel an Aavnic partizan. Its function is certainly similar, tearing the flesh of any unfortunate enough to be pierced by it."
	gripped_intents = list(/datum/intent/spear/thrust, /datum/intent/spear/cut/naginata, /datum/intent/rend/reach/partizan)
	wdefense = 7

/obj/item/rogueweapon/spear/partizan/baotha_ta
	name = "saccharine swordspear"
	desc = "Keep the rest at arm's length, lest you're burdened with the pain of rememberance."
	force = 25
	force_wielded = 35
	possible_item_intents = list(/datum/intent/sword/thrust/long, /datum/intent/sword/cut/long, /datum/intent/sword/strike, /datum/intent/sword/thrust/heavy)
	gripped_intents = list(SPEAR_THRUST, /datum/intent/spear/cut, PARTIZAN_REND, /datum/intent/spear/cut/glaive/sweep)
	special = /datum/special_intent/polearm_backstep/baothan
	wbalance = WBALANCE_SWIFT
	icon_state = "swordstaff"
	icon = 'icons/roguetown/weapons/melee/polearms64.dmi'
	parrysound = list(
	'sound/combat/parry/bladed/bladedmedium (1).ogg',
	'sound/combat/parry/bladed/bladedmedium (2).ogg',
	'sound/combat/parry/bladed/bladedmedium (3).ogg',
	)
	pickup_sound = 'sound/foley/equip/swordlarge1.ogg'
	minstr = 4
	thrown_bclass = BCLASS_PIERCE
	max_blade_int = 400
	max_integrity = 400
	throwforce = 45 //Pierce the heavens!
	wdefense = 4
	wdefense_wbonus = 5
	smeltresult = /obj/item/ingot/component/baotha
	slot_flags = ITEM_SLOT_BACK //No need for a supplemental greatweapon strap.
	equip_delay_self = 2 SECONDS
	unequip_delay_self = 2 SECONDS
	inv_storage_delay = 1 SECONDS
	icon_angle_wielded = null

/obj/item/rogueweapon/spear/partizan/baotha_ta/Initialize()
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_DEPRAVED, "SWORDSPEAR")

/obj/item/rogueweapon/spear/partizan/baotha_ta/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen") return list("shrink" = 0.7, "sx" = -14, "sy" = -8, "nx" = 9, "ny" = -6, "wx" = -6, "wy" = -6, "ex" = -1, "ey" = -4, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = -10, "sturn" = 108, "wturn" = -72, "eturn" = -10, "nflip" = 1, "sflip" = 1, "wflip" = 8, "eflip" = 1)
			if("wielded") return list("shrink" = 0.75, "sx" = 5, "sy" = -3, "nx" = -5, "ny" = -3, "wx" = -5, "wy" = -3, "ex" = 3, "ey" = -4, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = 6, "sturn" = -8, "wturn" = 10, "eturn"= -10, "nflip" = 8, "sflip" = 0, "wflip" = 8, "eflip" = 0)

/obj/item/rogueweapon/spear/partizan/baotha_ta/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_BAOTHA_WEAPON))

/obj/item/rogueweapon/spear/partizan/baotha_ta/wield(mob/living/carbon/user, show_message)
	. = ..()
	wbalance = !wbalance //Since SWIFT = 1 and NORMAL = 0, we can just do that. lol

/datum/special_intent/polearm_backstep/baothan
	name = "Beckoning backstep"
	desc = span_baotha_plain("И взмахнула Баота дланью, отринув всю любовь чужую, и воскликнула она, - \"Да надломятся ваши сердца, да познаете вы счастье в боли!\".")

/datum/special_intent/polearm_backstep/baothan/apply_hit(turf/T)
	if(get_dist(howner, T) <= min_dist)
		for(var/mob/living/L in T)
			if(L != howner)

				L.apply_slowdown(slow_dur)
				var/throwtarget = get_edge_target_turf(howner, pushdir)
				apply_generic_weapon_damage(L, dam, "blunt", BODY_ZONE_CHEST, bclass = BCLASS_BLUNT, no_pen = TRUE)
				L.apply_status_effect(/datum/status_effect/debuff/exposed, 3 SECONDS)

				L.apply_status_effect(/datum/status_effect/debuff/joybringer_druqks/spear) //Actual baothan part

				L.safe_throw_at(throwtarget, push_dist, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)
	. = ..()

/datum/status_effect/debuff/joybringer_druqks/spear
	id = "joybringer_druqks_spear"
	effectedstats = list(STATKEY_LCK = -2)
	duration = 20 SECONDS
	alert_type = null

/datum/status_effect/debuff/joybringer_druqks/spear/on_apply()
	. = ..()
	owner.overlay_fullscreen("joybringer_weeds_spear", /atom/movable/screen/fullscreen/weedsm)
	owner.overlay_fullscreen("joybringer_druqks_spear", /atom/movable/screen/fullscreen/druqks)

	ADD_TRAIT(owner, TRAIT_DRUQK, REF(src))

	if(owner.client)
		SSdroning.play_area_sound(get_area(owner), owner.client)

/datum/status_effect/debuff/joybringer_druqks/spear/on_remove()
	. = ..()
	owner.clear_fullscreen("joybringer_druqks_spear")
	owner.clear_fullscreen("joybringer_weeds_spear")

	REMOVE_TRAIT(owner, TRAIT_DRUQK, REF(src))

	if(owner.hallucination > 0)
		owner.hallucination = max(0, owner.hallucination - 15)

	if(owner.client)
		SSdroning.play_area_sound(get_area(owner), owner.client)

/datum/special_intent/balance_switch
	name = "Grip change"
	desc = "A change of grip, shifting weapon's balance towards or away from it's edge. Either provides <b>SWIFT</b> strikes or a more <b>NORMAL</b> balance."
	cooldown = 2 SECONDS

/datum/special_intent/balance_switch/process_attack()
	var/obj/item/rogueweapon/W = iparent
	W.wbalance = !W.wbalance //Since SWIFT = 1 and NORMAL = 0, we can just do that. lol
	to_chat(howner, span_baotha_plain("I change the grip on the spear. My attacks are [W.wbalance ? "SWIFT" : "NORMAL" ] now"))
	playsound(howner.loc, pick('sound/combat/weaponr1.ogg','sound/combat/weaponr2.ogg'), 100, TRUE)
	. = ..()

/obj/item/rogueweapon/halberd/bardiche/twilight_necrascythe
	name = "\"Equipoise\""
	desc = "Often wielded by the Necran Immortals, this silver scythe is claimed to be capable of bypassing all protection, striking directly at the enemy's soul."
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	icon_state = "necrascythe"
	possible_item_intents = list(/datum/intent/spear/cut/oneh, SPEAR_BASH) //bash is for nonlethal takedowns, only targets limbs
	gripped_intents = list(/datum/intent/spear/cut/bardiche, /datum/intent/rend/reach, /datum/intent/axe/chop/scythe, SPEAR_BASH)
	force_wielded = 35
	max_integrity = 300
	wdefense = 4
	is_silver = TRUE

/obj/item/rogueweapon/halberd/bardiche/twilight_necrascythe/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_NONE,\
		silver_type = SILVER_TENNITE,\
	)

/obj/item/rogueweapon/halberd/bardiche/twilight_necrascythe/preblessed/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE,\
	)
