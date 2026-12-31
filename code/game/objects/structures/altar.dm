GLOBAL_LIST_EMPTY(church_altars)

#define ALTAR_BASE_FAVOR_PER_MINUTE 1
#define ALTAR_FAVOR_VALUE_PER_MINUTE 100
#define ALTAR_FAVOR_PROCESS_INTERVAL (6 MINUTES)
#define ALTAR_MINIMUM_OFFERING_VALUE 30
#define TRAIT_ALTAR_DONATED "altar_donated"

/obj/structure/altar
	name = "The Divine Altar of The Ten"
	icon = 'icons/obj/sacrifice_altar.dmi'
	desc = "Алтарь, посвященный Десяти. Здесь верные оставляют драгоценности и ценные изделия в знак почтения к Пантеону, свидетельствуя о своем благочестии и испрашивая благоволения богов." // TA EDIT
	icon_state = "altar"
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF
	pixel_x = -32
	pixel_y = -32

	var/list/offering_values = list()
	var/list/offering_icons = list()
	var/list/offering_sprites = list()
	var/list/sorted_offerings = list()
	var/total_favor_per_minute = ALTAR_BASE_FAVOR_PER_MINUTE

SUBSYSTEM_DEF(church_altar)
	name = "Church Altar"
	wait = ALTAR_FAVOR_PROCESS_INTERVAL
	priority = FIRE_PRIORITY_WATER_LEVEL
	flags = SS_POST_FIRE_TIMING
	var/next_favor_credit

/datum/controller/subsystem/church_altar/Initialize(timeofday)
	. = ..()
	next_favor_credit = world.time + ALTAR_FAVOR_PROCESS_INTERVAL

/datum/controller/subsystem/church_altar/fire()
	if(world.time < next_favor_credit)
		return
	next_favor_credit = world.time + ALTAR_FAVOR_PROCESS_INTERVAL
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		GLOB.church_favor.earn(altar.total_favor_per_minute * (ALTAR_FAVOR_PROCESS_INTERVAL / (1 MINUTES)), "UNDIVIDED - ALTAR")

/obj/structure/altar/Initialize(mapload)
	. = ..()
	GLOB.church_altars += src
	update_devotion_icon()
	if(mapload)
		reserve_starting_artifact()

/obj/structure/altar/proc/reserve_starting_artifact()
	var/list/candidates = list()
	for(var/artifact_type in get_tagged_artifacts(ARTIFACT_TAG_SACRED))
		if(!ispath(artifact_type, /obj/item/rogueweapon) && !ispath(artifact_type, /obj/item/clothing))
			candidates += artifact_type
	if(!length(candidates))
		return
	var/picked = pick(candidates)
	SSdungeons.dropped_loot |= picked
	SSticker.OnRoundstart(CALLBACK(src, PROC_REF(place_starting_artifact), picked))

/obj/structure/altar/proc/place_starting_artifact(artifact_type)
	var/obj/item/artifact = new artifact_type(src)
	var/datum/component/artifact/relic = artifact.GetComponent(/datum/component/artifact)
	relic.deposited = TRUE
	ADD_TRAIT(artifact, TRAIT_ALTAR_DONATED, TRAIT_GENERIC)
	add_offering(artifact, relic.get_altar_value())

/obj/structure/altar/proc/add_offering(obj/item/offering, value)
	offering_values[offering] = value
	var/icon/preview = getFlatIcon(offering, SOUTH, no_anim = TRUE)
	offering_icons[offering] = icon2base64(preview)
	if(!istype(offering, /obj/item/rogueweapon))
		preview.Scale(16, 16)
		offering_sprites[offering] = preview
	update_offering_rates()
	update_icon()

/obj/structure/altar/Destroy()
	GLOB.church_altars -= src
	var/turf/destination = get_turf(src)
	if(destination)
		for(var/obj/item/offering as anything in offering_values.Copy())
			offering.forceMove(destination)
	return ..()

/obj/structure/altar/examine(mob/user)
	. = ..()
	switch(GLOB.church_devotion.selected_path?.id)
		if("undivided")
			. += span_notice("The Church follows the path of the Undivided, bringing closer unity with the See.")
		if("fragmented")
			. += span_notice("The Church follows the Old Ways, traditional Azurian religious practices focusing on individual gods.")
		else
			. += span_notice("The Church has yet to have its path firmly set.")

