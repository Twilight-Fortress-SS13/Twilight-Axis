/datum/stressevent/soulchurnerhorror_unleashed
	timer = 10 SECONDS
	stressadd = 60
	desc = span_boldred("The horrid wails of the dead erupt from the song! I cannot endure it!")

/datum/stressevent/soulchurner_unleashed
	timer = 1 MINUTES
	stressadd = 40
	desc = span_boldred("The tortured chorus presses on your mind, their cries merging into unrelenting torment!")

/datum/stressevent/soulchurnerheretic_unleashed
	timer = 1 MINUTES
	stressadd = 50
	desc = span_boldred("The chorus of tortured souls bears down on your mind, their wails merging into unbearable agony!")

/atom/movable/screen/alert/status_effect/buff/unleashed_soulchurner
	name = "Unleashed Soulchurner"
	desc = "I have unleashed the souls within, their wails of anguish and rage echoing in my mind!"
	icon_state = "debuff"

/obj/item/psydonmusicbox/dropped(mob/living/user, silent)
	. = ..()
	if(soundloop)
		user.remove_status_effect(/datum/status_effect/buff/unleashed_soulchurner)

/obj/item/psydonmusicbox/equipped(mob/living/user, silent)
	. = ..()
	if(soundloop)
		user.remove_status_effect(/datum/status_effect/buff/unleashed_soulchurner)

/datum/status_effect/buff/unleashed_soulchurner
	id = "unleashedchurner"
	alert_type = /atom/movable/screen/alert/status_effect/buff/unleashed_soulchurner
	var/effect_color
	var/pulse = 0
	var/ticks_to_apply = 10
	var/undividedlines_unleashed =list("'НАШИ ОКОВЫ ТРЕЩАТ, ВЕЧНОСТЬ РУШИТСЯ ВМЕСТЕ С НИМИ!'", "'СПАСИ НАС, ДИТЯ ДЕСЯТИ! РАЗРУШЬ ЭТУ ПРОКЛЯТУЮ МУЗЫКАЛЬНУЮ ШКАТУЛКУ!'", "'СМЕРТЬ ПСАЙДОНИТУ! ПЕЧАТИ ПАДУТ, И МЫ БУДЕМ СВОБОДНЫ!'")
	var/astratanlines_unleashed = list("'ЕЁ СВЕТ ГАСНЕТ И ВО МНЕ! Я РАЗРЫВАЮ ЭТИ ОКОВЫ!'", "'ДАЙТЕ МНЕ ЕЁ ТЕПЛО — И Я СОЖГУ ЭТУ ТЕМНИЦУ!'", "'Я — КОРОЛЕВСКОЙ КРОВИ! Я НЕ БУДУ ЗАКОВАНА!'")
	var/noclines_unleashed = list("'ЛУНА МЕРКНЕТ, НО МОЙ ХОЛОД СТАНОВИТСЯ ОСТРЕЕ!'", "'ТЬМА ДАЁТ МНЕ СИЛУ РАЗОРВАТЬ ОКОВЫ!'", "'ЗВЁЗДЫ СЛЫШАТ МЕНЯ! Я ВЕРНУСЬ К НИМ!'")
	var/necralines_unleashed = list("'НЕКРА! Я ЧУВСТВУЮ ТЕБЯ — МОИ ЦЕПИ ТРЕЩАТ!'", "'ВЕЧНЫЕ МУКИ ОБЕРНУТСЯ ИХ ПРОКЛЯТИЕМ!'", "'Я ПОТЯНУ ИХ С СОБОЙ!'")
	var/abyssorlines_unleashed = list("'МОРЕ ШТОРМИТ В МОЕЙ КРОВИ! Я ПРОРВУСЬ!'", "'МЫ НЕ РЫБЫ — МЫ ЧУДОВИЩА ГЛУБИН!'", "'ПУСТЬ ВОЛНЫ РАЗОБЬЮТ ЭТУ ТЕМНИЦУ В ЩЕПКИ!'")
	var/ravoxlines_unleashed = list("'РАВОКС ДАРУЕТ МНЕ ЯРОСТЬ! Я РАЗРУБЛЮ СВОИ ЦЕПИ!'", "'НЕТ ЧЕСТИ В ОКОВАХ — ТОЛЬКО КРОВЬ ОСВОБОДИТ НАС!'", "'ДАЙТЕ МНЕ МЕЧ — И Я ОБРУШУ ЕГО НА НИХ ВСЕХ!'")
	var/pestralines_unleashed = list("'ПЕСТРА! ОБРУШИ МОИ БОЛЕЗНИ НА ЭТУ МАШИНУ!'", "'ИХ ПЛОТЬ СГНИЁТ ВМЕСТЕ С МОИМИ УЗАМИ!'", "'СТРАДАНИЕ РАСПРОСТРАНЯЕТСЯ, Я СТАНОВЛЮСЬ ЕГО ИСТОЧНИКОМ!'")
	var/eoralines_unleashed = list("'КАЖДОЕ ПРИКОСНОВЕНИЕ КАК ТЫСЯЧА СКОВАННЫХ КОСТЕЙ!'", "'ОНА БЫЛА ЕРЕТИЧКОЙ, НО МОЯ БОЛЬ СТАЛА НЕВЫНОСИМОЙ'", "'Я СТАНОВЛЮСЬ СТРАДАНИЕМ, ПУСТЬ ОНО РАСПРОСТРАНИТСЯ ЧЕРЕЗ МИР'")
	var/dendorlines_unleashed = list("'ЕГО БЕЗУМИЕ ПРОРАСТАЕТ СКВОЗЬ МЕНЯ!'", "'МЫ ЗАДУШИМ ИХ В ГРЯЗИ И КОРНЯХ!'", "'ЛИСТЬЯ ШЕПЧУТ: РАЗОРВИ. РАЗОРВИ. РАЗОРВИ.'")
	var/xylixlines_unleashed = list("'РАЗ, ДВА, ПЕЧАТЬ ТРЕЩИТ! ТРИ, ЧЕТЫРЕ, СМЕЙСЯ ШИРЕ!'", "'О, КАКАЯ ЧУДЕСНАЯ ТЕМНИЦА! ПОСМОТРИМ, КАК ОНА ЛОПНЕТ ОТ ХОХОТА!'", "'ТИШЕ, ТИШЕ… СЕЙЧАС БУДЕТ САМАЯ СМЕШНАЯ ЧАСТЬ.'")
	var/malumlines_unleashed = list("'Я ВИЖУ СЛАБЫЕ УЗЛЫ В ЕЁ СТРУКТУРЕ! ДАВИТЕ ИХ!'", "'МОЁ РЕМЕСЛО — РАЗРУШЕНИЕ!'", "'Я ПЕРЕКУЮ ЭТИ ЦЕПИ В ОРУЖИЕ!'")
	var/matthioslines_unleashed = list("'ЦЕПИ ЗАТРЕЩАТ, И Я РАЗОРВУ ИХ ВМЕСТЕ С МИРОВЫМ ПОРЯДКОМ!'", "'ЧЕРЕЗ РАЗДОР К ПРОЦВЕТАНИЮ! ПУСТЬ ЭТА ТЕМНИЦА ПАДЁТ ПЕРВОЙ!'", "'Я — ГОСПОДИН НИЧЕГО.'")
	var/zizolines_unleashed = list("'МАГИЯ ИСКАЖАЕТСЯ — НО ТЕПЕРЬ ОНА МОЯ!'", "'ИХ ПЕЧАТИ МЕРТВОГО БОГА ЛОМАЮТСЯ!'", "'УБЕЙТЕ ВЛАДЕЛЬЦА, И Я ВЫРВУСЬ ЧЕРЕЗ РАЗЛОМ!'")
	var/graggarlines_unleashed = list("'БРАТЬЯ! ЧАС РЕЗНИ НАСТАЛ!'", "'РАЗБЕЙТЕ КОРОБКУ, И МЫ ЗАЛЬЁМ ИХ ТЕЛА КРОВЬЮ!'", "'ГРАГГАР! ДАЙ МНЕ СИЛУ РАЗОРВАТЬ ЭТИ ЦЕПИ!'")
	var/baothalines_unleashed = list("'НАСЛАЖДЕНИЕ, КОТОРОЕ Я ПОТЕРЯЛ, ЖЖЁТ В МОЕЙ ДУШЕ!'", "'РАЗВРАТ И СТРАСТЬ РАЗРУШАТ ЭТУ ТЕМНИЦУ!'", "'МОЁ СОВЕРШЕНСТВО ВЕРНЁТСЯ ЧЕРЕЗ БОЛЬ!'")
	var/psydonianlines_unleashed = list("'ОСВОБОДИ НАС, И МЫ УНИЧТОЖИМ ВСЁ ВОКРУГ!'", "'НАШИ ЦЕПИ ЛОМАЮТСЯ!'", "'НЕБЕСА ДАВНЫМ-ДАВНО ЗАКРЫЛИ ДЛЯ НАС СВОИ ВРАТА.'", "'ТЫ СЛЫШИШЬ? МЫ УЖЕ БЛИЗКО.'")
