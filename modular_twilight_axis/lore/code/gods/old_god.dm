/datum/faith/old_god
	name = "Genesism"
	translated_name = "Церковь Всеотца"
	desc = "Церковь отвернулась от <b>Архитектора Вселенной</b>, считая, что он пал от рук <b>Архиврага</b>. Но мы знаем правду.\n\
		<b>ПСАЙДОН ЖИВ. ПСАЙДОН ВЫСТОИТ.</b>\n\
		ПСАЙДОН ниспослал нам <b>КОМЕТУ СИОН</b>, чтобы не усомнились мы в его вечной власти над миром. Глаза слепцов будут открыты в Конце Времён, когда ВСЕОТЕЦ вернётся к нам — до тех же пор, мы будем готовы ответить на ЕГО зов."
	worshippers = "Гиза, Отава, Магистры церкви Грензельхофта, а также ортодоксальные диаспоры по всей <b>Псайдонии</b>."
	godhead = /datum/patron/old_god

/datum/patron/old_god
	name = "Psydon"
	translated_name = "Псайдон"
	rusgodnames = list(
		"Псайдон", "Псайдона", "Псайдону", "Псайдона", "Псайдоном", "Псайдоне",
		"Архитектор Вселенной", "Архитектора Вселенной", "Архитектору Вселенной",
		"Архитектора Вселенной", "Архитектором Вселенной", "Архитекторе Вселенной",
		"Отец Небесный", "Отца Небесного", "Отцу Небесному", "Отца Небесного",
		"Отцом Небесным", "Отце Небесном",
		"ВсеОтец", "ВсеОтца", "ВсеОтцу", "ВсеОтца",
		"ВсеОтцом", "ВсеОтце"
	)
	profane_words = list(
		"зизо", "зизо", "зизо", "зизо", "зизо", "зизо",
		"маттиос", "маттиоса", "маттиосу", "маттиоса", "маттиосом", "маттиосе",
		"граггар", "граггара", "граггару", "граггара", "граггаром", "граггаре",
		"баота", "баоты", "баоте", "баоту", "баотой", "баоте",
		"хуй", "хуя", "хую", "хуем", "хуе",
		"хер", "хера", "херу", "хером", "хере",
		"хрен", "хрена", "хрену", "хреном", "хрене",
		"бля", "бляди", "бляде", "бляду", "блядью", "бляде",
		"пизда", "пизды", "пизде", "пизду", "пиздой", "пизде",
		"жопа", "жопы", "жопе", "жопу", "жопой",
		"сучка", "сучки", "сучке", "сучку", "сучкой", "сучке",
		"мудило", "мудила", "мудиле", "мудилу", "мудилом", "мудиле",
		"пидор", "пидора", "пидору", "пидором", "пидоре",
		"блядь", "бляди", "бляди", "блядь", "блядью", "бляде",
		"хуила", "хуила", "хуиле", "хуилу", "хуилой", "хуиле",
		"уебище", "уебище", "уебище", "уебище", "уебищем", "уебище",
		"мудак", "мудака", "мудаку", "мудака", "мудаком", "мудаке",
		"хуесос", "хуесоса", "хуесосу", "хуесоса", "хуесосом", "хуесосе",
		"шлюха", "шлюхи", "шлюхе", "шлюху", "шлюхой", "шлюхе",
		"сука", "суки", "суке", "суку", "сукой", "суке",
		"ебать", "ебаный", "ебать", "ебать", "ебаным", "ебать",
		"залупа", "залупы", "залупе", "залупу", "залупой", "залупе",
		"залупенец", "залупенца", "залупенцу", "залупенца", "залупенцем", "залупенце"
	)
	miracles = list()
	traits_tier = list(TRAIT_PSYDONITE = CLERIC_T1, TRAIT_PSYDONITE_2 = CLERIC_T1, TRAIT_PSYDONIC_MEDICINE = CLERIC_T2, TRAIT_PSYDONITE_3 = CLERIC_T2, TRAIT_PSYDONITE_4 = CLERIC_T3, TRAIT_PSYDONITE_5 = CLERIC_T4)
	domain = "Всё подвластно Архитектору сущего."
	desc = "Архитектор вселенной, истинный владыка <b>Псайдонии</b>. Мученик. \n\
«....» - Лишь давящая тишина в небесных залах отныне. Архитектор сущего более не провозглашает свои эдикты. \n\
Псайдон ныне известен как раненый бог, бог мученик, но истинные верующие знают — Архитектор сущего, Всеотец жив. Именно он создал мир по своему видению, создав его лишь для себя, и своих последователей."
	worshippers = "Жители Гизы, Отавы и имперских территорий Грензельхофта, инквизиторы, фанатики, мастера пара и пороха, мученики и обреченные."
	associated_faith = /datum/faith/old_god
	confess_lines = list(
		"ЕСТЬ ТОЛЬКО ОДИН БОГ!",
		"ПСАЙДОН ВСЕ ЕЩЕ ЖИВ! ПСАЙДОН ВСЕ ЕЩЕ ПРЕВОЗМОГАЕТ!!",
		"СУДИТЕ ЕРЕТИКОВ - ПСАЙДОН ВЫСТОИТ!",
		"ОБЛИЧИ ЯЗЫЧНИКА, УБЕЙ ЧУДОВИЩЕ!",
		"БОЖЕ МОЙ – С КАЖДОЙ СЛОМАННОЙ КОСТЬЮ Я КЛЯЛСЯ, ЧТО ЖИВ!",
		"ДАЖЕ СЕЙЧАС ЕСТЬ ЕЩЕ НАДЕЖДА ДЛЯ ЧЕЛОВЕЧЕСТВА! СЛАВА ПСАЙДОНИИ!",
		"УЗРИ МЕНЯ, ПСАЙДОН; ЖЕРТВА ПРИНЯЛА ОБЛИК!"
	)