/obj/structure/altar/proc/update_devotion_icon()
	switch(GLOB.church_devotion.selected_path?.id)
		if("undivided")
			icon_state = "altar_undivided"
		if("fragmented")
			icon_state = "altar_fragmented"
		else
			icon_state = initial(icon_state)
	update_icon()

/obj/structure/altar/proc/celebrate_devotion(mob/user)
	for(var/obj/structure/altar/altar as anything in GLOB.church_altars)
		altar.update_devotion_icon()
	playsound(src, 'sound/magic/holyshield.ogg', 100, TRUE)
	for(var/mob/living/carbon/witness in viewers(src))
		to_chat(witness, span_danger("[src] излучает ослепительный свет!")) // TA EDIT
		log_combat(user, witness, "flashed(AOE)", src)
		if(witness.flash_act())
			witness.confused += min(5, 5 - witness.confused)

/obj/structure/altar/proc/offering_favor_per_minute(value)
	return floor(value / (ALTAR_FAVOR_VALUE_PER_MINUTE / 10)) / 10

/// Rank each item type by value so its most valuable copy gets the full rate.
/obj/structure/altar/proc/update_offering_rates()
	sorted_offerings = sortTim(offering_values.Copy(), GLOBAL_PROC_REF(cmp_numeric_dsc), associative = TRUE)
	total_favor_per_minute = ALTAR_BASE_FAVOR_PER_MINUTE
	var/list/type_multipliers = list()
	for(var/obj/item/offering as anything in sorted_offerings)
		var/multiplier = type_multipliers[offering.type]
		if(isnull(multiplier))
			multiplier = 1
		var/rate = offering_favor_per_minute(offering_values[offering]) * multiplier
		total_favor_per_minute += rate
		type_multipliers[offering.type] = multiplier / 2

/obj/structure/altar/update_overlays()
	. = ..()
	var/static/list/slot_x = list(50, 65, 80)
	var/slot = 0
	for(var/obj/item/offering as anything in sorted_offerings)
		if(istype(offering, /obj/item/rogueweapon))
			continue
		if(slot >= length(slot_x))
			break
		slot++
		var/mutable_appearance/preview = mutable_appearance(offering_sprites[offering])
		preview.pixel_x = slot_x[slot]
		preview.pixel_y = 25
		. += preview

/obj/structure/altar/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	if(!(gone in offering_values))
		return
	offering_values -= gone
	offering_icons -= gone
	offering_sprites -= gone
	update_offering_rates()
	update_icon()
	SStgui.update_uis(src)

/obj/structure/altar/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Алтарь постепенно накапливает божественное благоволение. Ценные подношения ускоряют его накопление.") // TA EDIT START
	. += span_info("Ценность священных артефактов и священных регалий при подношении умножается на [ARTIFACT_TAG_PAYOUT_MULT].")
	. += span_info("Благоволение также приносят проповеди, раздача освященной пищи, благословение урожая, воскрешения Астраты, погребение окончательно усопших, служение Химерическому Сердцу Пестры, предсказания, уход за гранатовыми деревьями и поимка разыскиваемых преступников посредством Castifico.")
	. += span_info("Верные, оставляющие подношения, обретают благословение Десяти и душевный покой.")
	. += span_info("Кража подношений вызывает недовольство Десяти.")
	. += span_info("В отсутствие живого Епископа духовенство может избрать у алтаря Викария, временно возглавляющего Церковь.")
	. += span_info("После смерти Викария можно провести новые выборы у алтаря.")
	. += span_info("Епископ или Викарий избирает путь служения и расходует божественное благоволение на соответствующие улучшения Церкви.") // TA EDIT END

/obj/structure/altar/proc/is_decorated_weapon(obj/item/offering)
	// Cache the accepted types so recipe subtypes are only scanned once.
	var/static/list/decorated_weapons
	if(!decorated_weapons)
		// This decorated weapon is valid even if it has no anvil recipe.
		decorated_weapons = list(
			/obj/item/rogueweapon/sword/blacksteel/decorated,
		)
		// Include weapons produced by decorated recipes, excluding scabbards.
		for(var/datum/anvil_recipe/weapons/decorated/recipe as anything in subtypesof(/datum/anvil_recipe/weapons/decorated))
			var/item_type = initial(recipe.created_item)
			if(ispath(item_type, /obj/item/rogueweapon) && !ispath(item_type, /obj/item/rogueweapon/scabbard))
				decorated_weapons |= item_type
	// Accept an offering if its type matches any of the collected weapon types.
	return is_type_in_list(offering, decorated_weapons)