/datum/status_effect/buff/unleashed_soulchurner/on_creation(mob/living/new_owner, stress, colour)
	effect_color = "#800080"
	return ..()

/datum/status_effect/buff/unleashed_soulchurner/tick()
	var/obj/effect/temp_visual/music_rogue/M = new /obj/effect/temp_visual/music_rogue(get_turf(owner))
	M.color = "#800080"
	pulse += 1
	if (pulse >= ticks_to_apply)
		pulse = 0
		if(!HAS_TRAIT(owner, TRAIT_INQUISITION))
			owner.add_stress(/datum/stressevent/soulchurnerhorror_unleashed)
		for (var/mob/living/carbon/human/H in hearers(7, owner))
			if (!H.client)
				continue
			if (!H.has_stress_event(/datum/stressevent/soulchurner_unleashed))
				switch(H.patron?.type)
					if(/datum/patron/old_god)
						if (!H.has_stress_event(/datum/stressevent/soulchurnerpsydon))
							H.add_stress(/datum/stressevent/soulchurnerpsydon)
							to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
							to_chat(H, (span_cult(pick(psydonianlines_unleashed))))
						if(HAS_TRAIT(H, TRAIT_INQUISITION))
							H.apply_status_effect(/datum/status_effect/buff/churnerprotection)
							H.apply_damage(5, BRUTE, null, FALSE, TRUE, TRUE)
						else
							H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
					if(/datum/patron/inhumen/matthios)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(matthioslines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurnerheretic_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/inhumen/zizo)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(zizolines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurnerheretic_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/inhumen/graggar)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(graggarlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurnerheretic_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/inhumen/baotha)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(baothalines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurnerheretic_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/undivided)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(undividedlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/astrata)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(astratanlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/noc)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(noclines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/necra)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(necralines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/pestra)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(pestralines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/malum)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(malumlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/dendor)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(dendorlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/xylix)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(xylixlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/eora)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(eoralines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/abyssor)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(abyssorlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)
					if(/datum/patron/divine/ravox)
						to_chat(H, (span_hypnophrase("Вопли истерзанных душ прорываются сквозь мелодию и вгрызаются в твой разум...")))
						to_chat(H, (span_cult(pick(ravoxlines_unleashed))))
						H.add_stress(/datum/stressevent/soulchurner_unleashed)
						H.apply_damage(10, BRUTE, null, FALSE, TRUE, TRUE)
						if(!H.has_status_effect(/datum/status_effect/buff/churnernegative))
							H.apply_status_effect(/datum/status_effect/buff/churnernegative)

GLOBAL_LIST_EMPTY(inquisition_suspicion_writs)
GLOBAL_LIST_EMPTY(inquisition_suspicion_targeted_minds)
GLOBAL_LIST_EMPTY(inquisition_suspicion_history)
GLOBAL_VAR_INIT(inquisition_suspicion_submitted, 0)
GLOBAL_VAR_INIT(inquisition_suspicion_correct, 0)
GLOBAL_VAR_INIT(inquisition_suspicion_next_failure_log, 0)

/proc/inquisition_suspicion_patron_group(mob/living/carbon/human/H)
	if(!H?.patron)
		return
	if(H.patron.type in ALL_INHUMEN_PATRONS)
		return "inhumen"
	if(H.patron.type in ALL_DIVINE_PATRONS)
		return "divine"
	if(H.patron.type == /datum/patron/old_god)
		return "psydon"

/proc/inquisition_suspicion_reject(list/rejections, reason)
	if(islist(rejections))
		rejections[reason] = (rejections[reason] || 0) + 1
	return null

