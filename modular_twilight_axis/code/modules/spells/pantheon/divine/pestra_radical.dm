// Weaker healing potential, but more attacking spells
/datum/patron/divine/pestra/radical
	miracles = list(/datum/action/cooldown/spell/touch/orison					= CLERIC_ORI,
					/obj/effect/proc_holder/spell/invoked/diagnose				= CLERIC_ORI,
					/obj/effect/proc_holder/spell/invoked/pestra_leech/radical	= CLERIC_T0,
					/datum/action/cooldown/spell/miracle/heal					= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/bloodmiracle			= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/infestation			= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/pestilent_blade		= CLERIC_T2,
					/datum/action/cooldown/spell/miracle/reversed_absolve		= CLERIC_T2,
					/datum/action/cooldown/spell/miracle/fortify				= CLERIC_T3,
					/datum/action/cooldown/spell/miracle/create_rot				= CLERIC_T3,
					/datum/action/cooldown/spell/miracle/lux_corruption			= CLERIC_T4,
					/obj/effect/proc_holder/spell/invoked/resurrect/pestra		= CLERIC_T4,
	)
	preference_accessible = FALSE

/obj/effect/proc_holder/spell/invoked/pestra_leech/radical
	chargetime = 1 SECONDS
	recharge_time = 30 SECONDS
	desc = "Manifest leeches inside of target, causing them to puke them out while absorbing some blood and causing minor poisoning."

/obj/effect/proc_holder/spell/invoked/pestra_leech/radical/cast(list/targets, mob/living/user)
	if(iscarbon(targets[1]))
		var/mob/living/carbon/C = targets[1]
		if(C.stat == DEAD)
			revert_cast()
			return FALSE
		if(spell_guard_check(C, TRUE))
			revert_cast()
			return FALSE
		if(C.anti_magic_check(TRUE, TRUE))
			revert_cast()
			return FALSE
		C.vomit()
		C.adjustToxLoss(10)
		if(C.blood_volume < BLOOD_VOLUME_NORMAL)
			C.blood_volume = min(C.blood_volume-30, BLOOD_VOLUME_NORMAL)
		C.visible_message(span_warning("[C] expels some leeches out of them!"), span_warning("Something roils within me!"))
		new /obj/item/natural/worms/leech(get_turf(C))
		if(prob( (user.get_skill_level(/datum/skill/magic/holy) * 10) ))
			new /obj/item/natural/worms/leech(get_turf(C))
		return TRUE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/infestation
	releasedrain = 20

/datum/action/cooldown/spell/miracle/reversed_absolve
	name = "Reversed Absolve"
	desc = "Transfer some of your wounds to the victim."
	background_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon_state = "flextape"
	sound = 'sound/combat/fracture/fracturewet (2).ogg'

	associated_skill = /datum/skill/magic/holy

	devotion_cost = 50
	cast_range = 8
	charge_time = 2 SECONDS
	cooldown_time = 1 MINUTES

/datum/action/cooldown/spell/miracle/reversed_absolve/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/C = cast_on
	var/mob/living/carbon/human/H = owner
	if(C = H)
		return FALSE
	if(!ishuman(C))
		return FALSE
	if(C.stat == DEAD)
		return FALSE
	if(spell_guard_check(C, TRUE))
		return FALSE
	if(C.anti_magic_check())
		return FALSE
	var/brute_amount = H.getBruteLoss()
	var/burn_amount = H.getFireLoss()
	var/tox_amount = H.getToxLoss()
	var/oxy_amount = H.getOxyLoss()
	var/list/wound_amount = H.get_wounds()
	if(wound_amount.len > 0)
		var/datum/wound/W = pick(wound_amount)
		if(!W.bodypart_owner)
			return

		var/obj/item/bodypart/cBP = C.get_bodypart(W.bodypart_owner.body_zone)
		if(!cBP)
			return

		var/new_type = translate_wound_for_target(W, C)

		if(!new_type)
			return

		var/datum/wound/newW = new new_type()

		W.copy_to(newW)

		if(W.is_clotted() || W.is_sewn())
			newW.set_bleed_rate(0)

		newW = cBP.add_wound(newW)

		if(!newW)
			cBP.receive_damage(W.whp)

		var/obj/item/bodypart/tBP = H.get_bodypart(W.bodypart_owner.body_zone)

		if(tBP)
			tBP.remove_wound(W.type)

	if(brute_amount)
		brute_amount *= 0.10
		C.adjustBruteLoss(brute_amount)
		H.adjustBruteLoss(-brute_amount)
	if(burn_amount)
		burn_amount *= 0.10
		C.adjustFireLoss(burn_amount)
		H.adjustFireLoss(-burn_amount)
	if(tox_amount)
		tox_amount *= 0.10
		C.adjustToxLoss(tox_amount)
		H.adjustToxLoss(-tox_amount)
	if(oxy_amount)
		oxy_amount *= 0.10
		C.adjustOxyLoss(oxy_amount)
		H.adjustOxyLoss(-oxy_amount)
	return TRUE

