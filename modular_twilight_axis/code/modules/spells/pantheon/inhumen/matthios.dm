GLOBAL_LIST_INIT(ta_matthios_authority_symbols, list(
	/obj/item/rope,
	/obj/item/clothing/cloak/tabard/stabard/surcoat/guard,
	/obj/item/clothing/cloak/tabard/stabard/guard,
	/obj/item/clothing/cloak/tabard/knight,
	/obj/item/clothing/cloak/tabard/stabard/surcoat/bailiff,
	/obj/item/rogueweapon/mace/cudgel/flanged/justice,
	/obj/item/clothing/suit/roguetown/armor/brigandine/retinue,
	/obj/item/rogueweapon/lordscepter,
	/obj/item/clothing/head/roguetown/crown,
	/obj/item/clothing/head/roguetown/circlet,
	/obj/item/clothing/ring/signet,
	/obj/item/clothing/head/roguetown/priestmask,
	/obj/item/clothing/neck/roguetown/ornateamulet/noble,
	/obj/item/clothing/neck/roguetown/psicross/astrata,
	/obj/item/clothing/neck/roguetown/psicross/silver/astrata,
	/obj/item/rogueweapon/woodstaff/aries
))

#define EQUALIZED_GLOW "equalizer glow"
#define CROWNFORTHEKING_GLOW "crown for the king glow"
#define FREEDOM_FILTER "freedom glow"
#define WEIGHTOFCHAINS_GLOW "weight of chains glow"

//T0

/obj/item/pocketsand
	name = "pocket sand"
	desc = "A fistful of fine, irritating sand. Guaranteed to be clawing at the eyes of the unwise."
	icon = 'icons/roguetown/items/natural.dmi'
	icon_state = "clod1"
	w_class = WEIGHT_CLASS_SMALL
	dropshrink = 0
	throwforce = 0
	throw_speed = 1
	grid_width = 32
	grid_height = 32

/obj/item/pocketsand/throw_impact(atom/hit_atom)
	var/turf/T = get_turf(hit_atom)
	if(isliving(hit_atom))
		var/mob/living/target = hit_atom
		if(!target.mind || istype(target, /mob/living/simple_animal))
			target.adjustBruteLoss(5)
		if(iscarbon(target))
			target.blur_eyes(5)
			target.adjust_blurriness(10)
			target.blind_eyes(1.5)
		target.visible_message(
			span_warning("[target] is blasted with a cloud of sand!"),
			span_warning("Sand gets into my eyes! I can't see!")
		)
		target.emote("pain")
		target.apply_status_effect(/datum/status_effect/debuff/clickcd, 3 SECONDS)
	playsound(T, 'sound/items/firesnuff.ogg', 100)
	qdel(src)

