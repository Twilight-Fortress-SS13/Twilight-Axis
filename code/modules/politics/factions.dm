GLOBAL_LIST_INIT(political_factions, init_political_factions())

/proc/init_political_factions()
	var/list/result = list()
	for(var/datum/political_faction/faction_type as anything in subtypesof(/datum/political_faction))
		var/datum/political_faction/faction = new faction_type()
		result[faction.id] = faction
	return result

/datum/political_faction
	var/id
	var/name
	var/color_name
	var/color
	var/motto
	var/description
	var/members
	var/goals
	var/wiki_url
	var/psydonite_only = FALSE
	var/examine_text
	var/commoner_examine_text
	var/self_examine_text

/datum/political_faction/proc/examine_line(noble, self = FALSE)
	if(self && self_examine_text)
		return self_examine_text
	if(!noble && commoner_examine_text)
		return commoner_examine_text
	return examine_text || "Of the [name] faction."

/datum/political_faction/proc/allows_patron(datum/patron/patron)
	if(!psydonite_only)
		return TRUE
	return istype(patron, /datum/patron/old_god)

/datum/political_faction/neutral
	id = POLITICAL_FACTION_NEUTRAL
	name = "Neutral"
	color = "#9a9a9a"
	examine_text = "A despicable neutral."
	commoner_examine_text = "A neutral in the politics of this land."
	self_examine_text = "A neutral in the politics of this land."
	motto = "Нерешительные правители, желая избежать ближайших опасностей, чаще всего идут нейтральным путём и чаще всего гибнут."
	description = "В силу обстоятельств или потому, что у вас и в самом деле нет мнения, вы не заявляете о своей приверженности ни одной из политических фракций Азурии. Это обычный путь для странника, крестьянина или, пожалуй, служителя церкви. Но довольно странный выбор для дворянина: нет никого вероломнее того, кто отказывается выбирать сторону. Победители из благодарности скрепляют дружбу с теми, кто был на их стороне, а если ваши союзники проиграют, они укроют вас и помогут, когда окрепнут, и вы разделите судьбу, которая ещё может пойти в гору."

	// Paraphrased from Machiavelli's The Prince

/datum/political_faction/azurosa
	id = POLITICAL_FACTION_AZUROSA
	name = "Azurosa"
	color_name = "Blue"
	color = "#4a78d4"
	wiki_url = "https://wiki.twilight-fortress-axis.ru/index.php?title=Великое_Герцогство_Азурия"
	motto = "Азурия сильна нейтралитетом и верностью престолу. Пока Великий Герцог держит равновесие между Валорией и Грензельхофтом, долина остаётся тихой гаванью Западных Королевств."
	description = "Фракция престола и действующего политического курса. Азуроса поддерживает власть Великого Герцога и Герцогского Совета и выступает за сохранение независимости и нейтралитета Герцогства, которому удалось остаться в стороне от Сумеречной Войны. Её сторонники считают, что Азурия, зажатая между Грензельхофтом и Валорийским торговым союзом, уцелеет, лишь пока не склоняется ни к одному из соседей, а потому не желают ни перемен в курсе двора, ни резких шагов во внешней политике."
	members = "Придворные дворяне Сумеречной Оси, члены Герцогского Совета и их окружение, чиновники и служащие казны, мелкое и среднее дворянство, горожане Сумеречной Оси и Кингсфилда, рыцари на службе Великого Герцога, лейб-гвардия, гарнизоны Нортфорта и Лазурного Анклава, владельцы поместий Генавы, часть мастеров Азурийской Гильдии Мастеров"
	goals = "Сохранение нынешнего политического курса, баланс во внешней политике между Валорией и Грензельхофтом, независимость и нейтралитет Герцогства, укрепление Кингсфилда и границ, стабильность казны, мирное сосуществование Церкви Десяти и Церкви Всеотца"

/datum/political_faction/heartfelt
	id = POLITICAL_FACTION_HEARTFELT
	name = "Kaiserstadt"
	color_name = "Golden"
	color = "#b78309"
	wiki_url = "https://wiki.twilight-fortress-axis.ru/index.php?title=Великое_Герцогство_Азурия"
	motto = "Кровь Великого Герцога восходит к Чёрной Империи, а сила Азурии держится на империи. Кто стоит рядом с Грензельхофтом, тому не страшны ни враги, ни время."
	description = "Фракция, стремящаяся к сближению с Грензельхофтом. Её сторонники напоминают, что династия Великого Герцога происходит от дома Грензельхофт, что порох и артиллерия поступают в Кингсфилд из Империи, а Чёрная Империя - сильнейшая держава континента, чья защита надёжнее любых договоров. Они считают нейтралитет слабостью, которая рано или поздно обернётся для Азурии изоляцией, и видят будущее Герцогства в тесном союзе с Империей: торговом, военном и политическом, вплоть до признания за Грензельхофтом права голоса в делах долины. Противники упрекают их в желании превратить независимое Герцогство в вассала Империи."
	members = "Дворяне с родственными и торговыми связями в Грензельхофте, офицеры и артиллеристы Кингсфилда, комендант и гарнизон Нортфорта, промышленники и рабочие Хагенвальда (в том числе выходцы из Грензельхофта), поставщики пороха и оружия, сторонники Имперской Церкви Одиннадцати, часть мастеров Азурийской Гильдии Мастеров, торгующих с грензельхофтскими лигами"
	goals = "Политический, военный и торговый союз с Грензельхофтом, расширение поставок имперского пороха и вооружений, перенятие имперского опыта в организации армии и флота, привилегии для имперских купцов, признание особой связи династии Азурии с Домом Грензельхофт"

