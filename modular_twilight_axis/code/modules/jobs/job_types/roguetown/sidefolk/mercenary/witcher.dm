#define TRAIT_WITCHER "Witcher"

#define WITCHER_STANCE_HEAVY 1
#define WITCHER_STANCE_NORMAL 2 // "Группа"
#define WITCHER_STANCE_SWIFT 3

#define WITCHER_STANCE_COOLDOWN (4 SECONDS)
#define WITCHER_RHYTHM_WINDOW (5 SECONDS)
#define WITCHER_RHYTHM_MAX 5
#define WITCHER_FINISHER_GLOW_FILTER "witcher_finisher_glow"
#define WITCHER_DRAW_STRIKE_WINDOW (3 SECONDS)

#define WITCHER_TEMPO_SOURCE "witcher_group_stance"
#define WITCHER_YRDEN_RUNE_DURATION (60 SECONDS)

#define WITCHER_MEDITATE_COOLDOWN (5 MINUTES)
#define WITCHER_MEDITATE_TIME (5 MINUTES)
#define WITCHER_MEDITATE_TIME_REST (2.5 MINUTES)

#define WITCHER_TOX_MAX 100
#define WITCHER_TOX_WARN 70
#define WITCHER_TOX_SEVERE 90
#define WITCHER_TOX_DECAY_INTERVAL (12 SECONDS)

#define WITCHER_CAT_EYE_ALPHA 215

// ----------------------------------------------------------------------------
// Класс
// ----------------------------------------------------------------------------

/datum/advclass/mercenary/twilight_witcher
	name = "Aavnic Beastslayer"
	tutorial = "Tempered in the misty marshes of Sötétvíz on bitter Dendorian herbs and alchemical brews, you are an outcast monster hunter of the Aavnic Highlands. \
		Combining the ruthless, instinct-driven bladework of Szöréndnížina with forbidden toxins, battle chains, and crude arcane sigils, you take contracts no levy or city guard dares touch. \
		Steel for men, silver for the horrors of the dark — and coin to keep moving between the endless feuds of Aavnr and foreign borderlands. \
		Burghers and clergy alike shun your pale, night-keen eyes, until something stalks the dark that only you can kill."
	outfit = /datum/outfit/job/roguetown/twilight_witcher
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BRAVO)
	class_select_category = CLASS_CAT_AAVNR
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(
		/datum/species/elf/dark/raider,
		/datum/species/dwarf/mountain,
		/datum/species/dwarf/gnome,
		/datum/species/tieberian,
		/datum/species/lizardfolk,
		/datum/species/lupian,
		/datum/species/tabaxi,
		/datum/species/vulpkanin,
		/datum/species/akula,
		/datum/species/moth,
		/datum/species/dracon,
		/datum/species/anthromorph,
		/datum/species/anthromorphsmall,
		/datum/species/demihuman,
		/datum/species/halforc,
		/datum/species/kobold,
		/datum/species/goblinp,
		/datum/species/dullahan,
		/datum/species/ooze,
		/datum/species/aura,
		/datum/species/construct/metal,
		)
	origin_limits = list(/datum/virtue/origin/avar)
	maximum_possible_slots = 1
	subclass_choices = list(/datum/class_choice/witcher_training)
	traits_applied = list(
		TRAIT_WITCHER,
		TRAIT_STEELHEARTED,
		TRAIT_EXPERT_HUNTER,
		TRAIT_ALCHEMY_EXPERT,
	)
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_PER = 2,
		STATKEY_WIL = 1,
		STATKEY_CON = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/wrestling = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/class_choice/witcher_training
	name = "Training"
	options = list(
		"Medium Armor" = list(
			"traits" = list(TRAIT_MEDIUMARMOR),
			"skills" = list(
				/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
			),
			"armor" = /obj/item/clothing/suit/roguetown/armor/brigandine/manticore_gm,
			"pants" = /obj/item/clothing/under/roguetown/manticore/grandmaster,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/manticore/grandmaster,
			"desc" = "Grandmaster Manticore chainmail-reinforced armor set, medium armor training, and Journeyman wrestling & unarmed.",
		),
		"Dodge Master" = list(
			"traits" = list(TRAIT_DODGEEXPERT),
			"skills" = list(
				/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
			),
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/manticore,
			"pants" = /obj/item/clothing/under/roguetown/manticore,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/manticore,
			"desc" = "Manticore light leather armor set, dodge mastery (light/no armor only), and Journeyman knives.",
		),
	)

/datum/advclass/mercenary/twilight_witcher/New()
	. = ..()
	// Описание трейта живёт в модуле, а не в code/__DEFINES/traits.dm
	GLOB.roguetraits[TRAIT_WITCHER] = span_info("I survived the alchemical trials of Sötétvíz and the ruthless training of an Aavnic beastslayer. Sigils, sword stances, night-keen eyes, and toxic brews answer only to me.")

/datum/outfit/job/roguetown/twilight_witcher
	gloves = /obj/item/clothing/gloves/roguetown/fingerless
	wrists = /obj/item/clothing/wrists/roguetown/bracers/witcher
	shirt = /obj/item/clothing/suit/roguetown/shirt/freifechter/manticore
	pants = /obj/item/clothing/under/roguetown/manticore
	shoes = /obj/item/clothing/shoes/roguetown/boots/manticore
	belt = /obj/item/storage/belt/rogue/leather
	neck = /obj/item/storage/belt/rogue/pouch/coins/poor
	backl = /obj/item/storage/backpack/rogue/satchel
	backr = /obj/item/rogueweapon/scabbard/witcher_double/preloaded
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/alchemical/witcher/swallow = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/witcher/cat = 1,
		/obj/item/roguekey/mercenary = 1,
	)

/datum/outfit/job/roguetown/twilight_witcher/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	..(H, visualsOnly)
	if(visualsOnly || !H.mind)
		return
	H.AddComponent(/datum/component/combo_core/witcher, WITCHER_RHYTHM_WINDOW, 5)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/stance)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/aard)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/igni)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/quen)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/yrden)
	H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/witcher/meditate)

// ----------------------------------------------------------------------------
// Интенты ведьмачьего меча (иконки в стиле мастер-интентов Фрайфехтера)
// ----------------------------------------------------------------------------

/datum/intent/sword/cut/witcher
	name = "witcher cut"
	icon_state = "incutmaster"
	desc = "A swift one-handed cut. Builds combat rhythm (5 stacks charge a finisher)."

/datum/intent/sword/cut/long/witcher
	name = "witcher slash"
	icon_state = "incutmaster"
	desc = "A sweeping two-handed slash. Builds combat rhythm (5 stacks charge a finisher)."

/datum/intent/sword/thrust/long/witcher
	name = "witcher thrust"
	icon_state = "instabmaster"
	desc = "A precise thrust. Builds combat rhythm (5 stacks charge a finisher)."

/datum/intent/sword/chop/long/witcher
	name = "witcher cleave"
	icon_state = "inchop"
	desc = "A heavy downward chop. Builds combat rhythm (5 stacks charge a finisher)."

/datum/intent/sword/thrust/long/deep/witcher
	name = "witcher lunge"
	icon_state = "inlunge"
	desc = "A deep lunge aimed at armor gaps. Builds combat rhythm (5 stacks charge a finisher)."

// ----------------------------------------------------------------------------
// Клинки: привязка ЛЮБОГО длинного меча (сталь/серебро) + отбивание снарядов
// ----------------------------------------------------------------------------

/obj/item/rogueweapon/sword/long/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(!isliving(user) || !HAS_TRAIT(user, TRAIT_WITCHER))
		return
	var/datum/component/combo_core/witcher/C = user.GetComponent(/datum/component/combo_core/witcher)
	if(!C)
		return
	C.BindBlade(src)
	if(slot == ITEM_SLOT_HANDS)
		C.OnBladeDrawn(src)

/obj/item/rogueweapon/sword/long/pickup(mob/living/user)
	. = ..()
	if(!isliving(user) || !HAS_TRAIT(user, TRAIT_WITCHER))
		return
	var/datum/component/combo_core/witcher/C = user.GetComponent(/datum/component/combo_core/witcher)
	if(!C)
		return
	C.BindBlade(src)
	C.OnBladeDrawn(src)

/obj/item/rogueweapon/sword/long/dropped(mob/user, silent = FALSE)
	. = ..()
	if(QDELETED(src) || !isliving(user) || !HAS_TRAIT(user, TRAIT_WITCHER))
		return
	var/datum/component/combo_core/witcher/C = user.GetComponent(/datum/component/combo_core/witcher)
	if(C && !(loc == user || loc?.loc == user))
		C.UnbindBlade(src)

/// Отбивание стрел, болтов и метательного оружия любым длинным мечом в руках ведьмака.
/obj/item/rogueweapon/sword/long/hit_reaction(mob/living/carbon/human/owner, atom/movable/hitby, attack_text = "the projectile", final_block_chance = 0, damage = 0, attack_type = MELEE_ATTACK)
	. = ..()
	if(.)
		return TRUE
	if(!istype(owner) || !HAS_TRAIT(owner, TRAIT_WITCHER) || obj_broken)
		return FALSE
	if(!owner.is_holding(src))
		return FALSE
	if(attack_type != PROJECTILE_ATTACK && attack_type != THROWN_PROJECTILE_ATTACK)
		return FALSE

	var/mob/attacker
	if(attack_type == THROWN_PROJECTILE_ATTACK)
		var/obj/item/I = hitby
		if(istype(I) && I.thrownby)
			attacker = I.thrownby
	else if(attack_type == PROJECTILE_ATTACK)
		var/obj/projectile/P = hitby
		if(istype(P) && P.firer)
			attacker = P.firer

	if(!istype(attacker) || !owner.can_see_cone(attacker))
		return FALSE

	var/datum/component/combo_core/witcher/C = owner.GetComponent(/datum/component/combo_core/witcher)
	if(!C || C.stance == WITCHER_STANCE_HEAVY)
		return FALSE

	var/deflect_chance = (C.stance == WITCHER_STANCE_SWIFT) ? 45 : 20
	var/stam_cost = (C.stance == WITCHER_STANCE_SWIFT) ? 12 : 15
	if(owner.has_status_effect(/datum/status_effect/buff/witcher_blizzard))
		deflect_chance += 20
	if(owner.client?.chargedprog == 100 && owner.used_intent?.tranged)
		deflect_chance += 20

	if(prob(min(deflect_chance, 85)))
		owner.stamina_add(stam_cost)
		src.take_damage(floor(damage / 4))
		if(length(parrysound))
			playsound(get_turf(owner), pick(parrysound), 100)
		owner.visible_message(span_danger("[owner] deflects [hitby] cleanly with [src]!"))
		return TRUE
	return FALSE