/datum/action/cooldown/spell/matthios/freemans_tools
	spell_color = PATRON_COLOR_MATTHIOS
	desc = "A simple prayer to the Free-God Matthios, for tools of liberation and struggle.<br><br>His will manifests in three forms: gutter-born arts of the freemen, gilded tools of blessed liberation, or by granting the bases of Malchem, a form of primordial alchemy so impossible it is oft mistaken for sorcery."
	options = list(
		//a simple 'blinds u for 1 sec' throwable
		"Pocket Sand" = list(
			path = /obj/item/pocketsand,
			m_cooldown = 60 SECONDS,
			m_devotion = 10,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Rogue Arts",
			lines = list("Попробуй увернись!", "Горсть свободы!", "Лови подарочек!", "Береги глаза!", "Работает просто чудесно!")
		),
		//basically just lesser knock
		"Gilded Lockpick" = list(
			path = /obj/item/melee/touch_attack/lesserknock/matthios,
			m_cooldown = 5 SECONDS,
			m_devotion = 10,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Gilded Tools",
			lines = list("+Направь мою руку, Маттиос.", "+Ни один замок не удержит тех, кто свободен!", "+Твой инструмент приведет нас к свободе!")
		),
		//freely spawns 400 mammon!!! no wae! is this trve?!!?!??
		"Pouch of Smuggling" = list(
			path = /obj/item/storage/belt/rogue/pouch/matthios,
			m_cooldown = 10 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Rogue Arts",
			lines = list("+Маттиос, убереги наши запасы.", "+Жадные охочи до наших богатств, но не видать им злата свободного люда...", "+Твои инструменты да уберегут наши трофеи...")
		),
		//makes failed lockpicking attempts muffled
		"Gilded Dexterous Gloves" = list(
			path = /obj/item/clothing/gloves/roguetown/fingerless_leather/muffle_matthios,
			m_cooldown = 5 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Gilded Tools",
			lines = list("+Руки мастера действуют бесшумно.", "+В тишине мы готовим наш удар по тирании.", "+Ловкость рук и никакого мошенничества.")
		),
		//makes your footsteps muffled
		"Gilded Muffled Boots" = list(
			path = /obj/item/clothing/shoes/roguetown/boots/muffle_matthios,
			m_cooldown = 5 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_APPRENTICE,
			category = "Gilded Tools",
			lines = list("+Я иду в Его тени, неслышим и незрим.", "+Они не смогут сковать того, кого не услышат.")
		),
		//enables piss night vision and sets your lockpick timer to 3 secs, makes you insane over time and prolonged use
		"Gilded Lockpicking Specs" = list(
			path = /obj/item/clothing/mask/rogue/spectacles/matthios,
			m_cooldown = -1, // this is too stronk, so only 1 allowed now
			m_devotion = 200,
			m_rank = SKILL_LEVEL_EXPERT,
			category = "Gilded Tools",
			lines = list("+Маттиос, укажи мне путь.","+Сквозь засовы и замки, я вижу цель нашей борьбы.","+Маттиос, открой мне истину во тьме.")
		),
		//normal chains that bind nobility faster
		"Gilded Chains" = list(
			path = /obj/item/rope/chain/matthios,
			m_cooldown = 10 MINUTES,
			m_devotion = 200,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Gilded Tools",
			lines = list("Маттиос! Оковы для хозяев!", "Ты не уйдешь от справедливости народа!", "Скуем же тиранов их же цепями!")
		),
		//enables thieves' cant when worn on neck
		"Gilded Amulet of Matthios" = list(
			path = /obj/item/clothing/neck/roguetown/psicross/inhumen/mgilded,
			m_cooldown = 30 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_NONE,
			category = "Gilded Tools",
			lines = list("+Маттиос, я вверяю себя в твои руки.", "+Господин Ничего, я несу твое знамя с гордостью.", "+Отец Свободы, твоя воля да будет исполнена.")
		),
		//miralchemy mode on
		"Vial of Firstlaw" = list(
			path = /obj/item/matthios_canister/firstlaw,
			m_cooldown = 1 MINUTES,
			m_devotion = 75,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		//turns 10 organic items into 1 rich food of choice (that will often be burned mess or bread if you're not starving to death)
		"Vial of Kingsfeast Base" = list(
			path = /obj/item/matthios_canister/kingsfeast,
			m_cooldown = 2 MINUTES,
			m_devotion = 25,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		//basically turns water or fruits into wine, if used with blood or lux instead, becomes Kingsblood
		"Vial of Kingswine Base" = list(
			path = /obj/item/matthios_canister/kingswine,
			m_cooldown = 2 MINUTES,
			m_devotion = 25,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		//makes you honk shoo mimimi, while restoring energy over time
		"Vial of Goodnite Base" = list(
			path = /obj/item/matthios_canister/goodnite,
			m_cooldown = 2 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_APPRENTICE,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		//a 4 use vial of mending
		"Vial of Warsmith Base" = list(
			path = /obj/item/matthios_canister/warsmith,
			m_cooldown = 2 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		// idk what else, but it should be used by baothans, something they'll want a lot
/*		"Vial of Liquid Desire Base" = list(
			path = /obj/item/matthios_canister/baotha,
			m_cooldown = 10 MINUTES,
			m_rank = SKILL_LEVEL_MASTER,
			category = "Malchem Vials",
			lines = list("Matthios, provide the base, I shall complete thy work!", "Matthios! Deliver unto me the truth of alchemy!", "Lord of Exchange, I shall finish thy work!")
		),
		// same idea but graggarites
		"Vial of Liquid Bloodlust Base" = list(
			path = /obj/item/matthios_canister/graggar,
			m_cooldown = 10 MINUTES,
			m_rank = SKILL_LEVEL_MASTER,
			category = "Malchem Vials",
			lines = list("Matthios, provide the base, I shall complete thy work!", "Matthios! Deliver unto me the truth of alchemy!", "Lord of Exchange, I shall finish thy work!")
		),
		// same idea but zizoids
		"Vial of Liquid Progress Base" = list(
			path = /obj/item/matthios_canister/zizo,
			m_cooldown = 10 MINUTES,
			m_rank = SKILL_LEVEL_MASTER,
			category = "Malchem Vials",
			lines = list("Matthios, provide the base, I shall complete thy work!", "Matthios! Deliver unto me the truth of alchemy!", "Lord of Exchange, I shall finish thy work!")
		),
		// the og idea was to make this deconvert nobles but idk now
		"Vial of Liquid Freedom Base" = list(
			path = /obj/item/matthios_canister/matthios,
			m_cooldown = 10 MINUTES,
			m_rank = SKILL_LEVEL_MASTER,
			category = "Malchem Vials",
			lines = list("Matthios, provide the base, I shall complete thy work!", "Matthios! Deliver unto me the truth of alchemy!", "Lord of Exchange, I shall finish thy work!")
		),*/

		// a spicy, explosive, very, very difficult-to-make revive vial, uses all herbs in the world and 1 of any lux type
		"Vial of Lyfestruth Base" = list(
			path = /obj/item/matthios_canister/lyfestruth,
			m_cooldown = 30 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_EXPERT,
			category = "Malchem Vials",
			lines = list("+Маттиос, дай мне основу, и я закончу твою работу!", "+Маттиос, ниспошли мне истину алхимии!", "+О Маттиос, я закончу то, что ты начал!")
		),
		// a spicy, explosive grenade that ignites over a massive area, making tennites and nobles roll in agony and go insane
		// but in my BETTER JUDGEMENT, this is just my early april fools joke, go to sleep my child
//		"Vial of Truthsnuke Base" = list(
//			path = /obj/item/matthios_canister/truthsnuke,
//			m_cooldown = -1, // single use
//			m_rank = SKILL_LEVEL_MASTER, // exclusive to devotee missionary/heretics
//			category = "Malchem Vials",
//			lines = list("Matthios, provide the base, I shall complete thy work!", "Matthios! Deliver unto me the truth of alchemy!", "Lord of Exchange, I shall finish thy work!")
//		),
		// MIGHT be enough tools but this thing here lets anyone add anything as much as they want, have fun!
		// I'll probably reuse this as a template for a Zizo Artificery miracle in the future.
	)

/obj/item/roguecoin/gold/matthios
	desc = "A gold coin bearing a stylized portrait of Kaiser Alister II Grenzelhoft and the Cross of the Eleven. Minted by the Imperial Treasury, these coins can be found all across the Western Kingdoms."

/obj/effect/proc_holder/spell/invoked/appraise
	overlay_state = "apprise"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW

/obj/effect/proc_holder/spell/self/twilight_shacklebreaker
	name = "Shacklebreaker"
	desc = "Break anything restraining you, and protect yourself from being slowed down further."
	overlay_state = "shacklebreaker"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	recharge_time = 3 MINUTES
	invocations = list("Отец, сломи мои цепи.",
		"Маттиос, не дай им сдержать меня.",
		"Отец Свободы, разрушь эти цепи."
	)
	invocation_type = "whisper"
	sound = 'sound/misc/chain_snap.ogg'
	releasedrain = 30
	miracle = TRUE
	devotion_cost = 40
	antimagic_allowed = FALSE

/obj/effect/proc_holder/spell/self/twilight_shacklebreaker/cast(list/targets, mob/user)
	. = ..()
	if(!ishuman(user))
		revert_cast()
		return FALSE
	var/mob/living/carbon/human/H = user
	if(H.buckled)
		H.buckled.unbuckle_mob(H, TRUE)
	if(H.handcuffed)
		var/obj/item/I = H.handcuffed
		H.clear_cuffs(I, cuff_break = TRUE)
	if(H.legcuffed)
		var/obj/item/I = H.legcuffed
		H.clear_cuffs(I, cuff_break = TRUE)
	H.apply_status_effect(/datum/status_effect/buff/twilight_freedom)
	return TRUE

/datum/status_effect/buff/twilight_freedom
	id = "twilight_freedom"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twilight_freedom
	effectedstats = list(STATKEY_SPD = 3)
	var/outline_color = "#713b6d"
	duration = 15 SECONDS

/datum/status_effect/buff/twilight_freedom/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_IGNORESLOWDOWN, TRAIT_MIRACLE)
	var/holyskill = owner.get_skill_level(/datum/skill/magic/holy)
	duration = ((15 SECONDS) * holyskill)
	var/filter = owner.get_filter(FREEDOM_FILTER)
	if(!filter)
		owner.add_filter(FREEDOM_FILTER, 2, list("type" = "outline", "color" = outline_color, "alpha" = 60, "size" = 2))
	return TRUE

/datum/status_effect/buff/twilight_freedom/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_IGNORESLOWDOWN, TRAIT_MIRACLE)
	owner.remove_filter(FREEDOM_FILTER)

/obj/effect/proc_holder/spell/invoked/twilight_weightofchains
	name = "Weight of Chains"
	desc = "Make those who would oppress others feel the burden of the chains they wield, slowing them down for each symbol of oppression they have on their person."
	overlay_state = "weightofchains"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	clothes_req = FALSE
	associated_skill = /datum/skill/magic/holy
	chargedloop = /datum/looping_sound/invokeascendant
	sound = 'sound/magic/ENDVRE.ogg'
	chargedrain = 0
	chargetime = 15
	releasedrain = 30
	devotion_cost = 30
	no_early_release = TRUE
	antimagic_allowed = TRUE
	movement_interrupt = FALSE
	recharge_time = 2 MINUTES
	range = 4

/obj/effect/proc_holder/spell/invoked/twilight_weightofchains/cast(list/targets, mob/living/user)
	if(ishuman(targets[1]))
		var/mob/living/target = targets[1]
		var/has_chains = checksymbolsofauthority(target)
		if(has_chains == 0)
			to_chat(user, "<font color='yellow'>[target] wields no symbols of oppression... Perhaps I have misjudged them?</font>")
			revert_cast()
			return FALSE
		else
			switch(rand(1,3))
				if(1)
					user.say("Почувствуй вес наших оков!")
				if(2)
					user.say("Побудь в шкуре тех, кого ты угнетаешь!")
				if(3)
					user.say("Нам нечего терять, кроме наших цепей!")
			target.apply_status_effect(/datum/status_effect/debuff/twilight_weightofchains, has_chains)
			return TRUE
	revert_cast()
	return FALSE

/obj/effect/proc_holder/spell/invoked/twilight_weightofchains/proc/checksymbolsofauthority(atom/movable/target)
	var/symbols = 0
	for(var/obj/item/I in target.contents)
		if(is_type_in_list(I, GLOB.ta_matthios_authority_symbols))
			symbols++
		if(I.contents)
			symbols += checksymbolsofauthority(I)
	return symbols

/datum/status_effect/debuff/twilight_weightofchains
	id = "twilight_weightofchains"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/twilight_weightofchains
	effectedstats = list(STATKEY_SPD = -2)
	duration = 1 MINUTES
	var/outline_colour = "#3f3149"

/datum/status_effect/debuff/twilight_weightofchains/on_creation(mob/living/new_owner, has_chains = 1)
	src.effectedstats = list(STATKEY_SPD = -1 * (has_chains * 2))
	return ..()

/datum/status_effect/debuff/twilight_weightofchains/on_apply()
	. = ..()
	owner.add_filter(WEIGHTOFCHAINS_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))
	owner.visible_message(span_warning("[src] stumbles, suddenly finding it difficult to move!"), \
		span_userdanger("Suddenly, my equipment seems to weight a lot more than it used to! Its slowing me down!"))

/datum/status_effect/debuff/twilight_weightofchains/on_remove()
	. = ..()
	owner.remove_filter(WEIGHTOFCHAINS_GLOW)
	to_chat(owner, "<font color='yellow'>My equipment feels normal again.</font>")

// T1

/obj/effect/proc_holder/spell/invoked/twilight_equalize
	name = "Equalize"
	desc = "Force equality with the target, empowering yourself to match their Strength."
	overlay_state = "equalize"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	clothes_req = FALSE
	associated_skill = /datum/skill/magic/holy
	chargedloop = /datum/looping_sound/invokeascendant
	sound = 'sound/magic/swap.ogg'
	chargedrain = 0
	chargetime = 15
	invocations = list("Сразись с кем-то твоего размера!",
		"Иди сюда и сражайся на равных, трус!"
	)
	invocation_type = "shout"
	releasedrain = 60
	devotion_cost = 40
	no_early_release = TRUE
	antimagic_allowed = TRUE
	movement_interrupt = FALSE
	recharge_time = 2 MINUTES
	range = 4

/obj/effect/proc_holder/spell/invoked/twilight_equalize/cast(list/targets, mob/living/user)
	var/stat_to_change = STATKEY_STR
	if(ishuman(targets[1]))
		var/mob/living/target = targets[1]
		var/statchange = target.STASTR - user.STASTR
		var/boons = list("Strength","Perception","Willpower","Constitution")
		var/boon_choice = input("Choose your boon.", "IN FATHER'S NAME") as anything in boons
		switch(boon_choice)
			if("Strength")
				stat_to_change = STATKEY_STR
				statchange = target.STASTR - user.STASTR
			if("Perception")
				stat_to_change = STATKEY_PER
				statchange = target.STAPER - user.STAPER
			if("Willpower")
				stat_to_change = STATKEY_WIL
				statchange = target.STAWIL - user.STAWIL
			if("Constitution")
				stat_to_change = STATKEY_CON
				statchange = target.STACON - user.STACON
		user.apply_status_effect(/datum/status_effect/buff/twilight_equalizebuff, statchange, stat_to_change)
		return TRUE
	revert_cast()
	return FALSE

 // buff
/datum/status_effect/buff/twilight_equalizebuff
	id = "equalize"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twilight_equalized
	duration = 1 MINUTES
	var/outline_colour = "#FFD700"

/datum/status_effect/buff/twilight_equalizebuff/on_creation(mob/living/new_owner, statchange = 1, stat_to_change = STATKEY_STR)
	if(statchange != 0)
		src.effectedstats = list("[stat_to_change]" = statchange)
	return ..()

/datum/status_effect/buff/twilight_equalizebuff/on_apply()
	. = ..()
	owner.add_filter(EQUALIZED_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))

/datum/status_effect/buff/twilight_equalizebuff/on_remove()
	. = ..()
	owner.remove_filter(EQUALIZED_GLOW)
	to_chat(owner, "<font color='yellow'>My borrowed power fades, leaving me to fend for myself once more.</font>")

/obj/effect/proc_holder/spell/invoked/twilight_transact
	name = "Transact"
	desc = "Sacrifice an item in your hand, applying a heal over time with strength depending on its value."
	overlay_state = "transact"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	invocation_type = "none"
	releasedrain = 30
	chargedrain = 0
	chargetime = 0
	range = 4
	warnie = "sydwarning"
	movement_interrupt = FALSE
	sound = 'sound/effects/hood_ignite.ogg'
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 20 SECONDS
	miracle = TRUE
	devotion_cost = 20

/obj/effect/proc_holder/spell/invoked/twilight_transact/cast(list/targets, mob/living/user)
	. = ..()
	var/obj/item/held_item = user.get_active_held_item()
	if(!held_item)
		to_chat(user, span_info("I need something of value to make a transaction..."))
		return
	var/helditemvalue = held_item.get_real_price()
	if(!helditemvalue)
		to_chat(user, span_info("This has no value, It will be of no use in such a transaction."))
		return
	if(helditemvalue<10)
		to_chat(user, span_info("This has little value, It will be of no use in such a transaction."))
		return
	if(isliving(targets[1]))
		var/mob/living/target = targets[1]
		if(HAS_TRAIT(target, TRAIT_PSYDONITE))
			user.playsound_local(user, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			target.visible_message(span_info("[target] stirs for a moment, the miracle dissipates."), span_notice("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
			playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return FALSE
		user.visible_message(span_notice("The transaction is made! [target] is bathed in a golden light!"))
		if(iscarbon(target))
			var/mob/living/carbon/C = target
			var/datum/status_effect/buff/healing/heal_effect = C.apply_status_effect(/datum/status_effect/buff/healing)
			if(heal_effect)
				heal_effect.healing_on_tick = helditemvalue / 2
			playsound(user, 'sound/combat/hits/burn (2).ogg', 100, TRUE)
			if(istype(held_item, /obj/item/rogueweapon))
				to_chat(user, "<font color='yellow'>[held_item] melts at it's very fabric turning it into a heap of scrap. My transaction is accepted.</font>")
				held_item.obj_break(TRUE)
				held_item.sellprice = 1
			else
				to_chat(user, "<font color='yellow'>[held_item] is engulfed in unholy flame and dissipates into ash. My transaction is accepted.</font>")
				qdel(held_item)
		else
			target.adjustBruteLoss(helditemvalue/2)
			target.adjustFireLoss(helditemvalue/2)
			playsound(user, 'sound/combat/hits/burn (2).ogg', 100, TRUE)
			if(istype(held_item, /obj/item/rogueweapon))
				to_chat(user, "<font color='yellow'>[held_item] melts at it's very fabric turning it into a heap of scrap. My transaction is accepted.</font>")
				held_item.obj_break(TRUE)
				held_item.sellprice = 1
			else
				to_chat(user, "<font color='yellow'>[held_item] is engulfed in unholy flame and dissipates into ash. My transaction is accepted.</font>")
				qdel(held_item)
		return TRUE
	revert_cast()
	return FALSE

//T2

/obj/effect/proc_holder/spell/invoked/twilight_churnwealthy
	chargetime = 30
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	overlay_state = "churnwealthy"
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	name = "Churn Wealthy"
	desc = "Attacks the target by weight of their greed, dealing increased damage and effects depending on how wealthy they are."
	clothes_req = FALSE
	associated_skill = /datum/skill/magic/holy
	chargedloop = /datum/looping_sound/invokeascendant
	chargedrain = 0
	releasedrain = 90
	no_early_release = TRUE
	antimagic_allowed = TRUE
	movement_interrupt = FALSE
	recharge_time = 2 MINUTES
	range = 4

/obj/effect/proc_holder/spell/invoked/twilight_churnwealthy/cast(list/targets, mob/living/user)
	if(ishuman(targets[1]))
		var/mob/living/carbon/human/target = targets[1]

		if(user.z != target.z) //Stopping no-interaction snipes
			to_chat(user, "<font color='yellow'>The Free-God compels me to face [target] on level ground before I transact.</font>")
			revert_cast()
			return FALSE
		var/mammonsonperson = get_mammons_in_atom(target)
		var/mammonsinbank = SStreasury.get_balance(target)
		var/totalvalue = mammonsinbank + mammonsonperson
		if(HAS_TRAIT(target, TRAIT_NOBLE))
			totalvalue += 101 // We're ALWAYS going to do a medium level smite minimum to nobles.
		if(totalvalue <=10)
			to_chat(user, "<font color='yellow'>[target] one has no wealth to hold against them.</font>")
			revert_cast()
			return FALSE
		if(totalvalue <=30)
			user.say("Жадность есть препятствие для свободы!")
			target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
			target.adjustFireLoss(30)
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			return TRUE
		if(totalvalue <=60)
			user.say("Жадность есть препятствие для свободы!")
			target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
			target.adjustFireLoss(60)
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			return TRUE
		if(totalvalue <=100)
			user.say("Жадность есть препятствие для свободы!")
			target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
			target.adjustFireLoss(80)
			//target.Stun(20)
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			return TRUE
		if(totalvalue <=200)
			user.say("Бог Свободы отвергает тебя!")
			target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth tearing at my soul!"))
			target.adjustFireLoss(100)
			target.adjust_fire_stacks(7, /datum/status_effect/fire_handler/fire_stacks/divine)
			//target.Stun(20)
			target.ignite_mob()
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			return TRUE
		if(totalvalue <=500)
			user.say("Бог Свободы отвергает тебя!")
			target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth tearing at my soul!"))
			target.adjustFireLoss(120)
			target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
			target.ignite_mob()
			//.Stun(40)
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			return TRUE
		if(totalvalue <= 2500)
			target.visible_message(span_danger("[target] is smited with holy light!"), span_userdanger("I feel the weight of my wealth rend my soul apart!"))
			user.say("Твоя последняя транзакция! Бог Свободы отвергает тебя!!")
			//target.Stun(60)
			target.emote("agony")
			target.adjustFireLoss(140)
			target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
			target.ignite_mob()
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
			return TRUE
		if(totalvalue >=2501) //THE POWER OF MY STAND: 'EXPLODE AND DIE INSTANTLY'
			target.visible_message(span_danger("[target]'s skin begins to SLOUGH AND BURN HORRIFICALLY, glowing like molten metal!"), span_userdanger("MY LIMBS BURN IN AGONY..."))
			user.say("Богатство сверх всякой меры - ТВОЯ ПОСЛЕДНЯЯ ТРАНЗАКЦИЯ!!")
			target.Stun(80)
			target.emote("agony")
			target.adjustFireLoss(50)
			target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
			target.ignite_mob()
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
			sleep(80)

			target.visible_message(span_danger("[target]'s limbs REND into coin and gem!"), span_userdanger("WEALTH. POWER. THE FINAL SIGHT UPON MYNE EYE IS A DRAGON'S MAW TEARING ME IN TWAIN. MY ENTRAILS ARE OF GOLD AND SILVER."))
			playsound(user, 'sound/magic/churn.ogg', 100, TRUE)
			playsound(user, 'sound/magic/whiteflame.ogg', 100, TRUE)
			explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
			new /obj/item/roguecoin/silver/pile(target.loc)
			new /obj/item/roguecoin/gold/pile(target.loc)
			new /obj/item/roguegem/random(target.loc)
			new /obj/item/roguegem/random(target.loc)

			var/list/possible_limbs = list()
			for(var/zone in list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_R_LEG, BODY_ZONE_L_LEG))
				var/obj/item/bodypart/limb = target.get_bodypart(zone)
				if(limb)
					possible_limbs += limb
				var/limbs_to_gib = min(rand(1, 4), possible_limbs.len)
				for(var/i in 1 to limbs_to_gib)
					var/obj/item/bodypart/selected_limb = pick(possible_limbs)
					possible_limbs -= selected_limb
					if(selected_limb?.drop_limb())
						var/turf/limb_turf = get_turf(selected_limb) || get_turf(target) || target.drop_location()
						if(limb_turf)
							new /obj/effect/decal/cleanable/blood/gibs/limb(limb_turf)

			target.death()
			return TRUE

/obj/effect/proc_holder/spell/self/twilight_amongus
	name = "No Gods Among Us"
	desc = "Dispells all divine gifts applied to those who do not follow the Matthian creed around you, and all divine maluses that affect your allies."
	overlay_state = "nogodsamongus"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	recharge_time = 5 MINUTES
	invocations = list("Нет богов среди нас!",
	"Ваши боги не защитят вас!")
	invocation_type = "shout"
	sound = 'sound/magic/timestop.ogg'
	releasedrain = 30
	miracle = TRUE
	devotion_cost = 90
	var/static/list/buffs_to_dispel = list(
	/datum/status_effect/buff/guidinglight,
	/datum/status_effect/buff/moonlightdance,
	/datum/status_effect/buff/undermaidenbargainheal,
	/datum/status_effect/buff/call_to_arms,
	/datum/status_effect/buff/call_to_slaughter,
	/datum/status_effect/buff/xylix_joy,
	/datum/status_effect/buff/brew/vigorized,
	/datum/status_effect/buff/bloodrage,
	/datum/status_effect/buff/sermon,
	/datum/status_effect/buff/nocblessing,
	/datum/status_effect/buff/refocus,
	/datum/status_effect/buff/healing,
	/datum/status_effect/buff/psyhealing,
	/datum/status_effect/buff/order/movemovemove,
	/datum/status_effect/buff/order/takeaim,
	/datum/status_effect/buff/order/hold,
	/datum/status_effect/buff/order/onfeet,
	/datum/status_effect/buff/order/martyr_guidance,
	/datum/status_effect/buff/order/martyr_guidance/church,
	/datum/status_effect/buff/order/martyr_expedite,
	/datum/status_effect/buff/order/martyr_expedite/church,
	/datum/status_effect/buff/order/martyr_onfeet,
	/datum/status_effect/buff/order/martyr_onfeet/church,
	/datum/status_effect/buff/order/martyr_laststand,
	/datum/status_effect/buff/order/martyr_laststand/church,
	/datum/status_effect/buff/astrata_gaze,
	/datum/status_effect/buff/wise_moon,
	/datum/status_effect/buff/ravox_provocation,
	/datum/status_effect/buff/abyssal,
	/datum/status_effect/xylix_blessed_luck,
	/datum/status_effect/astrata_favor,
	/datum/status_effect/noc_favor,
	/datum/status_effect/ravox_favor,
	/datum/status_effect/malum_favor,
	/datum/status_effect/eora_favor,
	/datum/status_effect/buff/smartium)
	var/static/list/debuffs_to_dispel = list(
	/datum/status_effect/incapacitating/immobilized,
	/datum/status_effect/incapacitating/paralyzed,
	/datum/status_effect/incapacitating/stun,
	/datum/status_effect/incapacitating/knockdown,
	/datum/status_effect/debuff/call_to_arms,
	/datum/status_effect/debuff/chilled,
	/datum/status_effect/debuff/ravox_burden,
	/datum/status_effect/debuff/call_to_slaughter,
	/datum/status_effect/debuff/hereticsermon,
	/datum/status_effect/debuff/mesmerised,
	/datum/status_effect/debuff/necrandeathdoorwilloss,
	/datum/status_effect/debuff/eoran_wilting,
	/datum/status_effect/debuff/netted/vile,
	/datum/status_effect/debuff/bloody_mess,
	/datum/status_effect/debuff/sensitive_nerves,
	/datum/status_effect/debuff/smartium,
	/datum/status_effect/debuff/heavy_stomp,
	/datum/status_effect/debuff/heavy_stomp/i,
	/datum/status_effect/debuff/heavy_stomp/ii,
	/datum/status_effect/debuff/heavy_stomp/iii,
	/datum/status_effect/debuff/blood_call,
	/datum/status_effect/debuff/blood_call/i,
	/datum/status_effect/debuff/blood_call/ii)

/obj/effect/proc_holder/spell/self/twilight_amongus/cast(list/targets,mob/living/user = usr)
	for(var/mob/living/carbon/target in view(5, get_turf(user)))
		if(istype(target.patron, /datum/patron/inhumen/matthios))
			for(var/effect in debuffs_to_dispel)
				target.remove_status_effect(effect)
		else if(istype(target.patron, /datum/patron/old_god))
			to_chat(target, span_danger("You feel a surge of cold wash over you; leaving your body as quick as it hit.."))
		else
			for(var/effect in buffs_to_dispel)
				target.remove_status_effect(effect)
	return TRUE

/obj/effect/proc_holder/spell/invoked/projectile/twilight_crownfortheking
	name = "Crown for the King"
	desc = "Hurl a glob of molten gold at the target. While under the Crown, the target is blinded, silenced and is constantly burnt."
	range = 8
	projectile_type = /obj/projectile/magic/twilight_crownfortheking
	overlay_state = "crownfortheking"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	sound = list('sound/magic/whiteflame.ogg')
	active = FALSE

	releasedrain = 30
	chargedrain = 0
	chargetime = 10
	recharge_time = 2 MINUTES //cooldown
	devotion_cost = 60

	no_early_release = TRUE
	movement_interrupt = FALSE
	antimagic_allowed = TRUE
	invocations = list("Корона для короля!")
	invocation_type = "shout"
	charging_slowdown = 3
	chargedloop = /datum/looping_sound/invokeascendant
	associated_skill = /datum/skill/magic/holy
	miracle = TRUE

/obj/effect/proc_holder/spell/self/twilight_crownfortheking/cast(mob/user = usr)
	var/mob/living/target = user
	target.visible_message(span_warning("[target] hurls an orb of molten gold!"), span_notice("You hurl an orb of molten gold!"))
	. = ..()

/obj/projectile/magic/twilight_crownfortheking
	name = "molten gold"
	icon_state = "pulse0_bl"
	damage = 10
	damage_type = BURN
	flag = "magic"
	range = 15
	speed = 3 //higher is slower

/obj/projectile/magic/twilight_crownfortheking/on_hit(atom/target, blocked = FALSE)
	. = ..()
	playsound(src, 'sound/misc/drink_blood.ogg', 100)
	if(isliving(target))
		var/mob/living/T = target
		T.apply_status_effect(/datum/status_effect/debuff/twilight_crownfortheking)

/datum/status_effect/debuff/twilight_crownfortheking
	id = "twilight_crownfortheking"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/twilight_crownfortheking
	duration = 10 SECONDS
	var/const/blindness_amount = 20 // 20 should be plenty to keep the victim blind between tick()s
	var/outline_colour = "#998d5f"

/datum/status_effect/debuff/twilight_crownfortheking/on_apply()
	. = ..()
	owner.playsound_local(get_turf(owner), 'sound/misc/lava_death.ogg', 35, FALSE, pressure_affected = FALSE)
	owner.visible_message(span_warning("[owner] is covered in molten gold!"), span_danger("I am covered in molten gold! I cannot see!"))
	owner.emote("scream")
	owner.adjust_blindness(blindness_amount)
	ADD_TRAIT(owner, TRAIT_MUTE, id)
	owner.add_filter(CROWNFORTHEKING_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))
	var/fire_icon = "sunder_burning"
	var/mutable_appearance/new_fire_overlay = mutable_appearance('icons/mob/OnFire.dmi', fire_icon, -FIRE_LAYER)
	new_fire_overlay.color = outline_colour
	new_fire_overlay.appearance_flags = RESET_COLOR
	owner.overlays_standing[FIRE_LAYER] = new_fire_overlay
	owner.apply_overlay(FIRE_LAYER)

/datum/status_effect/debuff/twilight_crownfortheking/tick()
	var/mob/living/target = owner
	target.adjustFireLoss(10)
	target.set_blindness(max(owner.eye_blind, blindness_amount))

/datum/status_effect/debuff/twilight_crownfortheking/on_remove()
	..()
	owner.adjust_blindness(-blindness_amount)
	REMOVE_TRAIT(owner, TRAIT_MUTE, id)
	owner.remove_filter(CROWNFORTHEKING_GLOW)
	for(var/obj/effect/dummy/lighting_obj/moblight/fire/F in owner)
		qdel(F)
	owner.remove_overlay(FIRE_LAYER)

/obj/effect/proc_holder/spell/invoked/twilight_commieflag
	name = "The People's Banner"
	desc = "Summon a Matthian banner and rally your comrades. So long as the banner is in your hands, you and your allies cannot be slowed down, and your will to fight strenghtens."
	clothes_req = FALSE
	overlay_state = "peoplesbanner"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	invocations = list("Товарищи, сплотитесь вокруг штандарта Отца Свободы!",
	"Мы вырвем нашу свободу из их хладных рук!")
	invocation_type = "shout"
	chargedrain = 0
	chargetime = 2 SECONDS
	releasedrain = 30
	chargedloop = /datum/looping_sound/invokeascendant
	associated_skill = /datum/skill/magic/holy
	devotion_cost = 90
	miracle = TRUE
	recharge_time = 5 MINUTES
	sound = list('sound/magic/whiteflame.ogg')
	no_early_release = TRUE
	movement_interrupt = TRUE
	antimagic_allowed = TRUE
	charging_slowdown = 3
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	var/obj/item/rogueweapon/conjured_weapon = null

/obj/effect/proc_holder/spell/invoked/twilight_commieflag/cast(list/targets, mob/living/user = usr)
	if(user.get_num_arms(FALSE) < 1 || (user.get_inactive_held_item() && user.get_active_held_item()))
		to_chat(user, "<span class='notice'>I need a free hand to hold the People's Banner!</span>")
		revert_cast(user)
		return FALSE

	if(src.conjured_weapon)
		qdel(src.conjured_weapon)

	var/obj/item/rogueweapon/R = new /obj/item/rogueweapon/spear/matthios_standard(user.drop_location())
	R.blade_dulling = DULLING_SHAFT_CONJURED
	if(!QDELETED(R))
		R.AddComponent(/datum/component/conjured_item, GLOW_COLOR_DISPLACEMENT)
	user.put_in_hands(R)
	ADD_TRAIT(R, TRAIT_NODROP, ABSTRACT_ITEM_TRAIT)
	var/skill = user.get_skill_level(/datum/skill/magic/holy)
	R.wdefense += skill
	R.wdefense_dynamic += skill
	if(skill <= 4)
		R.force = 5 * skill
	else
		R.force = 20
	R.update_force_dynamic()
	src.conjured_weapon = R
	return TRUE

/obj/effect/proc_holder/spell/invoked/twilight_commieflag/Destroy()
	if(src.conjured_weapon)
		conjured_weapon.visible_message(span_warning("The [conjured_weapon]'s borders begin to shimmer and fade, before it vanishes entirely!"))
		qdel(src.conjured_weapon)
	return ..()

/obj/item/rogueweapon/spear/matthios_standard
	name = "people's banner"
	desc = "The banner of those who would stand against tyranny and oppression, proudly bearing the sigil of Matthios, Father of Freedom"
	force = 0
	force_wielded = 0
	wdefense = 1
	possible_item_intents = list(/datum/intent/spear/thrust)
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	icon_state = "matthios_standard"
	resistance_flags = FIRE_PROOF

/obj/item/rogueweapon/spear/matthios_standard/Initialize()
	. = ..()
	for(var/mob/living/carbon/human/H as anything in SSspatial_grid.orthogonal_range_search(src, SPATIAL_GRID_CONTENTS_TYPE_CLIENTS, 7))
		if(get_dist(src, H) > 7)
			continue
		if(istype(H.patron, /datum/patron/inhumen/matthios))
			H.apply_status_effect(/datum/status_effect/buff/twilight_peoplesbanner)

/obj/item/rogueweapon/spear/matthios_standard/attack_self(mob/living/user)
	to_chat(user, "<span class='notice'>You begin dispelling the [src.name]...</span>")
	if(do_after(user, 3 SECONDS, src))
		qdel(src)

/datum/status_effect/buff/twilight_peoplesbanner
	id = "twilight_peoplesbanner"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twilight_peoplesbanner
	effectedstats = list(STATKEY_WIL = 3, STATKEY_SPD = 2)
	var/lastcheck = 0

/datum/status_effect/buff/twilight_peoplesbanner/process()
	.=..()
	if(!(world.time < lastcheck + 5 SECONDS))
		lastcheck = world.time
		var/preserve = FALSE
		for(var/mob/living/carbon/human/H as anything in SSspatial_grid.orthogonal_range_search(owner, SPATIAL_GRID_CONTENTS_TYPE_CLIENTS, 7))
			if(get_dist(owner, H) > 7)
				continue
			if(istype(H.get_inactive_held_item(), /obj/item/rogueweapon/spear/matthios_standard) || istype(H.get_active_held_item(), /obj/item/rogueweapon/spear/matthios_standard))
				preserve = TRUE
		if(!preserve)
			owner.remove_status_effect(/datum/status_effect/buff/twilight_peoplesbanner)

/datum/status_effect/buff/twilight_peoplesbanner/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_IGNORESLOWDOWN, id)
	owner.add_stress(/datum/stressevent/twilight_peoplesbanner_good)

/datum/status_effect/buff/twilight_peoplesbanner/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_IGNORESLOWDOWN, id)
	owner.remove_stress(/datum/stressevent/twilight_peoplesbanner_good)