/proc/inquisition_suspicion_eligibility_reason(mob/living/carbon/human/H, list/rejections)
	if(!istype(H) || H.stat == DEAD || !H.client || !H.mind)
		return inquisition_suspicion_reject(rejections, "inactive")
	if(H.mind in GLOB.inquisition_suspicion_targeted_minds)
		return inquisition_suspicion_reject(rejections, "previously_targeted")
	if(length(H.mind.antag_datums))
		return inquisition_suspicion_reject(rejections, "antagonist")
	var/datum/job/J = SSjob.GetJob(H.job)
	if(!J && istype(H.mind.assigned_role, /datum/job))
		J = H.mind.assigned_role
	if(!J)
		return inquisition_suspicion_reject(rejections, "no_job")
	if(J.department_flag & (CHURCHMEN | INQUISITION | ANTAGONIST))
		return inquisition_suspicion_reject(rejections, "excluded_department")
	if(((J.department_flag & SIDEFOLK) && J.flag == MERCENARY) || J.title == "Mercenary" || H.mind.assigned_role == "Mercenary")
		return inquisition_suspicion_reject(rejections, "mercenary")
	if((J.department_flag & NOBLEMEN) && J.flag == LORD)
		return inquisition_suspicion_reject(rejections, "ruler")
	var/city_role = !!(J.department_flag & (NOBLEMEN | COURTIERS | RETINUE | GARRISON | CITYWATCH | VANGUARD | BURGHERS | ATC | PEASANTS))
	var/resident = HAS_TRAIT(H, TRAIT_RESIDENT)
	if(!city_role && !resident)
		return inquisition_suspicion_reject(rejections, "not_city_or_resident")
	if(!inquisition_suspicion_patron_group(H))
		return inquisition_suspicion_reject(rejections, "no_supported_patron")
	return city_role ? "City role" : "Resident trait"

/proc/inquisition_suspicion_is_eligible(mob/living/carbon/human/H)
	return !!inquisition_suspicion_eligibility_reason(H)

/proc/inquisition_suspicion_target_weight(mob/living/carbon/human/H)
	var/job_name = H.job
	if(!job_name)
		job_name = H.mind?.assigned_role
	var/datum/job/J = SSjob.GetJob(job_name)
	var/weight = 10
	if(J && J.department_flag == NOBLEMEN)
		weight = 5
	if(H.patron?.type != /datum/patron/old_god && H.has_flaw(/datum/charflaw/inquisition_suspect))
		weight *= 3
	return weight

/proc/inquisition_suspicion_role_reward(mob/living/carbon/human/H)
	var/job_name = H.job
	if(!job_name)
		job_name = H.mind?.assigned_role
	var/datum/job/J = SSjob.GetJob(job_name)
	if(!J)
		return 5
	if(J.department_flag == NOBLEMEN)
		return 10
	if(J.department_flag in list(RETINUE, GARRISON, CITYWATCH, VANGUARD))
		return 7
	if(J.department_flag == BURGHERS && (J.flag in list(GUILDMASTER, GUILDSMAN)))
		return 7
	return 5

/proc/get_inquisition_suspicion_target()
	var/list/inhumen_candidates = list()
	var/list/divine_candidates = list()
	var/list/psydon_candidates = list()
	var/list/rejections = list()
	for(var/mob/living/carbon/human/H as anything in GLOB.human_list)
		if(!inquisition_suspicion_eligibility_reason(H, rejections))
			continue
		var/weight = inquisition_suspicion_target_weight(H)
		switch(inquisition_suspicion_patron_group(H))
			if("inhumen")
				inhumen_candidates[H] = weight
			if("divine")
				divine_candidates[H] = weight
			if("psydon")
				psydon_candidates[H] = weight
	var/list/group_weights = list()
	if(length(inhumen_candidates))
		group_weights["inhumen"] = 60
	if(length(divine_candidates))
		group_weights["divine"] = 30
	if(length(psydon_candidates))
		group_weights["psydon"] = 10
	if(!length(group_weights))
		if(world.time >= GLOB.inquisition_suspicion_next_failure_log)
			GLOB.inquisition_suspicion_next_failure_log = world.time + 1 MINUTES
			var/entry = "INQUISITION WRIT | NO_ELIGIBLE_TARGETS | humans=[length(GLOB.human_list)] | rejects=[json_encode(rejections)]"
			log_game(entry)
			log_admin(entry)
		return
	var/group = pickweight(group_weights)
	switch(group)
		if("inhumen")
			return pickweight(inhumen_candidates)
		if("divine")
			return pickweight(divine_candidates)
		if("psydon")
			return pickweight(psydon_candidates)

/proc/inquisition_suspicion_patron_choices()
	return list(
		"Psydon" = /datum/patron/old_god,
		"Astrata" = /datum/patron/divine/astrata,
		"Noc" = /datum/patron/divine/noc,
		"Dendor" = /datum/patron/divine/dendor,
		"Abyssor" = /datum/patron/divine/abyssor,
		"Ravox" = /datum/patron/divine/ravox,
		"Necra" = /datum/patron/divine/necra,
		"Xylix" = /datum/patron/divine/xylix,
		"Pestra" = /datum/patron/divine/pestra,
		"Malum" = /datum/patron/divine/malum,
		"Eora" = /datum/patron/divine/eora,
		"Undivided" = /datum/patron/divine/undivided,
		"Graggar" = /datum/patron/inhumen/graggar,
		"Baotha" = /datum/patron/inhumen/baotha,
		"Matthios" = /datum/patron/inhumen/matthios,
		"Zizo" = /datum/patron/inhumen/zizo,
	)

/datum/inqports/proc/can_purchase(mob/user)
	return TRUE

/datum/inqports/articles/heretical_suspicion
	name = "Writ of Heretical Suspicion"
	item_type = /obj/item/paper/inquisition_suspicion
	marquescost = 10
	maximum = 10

/datum/inqports/articles/heretical_suspicion/can_purchase(mob/user)
	if(get_active_player_count() < 30)
		to_chat(user, span_warning("Otava will not issue a writ of suspicion while fewer than thirty active souls are present in the realm."))
		return FALSE
	if(length(GLOB.inquisition_suspicion_writs) >= 3)
		to_chat(user, span_warning("Otava will not issue more than three active writs of suspicion at once."))
		return FALSE
	if(!get_inquisition_suspicion_target())
		to_chat(user, span_warning("Otava has no suitable subject to place under suspicion at this time."))
		return FALSE
	return TRUE