/obj/structure/altar/attackby(obj/item/offering, mob/living/user, params)
	if(istype(offering, /obj/item/clothing/neck/roguetown/psicross/inhumen))
		to_chat(user, span_warning("АЛТАРЬ ОТВЕРГАЕТ СИМВОЛЫ ЛОЖНЫХ БОГОВ. ПРОЧЬ!")) // TA EDIT
		return TRUE
	if(HAS_TRAIT(offering, TRAIT_CHURCH_IMPORTED))
		to_chat(user, span_warning("Алтарь не принимает предметы, полученные через церковное снабжение.")) // TA EDIT
		return TRUE
	for(var/obj/item/item as anything in offering.GetAllContents(/obj/item))
		if(item.unmintable)
			to_chat(user, span_warning("Алтарь не принимает краденые вещи и городское имущество.")) // TA EDIT
			return TRUE
	var/is_precious_metal_weapon = istype(offering, /obj/item/rogueweapon) && (offering.is_silver || offering.smeltresult == /obj/item/ingot/gold)
	var/category = get_derived_category(offering.type)
	var/is_fine_garment = category == ITEM_CAT_GARMENT_FINE
	if((!HAS_TRAIT(offering, TRAIT_RELIC) && !is_type_in_list(offering, GLOB.offering_treasure_types) && !is_decorated_weapon(offering) && !is_precious_metal_weapon && !is_fine_garment) || istype(offering, /obj/item/roguecoin) || istype(offering, /obj/item/ingot))
		to_chat(user, span_warning("Алтарь принимает только ценности и изделия ремесленников, но не монеты, слитки, сырье, доспехи или обычное оружие.")) // TA EDIT
		return ..()
	var/datum/component/artifact/relic = offering.GetComponent(/datum/component/artifact)
	var/value = relic ? relic.get_altar_value() : offering.get_real_price()
	if(value < ALTAR_MINIMUM_OFFERING_VALUE)
		to_chat(user, span_warning("Оценочная стоимость подношения [offering] должна быть не менее [ALTAR_MINIMUM_OFFERING_VALUE].")) // TA EDIT
		return TRUE
	if(!user.transferItemToLoc(offering, src))
		to_chat(user, span_warning("[offering] не удается выпустить из руки!")) // TA EDIT
		return TRUE
	if(QDELETED(offering) || offering.loc != src)
		to_chat(user, span_warning("Не удалось положить подношение на алтарь.")) // TA EDIT
		return TRUE
	// Reoffering the same item cannot renew the temporary blessing.
	var/previously_donated = HAS_TRAIT(offering, TRAIT_ALTAR_DONATED)
	ADD_TRAIT(offering, TRAIT_ALTAR_DONATED, TRAIT_GENERIC)

	add_offering(offering, value)
	user.visible_message(span_notice("[user] возлагает [offering] на [src] в дар Десяти."), span_notice("Я возлагаю [offering] на алтарь в дар Десяти.")) // TA EDIT
	user.playsound_local(user, 'sound/misc/notice (2).ogg', 100, FALSE)

	if(ishuman(user) && is_tennite(user) && !has_church_head_authority(user))
		if(!previously_donated)
			user.add_stress(/datum/stressevent/gave_altar_offering)
			user.apply_status_effect(/datum/status_effect/buff/altar_divine_favor)
		else
			to_chat(user, span_notice("Это подношение уже было принесено в дар и не может вновь даровать благословение Десяти.")) // TA EDIT

	SStgui.update_uis(src)
	return TRUE

/obj/structure/altar/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	ui_interact(user)

/obj/structure/altar/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ChurchAltar", "Алтарь Десяти") // TA EDIT
		ui.open()