/datum/status_effect/debuff/twilight_peoplesbanner
	id = "twilight_peoplesbanner"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/twilight_peoplesbanner
	var/lastcheck = 0

/datum/status_effect/debuff/twilight_peoplesbanner/process()
	.=..()
	if(!(world.time < lastcheck + 5 SECONDS))
		lastcheck = world.time
		var/preserve = FALSE
		for(var/mob/living/carbon/human/H as anything in SSspatial_grid.orthogonal_range_search(owner, SPATIAL_GRID_CONTENTS_TYPE_CLIENTS, 7))
			if(get_dist(owner, H) > 7)
				continue
			if(istype(H.get_inactive_held_item(), /obj/item/rogueweapon/spear/matthios_standard) || istype(H.get_active_held_item(), /obj/item/rogueweapon/spear/matthios_standard))
				preserve = TRUE
		if(!preserve)
			owner.remove_status_effect(/datum/status_effect/debuff/twilight_peoplesbanner)

/datum/status_effect/debuff/twilight_peoplesbanner/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/twilight_peoplesbanner_bad)

/datum/status_effect/debuff/twilight_peoplesbanner/on_remove()
	. = ..()
	owner.remove_stress(/datum/stressevent/twilight_peoplesbanner_bad)

/datum/stressevent/twilight_peoplesbanner_good
	timer = 999 MINUTES
	stressadd = -3
	desc = span_green("The sigil of Matthios inspires me to fight on!")