// ----------------------------------------------------------------------------
// Компонент: стойки, ритм, финишеры, удар из ножен, токсичность, кошачьи глаза
// ----------------------------------------------------------------------------

/datum/component/combo_core/witcher
	parent_type = /datum/component/combo_core/combat_style
	dupe_mode = COMPONENT_DUPE_UNIQUE

	var/stance = WITCHER_STANCE_NORMAL
	var/next_stance_change = 0
	var/stance_swap_ready = FALSE

	var/rhythm = 0
	var/rhythm_expires = 0

	var/datum/weakref/last_drawn_blade
	var/draw_strike_until = 0

	var/toxicity = 0
	var/next_tick = 0
	var/next_tox_decay = 0

	var/list/blades = list()
	var/list/base_balance = list()
	var/list/base_item_intents = list()
	var/list/base_gripped_intents = list()

/datum/component/combo_core/witcher/Initialize(_combo_window, _max_history)
	. = ..(_combo_window, _max_history)
	if(. == COMPONENT_INCOMPATIBLE)
		return .

	START_PROCESSING(SSprocessing, src)
	RegisterSignal(owner, COMSIG_MOB_UPDATE_SIGHT, PROC_REF(_sig_update_sight))
	addtimer(CALLBACK(src, PROC_REF(ScanBlades)), 1 SECONDS)
	UpdateTempo()
	owner.update_sight()
	return .

/datum/component/combo_core/witcher/Destroy(force)
	STOP_PROCESSING(SSprocessing, src)
	for(var/obj/item/rogueweapon/W as anything in blades.Copy())
		UnbindBlade(W)
	if(owner)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift/greater)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose/severe)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_finisher_ready)
		REMOVE_TRAIT(owner, TRAIT_TEMPO, WITCHER_TEMPO_SOURCE)
		UnregisterSignal(owner, COMSIG_MOB_UPDATE_SIGHT)
		owner.update_sight()
	last_drawn_blade = null
	return ..()

/datum/component/combo_core/witcher/process()
	if(world.time < next_tick)
		return
	next_tick = world.time + 2 SECONDS

	if(!owner || owner.stat == DEAD)
		return

	if(rhythm && world.time > rhythm_expires)
		rhythm = 0
		UpdateSwiftBuff()
		UpdateRhythmVisuals()

	ScanBlades()
	for(var/obj/item/rogueweapon/W as anything in blades.Copy())
		if(QDELETED(W) || !(W.loc == owner || W.loc?.loc == owner))
			UnbindBlade(W)

	MutantPurge()

	// Эликсир "Филин": мягкое восстановление стамины каждые 2 сек
	if(owner.has_status_effect(/datum/status_effect/buff/witcher_tawny_owl))
		INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -4)

	// Медленный пассивный спад токсичности (в бою не спадает — нужна медитация или Белый мёд)
	if(toxicity > 0 && !owner.cmode && world.time >= next_tox_decay)
		toxicity = max(0, toxicity - 1)
		next_tox_decay = world.time + WITCHER_TOX_DECAY_INTERVAL

	UpdateToxicityState(TRUE)

// ---- кошачьи глаза (слабое пассивное ночное зрение) -----------------------

/datum/component/combo_core/witcher/proc/_sig_update_sight(datum/source)
	SIGNAL_HANDLER
	if(!owner)
		return
	if(owner.lighting_alpha > WITCHER_CAT_EYE_ALPHA)
		owner.lighting_alpha = WITCHER_CAT_EYE_ALPHA

// ---- клинки и удар из ножен -----------------------------------------------

/datum/component/combo_core/witcher/proc/ScanBlades()
	if(!owner || QDELETED(owner))
		return
	for(var/obj/item/rogueweapon/sword/long/W in owner.contents)
		if(!(W in blades))
			BindBlade(W)

/datum/component/combo_core/witcher/proc/BindBlade(obj/item/rogueweapon/W)
	if(!W || !istype(W, /obj/item/rogueweapon/sword/long) || (W in blades))
		return
	blades += W
	base_balance[W] = W.wbalance
	var/obj/item/rogueweapon/sword/long/LS = W
	if(!LS.master_training_active)
		base_item_intents[W] = islist(W.possible_item_intents) ? W.possible_item_intents.Copy() : null
		base_gripped_intents[W] = islist(W.gripped_intents) ? W.gripped_intents.Copy() : null
		W.possible_item_intents = list(/datum/intent/sword/cut/witcher, /datum/intent/sword/thrust/long/witcher, SWORD_STRIKE)
		W.gripped_intents = list(/datum/intent/sword/cut/long/witcher, /datum/intent/sword/thrust/long/witcher, /datum/intent/sword/chop/long/witcher, /datum/intent/sword/thrust/long/deep/witcher)
	RegisterSignal(W, COMSIG_ITEM_ATTACK_SUCCESS, PROC_REF(_sig_item_attack_success))
	ApplyStance(W)
	UpdateBladeGlow(W)

/datum/component/combo_core/witcher/proc/UnbindBlade(obj/item/rogueweapon/W)
	if(!W)
		return
	blades -= W
	if(QDELETED(W))
		base_balance -= W
		base_item_intents -= W
		base_gripped_intents -= W
		return
	UnregisterSignal(W, COMSIG_ITEM_ATTACK_SUCCESS)
	W.remove_filter(WITCHER_FINISHER_GLOW_FILTER)
	if(!isnull(base_balance[W]))
		W.wbalance = base_balance[W]
	if(W in base_item_intents)
		W.possible_item_intents = base_item_intents[W]
	if(W in base_gripped_intents)
		W.gripped_intents = base_gripped_intents[W]
	base_balance -= W
	base_item_intents -= W
	base_gripped_intents -= W
	W.update_force_dynamic()

/// Смена клинка (например, сталь -> серебро): первый удар в течение 3 сек даёт +1 бонусный стак ритма.
/datum/component/combo_core/witcher/proc/OnBladeDrawn(obj/item/rogueweapon/W)
	if(!W)
		return
	var/obj/item/rogueweapon/prev = last_drawn_blade?.resolve()
	last_drawn_blade = WEAKREF(W)
	if(prev && prev != W)
		draw_strike_until = world.time + WITCHER_DRAW_STRIKE_WINDOW
		owner.balloon_alert(owner, "Draw strike")

/datum/component/combo_core/witcher/proc/ApplyStance(obj/item/rogueweapon/W)
	switch(stance)
		if(WITCHER_STANCE_HEAVY)
			W.wbalance = WBALANCE_HEAVY
		if(WITCHER_STANCE_SWIFT)
			W.wbalance = WBALANCE_SWIFT
		else
			W.wbalance = WBALANCE_NORMAL

/datum/component/combo_core/witcher/proc/GetForceMult()
	var/base = 1
	var/per_stack = 0.04
	switch(stance)
		if(WITCHER_STANCE_HEAVY)
			base = 1.10
		if(WITCHER_STANCE_SWIFT)
			base = 0.90
	return base + (rhythm * per_stack)

/datum/component/combo_core/witcher/proc/GetStanceName()
	switch(stance)
		if(WITCHER_STANCE_HEAVY)
			return "Heavy"
		if(WITCHER_STANCE_SWIFT)
			return "Swift"
	return "Group"

/datum/component/combo_core/witcher/proc/GetStanceColor()
	switch(stance)
		if(WITCHER_STANCE_HEAVY)
			return "#ff4d2e"
		if(WITCHER_STANCE_SWIFT)
			return "#38d9f5"
	return "#2ee87c"

/datum/component/combo_core/witcher/proc/UpdateBladeGlow(obj/item/rogueweapon/W)
	if(!W || QDELETED(W))
		return
	W.remove_filter(WITCHER_FINISHER_GLOW_FILTER)
	if(rhythm >= WITCHER_RHYTHM_MAX)
		W.add_filter(WITCHER_FINISHER_GLOW_FILTER, 2, list("type" = "outline", "color" = GetStanceColor(), "size" = 1, "alpha" = 220))

/datum/component/combo_core/witcher/proc/UpdateRhythmVisuals()
	if(!owner)
		return
	for(var/obj/item/rogueweapon/W as anything in blades)
		UpdateBladeGlow(W)
	if(rhythm >= WITCHER_RHYTHM_MAX)
		owner.apply_status_effect(/datum/status_effect/buff/witcher_finisher_ready)
	else
		owner.remove_status_effect(/datum/status_effect/buff/witcher_finisher_ready)
	// Обновляем счётчик ритма на кнопке «Стойка» (maptext)
	if(owner.mind)
		for(var/obj/effect/proc_holder/spell/self/witcher/stance/S in owner.mind.spell_list)
			S.UpdateRhythmBadge(rhythm, GetStanceColor())

// ---- стойки ---------------------------------------------------------------

/datum/component/combo_core/witcher/proc/CycleStance()
	if(world.time < next_stance_change)
		to_chat(owner, span_warning("I am not ready to shift stances yet."))
		return FALSE

	var/next = stance + 1
	if(next > WITCHER_STANCE_SWIFT)
		next = WITCHER_STANCE_HEAVY
	stance = next
	next_stance_change = world.time + WITCHER_STANCE_COOLDOWN
	stance_swap_ready = TRUE

	for(var/obj/item/rogueweapon/W as anything in blades)
		if(!QDELETED(W))
			ApplyStance(W)

	UpdateSwiftBuff()
	UpdateTempo()
	UpdateRhythmVisuals()
	owner.visible_message(span_notice("[owner] shifts their combat stance."), span_notice("Stance: [GetStanceName()]."))
	owner.balloon_alert(owner, GetStanceName())
	return TRUE