/datum/action/cooldown/spell/miracle/lux_corruption
	name = "Lux Corruption"
	desc = "Corrupt target's lux, making any healing useless for a 25 seconds!"
	background_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon_state = "rot"
	sound = 'sound/magic/whiteflame.ogg'

	associated_skill = /datum/skill/magic/holy

	devotion_cost = 50
	cast_range = 8
	charge_time = 2 SECONDS
	cooldown_time = 1 MINUTES

/datum/action/cooldown/spell/miracle/lux_corruption/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/C = cast_on
	if(!ishuman(C))
		return FALSE
	if(!C.mind)
		return FALSE
	if(C.stat == DEAD)
		return FALSE
	if(spell_guard_check(C, TRUE))
		return FALSE
	if(C.anti_magic_check())
		return FALSE
	C.apply_status_effect(/datum/status_effect/debuff/corruption)
	return TRUE

/datum/status_effect/debuff/corruption
	id = "corruption"
	effectedstats = list(STATKEY_CON = -2)
	duration = 25 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/debuff/corruption

/datum/status_effect/debuff/corruption/on_apply()
	ADD_TRAIT(owner, TRAIT_NOREGEN, TRAIT_MIRACLE)
	ADD_TRAIT(owner, TRAIT_NOHEAL, TRAIT_MIRACLE)
	. = ..()

/datum/status_effect/debuff/corruption/on_remove()
	REMOVE_TRAIT(owner, TRAIT_NOREGEN, TRAIT_MIRACLE)
	REMOVE_TRAIT(owner, TRAIT_NOHEAL, TRAIT_MIRACLE)
	. = ..()

/atom/movable/screen/alert/status_effect/debuff/corruption
	name = "Corruption"
	desc = "Your lux has been corrupted, preventing healing from any source!"

/datum/action/cooldown/spell/miracle/create_rot
	name = "Create Rot"
	desc = "Cause target to rot, forcing them to cauterize the infection, otherwise the infection will spread into deadite infection. Corpses will be turned into deadite in 10 seconds. Can also be used of food, making it rotten."
	background_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon = 'icons/mob/actions/pestraspells.dmi'
	button_icon_state = "fleshcraft"
	sound = 'sound/magic/whiteflame.ogg'

	associated_skill = /datum/skill/magic/holy

	devotion_cost = 100
	cast_range = 8
	charge_time = 2.5 SECONDS
	cooldown_time = 5 MINUTES

/datum/action/cooldown/spell/miracle/create_rot/cast(atom/cast_on)
	. = ..()
	cooldown_time = 5 MINUTES
	if(istype(cast_on, /obj/item/reagent_containers/food/snacks/rogue))
		var/obj/item/reagent_containers/food/snacks/rogue/food = cast_on
		food.become_rotten()
		cooldown_time = 5 SECONDS
		return TRUE
	else if(ishuman(cast_on))
		var/mob/living/carbon/human/C = cast_on
		if(C == owner)
			return FALSE
		if(!C.mind)
			return FALSE
		if(C.has_status_effect(/datum/status_effect/zombie_infection))
			return FALSE
		if(spell_guard_check(C, TRUE))
			return FALSE
		if(C.anti_magic_check())
			return FALSE
		if(C.stat == DEAD)
			cooldown_time = 30 SECONDS // ZOMBE ARMY
		C.apply_status_effect(/datum/status_effect/debuff/infected)
		return TRUE
	return FALSE

// You will have 1.5 minutes to burn infection and 5 minutes to prevent zombie
/datum/status_effect/debuff/infected
	id = "infected"
	effectedstats = list(STATKEY_CON = -1)
	duration = 1.5 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/debuff/infected
	var/burned = FALSE

/datum/status_effect/debuff/infected/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_PARENT_ATTACKBY, PROC_REF(on_attackby))

/datum/status_effect/debuff/infected/tick()
	. = ..()
	if(owner.stat == DEAD)
		if(!burned && !owner.has_status_effect(/datum/status_effect/zombie_infection))
			owner.apply_status_effect(/datum/status_effect/zombie_infection, 10 SECONDS)
			qdel(src)

/datum/status_effect/debuff/infected/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_PARENT_ATTACKBY)
	if(!burned && !owner.has_status_effect(/datum/status_effect/zombie_infection))
		owner.apply_status_effect(/datum/status_effect/zombie_infection, 4.5 MINUTES)

/datum/status_effect/debuff/infected/tick()
	. = ..()
	if(prob(20))
		to_chat(owner, span_danger("Your body itches really painfully... There's a strange mass on it, maybe it can be burned off with torch?"))