/datum/stressevent/twilight_peoplesbanner_bad
	timer = 999 MINUTES
	stressadd = 3
	desc = span_green("That horrid sigil! How dare they?!")

//T4

/obj/effect/proc_holder/spell/self/wildshape_twilight_wingsoffreedom
	name = "Wings of Freedom"
	desc = "Transform into the strongest form of Matthios' own - a dragon. A mere mortal can't sustain this form for long, yet with the power Matthios grants you, you shall burn this world of tyranny to the ground."
	overlay_state = "wingsoffreedom"
	action_icon = 'modular_twilight_axis/icons/mob/actions/matthios_miracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	clothes_req = FALSE
	human_req = FALSE
	chargedrain = 0
	chargetime = 0
	recharge_time = 10 MINUTES
	cooldown_min = 10 MINUTES
	invocations = list("Я сожгу мир тирании дотла!!")
	invocation_type = "shout"
	associated_skill = /datum/skill/magic/holy
	devotion_cost = 200
	miracle = TRUE


/obj/effect/proc_holder/spell/self/wildshape_twilight_wingsoffreedom/cast(list/targets, mob/living/carbon/human/user = usr)
	. = ..()

	if(user.has_status_effect(/datum/status_effect/debuff/submissive))
		to_chat(user, span_warning("Your will is too broken to change form."))
		revert_cast(user)
		return FALSE

	if(istype(user, /mob/living/carbon/human/species/wildshape))
		revert_cast(user)
		return FALSE

	if(!do_after(user, 10 SECONDS, target = user))
		to_chat(user, span_userdanger("You are unable to concentrate enough to shapeshift!"))
		revert_cast(user)
		return FALSE

	if(istype(get_area(user), /area/rogue/indoors/ravoxarena))
		to_chat(user, span_userdanger("I reach for my draconic form, but something rebukes me! Ravox is too strong in this dimension!"))
		revert_cast(user)
		return FALSE

	user.Stun(30)
	user.Knockdown(30)
	INVOKE_ASYNC(user, TYPE_PROC_REF(/mob/living/carbon/human, wildshape_transformation_twilight_dragon), /mob/living/carbon/human/species/wildshape/dragon_matthios)

	return TRUE