/datum/component/combo_core/witcher/proc/UpdateSwiftBuff()
	if(!owner)
		return
	if(stance != WITCHER_STANCE_SWIFT || rhythm < 2 || world.time > rhythm_expires)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift/greater)
		return
	if(rhythm >= 4)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift)
		owner.apply_status_effect(/datum/status_effect/buff/witcher_swift/greater)
	else
		owner.remove_status_effect(/datum/status_effect/buff/witcher_swift/greater)
		owner.apply_status_effect(/datum/status_effect/buff/witcher_swift)

/// Групповая стойка = "я справляюсь с несколькими противниками" (TRAIT_TEMPO билда).
/// Вне этой стойки трейт снимается вместе с накопленным темпом.
/datum/component/combo_core/witcher/proc/UpdateTempo()
	if(!owner)
		return
	if(stance == WITCHER_STANCE_NORMAL)
		ADD_TRAIT(owner, TRAIT_TEMPO, WITCHER_TEMPO_SOURCE)
		return
	if(HAS_TRAIT_FROM(owner, TRAIT_TEMPO, WITCHER_TEMPO_SOURCE))
		if(ishuman(owner))
			var/mob/living/carbon/human/H = owner
			H.clear_tempo_all()
		REMOVE_TRAIT(owner, TRAIT_TEMPO, WITCHER_TEMPO_SOURCE)

/// Урезанный темпо ведьмака в Групповой стойке: потолок строго на Tempo One (1-й тир),
/// без выхода на Tempo Two / Full Tempo (без парри/доджа спиной и нулевой потери доджа).
/mob/living/carbon/human/manage_tempo()
	if(HAS_TRAIT(src, TRAIT_WITCHER) && HAS_TRAIT_FROM(src, TRAIT_TEMPO, WITCHER_TEMPO_SOURCE))
		if(length(tempo_attackers) >= TEMPO_ONE)
			apply_status_effect(/datum/status_effect/buff/tempo_one)
			remove_status_effect(/datum/status_effect/buff/tempo_two)
			remove_status_effect(/datum/status_effect/buff/tempo_three)
		else
			remove_status_effect(/datum/status_effect/buff/tempo_one)
			remove_status_effect(/datum/status_effect/buff/tempo_two)
			remove_status_effect(/datum/status_effect/buff/tempo_three)
		return
	return ..()

/// Мутант: яды, наркотики и алкоголь быстро выводятся из крови.
/datum/component/combo_core/witcher/proc/MutantPurge()
	var/mob/living/carbon/C = owner
	if(!istype(C) || !C.reagents)
		return
	for(var/datum/reagent/R as anything in C.reagents.reagent_list.Copy())
		if(istype(R, /datum/reagent/consumable/ethanol))
			C.reagents.remove_reagent(R.type, max(R.volume * 0.4, 0.5))
		else if(IsPurgeable(R))
			C.reagents.remove_reagent(R.type, R.volume)
	if(C.drunkenness > 0)
		C.drunkenness = max(0, C.drunkenness - 2)

/datum/component/combo_core/witcher/proc/IsPurgeable(datum/reagent/R)
	if(istype(R, /datum/reagent/toxin) || istype(R, /datum/reagent/drug))
		return TRUE
	if(istype(R, /datum/reagent/ozium) || istype(R, /datum/reagent/moondust) || istype(R, /datum/reagent/moondust_purest) || istype(R, /datum/reagent/herozium) || istype(R, /datum/reagent/allspice))
		return TRUE
	return !isnull(findtext("[R.type]", "poison"))

// ---- токсичность ----------------------------------------------------------

/datum/component/combo_core/witcher/proc/AddToxicity(amount)
	toxicity = clamp(toxicity + amount, 0, WITCHER_TOX_MAX)
	next_tox_decay = world.time + WITCHER_TOX_DECAY_INTERVAL
	UpdateToxicityState()

/datum/component/combo_core/witcher/proc/CanDrink(amount)
	return (toxicity + amount) <= WITCHER_TOX_MAX

/datum/component/combo_core/witcher/proc/UpdateToxicityState(do_tick = FALSE)
	if(!owner)
		return
	var/mob/living/carbon/C = iscarbon(owner) ? owner : null
	if(toxicity >= WITCHER_TOX_SEVERE)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose)
		owner.apply_status_effect(/datum/status_effect/buff/witcher_overdose/severe)
		if(do_tick)
			if(prob(55))
				owner.adjustToxLoss(3.5)
				owner.Jitter(6)
				if(C)
					C.add_nausea(4)
				owner.apply_slowdown(2 SECONDS)
				INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), 10)
				to_chat(owner, span_userdanger("Severe elixir poisoning! Black veins throb across my face as my muscles seize up!"))
			if(prob(12) && C)
				C.vomit(0, FALSE)
	else if(toxicity >= WITCHER_TOX_WARN)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose/severe)
		owner.apply_status_effect(/datum/status_effect/buff/witcher_overdose)
		if(do_tick && prob(35))
			owner.adjustToxLoss(2)
			owner.Jitter(3)
			if(C)
				C.add_nausea(2)
			INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), 6)
			to_chat(owner, span_warning("Elixir toxicity burns in my veins, blurring my sight and making my hands tremble. I need meditation or White Honey."))
	else
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose)
		owner.remove_status_effect(/datum/status_effect/buff/witcher_overdose/severe)

// ---- финишеры ритма (в духе серий W1) -------------------------------------

/datum/component/combo_core/witcher/proc/SpawnStrikeFX(turf/T, state_name, tint = null, facing = null, duration = 0.5 SECONDS)
	if(!T)
		return
	var/obj/effect/temp_visual/special_intent/fx = new(T, duration)
	fx.icon = 'icons/effects/effects.dmi'
	fx.icon_state = state_name
	if(facing)
		fx.dir = facing
	if(tint)
		fx.color = tint