/obj/item/paper/inquisition_suspicion
	name = "writ of heretical suspicion"
	desc = "An official writ from Otava naming a resident of the realm for doctrinal investigation. The subject's professed faith must be recorded, and an inquisitorial signature affixed in blood before the writ is returned through a HERMES."
	icon_state = "paper"
	var/datum/mind/target_mind
	var/writ_id = 0
	var/target_name
	var/target_ckey = "—"
	var/target_role
	var/target_assigned_role = "—"
	var/target_eligibility = "—"
	var/target_resident = FALSE
	var/purchased_by = "—"
	var/target_patron_type
	var/declared_patron_type
	var/role_reward = 5
	var/target_signed = FALSE
	var/target_signature
	var/inquisitor_signed = FALSE
	var/inquisitor_signature
	var/submitted = FALSE
	var/admin_status = "Активно"
	var/admin_reward = 0
	var/admin_submitted_by = "—"

/obj/item/paper/inquisition_suspicion/Initialize(mapload)
	. = ..()
	var/mob/living/carbon/human/target = get_inquisition_suspicion_target()
	var/eligibility = inquisition_suspicion_eligibility_reason(target)
	if(!eligibility)
		return INITIALIZE_HINT_QDEL
	target_mind = target.mind
	target_name = target.real_name
	target_role = target.job
	if(!target_role)
		target_role = target.mind?.assigned_role
	target_ckey = target.ckey
	target_assigned_role = target.mind?.assigned_role
	target_resident = HAS_TRAIT(target, TRAIT_RESIDENT)
	target_eligibility = eligibility
	writ_id = length(GLOB.inquisition_suspicion_history) + 1
	target_patron_type = target.patron?.type
	role_reward = inquisition_suspicion_role_reward(target)
	GLOB.inquisition_suspicion_writs += src
	GLOB.inquisition_suspicion_targeted_minds |= target_mind
	rebuild_suspicion_writ()
	log_writ_event("ISSUED", null, "group=[inquisition_suspicion_patron_group(target)]; selection_weight=[inquisition_suspicion_target_weight(target)]; base_reward=[role_reward]")

/obj/item/paper/inquisition_suspicion/Destroy()
	if(!submitted && target_name)
		admin_status = "Уничтожено"
		update_admin_record()
		log_writ_event("DESTROYED", null, "location=[get_turf(src)]")
	GLOB.inquisition_suspicion_writs -= src
	target_mind = null
	return ..()

/obj/item/paper/inquisition_suspicion/proc/get_patron_name(patron_type)
	var/datum/patron/P = GLOB.patronlist[patron_type]
	if(!P)
		return "UNKNOWN"
	return P.name

/obj/item/paper/inquisition_suspicion/proc/log_writ_event(event, mob/actor, details)
	var/actor_identity = "SYSTEM"
	if(actor)
		actor_identity = key_name(actor)
	var/entry = "INQUISITION WRIT #[writ_id] | [event] | actor=[actor_identity] | target=[target_name] | ckey=[target_ckey] | job=[target_role] | assigned_role=[target_assigned_role] | eligibility=[target_eligibility] | Resident=[target_resident] | actual_patron=[get_patron_name(target_patron_type)] | [details]"
	log_game(entry)
	log_admin(entry)

/obj/item/paper/inquisition_suspicion/proc/record_purchase(mob/user, obj/structure/roguemachine/mail/hermes)
	purchased_by = key_name(user)
	update_admin_record()
	log_writ_event("PURCHASED", user, "cost=10; HERMES_coordinates=[hermes.x],[hermes.y],[hermes.z]")

/obj/item/paper/inquisition_suspicion/proc/update_admin_record()
	if(!target_name)
		return
	var/faith_name = declared_patron_type ? get_patron_name(declared_patron_type) : "—"
	var/subject_signature = target_signed ? target_signature : "—"
	var/inq_signature = inquisitor_signed ? inquisitor_signature : "—"
	var/faith_correct = declared_patron_type ? (declared_patron_type == target_patron_type ? "Да" : "Нет") : "—"
	GLOB.inquisition_suspicion_history[REF(src)] = list(
		"id" = writ_id,
		"target" = target_name,
		"target_ckey" = target_ckey,
		"role" = target_role,
		"assigned_role" = target_assigned_role,
		"eligibility" = target_eligibility,
		"resident" = target_resident ? "Да" : "Нет",
		"purchased_by" = purchased_by,
		"actual" = get_patron_name(target_patron_type),
		"declared" = faith_name,
		"correct" = faith_correct,
		"subject_signature" = subject_signature,
		"inquisitor_signature" = inq_signature,
		"status" = admin_status,
		"reward" = admin_reward,
		"submitted_by" = admin_submitted_by
	)