// Mob itself
/mob/living/carbon/human/species/wildshape/dragon_matthios
	name = "Dragon"
	desc = "It has been a very long time since the dragons ruled the skies, yet their power still remains formiddable. Despite their monstrous form, ancient intelligence in their eyes betrays their sentience."
	race = /datum/species/dragon_matthios
	footstep_type = FOOTSTEP_MOB_HEAVY
	ambushable = FALSE
	skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/twilight_dragon_skin
	wildshape_icon = 'modular/icons/mob/96x96/ratwood_dragon.dmi'
	wildshape_icon_state = "dragon_cool"
	pixel_x = -32
	pixel_y = -16

/mob/living/carbon/human/species/wildshape/dragon_matthios/gain_inherent_skills()
	if(mind)
		adjust_skillrank(/datum/skill/combat/wrestling, SKILL_LEVEL_MASTER, TRUE)
		adjust_skillrank(/datum/skill/combat/unarmed, SKILL_LEVEL_MASTER, TRUE)
		adjust_skillrank(/datum/skill/misc/swimming, SKILL_LEVEL_EXPERT, TRUE)
		adjust_skillrank(/datum/skill/misc/athletics, SKILL_LEVEL_LEGENDARY, TRUE)
		adjust_skillrank(/datum/skill/magic/arcane, SKILL_LEVEL_EXPERT, TRUE)

		STASTR = 20
		STACON = 20
		STAWIL = 15
		STAPER = 12
		STASPD = 6
		STAINT = 15

		AddSpell(new /obj/effect/proc_holder/spell/self/twilight_dragonclaws)

		var/datum/action/cooldown/spell/projectile/fireball/fireball = new /datum/action/cooldown/spell/projectile/fireball
		var/datum/action/cooldown/spell/projectile/spitfire/spitfire = new /datum/action/cooldown/spell/projectile/spitfire

		fireball.Grant(src)
		spitfire.Grant(src)

		AddSpell(new /obj/effect/proc_holder/spell/targeted/woundlick)
		src.apply_status_effect(/datum/status_effect/buff/twilight_dragon_form)

		real_name = "Dragon"