/datum/component/combo_core/witcher/proc/ExecuteFinisher(mob/living/target, obj/item/rogueweapon/B)
	if(!owner || !isliving(target))
		return
	var/turf/target_turf = get_turf(target)
	var/atk_dir = get_dir(owner, target)
	var/datum/intent/used = owner.used_intent
	var/is_cut = istype(used, /datum/intent/sword/cut)
	var/is_thrust = istype(used, /datum/intent/sword/thrust)
	var/is_deep = istype(used, /datum/intent/sword/thrust/long/deep)
	var/is_chop = istype(used, /datum/intent/sword/chop)

	switch(stance)
		if(WITCHER_STANCE_HEAVY)
			if(is_cut)
				playsound(owner, 'sound/combat/rend_hit.ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "cut", "#ff8a73", atk_dir)
				SpawnStrikeFX(target_turf, "heavy_attack", "#ff4d2e", atk_dir)
				target.adjustBruteLoss(8)
				owner.balloon_alert_to_viewers("<font color='#ff4d2e'>Finisher: Heavy Slash!</font>")
				owner.visible_message(span_danger("[owner] finishes the sequence with a brutal heavy slash across [target]!"))
			else if(is_thrust)
				playsound(owner, 'sound/combat/parry/bladed/bladedsmall (3).ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "stab", "#ff8a73", atk_dir)
				SpawnStrikeFX(target_turf, "sparks", "#ffd27d")
				target.adjustBruteLoss(is_deep ? 12 : 10)
				owner.balloon_alert_to_viewers("<font color='#ff4d2e'>Finisher: Armor Pierce!</font>")
				owner.visible_message(span_danger("[owner] drives the blade deep into a gap in [target]'s guard!"))
			else if(is_chop)
				playsound(owner, 'sound/combat/sp_axe_swing1.ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "chop", "#ff8a73", atk_dir)
				SpawnStrikeFX(target_turf, "smash", "#ff4d2e")
				target.OffBalance(1 SECONDS)
				INVOKE_ASYNC(target, TYPE_PROC_REF(/mob/living, stamina_add), 16)
				owner.balloon_alert_to_viewers("<font color='#ff4d2e'>Finisher: Crushing Blow!</font>")
				owner.visible_message(span_danger("[owner] shatters [target]'s guard with a crushing overhead blow!"))
			else
				playsound(owner, 'sound/combat/ground_smash1.ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "kick_fx", "#ff8a73", atk_dir)
				SpawnStrikeFX(target_turf, "impact2", "#ff4d2e")
				INVOKE_ASYNC(target, TYPE_PROC_REF(/mob/living, stamina_add), 10)
				var/turf/push_t = get_edge_target_turf(owner, atk_dir)
				target.safe_throw_at(push_t, 1, 1, owner, force = MOVE_FORCE_EXTREMELY_STRONG)
				owner.balloon_alert_to_viewers("<font color='#ff4d2e'>Finisher: Pommel Smash!</font>")
				owner.visible_message(span_danger("[owner] slams the crossguard into [target], knocking them back!"))

		if(WITCHER_STANCE_SWIFT)
			if(is_cut)
				playsound(owner, 'sound/combat/shin_swipe.ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "cut", "#7ce8ff", atk_dir)
				SpawnStrikeFX(target_turf, "sweep_fx", "#38d9f5", atk_dir)
				target.adjustBruteLoss(5)
				INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -10)
				owner.balloon_alert_to_viewers("<font color='#38d9f5'>Finisher: Pirouette!</font>")
				owner.visible_message(span_danger("[owner] spins into a swift pirouette, slicing through [target]!"))
			else if(is_thrust)
				playsound(owner, 'sound/combat/parry/bladed/bladedsmall (3).ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "stab", "#7ce8ff", atk_dir)
				SpawnStrikeFX(target_turf, "impact1", "#38d9f5")
				target.adjustBruteLoss(is_deep ? 8 : 6)
				target.apply_slowdown(2.5 SECONDS)
				owner.balloon_alert_to_viewers("<font color='#38d9f5'>Finisher: Hamstring Thrust!</font>")
				owner.visible_message(span_danger("[owner] clips [target]'s stride with a lightning-fast thrust!"))
			else if(is_chop)
				playsound(owner, 'sound/combat/shin_swipe.ogg', 95, TRUE)
				SpawnStrikeFX(target_turf, "chop", "#7ce8ff", atk_dir)
				SpawnStrikeFX(target_turf, "sparks", "#b8f3ff")
				INVOKE_ASYNC(target, TYPE_PROC_REF(/mob/living, stamina_add), 15)
				INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -8)
				owner.balloon_alert_to_viewers("<font color='#38d9f5'>Finisher: Guard Break!</font>")
				owner.visible_message(span_danger("[owner] overwhelms [target]'s guard with a flurry of rapid strikes!"))
			else
				playsound(owner, 'sound/combat/hits/blunt/woodblunt (1).ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "strike", "#7ce8ff", atk_dir)
				SpawnStrikeFX(target_turf, "impact1", "#38d9f5")
				target.OffBalance(0.8 SECONDS)
				INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -10)
				owner.balloon_alert_to_viewers("<font color='#38d9f5'>Finisher: Pommel Jab!</font>")
				owner.visible_message(span_danger("[owner] disrupts [target]'s rhythm with a crisp pommel jab!"))

		else // WITCHER_STANCE_NORMAL (Групповая)
			var/list/ring_turfs = list()
			for(var/turf/RT in orange(1, owner))
				if(!RT.density)
					ring_turfs += RT
			if(is_cut)
				playsound(owner, 'sound/combat/sidesweep_hit.ogg', 100, TRUE)
				for(var/turf/RT as anything in ring_turfs)
					SpawnStrikeFX(RT, "sweep_fx", "#9ef5c0")
				SpawnStrikeFX(target_turf, "cut", "#2ee87c", atk_dir)
				var/list/cleave_targets = list()
				for(var/mob/living/L in oview(1, owner))
					if(L == target || L.stat == DEAD)
						continue
					cleave_targets += L
					if(cleave_targets.len >= 3)
						break
				if(cleave_targets.len)
					var/cleave_dmg = max(5, round(B.force_dynamic * 0.5))
					for(var/mob/living/extra as anything in cleave_targets)
						extra.adjustBruteLoss(cleave_dmg)
						to_chat(extra, span_danger("[owner]'s sweeping spin catches me!"))
					owner.balloon_alert_to_viewers("<font color='#2ee87c'>Finisher: Whirlwind Cleave!</font>")
					owner.visible_message(span_danger("[owner] pivots into a wide whirlwind cleave, cutting through nearby foes!"))
				else
					INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -6)
					owner.balloon_alert_to_viewers("<font color='#2ee87c'>Finisher: Wide Sweep!</font>")
			else if(is_thrust)
				target.adjustBruteLoss(5)
				playsound(owner, 'sound/combat/parry/bladed/bladedsmall (3).ogg', 100, TRUE)
				SpawnStrikeFX(target_turf, "stab", "#9ef5c0", atk_dir)
				var/turf/behind = get_step(target, atk_dir)
				var/mob/living/second
				if(behind)
					SpawnStrikeFX(behind, "stab", "#2ee87c", atk_dir)
					for(var/mob/living/L in behind)
						if(L != owner && L != target && L.stat != DEAD)
							second = L
							break
				if(!second)
					for(var/mob/living/L in oview(1, target))
						if(L != owner && L != target && L.stat != DEAD && get_dist(owner, L) <= 2)
							second = L
							break
				if(second)
					second.adjustBruteLoss(max(5, round(B.force_dynamic * 0.45)))
					to_chat(second, span_danger("[owner]'s skewering thrust reaches me as well!"))
				owner.balloon_alert_to_viewers("<font color='#2ee87c'>Finisher: Skewering Thrust!</font>")
				owner.visible_message(span_danger("[owner] drives a long skewering thrust past [target]!"))
			else if(is_chop)
				target.OffBalance(1 SECONDS)
				INVOKE_ASYNC(target, TYPE_PROC_REF(/mob/living, stamina_add), 12)
				playsound(owner, 'sound/combat/sp_axe_swing1.ogg', 100, TRUE)
				for(var/turf/RT as anything in ring_turfs)
					SpawnStrikeFX(RT, "sweep_fx", "#9ef5c0")
				SpawnStrikeFX(target_turf, "chop", "#2ee87c", atk_dir)
				for(var/mob/living/L in oview(1, owner))
					if(L == target || L.stat == DEAD)
						continue
					INVOKE_ASYNC(L, TYPE_PROC_REF(/mob/living, stamina_add), 12)
				owner.balloon_alert_to_viewers("<font color='#2ee87c'>Finisher: Crowd Breaker!</font>")
				owner.visible_message(span_danger("[owner] drives back surrounding foes with a wide cleaving arc!"))
			else
				playsound(owner, 'sound/combat/ground_smash2.ogg', 100, TRUE)
				for(var/turf/RT as anything in ring_turfs)
					SpawnStrikeFX(RT, "sweep_fx", "#9ef5c0")
				SpawnStrikeFX(target_turf, "kick_fx", "#2ee87c", atk_dir)
				for(var/mob/living/L in oview(1, owner))
					if(L.stat == DEAD)
						continue
					var/turf/pt = get_edge_target_turf(owner, get_dir(owner, L))
					L.safe_throw_at(pt, 1, 1, owner, force = MOVE_FORCE_EXTREMELY_STRONG)
				owner.balloon_alert_to_viewers("<font color='#2ee87c'>Finisher: Guard Sweep!</font>")
				owner.visible_message(span_danger("[owner] shoves surrounding foes back with a sharp sweep!"))

// ---- сигналы боя ----------------------------------------------------------

/// COMSIG_ITEM_ATTACK_SUCCESS шлётся в item_attack.dm сразу после sleep(swingdelay)
/// и непосредственно перед M.attacked_by(src, user), поэтому модификация force_dynamic
/// здесь гарантированно попадает в расчёт урона, а затем сбрасывается на следующем тике.
/datum/component/combo_core/witcher/proc/_sig_item_attack_success(datum/source, mob/living/target, mob/living/user)
	SIGNAL_HANDLER
	if(user != owner || !isliving(target))
		return

	if(world.time > rhythm_expires)
		rhythm = 0

	var/obj/item/rogueweapon/B = source
	if(istype(B) && (B in blades))
		B.update_force_dynamic()
		B.force_dynamic = round(B.force_dynamic * GetForceMult(), 1)
		addtimer(CALLBACK(B, TYPE_PROC_REF(/obj/item, update_force_dynamic)), 1)

	// На максимуме ритма удар становится финишером и сбрасывает серию
	if(rhythm >= WITCHER_RHYTHM_MAX)
		ExecuteFinisher(target, B)
		rhythm = 0
		rhythm_expires = 0
		UpdateSwiftBuff()
		UpdateRhythmVisuals()
		return

	var/gain = 1
	if(stance_swap_ready)
		gain += 1
		stance_swap_ready = FALSE
	if(world.time <= draw_strike_until)
		gain += 1
		draw_strike_until = 0

	rhythm = min(rhythm + gain, WITCHER_RHYTHM_MAX)
	rhythm_expires = world.time + WITCHER_RHYTHM_WINDOW
	UpdateSwiftBuff()
	UpdateRhythmVisuals()

	if(stance == WITCHER_STANCE_SWIFT && rhythm >= 2)
		INVOKE_ASYNC(owner, TYPE_PROC_REF(/mob/living, stamina_add), -2)
	if(rhythm >= WITCHER_RHYTHM_MAX)
		owner.balloon_alert(owner, "<font color='[GetStanceColor()]'>FINISHER READY!</font>")
	else if(rhythm >= 2)
		owner.balloon_alert(owner, "Rhythm [rhythm]/[WITCHER_RHYTHM_MAX]")

// ----------------------------------------------------------------------------
// Статус-эффекты и Квен
// ----------------------------------------------------------------------------

/// Квен: защитный барьер на коже по образцу "Bestow Ward" магов (skin_armor).
/// Слоится поверх настоящей брони, имеет прочность и таймер; при пробитии даёт вспышку.
/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/witcher_quen
	name = "Quen"
	desc = "Quen Sign: a protective ward over the skin. Absorbs blows and bursts in a blinding golden flash when shattered."
	max_integrity = 90
	armor = ARMOR_LEATHER
	ward_color = "#e8c547"

/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/witcher_quen/obj_break(damage_flag)
	if(obj_broken)
		return
	obj_broken = TRUE
	if(ward_owner)
		var/turf/WT = get_turf(ward_owner)
		ward_owner.visible_message(span_yellow("The Quen ward around [ward_owner] shatters in a golden flash!"))
		if(WT)
			new /obj/effect/temp_visual/spell_impact(WT, "#e8c547", SPELL_IMPACT_LOW)
			for(var/mob/living/L in orange(1, WT))
				if(L == ward_owner || L.stat == DEAD || L.anti_magic_check())
					continue
				L.flash_act(1, FALSE, FALSE, TRUE)
				new /obj/effect/temp_visual/spell_impact(get_turf(L), "#e8c547", SPELL_IMPACT_LOW)
				L.balloon_alert_to_viewers("&lt;font color=&#39;#e8c547&#39;&gt;Dazzled!&lt;/font&gt;")
				to_chat(L, span_warning("The golden flash of the shattering Quen dazzles my eyes!"))
	if(break_sound)
		playsound(get_turf(src), break_sound, 120, TRUE)
	addtimer(CALLBACK(src, PROC_REF(shatter_delete)), 0)

/// Быстрая стойка: ритм поднимает скорость, а с ней уклонение (бонус держится, пока идёт ритм).
/datum/status_effect/buff/witcher_swift
	id = "witcher_swift"
	status_type = STATUS_EFFECT_REFRESH
	duration = WITCHER_RHYTHM_WINDOW + 1 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_swift
	effectedstats = list(STATKEY_SPD = 1)

/datum/status_effect/buff/witcher_swift/greater
	id = "witcher_swift_greater"
	effectedstats = list(STATKEY_SPD = 2)

/atom/movable/screen/alert/status_effect/buff/witcher_swift
	name = "Rhythm: Evasion"
	desc = "Swift combat rhythm sharpens my footwork, making dodging easier."

/// Индикатор заряженного финишера в HUD.
/datum/status_effect/buff/witcher_finisher_ready
	id = "witcher_finisher_ready"
	status_type = STATUS_EFFECT_REFRESH
	duration = WITCHER_RHYTHM_WINDOW + 1 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_finisher_ready

/atom/movable/screen/alert/status_effect/buff/witcher_finisher_ready
	name = "Finisher Ready"
	desc = "Combat rhythm is at maximum — my next sword strike will unleash a finisher."

/// Умеренная интоксикация эликсирами (токсичность 70–89).
/datum/status_effect/buff/witcher_overdose
	id = "witcher_overdose"
	status_type = STATUS_EFFECT_REFRESH
	duration = 6 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/debuff/witcher_overdose
	effectedstats = list(STATKEY_PER = -3, STATKEY_WIL = -2, STATKEY_SPD = -1)

/atom/movable/screen/alert/status_effect/debuff/witcher_overdose
	name = "Toxicity"
	desc = "Elixir toxins saturate my veins (-3 PER, -2 WIL, -1 SPD), sapping stamina and causing nausea. Meditate or drink White Honey."

/// Критическая интоксикация эликсирами (токсичность >= 90).
/datum/status_effect/buff/witcher_overdose/severe
	id = "witcher_overdose_severe"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/witcher_overdose_severe
	effectedstats = list(STATKEY_PER = -4, STATKEY_WIL = -3, STATKEY_SPD = -2, STATKEY_STR = -2)

/atom/movable/screen/alert/status_effect/debuff/witcher_overdose_severe
	name = "Severe Toxicity"
	desc = "Critical elixir overdose (-4 PER, -3 WIL, -2 SPD, -2 STR)! Severe toxin damage, slowdown, and nausea — meditate or drink White Honey immediately!"

/datum/status_effect/buff/witcher_cat
	id = "witcher_cat"
	status_type = STATUS_EFFECT_REFRESH
	duration = 5 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_cat
	effectedstats = list(STATKEY_PER = 2)

/datum/status_effect/buff/witcher_cat/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_DARKVISION, "witcher_cat")
	owner.update_sight()

/datum/status_effect/buff/witcher_cat/on_remove()
	REMOVE_TRAIT(owner, TRAIT_DARKVISION, "witcher_cat")
	owner.update_sight()
	. = ..()

/atom/movable/screen/alert/status_effect/buff/witcher_cat
	name = "Cat"
	desc = "My pupils narrow to slits — I see clearly in the dark and notice more."

/datum/status_effect/buff/witcher_thunderbolt
	id = "witcher_thunderbolt"
	status_type = STATUS_EFFECT_REFRESH
	duration = 3 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_thunderbolt
	effectedstats = list(STATKEY_STR = 2)

/atom/movable/screen/alert/status_effect/buff/witcher_thunderbolt
	name = "Thunderbolt"
	desc = "Thunderbolt surges through my veins, granting heightened strength."

/datum/status_effect/buff/witcher_tawny_owl
	id = "witcher_tawny_owl"
	status_type = STATUS_EFFECT_REFRESH
	duration = 4 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_tawny_owl
	effectedstats = list(STATKEY_WIL = 1)

/atom/movable/screen/alert/status_effect/buff/witcher_tawny_owl
	name = "Tawny Owl"
	desc = "Steady, deep breath — stamina recovers faster."

/datum/status_effect/buff/witcher_blizzard
	id = "witcher_blizzard"
	status_type = STATUS_EFFECT_REFRESH
	duration = 2 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_blizzard
	effectedstats = list(STATKEY_SPD = 1)

/atom/movable/screen/alert/status_effect/buff/witcher_blizzard
	name = "Blizzard"
	desc = "Reflexes pushed to the limit — faster movement and better arrow deflection."

/datum/status_effect/buff/witcher_full_moon
	id = "witcher_full_moon"
	status_type = STATUS_EFFECT_REFRESH
	duration = 4 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_full_moon
	effectedstats = list(STATKEY_CON = 2)

/atom/movable/screen/alert/status_effect/buff/witcher_full_moon
	name = "Full Moon"
	desc = "My body hardens with endurance against heavy blows."

/datum/status_effect/buff/witcher_maribor
	id = "witcher_maribor"
	status_type = STATUS_EFFECT_REFRESH
	duration = 3 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_maribor
	effectedstats = list(STATKEY_WIL = 1)

/atom/movable/screen/alert/status_effect/buff/witcher_maribor
	name = "Maribor Forest"
	desc = "Power flows freely — Signs cost less stamina and energy."

/datum/status_effect/buff/witcher_black_blood
	id = "witcher_black_blood"
	status_type = STATUS_EFFECT_REFRESH
	duration = 20 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/buff/witcher_black_blood

/datum/status_effect/buff/witcher_black_blood/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_SILVER_BLESSED, "witcher_black_blood")

/datum/status_effect/buff/witcher_black_blood/on_remove()
	REMOVE_TRAIT(owner, TRAIT_SILVER_BLESSED, "witcher_black_blood")
	. = ..()

/atom/movable/screen/alert/status_effect/buff/witcher_black_blood
	name = "Black Blood"
	desc = "My blood is laced with silver venom — vampires and dark creatures will burn if they feed on me."

// ----------------------------------------------------------------------------
// Знаки и стойки (кнопки)
// ----------------------------------------------------------------------------

/obj/effect/proc_holder/spell/self/witcher
	name = "Witcher Ability"
	desc = "A witcher technique."
	clothes_req = FALSE
	charge_type = "recharge"
	associated_skill = /datum/skill/combat/swords
	cost = 0
	xp_gain = FALSE
	releasedrain = 0
	chargedrain = 0
	chargetime = 0
	recharge_time = 0
	warnie = "spellwarning"
	no_early_release = TRUE
	movement_interrupt = FALSE
	spell_tier = 1
	invocations = list()
	invocation_type = "none"
	hide_charge_effect = TRUE
	charging_slowdown = 0
	chargedloop = null
	action_icon = 'modular_twilight_axis/icons/mob/actions/classuniquespells/witcher.dmi'

/obj/effect/proc_holder/spell/self/witcher/proc/GetWitcher(mob/living/user)
	if(!isliving(user))
		return null
	return user.GetComponent(/datum/component/combo_core/witcher)

/obj/effect/proc_holder/spell/self/witcher/proc/GetSignCost(mob/living/user, base_cost)
	if(user?.has_status_effect(/datum/status_effect/buff/witcher_maribor))
		return max(5, round(base_cost * 0.65))
	return base_cost

/// Проверяет наличие энергии (синей полоски) и списывает стоимость Знака (стамина + энергия).
/// Возвращает FALSE и откатывает КД, если энергии не хватает.
/obj/effect/proc_holder/spell/self/witcher/proc/PaySignCost(mob/living/user, stam_base, energy_base)
	var/energy_cost = GetSignCost(user, energy_base)
	if(energy_cost > 0 && user.energy < energy_cost)
		user.balloon_alert(user, "Not enough energy to cast!")
		revert_cast(user)
		return FALSE
	var/stam_cost = GetSignCost(user, stam_base)
	if(stam_cost > 0)
		user.stamina_add(stam_cost)
	if(energy_cost > 0)
		user.energy_add(-energy_cost)
	return TRUE

/// Конус тайлов перед ведьмаком (1 тайл прямо перед собой + веер из 3 тайлов на дистанции 2).
/obj/effect/proc_holder/spell/self/witcher/proc/GetConeTurfs(mob/living/user)
	var/list/turfs = list()
	var/turf/front = get_step(user, user.dir)
	if(!front || front.density)
		return turfs
	turfs |= front
	var/turf/far = get_step(front, user.dir)
	if(far && !far.density)
		turfs |= far
	var/left_dir = turn(user.dir, 90)
	var/right_dir = turn(user.dir, -90)
	var/turf/far_left = far ? get_step(far, left_dir) : null
	var/turf/far_right = far ? get_step(far, right_dir) : null
	if(far_left && !far_left.density)
		turfs |= far_left
	if(far_right && !far_right.density)
		turfs |= far_right
	return turfs

/obj/effect/proc_holder/spell/self/witcher/proc/GetConeTargets(mob/living/user, list/cone_turfs)
	var/list/found = list()
	var/list/check_turfs = cone_turfs || GetConeTurfs(user)
	for(var/turf/T as anything in check_turfs)
		for(var/mob/living/L in T)
			if(L == user || L.stat == DEAD)
				continue
			found |= L
	return found

/// Temporary flame visual for the Igni cone.
/obj/effect/temp_visual/witcher_igni_flame
	name = "Igni flame"
	icon = 'icons/effects/fire.dmi'
	icon_state = "3"
	duration = 1.2 SECONDS
	light_outer_range = LIGHT_RANGE_FIRE
	light_color = LIGHT_COLOR_FIRE
	layer = ABOVE_MOB_LAYER

/// Short ground telegraph for Igni so nearby targets have a chance to sidestep.
/obj/effect/temp_visual/telegraph/wall/fire/witcher_igni
	duration = 0.8 SECONDS

/obj/effect/proc_holder/spell/self/witcher/stance
	name = "Stance: Group"
	desc = "Switch combat stance between Heavy, Group, and Swift. Reaching 5 rhythm stacks charges a finisher based on both your stance and chosen sword intent."
	recharge_time = WITCHER_STANCE_COOLDOWN
	antimagic_allowed = TRUE
	action_icon_state = "stance_group"
	overlay_state = "stance_group"

/obj/effect/proc_holder/spell/self/witcher/stance/proc/SyncStanceIcon(new_stance)
	var/state = "stance_group"
	var/label = "Stance: Group"
	switch(new_stance)
		if(WITCHER_STANCE_HEAVY)
			state = "stance_heavy"
			label = "Stance: Heavy"
		if(WITCHER_STANCE_SWIFT)
			state = "stance_swift"
			label = "Stance: Swift"
	name = label
	action_icon_state = state
	overlay_state = state
	if(action)
		action.name = label
		action.background_icon_state = state
		action.button_icon_state = state
		action.overlay_icon_state = state
		action.build_all_button_icons(ALL, TRUE)

/obj/effect/proc_holder/spell/self/witcher/stance/proc/UpdateRhythmBadge(rhythm_val, badge_color)
	if(!action)
		return
	var/label = ""
	if(rhythm_val >= WITCHER_RHYTHM_MAX)
		label = "MAX"
	else if(rhythm_val > 0)
		label = "[rhythm_val]/[WITCHER_RHYTHM_MAX]"
	for(var/datum/hud/H as anything in action.viewers)
		var/atom/movable/screen/movable/action_button/B = action.viewers[H]
		if(!B)
			continue
		B.maptext = label ? MAPTEXT(label) : ""
		B.maptext_x = 2
		B.maptext_y = 2

/obj/effect/proc_holder/spell/self/witcher/stance/cast(list/targets, mob/living/user)
	. = ..()
	var/datum/component/combo_core/witcher/C = GetWitcher(user)
	if(!C || !C.CycleStance())
		revert_cast(user)
		return
	SyncStanceIcon(C.stance)
	UpdateRhythmBadge(C.rhythm, C.GetStanceColor())

/obj/effect/proc_holder/spell/self/witcher/aard
	name = "Aard"
	desc = "After a brief windup, unleash a telekinetic blast in a cone ahead, hurling enemies back. Pushes further in Heavy stance."
	recharge_time = 15 SECONDS
	action_icon_state = "aard"
	overlay_state = "aard"

/obj/effect/proc_holder/spell/self/witcher/aard/cast(list/targets, mob/living/user)
	. = ..()
	if(!isliving(user) || user.incapacitated())
		revert_cast(user)
		return
	if(user.anti_magic_check())
		to_chat(user, span_warning("The Sign fails to answer."))
		revert_cast(user)
		return

	var/datum/component/combo_core/witcher/C = GetWitcher(user)
	var/heavy = (C && C.stance == WITCHER_STANCE_HEAVY)
	var/list/cone_turfs = GetConeTurfs(user)

	if(!PaySignCost(user, 22, 70))
		return
	playsound(user, 'sound/magic/gravity.ogg', 55, TRUE)
	user.visible_message(span_warning("[user] raises a hand in the Aard sign as the air trembles ahead!"))
	addtimer(CALLBACK(src, PROC_REF(ReleaseAard), user, cone_turfs, heavy), 0.5 SECONDS)

/obj/effect/proc_holder/spell/self/witcher/aard/proc/ReleaseAard(mob/living/user, list/cone_turfs, heavy)
	if(QDELETED(user) || user.stat == DEAD || user.incapacitated())
		return
	playsound(user, 'sound/magic/repulse.ogg', 65, TRUE)
	user.visible_message(span_danger("[user] thrusts their hand forward in a telekinetic blast!"))

	for(var/turf/CT as anything in cone_turfs)
		new /obj/effect/temp_visual/kinetic_blast(CT)

	for(var/mob/living/L as anything in GetConeTargets(user, cone_turfs))
		if(L.anti_magic_check())
			continue
		var/guarded = spell_guard_check(L, TRUE)
		var/push_dist = guarded ? 1 : (heavy ? 3 : 2)
		new /obj/effect/temp_visual/gravpush(get_turf(L), get_dir(user, L))
		new /obj/effect/temp_visual/spell_impact(get_turf(L), GLOW_COLOR_KINESIS, SPELL_IMPACT_LOW)
		var/turf/T = get_edge_target_turf(user, get_dir(user, L))
		L.safe_throw_at(T, push_dist, 1, user, force = MOVE_FORCE_EXTREMELY_STRONG)
		to_chat(L, span_danger("A wave of force from [user] hurls me back!"))

/obj/effect/proc_holder/spell/self/witcher/igni
	name = "Igni"
	desc = "Telegraph a cone of fire ahead, then erupt flames that apply a Scorched stack and briefly ignite anyone still inside. Does not distinguish friend from foe."
	recharge_time = 30 SECONDS
	action_icon_state = "igni"
	overlay_state = "igni"

/obj/effect/proc_holder/spell/self/witcher/igni/cast(list/targets, mob/living/user)
	. = ..()
	if(!isliving(user) || user.incapacitated())
		revert_cast(user)
		return
	if(user.anti_magic_check())
		to_chat(user, span_warning("The Sign fails to answer."))
		revert_cast(user)
		return

	var/list/cone_turfs = GetConeTurfs(user)

	if(!PaySignCost(user, 22, 100))
		return
	playsound(user, 'sound/magic/charging_fire.ogg', 70, TRUE)
	user.visible_message(span_warning("[user] weaves the Igni sign as sparks gather at their fingertips!"))

	for(var/turf/CT as anything in cone_turfs)
		new /obj/effect/temp_visual/telegraph/wall/fire/witcher_igni(CT)

	addtimer(CALLBACK(src, PROC_REF(ReleaseIgni), user, cone_turfs), 0.8 SECONDS)

/obj/effect/proc_holder/spell/self/witcher/igni/proc/ReleaseIgni(mob/living/user, list/cone_turfs)
	if(QDELETED(user) || user.stat == DEAD || user.incapacitated())
		return
	playsound(user, 'sound/magic/fireball.ogg', 80, TRUE)
	user.visible_message(span_danger("[user] unleashes a fan of searing flame!"))

	for(var/turf/CT as anything in cone_turfs)
		new /obj/effect/temp_visual/witcher_igni_flame(CT)

	for(var/mob/living/L as anything in GetConeTargets(user, cone_turfs))
		if(L.anti_magic_check())
			continue
		apply_scorch_stack(L, 1)
		L.adjust_fire_stacks(2)
		L.ignite_mob()
		L.adjustFireLoss(4)
		new /obj/effect/temp_visual/spell_impact(get_turf(L), GLOW_COLOR_FIRE, SPELL_IMPACT_LOW)
		to_chat(L, span_danger("Flames from [user]'s Igni scorch me!"))

/// Yrden: trap rune based on mage battle wards (rune_ward).
/obj/structure/rune_ward/witcher_yrden
	name = "Yrden"
	desc = "A witcher's binding rune etched into the ground. It slows and saps the stamina of whoever steps onto it."
	icon = 'icons/roguetown/misc/rune_wards.dmi'
	icon_state = "rune_stun"
	color = "#a855f7"
	light_outer_range = 2
	light_color = "#a855f7"

/obj/structure/rune_ward/witcher_yrden/rune_effect(mob/living/L)
	to_chat(L, span_warning("An Yrden rune flares beneath my feet, weighing down my limbs!"))
	playsound(src, 'sound/magic/marked.ogg', 70, TRUE)
	L.apply_slowdown(6 SECONDS)
	L.stamina_add(15)

/obj/effect/proc_holder/spell/self/witcher/quen
	name = "Quen"
	desc = "Protective Sign: coats the skin in a ward over your armor (90 integrity, 20 seconds). Shatters in a bright flash that briefly dazzles nearby foes."
	recharge_time = 45 SECONDS
	action_icon_state = "quen"
	overlay_state = "quen"
	var/quen_duration = 20 SECONDS

/obj/effect/proc_holder/spell/self/witcher/quen/cast(list/targets, mob/living/user)
	. = ..()
	var/mob/living/carbon/human/H = user
	if(!istype(H) || H.incapacitated())
		revert_cast(user)
		return
	if(H.anti_magic_check())
		to_chat(H, span_warning("The Sign fails to answer."))
		revert_cast(user)
		return

	var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/existing = H.skin_armor
	if(H.skin_armor)
		if(!istype(H.skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward))
			to_chat(H, span_warning("Something already protects my skin — Quen cannot take hold."))
			revert_cast(user)
			return
		if(existing.arcyne_armor_tier > ARCYNE_WARD_TIER_OTHER)
			to_chat(H, span_warning("A stronger ward already shields me."))
			revert_cast(user)
			return
		if(!istype(existing, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/witcher_quen))
			to_chat(H, span_warning("Another ward is already upon me."))
			revert_cast(user)
			return
		if(!PaySignCost(H, 20, 120))
			return
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/witcher_quen/old = existing
		old.obj_integrity = old.max_integrity
		old.set_duration(quen_duration)
		to_chat(H, span_notice("I renew my Quen ward."))
		return

	if(!PaySignCost(H, 20, 120))
		return
	var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/witcher_quen/ward = new(H)
	H.skin_armor = ward
	ward.setup_ward(H)
	ward.set_duration(quen_duration)
	H.visible_message(span_notice("A golden Quen ward shimmers around [H]."), span_notice("I cast the Quen sign upon myself."))

/obj/effect/proc_holder/spell/self/witcher/yrden
	name = "Yrden"
	desc = "Inscribe a trap rune ahead of you: slows and drains the stamina of the first creature to step on it. Fragile, lasts one minute."
	recharge_time = 25 SECONDS
	action_icon_state = "yrden"
	overlay_state = "yrden"

/obj/effect/proc_holder/spell/self/witcher/yrden/cast(list/targets, mob/living/user)
	. = ..()
	if(!isliving(user) || user.incapacitated())
		revert_cast(user)
		return
	if(user.anti_magic_check())
		to_chat(user, span_warning("The Sign fails to answer."))
		revert_cast(user)
		return
	var/turf/T = get_step(user, user.dir)
	if(!T || T.density)
		to_chat(user, span_warning("I cannot inscribe the Sign there."))
		revert_cast(user)
		return
	for(var/obj/structure/rune_ward/R in T)
		to_chat(user, span_warning("A rune already lies there."))
		revert_cast(user)
		return
	if(!PaySignCost(user, 18, 70))
		return
	var/obj/effect/temp_visual/telegraph/battle_ward/telegraph = new(T, 1 SECONDS)
	telegraph.icon_state = "rune_stun"
	telegraph.color = "#a855f7"
	playsound(T, 'sound/magic/chalkdraw.ogg', 65, TRUE)
	user.visible_message(span_notice("[user] etches an Yrden sign onto the ground."))
	addtimer(CALLBACK(src, PROC_REF(SpawnRune), T, WEAKREF(user), user.real_name, user.ckey || "no ckey"), 1 SECONDS)

/obj/effect/proc_holder/spell/self/witcher/yrden/proc/SpawnRune(turf/T, datum/weakref/owner_ref, owner_name, owner_ckey)
	if(!T || T.density)
		return
	var/obj/structure/rune_ward/witcher_yrden/R = new(T)
	R.owner_ref = owner_ref
	R.owner_name = owner_name
	R.owner_ckey = owner_ckey
	R.max_integrity = 50
	R.obj_integrity = 50
	QDEL_IN(R, WITCHER_YRDEN_RUNE_DURATION)

/obj/effect/proc_holder/spell/self/witcher/meditate
	name = "Meditate"
	desc = "Rest and meditate out of combat to purge elixir toxicity and recover stamina (5 minutes in the field, 2.5 minutes beside a campfire or bed)."
	recharge_time = WITCHER_MEDITATE_COOLDOWN
	antimagic_allowed = TRUE
	action_icon_state = "meditate"
	overlay_state = "meditate"

/obj/effect/proc_holder/spell/self/witcher/meditate/proc/NearRestSpot(mob/living/user)
	for(var/atom/A in view(2, user))
		if(istype(A, /obj/machinery/light/rogue/campfire) || istype(A, /obj/structure/bed))
			return TRUE
	return FALSE

/obj/effect/proc_holder/spell/self/witcher/meditate/cast(list/targets, mob/living/user)
	. = ..()
	if(!isliving(user))
		revert_cast(user)
		return
	if(user.cmode)
		to_chat(user, span_warning("I cannot meditate while in combat."))
		revert_cast(user)
		return
	var/datum/component/combo_core/witcher/C = GetWitcher(user)
	if(!C)
		revert_cast(user)
		return

	var/at_rest = NearRestSpot(user)
	var/med_time = at_rest ? WITCHER_MEDITATE_TIME_REST : WITCHER_MEDITATE_TIME
	if(at_rest)
		to_chat(user, span_notice("I settle near the warmth, close my eyes, and slow my breathing..."))
		user.visible_message(span_notice("[user] settles into quiet meditation."))
	else
		to_chat(user, span_notice("I close my eyes and slow my breathing to begin meditating..."))
		user.visible_message(span_notice("[user] closes their eyes in meditation."))

	if(!do_after(user, med_time, target = user))
		to_chat(user, span_warning("My meditation is interrupted."))
		revert_cast(user)
		return

	C.toxicity = 0
	C.UpdateToxicityState()
	user.stamina_add(-100)
	to_chat(user, span_notice("The elixir toxins clear from my veins and my strength returns."))

// ----------------------------------------------------------------------------
// Эликсиры: реагенты в стандартных алхимических склянках (alchemical vial)
// ----------------------------------------------------------------------------

/datum/reagent/witcher
	name = "witcher elixir"
	description = "An acrid witcher elixir. Laced with mutagens lethal to ordinary humans."
	reagent_state = LIQUID
	color = "#3b3b3b"
	alpha = 220
	taste_description = "searing bitterness and iron"
	scent_description = "sharp spirits and bitter herbs"
	overdose_threshold = 0
	metabolization_rate = REAGENTS_METABOLISM
	var/tox_cost = 25
	var/toxic_to_humans = TRUE

/datum/reagent/witcher/reaction_mob(mob/living/M, method = TOUCH, reac_volume, show_message = 1, touch_protection = 0)
	. = ..()
	if(method != INGEST || !iscarbon(M) || reac_volume <= 0)
		return

	var/mob/living/carbon/CM = M
	var/datum/component/combo_core/witcher/C = CM.GetComponent(/datum/component/combo_core/witcher)
	if(!HAS_TRAIT(CM, TRAIT_WITCHER) || !C)
		if(toxic_to_humans)
			CM.adjustToxLoss(round(reac_volume * 3))
			if(reac_volume >= 5)
				CM.Stun(3 SECONDS)
				CM.vomit(0, FALSE)
				to_chat(CM, span_userdanger("Vile bitterness tears through my gut! This witcher brew is poison to humans!"))
		else if(reac_volume >= 5)
			to_chat(CM, span_warning("A foul, bitter, syrupy draught."))
		return

	// 1 глоток из алхимической склянки = 10u = 1 стандартная доза
	var/doses = clamp(round(reac_volume / 10, 0.5), 0.5, 3)

	if(tox_cost > 0)
		var/added_tox = round(tox_cost * doses)
		if(C.toxicity + added_tox > WITCHER_TOX_MAX)
			C.toxicity = WITCHER_TOX_MAX
			C.UpdateToxicityState()
			CM.adjustToxLoss(18)
			CM.Jitter(6)
			CM.add_nausea(6)
			CM.vomit(0, FALSE)
			CM.balloon_alert(CM, "<font color='#ff3b3b'>OVERDOSE!</font>")
			to_chat(CM, span_userdanger("Elixir overdose! My body cannot endure any more poison! (Toxicity: [C.toxicity]/[WITCHER_TOX_MAX])"))
			return
		C.AddToxicity(added_tox)

	ApplyElixir(CM, C)
	CM.balloon_alert(CM, "<font color='[color]'>[name]</font>")
	to_chat(CM, span_info("Toxicity: [C.toxicity]/[WITCHER_TOX_MAX]."))

/datum/reagent/witcher/on_mob_life(mob/living/carbon/M)
	// Эффект уже применён мгновенно при глотке (INGEST); остаток в крови просто выводим
	if(holder && volume > 0)
		holder.remove_reagent(type, volume)
	return TRUE

/datum/reagent/witcher/proc/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	return

/datum/reagent/witcher/thunderbolt
	name = "Thunderbolt"
	description = "Thunderbolt elixir. Grants +2 STR for 3 minutes at high toxicity."
	color = "#2b6cb0"
	taste_description = "ozone and sour bitterness"
	scent_description = "burnt herbs and spirits"
	tox_cost = 40

/datum/reagent/witcher/thunderbolt/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_thunderbolt)
	to_chat(M, span_notice("Blood thunders in my temples. Strength surges through my arms."))

