/obj/item/rogueweapon/flail/peasantwarflail/matthios
	wdefense = 9
	gripped_intents = list(/datum/intent/flail/strike/matthiosflail, /datum/intent/flail/smash/matthiosflail, /datum/intent/flail/bash, /datum/intent/flail/sweep)
	special = /datum/special_intent/matthios_flail_kneel

#define GAREN_WAVE1 1 SECONDS
#define GAREN_WAVE2 1.7 SECONDS

/datum/special_intent/matthios_flail_kneel
	name = "Your Time to Kneel"
	desc = "Круговой взмах цепом, задевающий и оглушающий все цели вокруг владельца. Если цель принадлежит к благородной крови, то она будет сбита с ног. Всегда наносит удар в грудь."
	tile_coordinates = list(
		list(0,0), list(1,0), list(1,-1),list(1,-2),list(0,-2),list(-1,-2),list(-1,-1),list(-1,0),\
		list(0,1, GAREN_WAVE1), list(1,1, GAREN_WAVE1), list(-1,1, GAREN_WAVE1),list(1,-3, GAREN_WAVE1),list(0,-3, GAREN_WAVE1),list(-1,-3, GAREN_WAVE1),list(-2,0, GAREN_WAVE1),list(-2,-1, GAREN_WAVE1),list(-2,-2, GAREN_WAVE1),list(2,0, GAREN_WAVE1),list(2,-1, GAREN_WAVE1),list(2,-2, GAREN_WAVE1),\
		list(0,0, GAREN_WAVE2), list(1,0, GAREN_WAVE2), list(1,-1, GAREN_WAVE2),list(1,-2, GAREN_WAVE2),list(0,-2, GAREN_WAVE2),list(-1,-2, GAREN_WAVE2),list(-1,-1, GAREN_WAVE2),list(-1,0, GAREN_WAVE2)
		)
	pre_icon = 'icons/effects/effects.dmi'
	pre_icon_state = "fx_trap_long"
	sfx_pre_delay = 'sound/combat/flail_sweep.ogg'
	respect_dir = TRUE
	delay = 0.7 SECONDS
	requires_wielding = TRUE
	respect_adjacency = FALSE
	cooldown = 30 SECONDS
	custom_delays = list(1 SECONDS)	//First wave is delayed.
	stamcost = 25	//Stamina cost
	var/slow_init = 3 SECONDS
	var/exposed_init = 5 SECONDS
	var/offbalanced_init = 3.5 SECONDS
	var/knockdown = 4 SECONDS
	var/immobilize_init = 3 SECONDS
	var/dam = 30
	var/self_immob = 2.5 SECONDS
	var/self_clickcd = 3 SECONDS
	var/hitcount = 0
	var/list/wave_mults = list(1, 1.5, 2)

#undef GAREN_WAVE1
#undef GAREN_WAVE2

/datum/special_intent/matthios_flail_kneel/_reset()
	hitcount = initial(hitcount)
	. = ..()

/datum/special_intent/matthios_flail_kneel/npc_use_chance(mob/living/user, atom/target)
	var/list/count = npc_count_nearby(user, 1)
	var/enemies = count[1]
	if(enemies >= 3)
		return 100
	if(enemies == 2 && !count[2])
		return 10
	return 0

/datum/special_intent/matthios_flail_kneel/on_create()
	if(howner)
		howner.Immobilize(self_immob)
		howner.apply_status_effect(/datum/status_effect/debuff/clickcd, self_clickcd)

/datum/special_intent/matthios_flail_kneel/post_delay(list/turfs)
	hitcount++
	. = ..()
	playsound(howner, 'sound/combat/wooshes/bladed/wooshlarge (3).ogg', 100, TRUE)

/datum/special_intent/matthios_flail_kneel/apply_hit(turf/T)
	for(var/mob/living/victim in T)
		if(victim != howner)
			apply_generic_weapon_damage(victim, dam * (LAZYACCESS(wave_mults, hitcount) || 1), "blunt", BODY_ZONE_CHEST, bclass = BCLASS_BLUNT, no_pen = TRUE)
			if(hitcount == length(wave_mults))	//Last hit deals a bit of extra damage to integrity only. Facetanking it is highly discouraged!
				apply_generic_weapon_damage(victim, (dam * 0.8), "blunt", BODY_ZONE_CHEST, bclass = BCLASS_BLUNT, no_pen = TRUE)
			victim.apply_slowdown(slow_init)
			victim.Immobilize(immobilize_init)
			victim.apply_status_effect(/datum/status_effect/debuff/exposed, exposed_init)
			if(HAS_TRAIT(victim, TRAIT_NOBLE))
				victim.Knockdown(knockdown)
				victim.drop_all_held_items()
				victim.OffBalance(offbalanced_init)
				victim.Stun(5 SECONDS)
				playsound(howner, 'sound/combat/flail_sweep_hit_major.ogg', 100, TRUE)
			else
				playsound(howner, 'sound/combat/flail_sweep_hit_minor.ogg', 100, TRUE)
	..()