/datum/species/dragon_matthios
	name = "dragon"
	id = "dragon_matthios"
	species_traits = list(NO_UNDERWEAR, NO_ORGAN_FEATURES, NO_BODYPART_FEATURES)
	inherent_traits = list(
		TRAIT_TOXIMMUNE,
		TRAIT_CRITICAL_RESISTANCE,
		TRAIT_NOPAINSTUN,
		TRAIT_NOFIRE,
		TRAIT_NIGHT_VISION,
		TRAIT_BASHDOORS,
		TRAIT_STRONGBITE,
		TRAIT_STEELHEARTED,
		TRAIT_BREADY,
		TRAIT_ORGAN_EATER,
		TRAIT_WILD_EATER,
		TRAIT_HARDDISMEMBER,
		TRAIT_PIERCEIMMUNE,
		TRAIT_LONGSTRIDER,
		TRAIT_UNLYCKERABLE,
		TRAIT_NOWW,
		TRAIT_UNCONVERTIBLE,
		TRAIT_NOFALLDAMAGE1,
	)
	inherent_biotypes = MOB_HUMANOID
	no_equip = list(SLOT_SHIRT, SLOT_HEAD, SLOT_WEAR_MASK, SLOT_ARMOR, SLOT_GLOVES, SLOT_SHOES, SLOT_PANTS, SLOT_CLOAK, SLOT_BELT, SLOT_BACK_R, SLOT_BACK_L, SLOT_S_STORE, SLOT_RING, SLOT_NECK)
	nojumpsuit = 1
	sexes = 1
	offset_features = list(OFFSET_HANDS = list(0,2), OFFSET_HANDS_F = list(0,2))
	organs = list(
		ORGAN_SLOT_BRAIN = /obj/item/organ/brain,
		ORGAN_SLOT_HEART = /obj/item/organ/heart,
		ORGAN_SLOT_LUNGS = /obj/item/organ/lungs,
		ORGAN_SLOT_EYES = /obj/item/organ/eyes/night_vision,
		ORGAN_SLOT_EARS = /obj/item/organ/ears,
		ORGAN_SLOT_TONGUE = /obj/item/organ/tongue/wild_tongue,
		ORGAN_SLOT_LIVER = /obj/item/organ/liver,
		ORGAN_SLOT_STOMACH = /obj/item/organ/stomach,
		ORGAN_SLOT_APPENDIX = /obj/item/organ/appendix,
		)

	languages = list(
		/datum/language/draconic,
		/datum/language/common,
	)

/datum/species/dragon_matthios/send_voice(mob/living/carbon/human/human)
	playsound(get_turf(human), pick('sound/vo/mobs/vw/aggro (1).ogg','sound/vo/mobs/vw/aggro (2).ogg'), 80, TRUE, -1)

/datum/species/dragon_matthios/regenerate_icons(mob/living/carbon/human/human)
	human.icon = 'modular/icons/mob/96x96/ratwood_dragon.dmi'
	human.base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB)
	human.icon_state = "dragon_cool"
	human.update_damage_overlays()
	return TRUE

/datum/species/dragon_matthios/on_species_gain(mob/living/carbon/carbon, datum/species/old_species)
	. = ..()
	RegisterSignal(carbon, COMSIG_MOB_SAY, PROC_REF(handle_speech))