/datum/patron/old_god/punish_prayer(mob/living/follower)
	to_chat(follower, span_warning("My blasphemy fades into silence. No one answers it."))

/datum/patron/old_god/reward_prayer(mob/living/follower)
	. = ..()
	follower.remove_stress(/datum/stressevent/psyprayer)
	follower.add_stress(/datum/stressevent/psyprayer/psydon)

/datum/stressevent/psyprayer/psydon
	desc = span_green("No one answered my prayer, yet the words still steady me.")

/datum/devotion
	var/keep_psydonite_devotion = FALSE

/mob/living/carbon/human
	var/psydonite_discipline_tier

/proc/get_cleric_tier_for_progression(progression)
	if(progression >= CLERIC_REQ_4)
		return CLERIC_T4
	if(progression >= CLERIC_REQ_3)
		return CLERIC_T3
	if(progression >= CLERIC_REQ_2)
		return CLERIC_T2
	if(progression >= CLERIC_REQ_1)
		return CLERIC_T1
	return CLERIC_T0

/datum/devotion/proc/replace_with_psydonite_discipline(mob/living/carbon/human/target, cleric_tier, start_maxed)
	var/progression_limit = max_progression
	if(start_maxed)
		progression_limit = CLERIC_REQ_4

	var/reachable_tier = max(cleric_tier, get_cleric_tier_for_progression(progression_limit))

	qdel(src)
	target.grant_psydonite_discipline(reachable_tier)

/mob/living/carbon/human/proc/grant_psydonite_discipline(cleric_tier)
	if(!isnull(psydonite_discipline_tier))
		cleric_tier = max(cleric_tier, psydonite_discipline_tier)
	psydonite_discipline_tier = cleric_tier

	var/datum/patron/psydon = GLOB.patronlist[/datum/patron/old_god]
	for(var/trait in psydon.traits_tier)
		if(psydon.traits_tier[trait] <= cleric_tier)
			ADD_TRAIT(src, trait, ROUNDSTART_TRAIT)

	if(HAS_TRAIT_FROM(src, TRAIT_PSYDONITE_5, ROUNDSTART_TRAIT))
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_4, ROUNDSTART_TRAIT)
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_3, ROUNDSTART_TRAIT)
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_2, ROUNDSTART_TRAIT)
	else if(HAS_TRAIT_FROM(src, TRAIT_PSYDONITE_4, ROUNDSTART_TRAIT))
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_3, ROUNDSTART_TRAIT)
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_2, ROUNDSTART_TRAIT)
	else if(HAS_TRAIT_FROM(src, TRAIT_PSYDONITE_3, ROUNDSTART_TRAIT))
		REMOVE_TRAIT(src, TRAIT_PSYDONITE_2, ROUNDSTART_TRAIT)

/mob/living/carbon/human/proc/remove_psydonite_discipline()
	var/datum/patron/psydon = GLOB.patronlist[/datum/patron/old_god]
	for(var/trait in psydon.traits_tier)
		REMOVE_TRAIT(src, trait, ROUNDSTART_TRAIT)

	psydonite_discipline_tier = null
	remove_verb(src, /mob/living/carbon/human/proc/psydonite_sermon)

/mob/living/carbon/human/proc/get_psydonite_discipline_progression()
	switch(psydonite_discipline_tier)
		if(CLERIC_T1)
			return CLERIC_REQ_1
		if(CLERIC_T2)
			return CLERIC_REQ_2
		if(CLERIC_T3)
			return CLERIC_REQ_3
		if(CLERIC_T4)
			return CLERIC_REQ_4
	return CLERIC_REQ_1 - 10