/datum/reagent/witcher/swallow
	name = "Swallow"
	description = "Swallow elixir. Accelerates wound regeneration and steadies stamina."
	color = "#b81d24"
	taste_description = "warm blood and wormwood"
	scent_description = "sweetish bitterness"
	tox_cost = 30

/datum/reagent/witcher/swallow/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.reagents?.add_reagent(/datum/reagent/medicine/healthpot, 10)
	M.stamina_add(-15)
	to_chat(M, span_notice("Warmth spreads through my body as wounds knit and my breath steadies."))

/datum/reagent/witcher/cat
	name = "Cat"
	description = "Cat elixir. Grants full night vision and +2 PER for 5 minutes."
	color = "#2d3748"
	taste_description = "cold ash and mint"
	scent_description = "damp stone"
	tox_cost = 30

/datum/reagent/witcher/cat/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_cat)
	to_chat(M, span_notice("My pupils narrow. The darkness turns clear as twilight."))

/datum/reagent/witcher/white_honey
	name = "White Honey"
	description = "White Honey elixir. Resets elixir toxicity to zero and purges all toxins — cancelling every active elixir buff."
	color = "#f0ead6"
	taste_description = "thick bitter honey"
	scent_description = "mint and honeycomb"
	tox_cost = 0
	toxic_to_humans = FALSE