/datum/species/dragon_matthios/update_damage_overlays(mob/living/carbon/human/human)
	human.remove_overlay(DAMAGE_LAYER)
	return TRUE

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/twilight_dragon_skin
	slot_flags = null
	name = "draconic scales"
	desc = "All but impenetrable."
	icon_state = null
	body_parts_covered = FULL_BODY
	body_parts_inherent = FULL_BODY
	armor = ARMOR_PLATE
	blocksound = SOFTHIT
	blade_dulling = DULLING_BASHCHOP
	sewrepair = FALSE
	max_integrity = 600 //plate armor
	item_flags = DROPDEL

	auto_repair_mode = TRUE
	relative_repair_interval = 15 SECONDS
	interrupt_damount = 15

/datum/intent/simple/twilight_dragon_cut
	name = "claw"
	clickcd = 10
	icon_state = "incut"
	blade_class = BCLASS_CUT
	attack_verb = list("claws", "mauls", "eviscerates")
	animname = "cut"
	hitsound = "genslash"
	penfactor = PEN_MEDIUM
	reach = 2
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntswoosh"
	item_d_type = "slash"

/datum/intent/simple/twilight_dragon_chop
	name = "claw"
	icon_state = "inchop"
	blade_class = BCLASS_CHOP
	attack_verb = list("claws", "mauls", "eviscerates")
	animname = "chop"
	hitsound = "genslash"
	penfactor = PEN_HEAVY
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	item_d_type = "slash"
	damfactor = 1.2

/datum/intent/mace/smash/twilight_dragon_smash
	damfactor = 1
	name = "thrash"
	desc = "A powerful, smash of dragon muscle that deals normal damage but can throw a standing opponent back and slow them down, based on your strength. Ineffective below 10 strength. Slowdown & Knockback scales to your Strength up to 15 (1 - 5 tiles). Cannot be used consecutively more than every 5 seconds on the same target. Prone targets halve the knockback distance."
	icon_state = "insmash"
	maxrange = 5
	chargetime = 1
	penfactor = PEN_LIGHT

/datum/intent/mace/strike/twilight_dragon_strike
	name = "armor rending strike"
	miss_text = "strikes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("punches", "strikes", "tears")

/obj/item/rogueweapon/twilight_dragon_claw
	abstract_type = /obj/item/rogueweapon/twilight_dragon_claw
	name = "dragon claw"
	desc = "It is said that true dragons used to infuse their claws with metal alloys to make them more dangerous in combat. Regardless of whether that's true, those talons, blessed by Matthios, are no less powerful."
	item_state = null
	lefthand_file = null
	righthand_file = null
	icon = 'modular_twilight_axis/icons/roguetown/weapons/unarmed32.dmi'
	max_blade_int = 600
	max_integrity = 600
	force = 28
	block_chance = 0
	wdefense = 6
	blade_dulling = DULLING_SHAFT_WOOD
	associated_skill = /datum/skill/combat/unarmed
	wlength = WLENGTH_NORMAL
	wbalance = WBALANCE_NORMAL
	w_class = WEIGHT_CLASS_NORMAL
	can_parry = TRUE
	sharpness = IS_SHARP
	parrysound = "bladedmedium"
	swingsound = list('sound/combat/hits/blunt/genblunt (1).ogg','sound/combat/hits/blunt/genblunt (2).ogg','sound/combat/hits/blunt/genblunt (3).ogg','sound/combat/hits/blunt/flailhit.ogg')
	possible_item_intents = list(/datum/intent/simple/twilight_dragon_cut, /datum/intent/simple/twilight_dragon_chop, /datum/intent/mace/smash/twilight_dragon_smash, /datum/intent/mace/strike/twilight_dragon_strike)
	parrysound = list('sound/combat/parry/parrygen.ogg')
	embedding = list("embedded_pain_multiplier" = 0, "embed_chance" = 0, "embedded_fall_chance" = 0)
	item_flags = DROPDEL
	experimental_inhand = FALSE

/obj/item/rogueweapon/twilight_dragon_claw/right
	icon_state = "claw_r"

/obj/item/rogueweapon/twilight_dragon_claw/left
	icon_state = "claw_l"

/obj/item/rogueweapon/twilight_dragon_claw/Initialize()
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOEMBED, TRAIT_GENERIC)

/obj/effect/proc_holder/spell/self/twilight_dragonclaws
	name = "Dragon Claws"
	desc = "Extend or retract your razor-sharp claws."
	overlay_state = "claws"
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	antimagic_allowed = TRUE
	recharge_time = 2 SECONDS
	ignore_cockblock = TRUE
	var/extended = FALSE

/obj/effect/proc_holder/spell/self/twilight_dragonclaws/cast(mob/user = usr)
	..()
	var/obj/item/rogueweapon/twilight_dragon_claw/left/left = user.get_active_held_item()
	var/obj/item/rogueweapon/twilight_dragon_claw/right/right = user.get_inactive_held_item()

	if(extended)
		if(istype(left, /obj/item/rogueweapon/twilight_dragon_claw))
			user.dropItemToGround(left, TRUE)
			qdel(left)

		if(istype(right, /obj/item/rogueweapon/twilight_dragon_claw))
			user.dropItemToGround(right, TRUE)
			qdel(right)

		extended = FALSE
		return

	left = new(user, 1)
	right = new(user, 2)
	user.put_in_hands(left, TRUE, FALSE, TRUE)
	user.put_in_hands(right, TRUE, FALSE, TRUE)
	extended = TRUE


/datum/status_effect/buff/twilight_dragon_form
	id = "twilight_dragon_form"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twilight_dragon_form
	duration = 4 MINUTES

/datum/status_effect/buff/twilight_dragon_form/short
	id = "twilight_dragon_form_short"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twilight_dragon_form
	duration = 30 SECONDS

/datum/status_effect/buff/twilight_dragon_form/on_remove()
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/H = owner
		if(H.stat != DEAD)
			H.wildshape_untransform_twilight_dragon(FALSE)

#define TRAIT_SOURCE_WILDSHAPE "wildshape_transform"

/mob/living/carbon/human/species/wildshape/dragon_matthios/death(gibbed, nocutscene = FALSE)
	wildshape_untransform_twilight_dragon(TRUE, gibbed)

/mob/living/carbon/human/proc/wildshape_transformation_twilight_dragon(shapepath)
	if(!mind)
		log_runtime("NO MIND ON [src.name] WHEN TRANSFORMING")
	Paralyze(1, ignore_canstun = TRUE)
	//before we shed our items, save our neck and ring, if we have any, so we can quickly rewear them
	regenerate_icons()
	icon = null
	var/oldinv = invisibility
	invisibility = INVISIBILITY_MAXIMUM
	cmode = FALSE
	if(client)
		SSdroning.play_area_sound(get_area(src), client)

	var/mob/living/carbon/human/species/wildshape/dragon_matthios/W = new shapepath(loc) //We crate a new mob for the wildshaping player to inhabit

	W.set_patron(src.patron)
	W.gender = gender
	W.regenerate_icons()
	W.stored_mob = src
	playsound(W.loc, 'sound/body/shapeshift-start.ogg', 100, FALSE, 3)
	src.forceMove(W)
	W.after_creation()
	W.stored_language = new
	W.stored_language.copy_known_languages_from(src)
	W.stored_skills = ensure_skills().known_skills.Copy()
	W.stored_experience = ensure_skills().skill_experience.Copy()
	W.voice_color = voice_color
	W.cmode_music_override = cmode_music_override
	W.cmode_music_override_name = cmode_music_override_name

	W.bleedsuppress = bleedsuppress
	bleed_rate = 0
	bleedsuppress = TRUE
	W.set_nutrition(nutrition)
	W.set_hydration(hydration)

	mind.transfer_to(W)
	for(var/obj/effect/proc_holder/S in W.mind.spell_list)
		if(!istype(S, /obj/effect/proc_holder/spell/self/wildshape_twilight_wingsoffreedom))
			W.stored_spells += list(S.type)
			W.mind.RemoveSpell(S)
	skills?.known_skills = list()
	skills?.skill_experience = list()
	W.grant_language(/datum/language/draconic)
	W.base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB)
	W.update_a_intents()

	if(getorganslot(ORGAN_SLOT_PENIS))
		W.internal_organs_slot[ORGAN_SLOT_PENIS] = /obj/item/organ/penis/knotted/big
	if(getorganslot(ORGAN_SLOT_TESTICLES))
		W.internal_organs_slot[ORGAN_SLOT_TESTICLES] = /obj/item/organ/testicles
	if(getorganslot(ORGAN_SLOT_BREASTS))
		W.internal_organs_slot[ORGAN_SLOT_BREASTS] = /obj/item/organ/breasts
	if(getorganslot(ORGAN_SLOT_VAGINA))
		W.internal_organs_slot[ORGAN_SLOT_VAGINA] = /obj/item/organ/vagina

	// temporal traits so our body won't die or snore
	ADD_TRAIT(src, TRAIT_NOSLEEP, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_SOURCE_WILDSHAPE)
	ADD_TRAIT(src, TRAIT_PACIFISM, TRAIT_SOURCE_WILDSHAPE) // just an extra layer of protection in case something will go wrong
	src.status_flags |= GODMODE // so they won't die by any means
	invisibility = oldinv

	playsound(W.loc, 'sound/vo/mobs/vdragon/drgnroar.ogg', 100, FALSE, 3)
	W.gain_inherent_skills()
	addtimer(CALLBACK(W, PROC_REF(energy_add), 1000), 3 SECONDS)

