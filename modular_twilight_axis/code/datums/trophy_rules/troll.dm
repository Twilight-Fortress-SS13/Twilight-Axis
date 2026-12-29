/obj/item/natural/head/troll
	var/trophy_rank = 1
	var/list/trophy_damage_types = list("stab", "slash", "piercing", "blunt")

/obj/item/natural/head/troll/axe
	trophy_rank = 2

/obj/item/natural/head/troll/axe/Initialize(mapload)
	// Roll once for this head, not each time the hook rebuilds its effects.
	trophy_damage_types = list(pick(trophy_damage_types))
	return ..()

/obj/item/natural/head/troll/cave
	trophy_rank = 3

/obj/item/natural/head/troll/proc/trophy_bonus_text()
	if(trophy_rank == 1)
		return "10% less armor wear from [english_list(trophy_damage_types)]."
	return "+1 armor against [english_list(trophy_damage_types)]."

/obj/item/natural/head/troll/examine(mob/user)
	. = ..()
	. += span_info("Trophy bonus: [trophy_bonus_text()]")

/datum/trophy_rule/troll_armor
	name = "troll armor"
	group_id = TROPHY_GROUP_ARMOR

/datum/trophy_rule/troll_armor/matches(obj/item/I)
	return istype(I, /obj/item/natural/head/troll)

/datum/trophy_rule/troll_armor/get_score(obj/item/natural/head/troll/I)
	return I.trophy_rank

/datum/trophy_rule/troll_armor/build_effect(obj/item/natural/head/troll/I)
	var/datum/trophy_effect/armor/E = new
	E.group_id = group_id
	E.effect_type = TROPHY_EFFECT_ARMOR
	E.damage_types = I.trophy_damage_types
	if(I.trophy_rank == 1)
		E.wear_multiplier = 0.9
	else
		E.value = 1
	E.message = "Troll trophy: [I.trophy_bonus_text()]"
	return E