/datum/reagent/witcher/white_honey/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	C.toxicity = 0
	C.MutantPurge()
	// Снимаем все активные баффы эликсиров, чтобы Белый Мёд не позволял бесконечно их стакать
	M.remove_status_effect(/datum/status_effect/buff/witcher_cat)
	M.remove_status_effect(/datum/status_effect/buff/witcher_thunderbolt)
	M.remove_status_effect(/datum/status_effect/buff/witcher_tawny_owl)
	M.remove_status_effect(/datum/status_effect/buff/witcher_blizzard)
	M.remove_status_effect(/datum/status_effect/buff/witcher_full_moon)
	M.remove_status_effect(/datum/status_effect/buff/witcher_maribor)
	M.remove_status_effect(/datum/status_effect/buff/witcher_black_blood)
	M.reagents?.del_reagent(/datum/reagent/medicine/healthpot)
	C.UpdateToxicityState()
	to_chat(M, span_notice("The toxins drain from my veins and my head clears, washing away every active elixir."))

/datum/reagent/witcher/tawny_owl
	name = "Tawny Owl"
	description = "Tawny Owl elixir. Accelerates stamina recovery and grants +1 WIL for 4 minutes."
	color = "#c88a2e"
	taste_description = "tart sage"
	scent_description = "spiced herbs"
	tox_cost = 25