/mob/living/carbon/human/proc/wildshape_untransform_twilight_dragon(dead)
	if(!stored_mob)
		return
	if(!mind)
		if(has_status_effect(/datum/status_effect/buff/twilight_dragon_form))
			remove_status_effect(/datum/status_effect/buff/twilight_dragon_form)
		apply_status_effect(/datum/status_effect/buff/twilight_dragon_form/short)
		return
	if(istype(get_area(src), /area/rogue/indoors/ravoxarena))
		to_chat(src, span_userdanger("I reach for my normal form, but something rebukes me! Ravox is too strong in this dimension!"))
		if(has_status_effect(/datum/status_effect/buff/twilight_dragon_form))
			remove_status_effect(/datum/status_effect/buff/twilight_dragon_form)
		apply_status_effect(/datum/status_effect/buff/twilight_dragon_form/short)
		return
	var/mob/living/carbon/human/species/wildshape/WA = src
	Paralyze(1, ignore_canstun = TRUE)
	for(var/obj/item/W in src)
		dropItemToGround(W)
	icon = null
	invisibility = INVISIBILITY_MAXIMUM

	var/mob/living/carbon/human/W = stored_mob
	stored_mob = null

	REMOVE_TRAIT(W, TRAIT_NOSLEEP, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOBREATH, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOPAIN, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_TOXIMMUNE, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOHUNGER, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_NOMOOD, TRAIT_SOURCE_WILDSHAPE)
	REMOVE_TRAIT(W, TRAIT_PACIFISM, TRAIT_SOURCE_WILDSHAPE)
	W.status_flags &= ~GODMODE
	// re-equip our stored neck and ring items, if we have them

	W.bleedsuppress = bleedsuppress
	W.set_nutrition(nutrition)
	W.set_hydration(hydration)

	W.forceMove(get_turf(src))
	mind.transfer_to(W)
	for(var/S in WA.stored_spells)
		if(S)
			W.mind.AddSpell(new S, W)
	if(dead)
		W.Unconscious(30 SECONDS, TRUE, TRUE)
		W.visible_message(span_boldwarning("[W] twists and shifts back into humen guise in a sickening lurch of flesh and bone, and promptly passes out!"), span_userdanger("I quickly flee the waning vitality of my former shape, but the strain is too much--"))
		to_chat(W, span_crit("...DARKNESS..."))
	W.copy_known_languages_from(WA.stored_language)
	skills?.known_skills = WA.stored_skills.Copy()
	skills?.skill_experience = WA.stored_experience.Copy()

	playsound(W.loc, 'sound/body/shapeshift-end.ogg', 100, FALSE, 3)
	//Compares the list of spells we had before transformation with those we do now. If there are any that don't match, we remove them
	for(var/obj/effect/proc_holder/spell/originspell in WA.stored_spells)
		for(var/obj/effect/proc_holder/spell/wildspell in W.mind.spell_list)
			if((wildspell != originspell) && !istype(wildspell, /obj/effect/proc_holder/spell/self/wildshape_twilight_wingsoffreedom))
				W.RemoveSpell(wildspell)

	W.regenerate_icons()
	if(!dead)
		to_chat(W, span_userdanger("I return to my old form."))

	qdel(src)

#undef TRAIT_SOURCE_WILDSHAPE

/obj/effect/proc_holder/spell/invoked/projectile/fireball/greater/matthios_dragon
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	invocation_type = "none"

/obj/effect/proc_holder/spell/invoked/projectile/spitfire/matthios_dragon
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	invocation_type = "none"

/obj/effect/proc_holder/spell/invoked/resurrect/twilight_matthios
	name = "Shackles of Necra"
	desc = "Invoke Matthios's power to rip the target's soul out of Necra's unholy grasp, reviving them. The strength of your returned comrade will depend on the number of freemen present during the ritual."
	debuff_type = /datum/status_effect/debuff/twilight_matthios_revival
	alt_required_items = list()
	required_items = list()
	sound = 'sound/magic/slimesquish.ogg'
	chargedloop = /datum/looping_sound/invokeascendant
	harms_undead = FALSE
	recharge_time = 2 MINUTES //Anastasis Equivalent
	overlay_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	overlay_state = "revival"
	action_icon_state = "revival"
	action_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	glow_color = PATRON_COLOR_MATTHIOS
	glow_intensity = GLOW_INTENSITY_LOW
	required_structure = /obj/structure/fluff/psycross/matthios

/datum/status_effect/debuff/twilight_matthios_revival
	id = "matthios_revival"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/twilight_matthios_revival
	duration = 45 MINUTES
	effectedstats = list(
		STATKEY_STR = -3,
		STATKEY_SPD = -6,
		STATKEY_CON = -3
	)

/datum/status_effect/debuff/twilight_matthios_revival/on_creation(mob/living/new_owner, statchange = 1, stat_to_change = STATKEY_STR)
	var/freemen = 0
	for(var/mob/living/carbon/human/comrade in view(5, get_turf(new_owner)))
		if(istype(comrade.patron, /datum/patron/inhumen/matthios) && comrade != new_owner)
			freemen += 1
	if(freemen <= 4)
		effectedstats = list(
			STATKEY_STR = (-4 + freemen),
			STATKEY_SPD = (-8 + freemen * 2),
			STATKEY_CON = (-4 + freemen)
		)
	else
		effectedstats = list()
	return ..()

/datum/status_effect/debuff/twilight_matthios_revival/on_apply()
	. = ..()
	owner.visible_message("<font size=9 color=9c830b>Некра не властна над моими детьми. Восстань, сын Свободы.</font><br>", "<font size=9 color=9c830b>Твои товарищи нуждаются в тебе. Восстань, сын Свободы.</font><br>")

#undef EQUALIZED_GLOW
#undef FREEDOM_FILTER
#undef CROWNFORTHEKING_GLOW
#undef WEIGHTOFCHAINS_GLOW

/atom/movable/screen/alert/status_effect/buff/twilight_freedom
	name = "FREEDOM"
	desc = "Freed by the Father's grace, now run for it!"
	icon_state = "shacklebreaker_buff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/debuff/twilight_weightofchains
	name = "Weight of Chains"
	desc = "I feel the symbols of my authority weight down on me!"
	icon_state = "weightofchains_debuff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/buff/twilight_equalized
	name = "Equalized"
	desc = "Matthios grants you strength to face even the most wicked of tyrants."
	icon_state = "equalize_buff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/debuff/twilight_crownfortheking
	name = "Crown for the King"
	desc = "There is molten gold all over me! It burns!!"
	icon_state = "crownfortheking_debuff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

//T3

/atom/movable/screen/alert/status_effect/buff/twilight_peoplesbanner
	name = "The People's Banner"
	desc = "The sigil of Matthios inspires me to fight on!"
	icon_state = "peoplesbanner_buff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/debuff/twilight_peoplesbanner
	name = "The People's Banner"
	desc = "That horrid sigil! How dare they?!"
	icon_state = "peoplesbanner_debuff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/buff/twilight_dragon_form
	name = "Dragon Form"
	desc = "Burn them! Burn them all!"
	icon_state = "wingsoffreedom_buff"
	icon = 'modular_twilight_axis/icons/mob/screen_alert.dmi'

/atom/movable/screen/alert/status_effect/debuff/twilight_matthios_revival
	name = "Shackles of Necra"
	desc = "Matthios has cleaved a way for your soul to escape Necra's unholy grasp. Hopefully, enough of your comrades were there to light the path."
	icon_state = "pom_regret"