/obj/structure/altar/ui_data(mob/user)
	GLOB.church_election.update_state()
	var/datum/church_election/election = GLOB.church_election
	var/list/candidates = list()
	for(var/datum/mind/candidate as anything in election.candidates)
		var/mob/living/carbon/human/candidate_body = candidate.current
		var/candidate_votes = 0
		for(var/datum/mind/voter as anything in election.votes)
			if(election.votes[voter] == candidate)
				candidate_votes++
		candidates += list(list(
			"ref" = REF(candidate),
			"name" = candidate_body.real_name,
			"role" = candidate_body.job,
			"patron" = candidate_body.patron?.name,
			"votes" = candidate_votes,
		))

	var/list/offerings = list()
	for(var/obj/item/offering as anything in sorted_offerings)
		var/value = offering_values[offering]
		offerings += list(list(
			"ref" = REF(offering),
			"name" = offering.name,
			"icon" = offering_icons[offering],
			"value" = value,
		))

	var/list/favor_history = list() // TA EDIT START
	for(var/list/gain as anything in GLOB.church_favor.gain_history)
		favor_history += list(list("source" = church_favor_source_label(gain["source"]), "amount" = gain["amount"])) // TA EDIT END

	return list(
		"church_authority" = church_authority_name(), // TA EDIT
		"divine_favor" = floor(GLOB.church_favor.favor * 10) / 10,
		"favor_history" = favor_history, // TA EDIT
		"offerings" = offerings,
		"can_manage_devotion" = has_church_head_authority(user),
		"devotion" = GLOB.church_devotion.get_ui_data(),
		"bishop_present" = !!election.living_bishop(),
		"vicar_name" = election.vicar_body?.real_name,
		"candidates" = candidates,
		"election_remaining" = max(0, election.election_ends - world.time),
		"eligible_voter" = election.eligible(user),
		"is_candidate" = (user?.mind in election.candidates),
		"vote" = election.votes[user?.mind] ? REF(election.votes[user.mind]) : null,
	)

/obj/structure/altar/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(. || !ui || ui.status != UI_INTERACTIVE || ui_status(ui.user, state) != UI_INTERACTIVE)
		return

	if(action == "select_devotion_path" || action == "purchase_devotion_upgrade")
		GLOB.church_election.update_state()
		if(!has_church_head_authority(ui.user))
			to_chat(ui.user, span_warning("Только Епископ или Викарий может определять путь служения Церкви.")) // TA EDIT
			return FALSE
		if(action == "select_devotion_path")
			if(!GLOB.church_devotion.select_path(params["path"], ui.user))
				return FALSE
			celebrate_devotion(ui.user)
			return TRUE
		return GLOB.church_devotion.purchase(params["upgrade"], ui.user)

	if(action == "start_vicar_election")
		return GLOB.church_election.start(ui.user)

	if(action == "vote_vicar")
		var/datum/mind/choice = locate(params["candidate"]) in GLOB.church_election.candidates
		return GLOB.church_election.cast_vote(ui.user, choice)

	if(action == "remove_offering")
		var/obj/item/offering = locate(params["ref"]) in offering_values
		if(!offering || offering.loc != src)
			to_chat(ui.user, span_warning("Этого подношения больше нет на алтаре.")) // TA EDIT
			return FALSE
		var/mob/living/user = ui.user
		if(!istype(user))
			return FALSE
		var/offering_name = html_encode(offering.name)
		if(!has_church_head_authority(user))
			if(user.doing)
				return FALSE
			user.visible_message(span_warning("[user] пытается забрать [offering] с [src]!"), span_warning("Я пытаюсь забрать [offering] с алтаря...")) // TA EDIT
			if(!do_after(user, 4 SECONDS, target = src))
				return FALSE
			if(QDELETED(offering) || offering.loc != src)
				to_chat(user, span_warning("Этого подношения больше нет на алтаре.")) // TA EDIT
				return FALSE
		user.put_in_hands(offering)
		if(!QDELETED(offering) && offering.loc == src)
			to_chat(user, span_warning("Не удалось забрать подношение с алтаря.")) // TA EDIT
			return FALSE
		if(!has_church_head_authority(user))
			if(GLOB.church_devotion.has_undivided_upgrade("voice_heavens"))
				GLOB.church_devotion.notify_clergy("В вашем разуме звучит неземной голос: [offering_name] похищено с алтаря.") // TA EDIT
			user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
			user.remove_stress(/datum/stressevent/gave_altar_offering)
			user.apply_status_effect(/datum/status_effect/debuff/thiefalert)
			if(ishuman(user) && is_tennite(user))
				user.add_stress(/datum/stressevent/took_altar_offering)
		user.visible_message(span_warning("[user] забирает [offering] с [src]."), span_warning("Я забираю [offering] с алтаря.")) // TA EDIT
		return TRUE

#undef ALTAR_BASE_FAVOR_PER_MINUTE
#undef ALTAR_FAVOR_VALUE_PER_MINUTE
#undef ALTAR_FAVOR_PROCESS_INTERVAL
#undef ALTAR_MINIMUM_OFFERING_VALUE
#undef TRAIT_ALTAR_DONATED