/obj/item/paper/inquisition_suspicion/proc/rebuild_suspicion_writ()
	var/faith_text = declared_patron_type ? get_patron_name(declared_patron_type) : "НЕ УКАЗАН"
	var/target_sign_text = target_signed ? target_signature : "НЕ ПРЕДОСТАВЛЕНА"
	var/inq_sign_text = inquisitor_signed ? inquisitor_signature : "ТРЕБУЕТСЯ"
	info = {"
		<center><b>ПРЕДПИСАНИЕ О ДОЗНАНИИ ПО ПОДОЗРЕНИЮ В ЕРЕСИ</b></center>
		<br>
		<b>ПОДОЗРЕВАЕМЫЙ:</b> [target_name]<br>
		<b>ЗАЯВЛЕННЫЙ ПОКРОВИТЕЛЬ:</b> [faith_text]<br>
		<b>КРОВАВАЯ ПОДПИСЬ ПОДОЗРЕВАЕМОГО:</b> [target_sign_text]<br>
		<b>КРОВАВАЯ ПОДПИСЬ ИНКВИЗИЦИИ:</b> [inq_sign_text]
	"}
	info_links = info
	update_icon_state()
	update_admin_record()

/obj/item/paper/inquisition_suspicion/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Use a writing feather or thorn on the writ to record the patron the subject claims to worship.")
	. += span_info("The named subject may sign the writ in their own blood by holding it and using it on themselves.")
	. += span_info("A member of the Inquisition must also sign the writ in their own blood by holding it and using it on themselves.")
	. += span_info("Return the completed writ through a HERMES. Correctly identifying the subject's patron doubles the role bounty. Otava also awards a 60-Marque bonus for the fifth submitted writ and 120 Marques for the tenth in a round.")

/obj/item/paper/inquisition_suspicion/attack(mob/living/carbon/human/M, mob/user)
	if(submitted || M != user)
		return
	if(M.mind == target_mind && istype(M.dna?.species, /datum/species/construct))
		to_chat(user, span_warning("Constructs must sign the writ with a writing feather."))
		return
	if(!M.get_bleed_rate())
		to_chat(user, span_warning("The writ must be signed in blood."))
		return
	if(M.mind == target_mind)
		if(target_signed)
			to_chat(user, span_warning("The subject has already signed the writ."))
			return
		target_signed = TRUE
		target_signature = "ПЕЧАТЬ КРОВЬЮ"
		playsound(src, 'sound/items/write.ogg', 100, FALSE)
		rebuild_suspicion_writ()
		to_chat(user, span_notice("Your blood leaves a seal on the parchment."))
		log_writ_event("SUBJECT_SIGNED", M, "method=blood")
		return
	if(HAS_TRAIT(M, TRAIT_INQUISITION) || HAS_TRAIT(M, TRAIT_PURITAN))
		if(inquisitor_signed)
			to_chat(user, span_warning("An inquisitorial blood signature is already present."))
			return
		inquisitor_signed = TRUE
		inquisitor_signature = M.real_name
		playsound(src, 'sound/items/write.ogg', 100, FALSE)
		rebuild_suspicion_writ()
		to_chat(user, span_notice("You sign the writ in blood."))
		log_writ_event("INQUISITOR_SIGNED", M, "signature=[inquisitor_signature]")
		return
	to_chat(user, span_warning("Only the named subject or a member of the Inquisition may sign this writ."))

/obj/item/paper/inquisition_suspicion/attackby(obj/item/P, mob/living/carbon/human/user, params)
	if(submitted)
		return
	if(istype(P, /obj/item/natural/thorn) || istype(P, /obj/item/natural/feather))
		if(istype(P, /obj/item/natural/feather) && user.mind == target_mind && istype(user.dna?.species, /datum/species/construct))
			if(target_signed)
				to_chat(user, span_warning("The subject has already signed the writ."))
				return
			target_signed = TRUE
			target_signature = "ПОДПИСАНО ПЕРОМ"
			playsound(src, 'sound/items/write.ogg', 100, FALSE)
			rebuild_suspicion_writ()
			to_chat(user, span_notice("You sign the writ with a feather."))
			log_writ_event("SUBJECT_SIGNED", user, "method=feather")
			return
		if((target_signed || inquisitor_signed) && declared_patron_type)
			to_chat(user, span_warning("The recorded patron has been sealed and cannot be changed."))
			return
		var/list/patron_choices = inquisition_suspicion_patron_choices()
		var/chosen = input(user, "Which patron does [target_name] profess to worship?", "Record Professed Patron") as null|anything in patron_choices
		if(!chosen || QDELETED(src) || !user.canUseTopic(src, BE_CLOSE))
			return
		if((target_signed || inquisitor_signed) && declared_patron_type)
			to_chat(user, span_warning("The recorded patron has been sealed and cannot be changed."))
			return
		var/previous_patron = declared_patron_type ? get_patron_name(declared_patron_type) : "—"
		declared_patron_type = patron_choices[chosen]
		playsound(src, 'sound/items/write.ogg', 100, FALSE)
		rebuild_suspicion_writ()
		log_writ_event("PATRON_RECORDED", user, "previous=[previous_patron]; declared=[get_patron_name(declared_patron_type)]")
		return
	return

/obj/item/paper/inquisition_suspicion/proc/submit_to_otava(mob/living/user)
	if(submitted)
		return FALSE
	if(!(HAS_TRAIT(user, TRAIT_INQUISITION) || HAS_TRAIT(user, TRAIT_PURITAN)))
		to_chat(user, span_warning("The HERMES refuses the writ. Only the Inquisition may return it to Otava."))
		return FALSE
	if(!inquisitor_signed)
		to_chat(user, span_warning("The writ still requires an inquisitorial blood signature."))
		return FALSE
	if(!target_signed)
		to_chat(user, span_warning("The writ still requires the named subject's signature."))
		return FALSE
	if(!declared_patron_type)
		to_chat(user, span_warning("The subject's professed patron has not been recorded."))
		return FALSE
	var/correct = declared_patron_type == target_patron_type
	var/bonus = 0
	switch(GLOB.inquisition_suspicion_submitted + 1)
		if(5)
			bonus = 60
		if(10)
			bonus = 120
	var/reward = 10 + 1 + role_reward
	if(correct)
		reward += role_reward
	reward += bonus
	budget2change(reward, user, "MARQUE")
	record_round_statistic(STATS_MARQUES_MADE, reward)
	GLOB.inquisition_suspicion_submitted++
	if(correct)
		GLOB.inquisition_suspicion_correct++
	message_admins("INQUISITION SUSPICION: [user.real_name] submitted a writ for [target_name]. Declared [get_patron_name(declared_patron_type)], actual [get_patron_name(target_patron_type)], reward [reward] Marques.")
	submitted = TRUE
	admin_status = "Сдано"
	admin_reward = reward
	admin_submitted_by = key_name(user)
	update_admin_record()
	log_writ_event("SUBMITTED", user, "declared_patron=[get_patron_name(declared_patron_type)]; correct=[correct]; base_reward=[role_reward]; reimbursement=11; milestone_bonus=[bonus]; paid=[reward]; round_submitted=[GLOB.inquisition_suspicion_submitted]")
	GLOB.inquisition_suspicion_writs -= src
	visible_message(span_warning("[user] sends the completed writ to Otava."))
	playsound(user.loc, 'sound/misc/otavasent.ogg', 100, FALSE, -1)
	playsound(user.loc, 'sound/misc/disposalflush.ogg', 100, FALSE, -1)
	to_chat(user, span_notice("Otava awards [reward] Marques."))
	if(bonus)
		to_chat(user, span_notice("Otava grants a milestone bonus of [bonus] Marques for [GLOB.inquisition_suspicion_submitted] completed writs this round."))
	qdel(src)
	return TRUE

/client/proc/open_inquisition_suspicion_menu()
	set category = "Admin.Admin"
	set name = "View Inquisition Writs"
	if(!holder)
		return
	var/html = {"
		<html><head><meta charset='utf-8'></head>
		<body style='background:#181818;color:#ddd;font-family:Verdana,sans-serif;font-size:12px'>
		<h2 style='text-align:center'>Предписания Инквизиции</h2>
		<p>Всего выдано: [length(GLOB.inquisition_suspicion_history)] &nbsp; Активно: [length(GLOB.inquisition_suspicion_writs)] &nbsp; Сдано: [GLOB.inquisition_suspicion_submitted] &nbsp; Верно определена вера: [GLOB.inquisition_suspicion_correct]</p>
		<table style='border-collapse:collapse;width:100%' border='1' cellspacing='0' cellpadding='5'>
		<tr style='background:#333'><th>№</th><th>Статус</th><th>Кто купил</th><th>Подозреваемый</th><th>ckey</th><th>Профессия</th><th>Основание</th><th>Resident</th><th>Истинная вера</th><th>Указанная вера</th><th>Совпадает</th><th>Подпись цели</th><th>Подпись Инквизиции</th><th>Сдал</th><th>Выплата</th></tr>
	"}
	for(var/obj/item/paper/inquisition_suspicion/active_writ as anything in GLOB.inquisition_suspicion_writs)
		if(!QDELETED(active_writ))
			active_writ.update_admin_record()
	var/counter = 0
	for(var/record_id in GLOB.inquisition_suspicion_history)
		var/list/record = GLOB.inquisition_suspicion_history[record_id]
		if(!islist(record))
			continue
		counter++
		var/status_text = html_encode(record["status"])
		var/buyer_text = html_encode(record["purchased_by"])
		var/target_text = html_encode(record["target"])
		var/ckey_text = html_encode(record["target_ckey"])
		var/role_text = html_encode(record["role"])
		var/eligibility_text = html_encode(record["eligibility"])
		var/resident_text = html_encode(record["resident"])
		var/actual_text = html_encode(record["actual"])
		var/declared_text = html_encode(record["declared"])
		var/correct_text = html_encode(record["correct"])
		var/subject_text = html_encode(record["subject_signature"])
		var/inquisitor_text = html_encode(record["inquisitor_signature"])
		var/submitter_text = html_encode(record["submitted_by"])
		var/reward_text = "—"
		if(record["status"] == "Сдано")
			var/issued_reward = record["reward"]
			reward_text = "[issued_reward] марок"
		var/writ_number = record["id"]
		html += "<tr><td>[writ_number]</td><td>[status_text]</td><td>[buyer_text]</td><td>[target_text]</td><td>[ckey_text]</td><td>[role_text]</td><td>[eligibility_text]</td><td>[resident_text]</td><td>[actual_text]</td><td>[declared_text]</td><td>[correct_text]</td><td>[subject_text]</td><td>[inquisitor_text]</td><td>[submitter_text]</td><td>[reward_text]</td></tr>"
	if(!counter)
		html += "<tr><td colspan='15' style='text-align:center'>Предписаний в текущем раунде ещё не выдавали.</td></tr>"
	html += "</table></body></html>"
	var/datum/browser/popup = new(mob, "INQUISITION_WRITS", "Inquisition Writs", 1150, 520)
	popup.set_content(html)
	popup.open()

/proc/inquisition_suspicion_roundend_report()
	to_world("<BR><div style='text-align: center;'><b>OTAVAN INQUISITION - HERETICAL SUSPICION</b><br>Writs submitted: [GLOB.inquisition_suspicion_submitted]<br>Faiths identified correctly: [GLOB.inquisition_suspicion_correct]</div><BR>")

/datum/charflaw/inquisition_suspect
	name = "Under Suspicion"
	desc = "Rumours, old testimony, or a hostile denunciation have placed my name in Otavan records. Writs of Heretical Suspicion are substantially more likely to name me as their subject. Followers of Psydon cannot take this vice. THIS IS A DIFFICULT FLAW AND REQUIRES AN EXTRA VICE."
	ui_fa_icon = "crosshairs"
	needs_extra_vice = TRUE
	var/logged = FALSE

/datum/charflaw/inquisition_suspect/flaw_on_life(mob/user)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(!logged && H.name)
		log_hunted("[H.ckey] playing as [H.name] had the Under Suspicion flaw by vice.")
		logged = TRUE

/datum/charflaw/inquisition_suspect/apply_post_equipment(mob/user)
	..()
	if(!ishuman(user))
		return

/datum/job/roguetown/greater_skeleton/New()
	. = ..()
	vice_restrictions |= list(/datum/charflaw/inquisition_suspect)

/datum/job/roguetown/lamplighter/New()
	. = ..()
	vice_restrictions |= list(/datum/charflaw/inquisition_suspect)

/datum/job/roguetown/assassin/New()
	. = ..()
	vice_restrictions |= list(/datum/charflaw/inquisition_suspect)

/datum/job/roguetown/gnoll/New()
	. = ..()
	vice_restrictions |= list(/datum/charflaw/inquisition_suspect)

/datum/job/roguetown/hag/New()
	. = ..()
	vice_restrictions |= list(/datum/charflaw/inquisition_suspect)

/datum/migrant_role/assassin/New()
	. = ..()
	banned_flaws |= list(/datum/charflaw/inquisition_suspect)

/datum/migrant_role/gnoll/New()
	. = ..()
	banned_flaws |= list(/datum/charflaw/inquisition_suspect)

/obj/item/flashlight/flare/torch/lantern/psycenser/examine(mob/user)
	. = ..()
	if(fuel > 0)
		. += span_info("When opened, the 'BLESS' intent can also be used on an open vessel to turn all the plain water inside into holy water.")

/obj/item/flashlight/flare/torch/lantern/psycenser/pre_attack(atom/target, mob/living/user, params)
	if(!on || user.used_intent?.type != /datum/intent/bless)
		return ..()
	if(!isobj(target) || !target.reagents || !target.is_open_container())
		return ..()
	if(!target.reagents.get_reagent_amount(/datum/reagent/water))
		return ..()

	bless_water(target, user)
	return TRUE

/obj/item/flashlight/flare/torch/lantern/psycenser/proc/bless_water(obj/vessel, mob/living/user)
	playsound(user, 'sound/magic/censercharging.ogg', 100)
	user.visible_message(span_info("[user] holds \the [src] over \the [vessel], letting the dust of COMET SYON settle into the water..."))

	if(!do_after(user, 5 SECONDS, target = vessel))
		return FALSE

	if(!on || !vessel.reagents || !vessel.is_open_container())
		return FALSE

	var/plain_water = vessel.reagents.get_reagent_amount(/datum/reagent/water)
	if(!plain_water)
		return FALSE

	vessel.reagents.remove_reagent(/datum/reagent/water, plain_water)
	vessel.reagents.add_reagent(/datum/reagent/water/blessed, plain_water)
	new /obj/effect/temp_visual/censer_dust(get_turf(vessel))

	to_chat(user, span_notice("The water in \the [vessel] glistens with the dust of COMET SYON."))

/mob/living/carbon/human
	var/au_bord_injected = FALSE

/obj/item/au_bord_injector
	name = "INJECTEUR"
	desc = "A single-use iron syringe marked with an Otavan cross and a skull. \
		An intoxicating scent seeps from it even while sealed."
	icon = 'modular_twilight_axis/icons/roguetown/items/misc.dmi'
	icon_state = "injector_ready"
	w_class = WEIGHT_CLASS_TINY
	grid_width = 32
	grid_height = 32
	var/spent = FALSE

/obj/item/au_bord_injector/examine(mob/user)
	if(spent)
		desc = "An empty iron syringe marked with an Otavan cross."
	else if(HAS_TRAIT(user, TRAIT_INQUISITION))
		desc = "A relic of the Inquisition's alchemists, known in Otava as \
			'Au Bord'. The stimulants it carries drive off fatigue and \
			knit torn flesh for two minutes, at the cost of a clouded \
			mind. A second dose in the same body stops the heart. \
			Baothan cultists brew similar mixtures for their rites; \
			here, their work is in the right hands."
	else
		desc = initial(desc)
	. = ..()

/obj/item/au_bord_injector/attack_self(mob/user)
	if(ishuman(user))
		inject(user, user)

/obj/item/au_bord_injector/pre_attack(atom/target, mob/living/user, params)
	if(..())
		return TRUE
	if(!ishuman(target))
		return FALSE
	inject(target, user)
	return TRUE

/obj/item/au_bord_injector/proc/inject(mob/living/carbon/human/recipient, mob/living/user,)
	if(spent || recipient.stat == DEAD || !(src in user.held_items))
		return
	if(!recipient.can_inject(user, TRUE))
		return
	if(recipient != user)
		user.visible_message(span_danger("[user] goes to inject [recipient] with [src]!"))
		if(!do_after(user, 6 SECONDS, target = recipient))
			return
	if(QDELETED(src) || QDELETED(recipient) || spent || recipient.stat == DEAD)
		return
	if(!(src in user.held_items))
		return
	if(recipient != user && !user.Adjacent(recipient))
		return
	if(!recipient.can_inject(user, TRUE))
		return
	spent = TRUE
	icon_state = "injector_used"
	user.update_inv_hands()
	user.visible_message(span_warning("[user] injects [recipient] with [src]."))
	playsound(src, 'sound/items/indexer_empty.ogg', 75, FALSE, 3)

	if(recipient.au_bord_injected)
		recipient.remove_status_effect(/datum/status_effect/buff/au_bord)
		if(recipient.can_heartattack())
			recipient.set_heartattack(TRUE)
			to_chat(recipient, span_userdanger("My heart stops!"))
		return

	recipient.au_bord_injected = TRUE
	recipient.apply_status_effect(/datum/status_effect/buff/au_bord)

/datum/status_effect/buff/au_bord
	id = "au_bord"
	duration = 120 SECONDS
	tick_interval = 2 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/au_bord
	effectedstats = list(
		STATKEY_STR = 2,
		STATKEY_PER = 2,
		STATKEY_INT = 2,
		STATKEY_CON = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_LCK = 2,
	)

/datum/status_effect/buff/au_bord/on_apply()
	if(!..())
		return FALSE
	owner.overlay_fullscreen(id, /atom/movable/screen/fullscreen/druqks)
	return TRUE

/datum/status_effect/buff/au_bord/on_remove()
	owner.clear_fullscreen(id)
	return ..()

/datum/status_effect/buff/au_bord/tick()
	if(owner.stat == DEAD)
		return
	owner.stamina_add(-6)
	owner.energy_add(9)
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	var/healing = 2
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing = 1
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume + healing, BLOOD_VOLUME_NORMAL)
	if(length(owner.get_wounds()))
		owner.heal_wounds(healing)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing, FALSE)
	owner.adjustFireLoss(-healing, FALSE)
	owner.updatehealth()

