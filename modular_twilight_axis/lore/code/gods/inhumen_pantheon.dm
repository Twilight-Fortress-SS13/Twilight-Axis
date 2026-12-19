//Graggarite shrine
/datum/crafting_recipe/roguetown/structure/zizo_shrine/graggar
	name = "Shrine of Blood"
	always_availible = FALSE	//Has unique assign for certain roles.

/obj/structure/fluff/psycross/matthios
	name = "cross of scales"
	desc = "An unholy stone cross bearing the likeness of scales, perfectly balanced in their equality."

/obj/structure/fluff/psycross/matthios/decorated
	name = "ornate cross"
	desc = "Golden scales dangle from rags and balance the scales. A monument to equality."

/datum/crafting_recipe/roguetown/structure/matthios_cross_stone
	name = "stone scales cross"

/datum/crafting_recipe/roguetown/structure/matthios_cross_meat
	name = "ornate scales cross"

/datum/faith/inhumen
	name = "Ascendents"
	translated_name = "Вознесенные"
	desc = "<b>Святая Экклезиархия</b>, также известая среди последователей Десяти как <b>пантеон Презренных</b> — совокупность из трёх религиозных течений, сосредоточенных вокруг идеологий тех, кого называют <b>Вознесёнными</b>. Некогда бывшие смертными, Вознесённые овладели божественными силами, выкрав осколки падшего <b>Всеотца</b> в неразберихе <b>Войны в Небесах</b>.\n\
		Идеологии Презренных различны и противоречивы, и хотя при смертной жизни они были товарищами, последователи Трёх могут как действовать сообща, так и против друг друга — их объединяет лишь ненависть к мировому порядку, поддерживаемому Десятью."
	worshippers = "Отвергнутые церковью Десяти, радикалы, нонкомформисты."
	godhead = /datum/patron/inhumen/baotha