/datum/reagent/witcher/tawny_owl/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_tawny_owl)
	to_chat(M, span_notice("My breathing grows steady and effortless."))

/datum/reagent/witcher/blizzard
	name = "Blizzard"
	description = "Blizzard elixir. Sharpens reflexes (+1 SPD and improved projectile deflection) for 2 minutes."
	color = "#7fd8f5"
	taste_description = "icy vinegar"
	scent_description = "frosty sharpness"
	tox_cost = 35

/datum/reagent/witcher/blizzard/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_blizzard)
	to_chat(M, span_notice("Time seems to stretch. Every motion around me slows."))

/datum/reagent/witcher/full_moon
	name = "Full Moon"
	description = "Full Moon elixir. Bolsters vitality (+2 CON) for 4 minutes."
	color = "#7a2e9e"
	taste_description = "bonemeal and strong spirits"
	scent_description = "heavy spiced smoke"
	tox_cost = 30

/datum/reagent/witcher/full_moon/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_full_moon)
	to_chat(M, span_notice("My body grows heavy with unnatural endurance."))

/datum/reagent/witcher/maribor
	name = "Maribor Forest"
	description = "Maribor Forest elixir. Cuts Sign stamina costs by 35% and grants +1 WIL for 3 minutes."
	color = "#2f855a"
	taste_description = "pine needles and bitter nectar"
	scent_description = "forest moss and chamomile"
	tox_cost = 30

/datum/reagent/witcher/maribor/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_maribor)
	to_chat(M, span_notice("My fingertips tingle — Signs come effortlessly now."))