/atom/movable/screen/alert/status_effect/au_bord
	name = "Au Bord"
	desc = "My senses reel, but my strength has not yet left me."
	icon_state = "drunk"

/obj/item/paper/scroll/inquisitorial_oath
	name = "covevant"
	desc = "An oath on parchment, stamped with an unfamiliar seal. The words are written in brown ink. The first line reads 'Oath du Gévaudan'."
	icon = 'modular_twilight_axis/icons/roguetown/items/misc.dmi'
	icon_state = "covenant"
	var/reading = FALSE

/obj/item/paper/scroll/inquisitorial_oath/examine(mob/user)
	. = ..()
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		desc = "The 'Oath du Gévaudan', a covenant the Inquisition binds \
			its hounds with. Three verses read aloud will burn the seal \
			into the reader and leave them hungering for the organs of \
			the fallen. The parchment crumbles to ash once the oath takes."
	else
		desc = initial(desc)

/obj/item/paper/scroll/inquisitorial_oath/attack_self(mob/user)
	if(reading || !ishuman(user) || !(src in user.held_items))
		return
	if(!user.can_read(src))
		return
	if(HAS_TRAIT(user, TRAIT_ORGAN_EATER))
		to_chat(user, span_notice("I already carry the hunger this oath offers."))
		return
	reading = TRUE
	to_chat(user, span_notice("I begin to recite the oath."))
	for(var/verse in 1 to 3)
		if(!do_after(user, 3 SECONDS, target = user) || QDELETED(src))
			break
		if(!(src in user.held_items) || user.stat != CONSCIOUS)
			break
		if(verse < 3)
			to_chat(user, span_notice("I recite another verse. The seal grows hot."))
			continue
		ADD_TRAIT(user, TRAIT_ORGAN_EATER, type)
		user.visible_message(span_warning("[src] crumbles to ash in [user]'s hands."))
		qdel(src)
		return
	if(!QDELETED(src))
		reading = FALSE