/datum/status_effect/debuff/infected/proc/on_attackby(datum/source, obj/item/W, mob/user, params)
	SIGNAL_HANDLER

	if(user.cmode == TRUE)
		return

	if(!istype(W, /obj/item/flashlight/flare/torch))
		return

	var/obj/item/flashlight/flare/torch/T = W
	if(!T.on)
		return

	INVOKE_ASYNC(src, PROC_REF(remove_rot), user, W)
	return COMPONENT_NO_AFTERATTACK

/datum/status_effect/debuff/infected/proc/remove_rot(mob/user, obj/item/W)
	if(!user || !W || !owner)
		return

	user.visible_message(span_notice("[user] begins carefully burning the strange mass off of [owner] with [W]."), \
							span_notice("You begin burning the strange mass off of [owner]."))

	if(!do_after(user, 3 SECONDS, target = owner))
		return

	to_chat(user, span_danger("Your succefully burned this strange mass, this was kind of dangerous..."))
	burned = TRUE
	qdel(src)

/atom/movable/screen/alert/status_effect/debuff/infected
	name = "Infected"
	desc = "Your body has been infected with rot! You must do something or infection will spread! Maybe you can BURN IT OFF with a torch?"

/datum/advclass/wretch/keeper
	name = "Radical Keeper"
	tutorial = "PESTRA ONLY! You was a keeper of the heartbeast, who was excommunicated from the church for being too radical. You were deprived of access to the most valuable thing you have in life — the heartbeast — and you wish to return to the service of this beatiful beast, taking revenge on everyone who stood in your way."
	extra_context = "This class is weak in melee combat, but has T4 miracles, divine blast, and unique pestra miracles. PESTRA ONLY!"
	outfit = /datum/outfit/job/roguetown/wretch/keeper
	class_select_category = CLASS_CAT_CLERIC
	maximum_possible_slots = 2
	category_tags = list(CTAG_WRETCH)
	subclass_stats = list(
		STATKEY_INT = 2,
		STATKEY_WIL = 5,
		STATKEY_CON = 5,
		STATKEY_STR = -5,
		STATKEY_PER = 3,
		STATKEY_SPD = 2
	)
	// I don't know why keepers can EVERYTHING
	traits_applied = list(TRAIT_MEDICINE_EXPERT, TRAIT_HOMESTEAD_EXPERT,
							TRAIT_ALCHEMY_EXPERT, TRAIT_SEWING_EXPERT,
							TRAIT_SURVIVAL_EXPERT, TRAIT_NOSTINK,
							TRAIT_NOPAIN, TRAIT_BLOOD_RESISTANCE,
							TRAIT_ZOMBIE_IMMUNE,)
	// Gets keeper traits, skills and stats, but more combat-like
	subclass_skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN, // Just to riposte without weapon, I don't think they will fight with unarmed having 5 str...
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN, // I don't think keepers will be able to grab-combat, but it gives them chance to resist grabbing.
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/masonry = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/tanning = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/butchering = SKILL_LEVEL_EXPERT,
		/datum/skill/magic/holy = SKILL_LEVEL_MASTER,
	)
	adv_stat_ceiling = list(STAT_STRENGTH = 5)
	subclass_languages = list(/datum/language/undead)
/datum/outfit/job/roguetown/wretch/keeper/pre_equip(mob/living/carbon/human/H)
	..()
	neck = /obj/item/clothing/neck/roguetown/psicross/pestra
	cloak = /obj/item/clothing/cloak/templar/pestran
	gloves = /obj/item/clothing/gloves/roguetown/angle/phys //unique to keepers, they get the armored varient
	head = /obj/item/clothing/head/roguetown/helmet/heavy/pestran/keeper
	armor = /obj/item/clothing/suit/roguetown/armor/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/courtphysician/female/keeper //aurafarming, you can always swap these out with loadout items [unique varient that only keepers get]
	belt = /obj/item/storage/belt/rogue/leather/black
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle/keeper
	beltl = /obj/item/flashlight/flare/torch/lantern
	backl = /obj/item/storage/backpack/rogue/satchel
	l_hand = /obj/item/storage/belt/rogue/surgery_bag/full/physician
	backpack_contents = list(/obj/item/rogueweapon/huntingknife/idagger/steel/parrying = 1,
								/obj/item/rogueweapon/scabbard/sheath = 1,
								/obj/item/heart_blood_vial/filled = 3,
								/obj/item/heart_blood_canister/filled = 3,
	)
	H.set_patron(/datum/patron/divine/pestra/radical)
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MAJOR, start_maxed = TRUE)
	wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/poacher(H) // Cuz of conflicts it will be poacher for now
	H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