/datum/reagent/witcher/black_blood
	name = "Black Blood"
	description = "Black Blood elixir. Laces your blood with silver venom (TRAIT_SILVER_BLESSED) for 20 minutes."
	color = "#1a0a1a"
	taste_description = "clotted blood and scorched silver"
	scent_description = "metal and bitter ash"
	tox_cost = 30

/datum/reagent/witcher/black_blood/ApplyElixir(mob/living/carbon/M, datum/component/combo_core/witcher/C)
	M.apply_status_effect(/datum/status_effect/buff/witcher_black_blood)
	to_chat(M, span_notice("My veins darken as acrid silver venom courses through my blood."))

// Стандартные мелкие алхимические склянки (1x1, 30u, по 10u на глоток: базовые по 2 дозы, боевые/сильные по 1 дозе)
/obj/item/reagent_containers/glass/bottle/alchemical/witcher/thunderbolt
	name = "vial of Thunderbolt"
	list_reagents = list(/datum/reagent/witcher/thunderbolt = 10)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/swallow
	name = "vial of Swallow"
	list_reagents = list(/datum/reagent/witcher/swallow = 20)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/cat
	name = "vial of Cat"
	list_reagents = list(/datum/reagent/witcher/cat = 20)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/white_honey
	name = "vial of White Honey"
	list_reagents = list(/datum/reagent/witcher/white_honey = 20)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/tawny_owl
	name = "vial of Tawny Owl"
	list_reagents = list(/datum/reagent/witcher/tawny_owl = 20)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/blizzard
	name = "vial of Blizzard"
	list_reagents = list(/datum/reagent/witcher/blizzard = 10)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/full_moon
	name = "vial of Full Moon"
	list_reagents = list(/datum/reagent/witcher/full_moon = 10)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/maribor
	name = "vial of Maribor Forest"
	list_reagents = list(/datum/reagent/witcher/maribor = 10)

/obj/item/reagent_containers/glass/bottle/alchemical/witcher/black_blood
	name = "vial of Black Blood"
	list_reagents = list(/datum/reagent/witcher/black_blood = 10)

// ----------------------------------------------------------------------------
// Полевая алхимия эликсиров (без алхим-стола, в обычные алхимические склянки)
// ----------------------------------------------------------------------------

/datum/crafting_recipe/roguetown/alchemy/witcher_base
	abstract_type = /datum/crafting_recipe/roguetown/alchemy/witcher_base
	structurecraft = null
	req_table = FALSE
	required_trait = TRAIT_WITCHER
	category = "Witcher Elixirs"
	craftdiff = 2

/datum/crafting_recipe/roguetown/alchemy/witcher_base/swallow
	name = "elixir: Swallow"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/swallow)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/calendula = 1,
		/obj/item/alch/viscera = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/thunderbolt
	name = "elixir: Thunderbolt"
	craftdiff = 3
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/thunderbolt)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/hypericum = 1,
		/obj/item/alch/bone = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/cat
	name = "elixir: Cat"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/cat)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/euphrasia = 1,
		/obj/item/alch/waterdust = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/white_honey
	name = "elixir: White Honey"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/white_honey)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/mentha = 1,
		/obj/item/alch/puresalt = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/tawny_owl
	name = "elixir: Tawny Owl"
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/tawny_owl)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/valeriana = 1,
		/obj/item/alch/salvia = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/blizzard
	name = "elixir: Blizzard"
	craftdiff = 3
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/blizzard)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/airdust = 1,
		/obj/item/alch/sinew = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/full_moon
	name = "elixir: Full Moon"
	craftdiff = 3
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/full_moon)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/symphitum = 1,
		/obj/item/alch/bonemeal = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/maribor
	name = "elixir: Maribor Forest"
	craftdiff = 3
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/maribor)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/manabloompowder = 1,
		/obj/item/alch/matricaria = 1,
	)

/datum/crafting_recipe/roguetown/alchemy/witcher_base/black_blood
	name = "elixir: Black Blood"
	craftdiff = 3
	result = list(/obj/item/reagent_containers/glass/bottle/alchemical/witcher/black_blood)
	reqs = list(
		/obj/item/reagent_containers/glass/bottle/alchemical = 1,
		/datum/reagent/consumable/ethanol/voddena = 10,
		/obj/item/alch/silverdust = 1,
		/obj/item/alch/viscera = 1,
	)
// ----------------------------------------------------------------------------
// Двойные заспинные ножны (сталь + серебро, стиль W3)
// ----------------------------------------------------------------------------

/obj/item/rogueweapon/scabbard/witcher_double
	name = "paired back scabbard"
	desc = "A twin leather back scabbard bound by cross-straps — one sheath fitted in brass for steel, the other in silver for silvered blades."
	icon = 'modular_twilight_axis/icons/obj/items/witcher_scabbard.dmi'
	icon_state = "witcher_scabbard_00"
	item_state = "witcher_scabbard_00"
	slot_flags = ITEM_SLOT_BACK
	experimental_onhip = FALSE
	experimental_onback = TRUE
	cant_strip = TRUE
	valid_blade = /obj/item/rogueweapon/sword
	invalid_blades = list(
		/obj/item/rogueweapon/sword/long/exe,
		/obj/item/rogueweapon/sword/long/martyr,
		/obj/item/rogueweapon/sword/long/exe/berserk,
	)
	var/obj/item/rogueweapon/sword/steel_sword
	var/obj/item/rogueweapon/sword/silver_sword

/obj/item/rogueweapon/scabbard/witcher_double/ComponentInitialize()
	// Не подключаем одиночный /datum/component/holster — управляем двумя слотами напрямую
	return

/obj/item/rogueweapon/scabbard/witcher_double/Initialize(mapload)
	. = ..()
	update_scabbard_icon()

/obj/item/rogueweapon/scabbard/witcher_double/Destroy()
	QDEL_NULL(steel_sword)
	QDEL_NULL(silver_sword)
	return ..()

/obj/item/rogueweapon/scabbard/witcher_double/examine(mob/user)
	. = ..()
	. += span_info("Steel sheath: [steel_sword ? steel_sword.name : "empty"].")
	. += span_info("Silver sheath: [silver_sword ? silver_sword.name : "empty"].")

/obj/item/rogueweapon/scabbard/witcher_double/get_mechanics_examine(mob/user)
	. = list()
	. += span_info("Left click with a sword to sheathe it (steel goes to the upper sheath, silver to the lower).")
	. += span_info("Left click with an empty hand to draw the steel sword (or silver if steel is empty).")
	. += span_info("Right click to draw the silver sword (or steel if silver is empty).")

/obj/item/rogueweapon/scabbard/witcher_double/proc/update_scabbard_icon(mob/living/user)
	var/state = "witcher_scabbard_[steel_sword ? 1 : 0][silver_sword ? 1 : 0]"
	icon_state = state
	item_state = state
	if(!user && isliving(loc))
		user = loc
	if(user)
		user.update_inv_back()
		user.update_inv_hands()

/obj/item/rogueweapon/scabbard/witcher_double/proc/can_fit_sword(mob/user, obj/item/rogueweapon/sword/S)
	if(!istype(S, /obj/item/rogueweapon/sword))
		return FALSE
	if(S.type in invalid_blades)
		to_chat(user, span_warning("[S] is too large to fit in [src]."))
		return FALSE
	if(!can_sheathe_item(S, user))
		return FALSE
	if(S.is_silver)
		if(silver_sword)
			to_chat(user, span_warning("The silver sheath is already occupied by [silver_sword]."))
			return FALSE
	else
		if(steel_sword)
			to_chat(user, span_warning("The steel sheath is already occupied by [steel_sword]."))
			return FALSE
	return TRUE

/obj/item/rogueweapon/scabbard/witcher_double/proc/sheathe_sword(mob/living/user, obj/item/rogueweapon/sword/S)
	if(!can_fit_sword(user, S))
		return FALSE
	if(sheathe_time && !do_after(user, sheathe_time, src, allow_movement = TRUE))
		return FALSE
	if(QDELETED(S) || !can_fit_sword(user, S))
		return FALSE
	if(!user.transferItemToLoc(S, src))
		return FALSE
	if(S.is_silver)
		silver_sword = S
	else
		steel_sword = S
	playsound(user, sheathe_sound, 55, TRUE)
	update_scabbard_icon(user)
	user.visible_message(
		span_notice("[user] slides [S] into [src]."),
		span_notice("I slide [S] into [src]."),
	)
	return TRUE

/obj/item/rogueweapon/scabbard/witcher_double/proc/draw_sword(mob/living/user, prefer_silver = FALSE)
	var/obj/item/rogueweapon/sword/target = null
	if(prefer_silver)
		target = silver_sword || steel_sword
	else
		target = steel_sword || silver_sword
	if(!target)
		return FALSE
	if(target == silver_sword)
		silver_sword = null
	else
		steel_sword = null
	target.pickup(user)
	if(!user.put_in_hands(target))
		target.forceMove(get_turf(user))
	playsound(user, sheathe_sound, 55, TRUE)
	update_scabbard_icon(user)
	user.visible_message(
		span_warning("[user] draws [target] from [src]!"),
		span_notice("I draw [target] from [src]."),
	)
	return TRUE

/obj/item/rogueweapon/scabbard/witcher_double/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/rogueweapon/sword) && isliving(user))
		sheathe_sword(user, I)
		return TRUE
	return ..()

/obj/item/rogueweapon/scabbard/witcher_double/attack_hand(mob/user)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		var/in_slot = (src == H.backl || src == H.backr || src == H.get_inactive_held_item())
		if(in_slot && (steel_sword || silver_sword))
			if(draw_sword(H, prefer_silver = FALSE))
				return
	return ..()

/obj/item/rogueweapon/scabbard/witcher_double/attack_right(mob/user)
	if(isliving(user) && (silver_sword || steel_sword))
		if(draw_sword(user, prefer_silver = TRUE))
			return TRUE
	return ..()

/obj/item/rogueweapon/scabbard/witcher_double/preloaded/Initialize(mapload)
	. = ..()
	steel_sword = new /obj/item/rogueweapon/sword/long(src)
	silver_sword = new /obj/item/rogueweapon/sword/long/silver(src)
	update_scabbard_icon()