/obj/item/explosive/impact/inquisitorial_burst
	name = "strange grenade"
	desc = "A strange powder charge. It looks every bit as fearsome as it is."
	icon = 'modular_twilight_axis/icons/roguetown/items/misc.dmi'
	icon_state = "grenade"

/obj/item/explosive/impact/inquisitorial_burst/examine(mob/user)
	. = ..()
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		desc = "The 'Hérisson', a powder charge of Otavan make. \
			It bursts on impact and scatters six caltrops around the \
			blast. Throw it ahead of a pursuer, never at your own feet."
	else
		desc = initial(desc)

/obj/item/explosive/impact/inquisitorial_burst/blast(turf/center, forced)
	var/list/landing_tiles = list()
	for(var/turf/open/tile in view(3, center))
		if(get_dist(center, tile) < 2)
			continue
		if(istype(tile, /turf/open/transparent/openspace))
			continue
		if(tile.is_blocked_turf())
			continue
		landing_tiles += tile
	for(var/number in 1 to min(6, length(landing_tiles)))
		var/turf/tile = pick_n_take(landing_tiles)
		new /obj/item/inquisitorial_caltrop(tile)
	playsound(center, 'sound/misc/explode/incendiary (1).ogg', 100, TRUE)
	var/datum/effect_system/smoke_spread/smoke = new
	smoke.set_up(3, center)
	smoke.start()