/datum/patron/inhumen
	profane_words = list(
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

/datum/patron/inhumen/zizo
	name = "Zizo"
	translated_name = "Зизо"
	rusgodnames = list(
		"Зизо", "Зизо", "Зизо", "Зизо", "Зизо", "Зизо",
		"Несущая Спасение", "Несущей Спасения", "Несущей Спасению", "Несущую Спасение",
		"Несущей Спасением", "Несущей Спасении",
		"Госпожа Тьмы", "Госпожи Тьмы", "Госпоже Тьмы", "Госпожу Тьмы",
		"Госпожой Тьмы", "Госпоже Тьмы",
		"Дева Ночи", "Девы Ночи", "Деве Ночи", "Деву Ночи",
		"Девой Ночи", "Деве Ночи",
		"Дама Прогресса", "Дамы Прогресса", "Даме Прогресса", "Даму Прогресса",
		"Дамой Прогресса", "Даме Прогресса",
		"Паучья Леди", "Паучьей Леди", "Паучьей Леди", "Паучью Леди",
		"Паучьей Леди", "Паучьей Леди",
		"Плетущая", "Плетущей", "Плетущей", "Плетущую",
		"Плетущей", "Плетущей",
		"Ткачиха", "Ткачихи", "Ткачихе", "Ткачиху",
		"Ткачихой", "Ткачихе"
)
	domain = "Бессмертие, прогресс, кровь, тьма, запретные знания, амбиции."
	desc = "Богиня нежизни, возмездия, метаморфозы и тьмы. Убийца Псайдона, Архивраг пантеона Десяти, презираемая всеми, кроме своих последователей, сама Зизо не видит в смертных объект своей ненависти. Это прекрасно демонстрируется ее главной заповедью, что часто звучит в молитвенных песнопениях её культистов: «Последний же враг истребится — смерть»."
	associated_faith = /datum/faith/cult_of_salvation
	worshippers = "Дроу-лоялисты, некроманты, чародеи, исследователи и практиканты тёмных аспектов магии, некоторые кланы высших вампиров, нежить."
	confess_lines = list(
		"ХВАЛА ЗИЗО!",
		"ДА ЗДРАВСТВУЕТ ЗИЗО!",
		"ЗИЗО СПАСЕТ НАС ОТ СТРАДАНИЙ!",
	)

/datum/patron/inhumen/zizo/post_equip(mob/living/pious)
	. = ..()
	if(ishuman(pious))
		var/mob/living/carbon/human/human = pious
		if(human.mind)
			human.mind.special_items["Lexicon of Her Truth"] = /obj/item/book/rogue/bibble/zizo
			human.mind.special_items["Ritual's guide book"] = /obj/item/recipe_book/zizo

/datum/patron/inhumen/graggar
	name = "Graggar"
	translated_name = "Граггар"
	rusgodnames = list(
		"Граггар", "Граггара", "Граггару", "Граггара", "Граггаром", "Граггаре",
		"Кровавый Бог", "Кровавого Бога", "Кровавому Богу", "Кровавого Бога",
		"Кровавым Богом", "Кровавом Боге",
		"Зверь", "Зверя", "Зверю", "Зверя", "Зверем", "Звере",
		"Черное Солнце", "Черного Солнца", "Черному Солнцу", "Черное Солнце",
		"Черным Солнцем", "Черном Солнце",
		"Проклятая Звезда", "Проклятой Звезды", "Проклятой Звезде", "Проклятую Звезду",
		"Проклятой Звездой", "Проклятой Звезде",
		"Черное Колесо", "Черного Колеса", "Черному Колесу", "Черное Колесо",
		"Черным Колесом", "Черном Колесе"
	)

	domain = "Власть, сила, превосходство, завоевание."
	desc = "Бог силы и власти, которая приходит с нею. Пока другие божества обрекают свою паству на жалкое существование в мире, где власть приходит через их благословение и по праву рождения, Граггар провозглашает, что править может каждый, кто достаточно силен, чтобы забрать желаемое. «Слабые унаследуют лишь грязь», предупреждает он, напоминая о судьбе тех, кто не стремится стать сильнее."
	undead_hater = TRUE
	worshippers = "Племенные народы, безумцы, маньяки, жестокий люд."
	miracles = list(/datum/action/cooldown/spell/touch/orison					        = CLERIC_ORI,
					/datum/action/cooldown/spell/graggar/rush							= CLERIC_T0,
					/obj/effect/proc_holder/spell/self/heavy_stomp 		       			= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/blood_call 		       		= CLERIC_T1,
					/obj/effect/proc_holder/spell/self/graggar_regenerate 		       	= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/heal 				        	= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/bloodmiracle					= CLERIC_T1,
					/datum/action/cooldown/spell/graggar/hamstring						= CLERIC_T1,
					/datum/action/cooldown/spell/projectile/graggar_net					= CLERIC_T2,
					/datum/action/cooldown/spell/graggar/graggar_battlecry		 		= CLERIC_T2,
					/datum/action/cooldown/spell/graggar/exsanguinate					= CLERIC_T3,
					/datum/action/cooldown/spell/graggar/avatar							= CLERIC_T4,
					/obj/effect/proc_holder/spell/invoked/resurrect/graggar				= CLERIC_T4,
	)
	confess_lines = list(
		"ГРАГГАР - ЗВЕРЬ, КОТОРОМУ Я ПОКЛОНЯЮСЬ!",
		"ЧЕРЕЗ ПРЕВОСХОДСТВО - К БОЖЕСТВЕННОСТИ!",
		"ЧЁРНОЕ СОЛНЦЕ ТРЕБУЕТ КРОВИ!",
	)

/datum/patron/inhumen/matthios
	name = "Matthios"
	translated_name = "Маттиос"
	rusgodnames = list(
		"Маттиос", "Маттиоса", "Маттиосу", "Маттиоса", "Маттиосом", "Маттиосе",
		"Свободный", "Свободного", "Свободному", "Свободного",
		"Свободным", "Свободном",
		"Разбивающий Оковы", "Разбивающего Оковы", "Разбивающему Оковы",
		"Разбивающего Оковы", "Разбивающим Оковами", "Разбивающем Оковах",
		"Отец Свободы", "Отца Свободы", "Отцу Свободы", "Отца Свободы",
		"Отцом Свободы", "Отце Свободы",
		"Отец", "Отца", "Отцу", "Отца", "Отцом", "Отце",
		"Батюшка", "Батюшки", "Батюшке", "Батюшку", "Батюшкой", "Батюшке",
		"Господин Ничего", "Господина Ничего", "Господину Ничего",
		"Господина Ничего", "Господином Ничего", "Господине Ничего",
		"Ведущий", "Ведущего", "Ведущему", "Ведущего", "Ведущим", "Ведущем",
		"Факел", "Факела", "Факелу", "Факел", "Факелом", "Факеле",
		"Несущий Свет", "Несущего Света", "Несущему Свету", "Несущего Света",
		"Несущим Светом", "Несущем Свете",
		"Разрушитель Оков", "Разрушителя Оков", "Разрушителю Оков",
		"Разрушителя Оков", "Разрушителем Оков", "Разрушителе Оков"
	)

	domain = "Анархия, свобода, революция, равенство и братство."
	desc = "Бог абсолютной свободы, анархии и восстания. «Через раздор к процветанию», обещает его главная заповедь, и его последователи пойдут на всё, чтобы претворить её в реальность, разрушив мировой порядок, каким мы его знаем."
	undead_hater = TRUE
	worshippers = "Разбойники, наёмники, революционеры, свободолюбивый люд."
	miracles = list(/datum/action/cooldown/spell/touch/orison									        = CLERIC_ORI,
					/obj/effect/proc_holder/spell/self/twilight_shacklebreaker							= CLERIC_T0,
					/datum/action/cooldown/spell/matthios/freemans_tools								= CLERIC_T0,
					/obj/effect/proc_holder/spell/invoked/twilight_weightofchains						= CLERIC_T0,
					/obj/effect/proc_holder/spell/invoked/twilight_transact								= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/twilight_equalize								= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/heal 								        	= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/bloodmiracle									= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/twilight_churnwealthy							= CLERIC_T2,
					/obj/effect/proc_holder/spell/self/twilight_amongus									= CLERIC_T2,
					/obj/effect/proc_holder/spell/invoked/projectile/twilight_crownfortheking			= CLERIC_T2,
					/datum/action/cooldown/spell/matthios/barter										= CLERIC_T2,
					/obj/effect/proc_holder/spell/invoked/twilight_commieflag							= CLERIC_T3,
					/obj/effect/proc_holder/spell/invoked/resurrect/twilight_matthios					= CLERIC_T3,
					/obj/effect/proc_holder/spell/self/wildshape_twilight_wingsoffreedom				= CLERIC_T4,
	)
	confess_lines = list(
		"ВСЕ ТИРАНЫ УМРУТ В ОДИНОЧЕСТВЕ!",
		"ПУТЬ К ПРОЦВЕТАНИЮ ЛЕЖИТ ЧЕРЕЗ РАЗДОР!",
		"МЫ СРАВНЯЕМ ЦЕРКВИ И ТЮРЬМЫ С ЗЕМЛЕЙ!",
	)

/datum/patron/inhumen/matthios/post_equip(mob/living/pious)
	. = ..()
	update_matthios_recipes(pious, TRUE)
	if(ishuman(pious))
		var/mob/living/carbon/human/human = pious
		if(human.mind)
			human.mind.special_items["old compass"] = /obj/item/old_compass

/datum/objective/hoard_mammons/update_explanation_text()
	explanation_text = "Accumulate at least [target_mammons] mammons in your possession to be used for Freedom's unstoppable march."

/datum/patron/inhumen/baotha
	name = "Baotha"
	translated_name = "Баота"
	rusgodnames = list(
		"Баота", "Баоты", "Баоте", "Баоту", "Баотой", "Баоте",
		"Наслаждающаяся", "Наслаждающейся", "Наслаждающейся", "Наслаждающуюся",
		"Наслаждающейся", "Наслаждающейся",
		"Дарующая Удовольствие", "Дарующей Удовольствие", "Дарующей Удовольствию",
		"Дарующую Удовольствие", "Дарующей Удовольствием", "Дарующей Удовольствии",
		"Страждущая", "Страждущей", "Страждущей", "Страждущую",
		"Страждущей", "Страждущей",
		"Утешительница", "Утешительницы", "Утешительнице", "Утешительницу",
		"Утешительницей", "Утешительнице",
		"Дама Разбитых Сердец", "Дамы Разбитых Сердец", "Даме Разбитых Сердец",
		"Даму Разбитых Сердец", "Дамой Разбитых Сердец",
		"Алая Дама", "Алой Дамы", "Алую Даму", "Алой Дамой", "Алой Даме",
		"Баосуми",
		"Шипов", // комментарий с оффов: Королева Шипов, Леди шипов и тд.
		"Белладот", "Беладот",
		"Леопард", "Леопарда", "Леопарду", "Леопардом", "Леопарде",
		"Утешение", "Утешения", "Утешению", "Утешением", "Утешении"
	)

	domain = "Гедонизм, мирские удовольствия, индивидуализм."
	desc = "Баота — богиня гедонизма, мирских наслаждений и страстей. «Живи, люби, смейся!» — говорила она, глядя на суету вокруг себя и усилия окружающих, стремящихся двигать куда-то мир."
	worshippers = "Избалованные богачи, маргиналы, эскаписты."
	undead_hater = TRUE
	miracles = list(/datum/action/cooldown/spell/touch/orison					        = CLERIC_ORI,
					/obj/effect/proc_holder/spell/invoked/TAbaothavice					= CLERIC_T0,
					//obj/effect/proc_holder/spell/self/TAbless_drink					= CLERIC_T0,
					/obj/effect/proc_holder/spell/targeted/touch/TAloversruin			= CLERIC_T0,
					/obj/effect/proc_holder/spell/invoked/TAbaothablessings				= CLERIC_T1,
					/obj/effect/proc_holder/spell/self/TAinsufflation					= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/heal 						  	= CLERIC_T1,
					/datum/action/cooldown/spell/miracle/bloodmiracle					= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/griefflower					= CLERIC_T1,
					/obj/effect/proc_holder/spell/invoked/projectile/TAblowingdust		= CLERIC_T2,
					/obj/effect/proc_holder/spell/invoked/TAlasthigh					= CLERIC_T2,
					/obj/effect/proc_holder/spell/invoked/TAjoyride						= CLERIC_T3,
					/obj/effect/proc_holder/spell/invoked/TApainkiller					= CLERIC_T3,
					/obj/effect/proc_holder/spell/invoked/lux_steal                     = CLERIC_T3,
					/obj/effect/proc_holder/spell/self/mirage                           = CLERIC_T3,
					/obj/effect/proc_holder/spell/invoked/resurrect/baotha				= CLERIC_T4,
	)
	confess_lines = list(
		"БАОТА ТРЕБУЕТ УДОВОЛЬСТВИЯ!",
		"ЖИВИ, СМЕЙСЯ, ЛЮБИ!",
		"БАОТА - МОЯ РАДОСТЬ!",
	)
/////////////////////////////////
// Does God Hear Your Prayer ? //
/////////////////////////////////

/datum/patron/proc/can_pray_inhumen(mob/living/follower)
	SHOULD_CALL_PARENT(TRUE)
	// Allows death-bed prayers
	if(follower.has_status_effect(STATUS_EFFECT_UNCONSCIOUS))
		if(follower.has_status_effect(STATUS_EFFECT_SLEEPING))
			to_chat(follower, span_danger("I mustn't be sleeping to pray!"))
			return FALSE	//Stops praying just by sleeping.
	. = TRUE

// Graggar - When bleeding, near blood on ground, zchurch, bad-cross, or ritual chalk
/datum/patron/inhumen/graggar/can_pray_inhumen(mob/living/follower)
	. = ..()
	// Allows prayer in the Zzzzzzzurch(!)
	if(istype(get_area(follower), /area/rogue/indoors/shelter/mountains))
		return TRUE
	for(var/obj/structure/fluff/psycross/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("That acursed cross interupts my prayers!"))
			return FALSE
	for(var/obj/structure/fluff/psycross/graggar/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("This altar has been corrupted by the Ten! It blocks my prayers!"))
			return FALSE
		return TRUE
	// Allows prayer if actively bleeding.
	if(follower.bleed_rate > 0)
		return TRUE
	// Allows prayer near blood.
	for(var/obj/effect/decal/cleanable/blood in view(3, get_turf(follower)))
		return TRUE
	// Allows praying atop ritual chalk of the god.
	for(var/obj/structure/ritualcircle/graggar in view(1, get_turf(follower)))
		return TRUE
	to_chat(follower, span_danger("For Graggar to hear my prayers I must either be in the church of the abandoned, near an altar dedicated to Him, near fresh blood or draw blood of my own!"))
	return FALSE

// Matthios - Basically any way you'd like really, so long as there are comrades with you
/datum/patron/inhumen/matthios/can_pray_inhumen(mob/living/follower)
	. = ..()
	for(var/obj/structure/fluff/psycross/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("That acursed cross interupts my prayers!"))
			return FALSE
	for(var/obj/structure/fluff/psycross/matthios/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("This altar has been corrupted by the Ten! It blocks my prayers!"))
			return FALSE
		return TRUE
	for(var/mob/living/carbon/human/comrade in view(4, get_turf(follower)))
		if(istype(comrade.patron, /datum/patron/inhumen/matthios) && comrade != follower)
			return TRUE
	for(var/obj/structure/ritualcircle/matthios in view(1, get_turf(follower)))
		return TRUE
	to_chat(follower, span_danger("Matthios will hear any prayer I offer, so long as I stand near one of my comrades or one of His altars!"))
	return FALSE

// Baotha
/datum/patron/inhumen/baotha/can_pray_inhumen(mob/living/follower)
	. = ..()
	for(var/obj/structure/fluff/psycross/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("That acursed cross interupts my prayers!"))
			return FALSE
	for(var/obj/structure/fluff/psycross/baotha/cross in view(4, get_turf(follower)))
		if(cross.divine == TRUE)
			to_chat(follower, span_danger("This altar has been corrupted by the Ten! It blocks my prayers!"))
			return FALSE
		return TRUE
	// Allows prayers in the bath house - whore.
	if(istype(get_area(follower), /area/rogue/indoors/town/bath))
		return TRUE
	// Allows prayers if actively high on drugs.
	if(follower.has_status_effect(/datum/status_effect/buff/ozium) || follower.has_status_effect(/datum/status_effect/buff/moondust) || follower.has_status_effect(/datum/status_effect/buff/moondust_purest) || follower.has_status_effect(/datum/status_effect/buff/druqks) || follower.has_status_effect(/datum/status_effect/buff/starsugar))
		return TRUE
	// Allows prayers if the user is drunk.
	if(follower.has_status_effect(/datum/status_effect/buff/drunk))
		return TRUE
	// Allows prayers if the user is generally happy.
	if(follower.has_status_effect(/datum/status_effect/mood/vgood))
		return TRUE
	// Allows prayers during sex
	var/list/arousal_data = list()
	SEND_SIGNAL(follower, COMSIG_SEX_GET_AROUSAL, arousal_data)
	if(arousal_data["arousal"] >= 10)
		return TRUE
	// Allows praying atop ritual chalk of the god.
	for(var/obj/structure/ritualcircle/baotha in view(1, get_turf(follower)))
		return TRUE
	to_chat(follower, span_danger("For Baotha to hear my prayers I must either be in the church of the abandoned, within the town's bathhouse, or actively enjoying myself, be that through drugs, sex, or whatever it is that gets my blood pumpin'!"))
	return FALSE