/datum/political_faction/rosawood
	id = POLITICAL_FACTION_ROSAWOOD
	name = "Republicani"
	color_name = "Burgundy"
	color = "#b51a37"
	wiki_url = "https://wiki.twilight-fortress-axis.ru/index.php?title=Великое_Герцогство_Азурия"
	motto = "Богатство Азурии создают её мастера и купцы, а не двор. Валория показала, что торговля и свободные города надёжнее трона и меча."
	description = "Фракция, стремящаяся к сближению с Валорийским торговым союзом. Републикани восхищаются устройством городов-республик, где власть принадлежит советам и гильдиям, а не одному правителю. Они уверены, что будущее Азурии - в свободной торговле, ограничении властных полномочий герцогской короны и тесных связях с Валорией, куда уходят лучшие изделия азурийских мастеров, и с Валорийским Святым Престолом. Фракция особенно сильна среди эльфов и торгового люда, и нередко именно от её голоса зависит исход споров между двором и остальными силами долины. Недоброжелатели видят в ней партию купцов, готовых продать независимость Герцогства за выгодные контракты."
	members = "Эльфы Розавуда, купцы и мастера Азурийской Гильдии Мастеров, торгующие с Валорией, горожане Пилигрима и Кингсфилда, торговцы Солтвика и Мрачного побережья, учёные и лекари Университета Азурии, сторонники Валорийской церкви Десяти, представители купеческих домов, заинтересованные в свободной торговле и гарантиях собственности"
	goals = "Политическое и торговое сближение с Валорией, свободная торговля и защита прав собственности, городские хартии и льготы купцам и мастерам, сохранение самоуправления Розавуда и его права распоряжаться своими землями, ограничение власти короны над гильдиями и графствами"

/datum/political_faction/benedictus
	id = POLITICAL_FACTION_BENEDICTUS
	name = "Gloire"
	color_name = "Silver"
	color = "#c0c0c0"

	wiki_url = "https://wiki.twilight-fortress-axis.ru/index.php?title=Великое_Герцогство_Азурия"
	motto = "В десятинском герцогстве последователи Всеотца немногочисленны, но Он не оставит верных. Придёт день, и Азурия вернётся к вере в Единого Бога."
	description = "Фракция псайдонитов, стремящаяся усилить влияние Учения Псайдона в Герцогстве, где господствует Церковь Десяти, и сблизить Азурию с Отавой. Она сложилась как политический приют для староверов, у которых нет покровителей среди светской знати. Её опорой служат крепости Ордена, соседние с Азурией, и магистр Инквизиции, чьё присутствие даёт фракции немного военной и политической поддержки, но делает её парией для многих. Другие силы Герцогства опасаются Глории, подозревая в ней орудие Отавы, а Церковь Десяти считает её угрозой Сумеречному Конкордату."
	members = "Псайдониты всех сословий, староверы-беженцы, мастера пара и пороха, магистр Инквизиции и служители Ордена, выходцы из Отавы, часть обездоленных и гонимых, нашедших приют в долине"
	goals = "Укрепление Учения Псайдона в Азурии, права и безопасность псайдонитского меньшинства, сближение Герцогства с Отавой, расширение полномочий Инквизиции, выживание веры любой ценой"
	psydonite_only = TRUE

/mob/living/carbon/human/proc/political_faction_seen_by(mob/viewer)
	if(HAS_TRAIT(src, TRAIT_OUTLAW))
		return null
	var/datum/political_faction/faction = GLOB.political_factions[political_faction]
	if(!faction)
		return null
	if(faction.id == POLITICAL_FACTION_NEUTRAL && is_political_noble(src))
		if(viewer == src || isobserver(viewer) || is_political_noble(viewer))
			return faction
		return null
	if(viewer == src || isobserver(viewer))
		return faction
	if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		return null
	if(is_political_noble(src) && is_political_noble(viewer))
		return faction
	var/mob/living/carbon/human/human_viewer = viewer
	if(istype(human_viewer) && !HAS_TRAIT(human_viewer, TRAIT_OUTLAW) && human_viewer.political_faction == political_faction)
		return faction
	return null

/proc/is_political_noble(mob/M)
	return HAS_TRAIT(M, TRAIT_NOBLE) || HAS_TRAIT(M, TRAIT_DEFILED_NOBLE)

/proc/announce_ruling_faction(mob/living/carbon/human/ruler)
	if(!istype(ruler) || HAS_TRAIT(ruler, TRAIT_OUTLAW))
		return
	var/datum/political_faction/faction = GLOB.political_factions[ruler.political_faction]
	if(!faction || faction.id == POLITICAL_FACTION_NEUTRAL)
		return
	to_world("<b><span class='notice'>The [faction.name] faction is ascendant.</span></b>")