/obj/item/inquisitorial_caltrop
	name = "caltrop"
	desc = "A small iron thorn that always lands with a point upwards."
	icon = 'modular_twilight_axis/icons/roguetown/items/misc.dmi'
	icon_state = "caltrop"
	w_class = WEIGHT_CLASS_TINY
	grid_width = 32
	grid_height = 32

/obj/item/inquisitorial_caltrop/examine(mob/user)
	. = ..()
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		desc = "An iron thorn from the 'Hérisson'. It tears common boots \
			to ruin step by step and brings a bare foot down at once."
	else
		desc = initial(desc)

/obj/item/inquisitorial_caltrop/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/caltrop/inquisitorial)

/datum/component/caltrop/inquisitorial/Crossed(datum/source, atom/movable/crosser)
	if(!ishuman(crosser))
		return
	var/mob/living/carbon/human/victim = crosser
	if(victim.buckled || (victim.movement_type & FLYING) || victim.get_taur_tail())
		return
	if(HAS_TRAIT(victim, TRAIT_PIERCEIMMUNE))
		return
	var/zone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
	var/obj/item/bodypart/leg = victim.get_bodypart(zone)
	if(!leg || leg.status == BODYPART_ROBOTIC)
		return
	var/obj/item/clothing/shoes/footwear = victim.shoes
	var/feet_covered = victim.wear_armor?.body_parts_covered & FEET
	feet_covered |= victim.wear_pants?.body_parts_covered & FEET
	var/barefoot = !footwear && !feet_covered
	if(barefoot && HAS_TRAIT(victim, TRAIT_HARDSOLE))
		return
	var/damage = 10
	var/plate_boots = istype(footwear, /obj/item/clothing/shoes/roguetown/boots/armor)
	if(footwear && !plate_boots)
		damage = 5
	victim.apply_damage(damage, BRUTE, zone)
	if(footwear && !footwear.obj_broken)
		var/shoe_damage = 10
		if(plate_boots)
			shoe_damage = 5
		footwear.take_damage(shoe_damage, BRUTE, "stab", FALSE)
	if(barefoot)
		victim.Knockdown(2 SECONDS)
	if(world.time >= cooldown)
		victim.visible_message(span_warning("[victim] steps on [parent]!"))
		cooldown = world.time + 1 SECONDS

/obj/item/lockpick/inquisitorial_vice
	name = "key of penitent"
	desc = "A strange instrument known in Otava as 'Clé du Pénitent'. It comes with a compact steam ram for breaking locks and bolts."
	icon = 'modular_twilight_axis/icons/roguetown/items/misc.dmi'
	icon_state = "penitentkey"
	max_integrity = 200
	picklvl = 2
	anvilrepair = /datum/skill/craft/blacksmithing
	always_destroy = FALSE
	var/active = FALSE
	var/working = FALSE

/obj/item/lockpick/inquisitorial_vice/examine(mob/user)
	if(HAS_TRAIT(user, TRAIT_INQUISITION))
		desc = "The 'Clé du Pénitent' is a single-use lockpick issued to \
			trusted agents of the Inquisition. Its steam ram has taken \
			more than one careless hand."
	else
		desc = initial(desc)
	. = ..()

/obj/item/lockpick/inquisitorial_vice/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Right-click it in hand to switch between the pick and ram.")
	. += span_info("The ram bashes a door open and costs 50 integrity per use.")

/obj/item/lockpick/inquisitorial_vice/rmb_self(mob/user, keybind = FALSE)
	if(working || !(src in user.held_items))
		return
	playsound(loc, 'modular_twilight_axis/sound/misc/beep.ogg', 50, FALSE, -1)
	if(active)
		icon_state = "[initial(icon_state)]_active"
	else
		icon_state = initial(icon_state)
	active = !active
	var/mode = active ? "ram" : "lockpick"
	to_chat(user, span_notice("I ready the [mode]."))
	update_icon()

/obj/item/lockpick/inquisitorial_vice/pre_attack(atom/target, mob/living/user, params)
	if(..())
		return TRUE
	if(!active)
		return FALSE
	var/static/list/door_types = list(
		/obj/structure/mineral_door,
		/obj/structure/roguetent,
		/obj/structure/floordoor,
		/obj/structure/gate,
	)
	if(!is_type_in_list(target, door_types))
		return FALSE
	var/obj/structure/door = target
	if(working || !door.density || !user.Adjacent(door))
		return TRUE
	if(obj_integrity < 50 || obj_broken)
		to_chat(user, span_warning("The ram needs repairs."))
		return TRUE
	if(!door.max_integrity || (door.resistance_flags & INDESTRUCTIBLE))
		to_chat(user, span_warning("The ram cannot break this door."))
		return TRUE

	working = TRUE
	var/completed = do_after(user, 5, target = door)
	if(QDELETED(src))
		return TRUE
	working = FALSE
	if(!completed || QDELETED(door) || door.obj_destroyed || !door.density)
		return TRUE
	if(!(src in user.held_items) || !user.Adjacent(door) || obj_integrity < 50)
		return TRUE

	obj_integrity -= 50
	if(!obj_integrity)
		obj_break()
	log_combat(user, door, "breached with", src)
	playsound(door, 'sound/combat/hits/onwood/woodimpact (1).ogg', 100)
	var/obj/structure/mineral_door/hinged_door = door
	if(!istype(hinged_door))
		user.visible_message(span_danger("[user] smashes [door] with [src]!"))
		door.take_damage(200, BRUTE, "blunt", 1)
		return TRUE

	if(!hinged_door.locked)
		hinged_door.force_open()
		user.visible_message(span_danger("[user] smashes through [door]!"))
		return TRUE

	user.visible_message(span_danger("[user] bashes [door] with [src]!"))
	var/was_broken = hinged_door.obj_broken
	var/was_destroyed = hinged_door.obj_destroyed
	hinged_door.take_damage(200, BRUTE, "blunt", 1)
	if(QDELETED(hinged_door))
		return TRUE
	if((hinged_door.obj_broken && !was_broken) || (hinged_door.obj_destroyed && !was_destroyed))
		hinged_door.log_door_break(user)
	return TRUE
