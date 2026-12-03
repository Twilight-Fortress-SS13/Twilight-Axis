/datum/faith
	var/list/required_origins

/datum/patron
	var/mechanical_patron
	var/regional_amulet

/datum/faith/gronn
	name = "Great Beasts"
	translated_name = "Великие Звери Гронна"
	desc = "Семь Зверей воплощают испытания, необходимые для выживания клана. Гроннцы почитают всех Зверей, но выбирают близких покровителей по ремеслу, характеру и судьбе. Они отвергают принадлежность к южным религиям."
	worshippers = "Гроннцы Хеймланда и Фьялла."
	required_origins = list(/datum/virtue/origin/gronn)
	godhead = /datum/patron/inhumen/graggar/gronn_moose

/datum/faith/kazengun
	name = "Order of Aisata"
	translated_name = "Порядок Айсаты"
	desc = "История Порядка повествует о Сайдоне, сотворившем мир, Деве Солнца Айсате и ее детях. После гибели Сайдона и Войны Пожирающего Огня пантеон вновь объединился. Смертные поддерживают Порядок, почитая богов и исполняя свой долг."
	worshippers = "Жители Казенгуна и Джесеона."
	required_origins = list(/datum/virtue/origin/kazengun, /datum/virtue/origin/lingyue)
	godhead = /datum/patron/divine/astrata/kazengun_aisata

/datum/faith/kazengun_heresy
	name = "Enemies of the Order"
	translated_name = "Враги Порядка Айсаты"
	desc = "Зимико и Гайюке противостоят Порядку Айсаты. Их почитание является отступлением от принятой в Казенгуне веры."
	worshippers = "Казенгунские отступники."
	required_origins = list(/datum/virtue/origin/kazengun, /datum/virtue/origin/lingyue)
	godhead = /datum/patron/inhumen/zizo/kazengun_zimiko

/datum/faith/grenzelhoft
	name = "Church of Eleven"
	translated_name = "Имперская Церковь Одиннадцати"
	desc = "Святой Престол Грензельхофта объединяет Старую Веру и Церковь Десяти под доктриной Пакта. Десять остановили Архиврага и после Войны в Небесах приняли попечение о Псайдонии от имени Архитектора. Жив ли Всеотец или мертв, его божественное достоинство неизменно. Верующие молятся избранному покровителю или самому Творцу; отрицание Всеотца или Десяти признается ересью. Церковь Одиннадцати не имеет отдельного духовенства: магистры соборов Всеотца и жрецы храмов Десяти сохраняют свои обряды под властью единого Святого Престола."
	worshippers = "Подданные Грензельхофта, магистры Старой Веры и жрецы Десяти."
	required_origins = list(/datum/virtue/origin/grenzelhoft)
	godhead = /datum/patron/old_god/grenzelhoft_psydon

/datum/faith/zybantian
	name = "Ecumenical Patriarchate"
	translated_name = "Вселенский Патриархат Двергейла"
	desc = "Вселенский Патриархат Двергейла исповедует веру в Десять, но, в отличие от Валорийского Святого Престола, признает главой Пантеона Нок, а не Астрату. Аркана почитается как божественный дар, и многие магические школы и ордена находятся под покровительством Патриархата или Базилевса. Верховный Патриарх избирается конклавом высшего духовенства и утверждается Базилевсом. Различия в вероучении стали одной из причин вражды с Имперской Церковью Одиннадцати и Сумеречной Войны. Каждый из Десяти сохраняет свой домен и достоин молитвы, но первенство принадлежит Лунной Деве."
	worshippers = "Жители Зибантийской Империи, прихожане храмов Десяти, жрецы Двергейла и члены магических орденов."
	required_origins = list(/datum/virtue/origin/zybantian, /datum/virtue/origin/raneshen)
	godhead = /datum/patron/divine/noc/zybantian

/datum/faith/naledi
	name = "Doctrine of Fate"
	translated_name = "Учение Судьбы"
	desc = "Аль-Псилла, единственный Творец, предвидел удар Иблис и оставил небесный престол. Он жив и скитается среди смертных, ожидая, когда они станут достойны Его возвращения. Золотой второй лик охраняет душу от джиннов и ифритов, но не избавляет от искушений. Аркана почитается как дар Творца, а Нок Аль-Сайф - как Его любимая дочь, приближенная к божественности. Милость, помощь странникам, бережное отношение к воде и хлебу и искупление грехов ведут правоверных по пути Судьбы."
	worshippers = "Жители Наледи, последователи Учения Судьбы, маги Ордена Золотого Креста."
	required_origins = list(/datum/virtue/origin/naledi)
	godhead = /datum/patron/old_god/naledi_al_psilla

/datum/faith/naledi_heresy
	name = "Enemies of Fate"
	translated_name = "Враги Судьбы"
	desc = "Согласно Учению Судьбы, Иблис ранила Творца и породила трех слуг: Аль-Гуля, Аль-Силат и Аль-Шайтана. Правоверные не признают их богами и видят в их учениях различные проявления единого зла. Второй лик оберегает смертного от одержимости, но не способен защитить разум от искушений. Даже произнесение имен Великого Врага и ее слуг всуе считается грехом. Те, кто сознательно обращается к ним за властью, запретными знаниями, наслаждениями или свободой от установлений Судьбы, отрекаются от пути Аль-Псиллы. Вместе с тем Учение предписывает не отталкивать грешника, искренне ищущего искупления."
	worshippers = "Отступники от Учения Судьбы, тайные культисты Иблис и ее слуг, изгнанники, отвергшие авторитет Творца."
	required_origins = list(/datum/virtue/origin/naledi)
	godhead = /datum/patron/inhumen/zizo/naledi_iblis

/datum/patron/inhumen/graggar/gronn_moose
	parent_type = /datum/patron
	name = "Grinning Moose"
	translated_name = "Лось, Скалящийся"
	domain = "Битва, насилие, иерархия, триумф, победа, почетная слава."
	desc = "Истерзанный и кровоточащий Лось венчает тотемы Гронна. Он требует от своих детей силы и отваги: одолей врага или пади вместе с ним. Но даже сам Лось пал в битве. Горе тому, кто потеряет себя в ярости и станет убивать без причины: его душа окажется нанизанной на рога Скалящегося."
	worshippers = "Ярлы, дружинники, шаманы, воины."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/inhumen/graggar
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn
	titles = list("Grinning Moose", "Лось, Скалящийся")
	rusgodnames = list("Лось", "Лося", "Лосю", "Лосем", "Лосе", "Скалящийся", "Скалящегося", "Скалящемуся")
	confess_lines = list("ОДОЛЕЙ ВРАГА ИЛИ ПАДИ ВМЕСТЕ С НИМ!", "ЛОСЬ НЕ ТЕРПИТ ТРУСОСТИ!", "МОЯ СЛАВА НЕ УМРЕТ ВМЕСТЕ СО МНОЙ!")

/datum/patron/inhumen/zizo/gronn_wolf
	parent_type = /datum/patron
	name = "Plotting Wolf"
	translated_name = "Волчица, Замышляющая"
	domain = "Охота, мудрость предков, изучение добычи, возвышение рода."
	desc = "Скорбящая мать с разодранным животом, исписанным рунами. Некогда у Волчицы отняли детей, и она не допустит повторения этой участи. Ищи мудрость в сагах, познавай добычу и учись переживать стужу. Но не надейся на вечный покой: в час нужды шаманы призовут тебя из кургана, дабы ты вновь послужил своему роду."
	worshippers = "Шаманы, охотники, сказители саг, старейшины."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/inhumen/zizo
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn
	titles = list("Plotting Wolf", "Волчица, Замышляющая")
	rusgodnames = list("Волчица", "Волчицы", "Волчице", "Волчицу", "Волчицей", "Замышляющая", "Замышляющей")
	confess_lines = list("МУДРОСТЬ ПРЕДКОВ НЕ УМРЕТ В КУРГАНАХ!", "ВОЛЧИЦА НЕ ПОЗВОЛИТ МОЕМУ РОДУ СГИНУТЬ!", "ДАЖЕ МЕРТВЫЕ ВСТАНУТ ЗА СВОЙ РОД!")

/datum/patron/inhumen/matthios/gronn_bear
	parent_type = /datum/patron
	name = "Starving Bear"
	translated_name = "Медведь, Голодающий"
	domain = "Голод, стужа, нужда, выживание, свобода."
	desc = "Вечно голодный Медведь, чьи глаза горят солнечным огнем, а шкура усеяна золотыми шипами. Сколько ни корми его, он потребует большего. Не ради роскоши, но ради выживания клана. Он учит брать необходимое, защищать добытое и не ждать милости от чужих владык. Свободен лишь тот, кто способен отстоять свое; слабый же становится добычей."
	worshippers = "Налетчики, добытчики, вольные воины, вожди."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/inhumen/matthios
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn
	titles = list("Starving Bear", "Медведь, Голодающий")
	rusgodnames = list("Медведь", "Медведя", "Медведю", "Медведем", "Медведе", "Голодающий", "Голодающего")
	confess_lines = list("НАКОРМИ МЕДВЕДЯ, ИЛИ БУДЕШЬ СЪЕДЕН!", "НИКТО НЕ ОТНИМЕТ ДОБЫТОЕ МОИМ РОДОМ!", "МОЯ СВОБОДА В МОИХ РУКАХ!")

/datum/patron/inhumen/baotha/gronn_leopard
	parent_type = /datum/patron
	name = "Relishing Leopard"
	translated_name = "Ирбис, Смакующая"
	domain = "Удовольствие, наслаждение, удовлетворение желаний."
	desc = "Вечно плачущая и дрожащая Ирбис, опьяненная собственным вожделением. Она учит наслаждаться тем, что добыто потом и кровью, и насыщать зверя внутри себя. Но горе тому, кто возжелает вечного блаженства: Ирбис наносит удар, когда ее почитатель пресытился и утратил бдительность."
	worshippers = "Скальды, музыканты, любовники, любители пиршеств и чувственных наслаждений."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/inhumen/baotha
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn
	titles = list("Relishing Leopard", "Ирбис, Смакующая")
	rusgodnames = list("Ирбис", "Ирбиса", "Ирбису", "Ирбисом", "Ирбисе", "Смакующая", "Смакующей")
	confess_lines = list("Я НАСЛАЖУСЬ ПЛОДАМИ СВОИХ ТРУДОВ!", "НАСЫТЬ ЗВЕРЯ ВНУТРИ СЕБЯ!", "ИРБИС НЕ ПРОСТИТ МНЕ БЕСПЕЧНОСТИ!")

/datum/patron/divine/dendor/gronn_wolfskin
	parent_type = /datum/patron
	name = "Wolfskinned"
	translated_name = "Волкошкурый"
	domain = "Охота, след, добыча, мера взятого, граница между зверем и человеком."
	desc = "Сын чащи, человек с волчьей головой. Он поднял копье на волчат, которых Волчица пыталась укрыть от судьбы, и ныне носит их шкуры и кости, дабы каждый помнил цену его вмешательства. Убивай чисто, не оставляй добычу гнить, возвращай земле часть взятого. Кто убивает ради забавы, сам станет зверем, достойным освежевания."
	worshippers = "Охотники, звероловы, шаманы, собиратели."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/divine/dendor
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn
	titles = list("Wolfskinned", "Волкошкурый")
	rusgodnames = list("Волкошкурый", "Волкошкурого", "Волкошкурому", "Волкошкурым", "Волкошкуром")
	confess_lines = list("НЕ БЕРИ У ЛЕСА БОЛЬШЕ НЕОБХОДИМОГО!", "ВОЛКОШКУРЫЙ НЕ ПРОСТИТ УБИЙСТВА РАДИ ЗАБАВЫ!", "Я ВОЗВРАЩУ ЗЕМЛЕ ЧАСТЬ ВЗЯТОГО!")

/datum/patron/divine/abyssor/gronn_kraken
	parent_type = /datum/patron
	name = "Deep Kraken"
	translated_name = "Кракен, Глубинный"
	domain = "Море, шторм, изменчивость."
	desc = "Глубинный страж, чьи щупальца ворочаются подо льдом. Он есть волны, штормы и черные водовороты. Однажды Кракен пробудится и поглотит сушу. До тех пор будь текучим, как вода, и умей ждать добычу. Не пытайся укротить бурю или привязать судьбу канатом, иначе обречешь себя на вечный дрейф без берега и дна."
	worshippers = "Мореходы, китобои, рыболовы, корабелы, морские налетчики."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/divine/abyssor
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn
	titles = list("Deep Kraken", "Кракен, Глубинный")
	rusgodnames = list("Кракен", "Кракена", "Кракену", "Кракеном", "Кракене", "Глубинный", "Глубинного")
	confess_lines = list("КРАКЕН ВЕДЕТ МЕНЯ СКВОЗЬ ШТОРМ!", "НЕ УКРОТИТЬ ВОЛНУ И НЕ СВЯЗАТЬ СУДЬБУ!", "ОДНАЖДЫ ГЛУБИННЫЙ ПОГЛОТИТ СУШУ!")

/datum/patron/inhumen/zizo/gronn_spider
	parent_type = /datum/patron
	name = "Rising Spider"
	translated_name = "Паучиха, Восстающая"
	domain = "Жертва, долг, очищение через боль, спасение остатка, переплетение судеб, исцеление."
	desc = "Обугленная Паучиха плетет сеть из судеб живых и мертвых. Она учит принимать боль как цену спасения клана и презирает тех, кто прячется за чужими страданиями. Даже смерть не освобождает от ее долга: Паучиха хранит нужные ей души до часа, когда они вновь пригодятся. Ее жрецов подозревают в близости к Культу Спасения и редко принимают в клан."
	worshippers = "Знахари, целители, выжигатели скверны, изгнанные шаманы."
	associated_faith = /datum/faith/gronn
	mechanical_patron = /datum/patron/inhumen/zizo
	regional_amulet = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/spider
	titles = list("Rising Spider", "Паучиха, Восстающая")
	rusgodnames = list("Паучиха", "Паучихи", "Паучихе", "Паучиху", "Паучихой", "Восстающая", "Восстающей")
	confess_lines = list("БОЛЬ - ЦЕНА СПАСЕНИЯ!", "Я НЕ ДАМ ПОРВАТЬСЯ НАШЕЙ СЕТИ!", "ДАЖЕ СМЕРТЬ НЕ ОСВОБОДИТ МЕНЯ ОТ ДОЛГА!")

/datum/patron/divine/astrata/kazengun_aisata
	parent_type = /datum/patron
	name = "Aisata"
	translated_name = "Айсата"
	domain = "Солнце, порядок, власть, долг, правосудие."
	desc = "Дева Солнца, супруга Сайдона и мать Пантеона. С вершины Айсата Ноджу она принесла смертным Порядок, указала, кому править и кому повиноваться, и избрала Первого Сегуна. После гибели Владыки ее право возглавить богов оспорила Ноиси. Ныне Айсата хранит Порядок, вновь скрепленный детьми Первого Брака."
	worshippers = "Дайме, самураи, комусо, чиновники, земледельцы."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/astrata
	titles = list("Aisata", "Айсата")
	rusgodnames = list("Айсата", "Айсаты", "Айсате", "Айсату", "Айсатой")
	confess_lines = list("КАЖДОМУ УГОТОВАНО СВОЕ МЕСТО В ПОРЯДКЕ!", "АЙСАТА ОЗАРЯЕТ НАШ МИР!", "Я НЕ ОТСТУПЛЮ ОТ ПОРЯДКА!")

/datum/patron/divine/dendor/kazengun_denno
	parent_type = /datum/patron
	name = "Denno"
	translated_name = "Денно"
	domain = "Природа, растения, звери, дикость."
	desc = "Первый сын Сайдона и Айсаты, даровавший миру леса, травы и зверей. Его непокорный дух смиряется Порядком Матери. Узрев раздор богов после гибели Отца, Денно обезумел от скорби: его звери озлобились, а леса обернулись против смертных. Падение в дикость считается неповиновением Айсате."
	worshippers = "Охотники, земледельцы, скотоводы, дикорожденные."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/dendor
	titles = list("Denno", "Денно")
	rusgodnames = list("Денно")
	confess_lines = list("ДЕННО ДАРОВАЛ ЖИЗНЬ ЛЕСАМ И ЗВЕРЯМ!", "Я ЧТУ ДИКОЕ ТВОРЕНИЕ ДЕННО!", "ДА НЕ ОДОЛЕЕТ МЕНЯ ДИКОСТЬ!")

/datum/patron/divine/abyssor/kazengun_abisawa
	parent_type = /datum/patron
	name = "Abisawa"
	translated_name = "Абисава"
	domain = "Море, штормы, морские сокровища, тайны мироздания."
	desc = "Близнец Денно, хранитель тайн, способных повергнуть смертных в безумие. Он одарил океаны жизнью, сокровищами и мощью волн. Вспышки его гнева рождают штормы, с которыми едва справляется сама Айсата. Когда погиб Сайдон, вместе со слезами скорбящего Абисавы на смертных излились тайны, которые он должен был хранить."
	worshippers = "Мореходы, рыбаки, корабелы, торговцы, пираты."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/abyssor
	titles = list("Abisawa", "Абисава")
	rusgodnames = list("Абисава", "Абисавы", "Абисаве", "Абисаву", "Абисавой")
	confess_lines = list("АБИСАВА ВЛАДЕЕТ МОРЯМИ!", "ДА УТИХНЕТ ГНЕВ АБИСАВЫ!", "НЕ ВСЯКАЯ ТАЙНА ПРЕДНАЗНАЧЕНА СМЕРТНЫМ!")

/datum/patron/divine/noc/kazengun_noisi
	parent_type = /datum/patron
	name = "Noisi"
	translated_name = "Ноиси"
	domain = "Луна, аркана, знания, сновидения, любопытство."
	desc = "Дочь Сайдона и Айсаты, принявшая облик Луны, дабы хранить смертных во мраке ночи. Она научила их постигать тайны мироздания и творить новое. После гибели Отца Ноиси оспорила власть Матери, расколов Пантеон. Пытаясь понять горе Абисавы, она невольно впустила его тайны в сны смертных, породив кошмары."
	worshippers = "Маги, ученые, писцы, исследователи, монахи."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/noc
	titles = list("Noisi", "Ноиси")
	rusgodnames = list("Ноиси")
	confess_lines = list("НОИСИ ОСВЕЩАЕТ ПУТЬ К ЗНАНИЯМ!", "ЛУНА НЕ ОСТАВИТ МЕНЯ ВО МРАКЕ!", "Я ПОСТИГНУ ТАЙНЫ АРКАНЫ!")

/datum/patron/divine/necra/kazengun_neriko
	parent_type = /datum/patron
	name = "Neriko"
	translated_name = "Нерико"
	domain = "Смерть, завершение жизни, Священные Небеса."
	desc = "Тихая и незримая хранительница смерти, провожающая умерших в Священные Небеса. В ее деяниях нет ни зла, ни кары: всему сотворенному Владыкой суждено завершить свой путь. Именно Нерико отвела душу павшего Сайдона в Небеса. Некоторые мыслители полагают, что она существовала еще до Возвышения Отца и Матери."
	worshippers = "Могильщики, скорбящие, философы, служители погребальных обрядов."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/necra
	titles = list("Neriko", "Нерико")
	rusgodnames = list("Нерико")
	confess_lines = list("ВСЕМУ РОЖДЕННОМУ СУЖДЕНО УМЕРЕТЬ!", "НЕРИКО ВСТРЕТИТ МЕНЯ В КОНЦЕ ПУТИ!", "БЕЗ КОНЦА НЕТ НАЧАЛА!")

/datum/patron/divine/malum/kazengun_mamuke
	parent_type = /datum/patron
	name = "Mamuke"
	translated_name = "Мамуке"
	domain = "Труд, ремесло, металл, горы, усердие."
	desc = "Первый Вознесенный. Некогда смертный правитель горного народа, Мамуке трудился наравне со своими подданными, за что Сайдон научил его Возвышению. Он поднял материки и горы, сокрыл в них богатства и научил смертных обрабатывать металл. Его пример учит усердию и общему труду, которому не чужд даже владыка."
	worshippers = "Кузнецы, рудокопы, строители, ремесленники, земледельцы."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/malum
	titles = list("Mamuke", "Мамуке")
	rusgodnames = list("Мамуке")
	confess_lines = list("ЛИШЬ ТРУДОМ ДОСТОИН СМЕРТНЫЙ ВОЗВЫШЕНИЯ!", "ДАЖЕ ВЛАДЫКА НЕ ДОЛЖЕН ЧУЖДАТЬСЯ ТРУДА!", "МОИ ТВОРЕНИЯ - МОЯ МОЛИТВА МАМУКЕ!")

/datum/patron/divine/eora/kazengun_eori
	parent_type = /datum/patron
	name = "Eori"
	translated_name = "Эори"
	domain = "Любовь, забота, мир, священный брак."
	desc = "Дочь Айсаты, разделившая со смертными священные узы Первого Брака. В ее сердце нет места жестокости и разрушению. Когда дети Сайдона обратили оружие друг против друга, Эори семь дней и семь ночей не смыкала глаз, добиваясь мира. По ее слову боги поклялись не нарушать границы чужих доменов."
	worshippers = "Супруги, любовники, дипломаты, миротворцы, художники."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/eora
	titles = list("Eori", "Эори")
	rusgodnames = list("Эори")
	confess_lines = list("ЭОРИ НАУЧИЛА НАС ЛЮБВИ!", "Я НЕ ОТВЕРНУСЬ ОТ ТЕХ, КТО МНЕ ДОРОГ!", "ПУСТЬ ПРЕКРАТЯТСЯ РАСПРИ!")

/datum/patron/divine/ravox/kazengun_ratake
	parent_type = /datum/patron
	name = "Ratake"
	translated_name = "Ратаке"
	domain = "Честь, справедливость, закон, воинское мастерство."
	desc = "Карающая длань Айсаты и Сайдона, величайший воин Казенгуна. Никто не мог одолеть его в бою, но клинок его направляла честь. Ратаке научил смертных Справедливости и Закону: карать отступивших от Порядка и жить в мире с теми, кто ему верен. Его оружие поднято против Зла, а не ради пустой резни."
	worshippers = "Самураи, кунэны, судьи, стражники, воины."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/ravox
	titles = list("Ratake", "Ратаке")
	rusgodnames = list("Ратаке")
	confess_lines = list("РАТАКЕ НАПРАВЛЯЕТ МОЙ КЛИНОК!", "МОЕ ОРУЖИЕ ПОДНЯТО ПРОТИВ ЗЛА!", "ЧЕСТЬ И СПРАВЕДЛИВОСТЬ ПРЕВЫШЕ ЯРОСТИ!")

/datum/patron/divine/pestra/kazengun_pesiko
	parent_type = /datum/patron
	name = "Pesiko"
	translated_name = "Песико"
	domain = "Медицина, исцеление, забота о теле, самопожертвование."
	desc = "Смертная ученица Ноиси, посвятившая себя поиску лекарства от бедствий Войны. Один из опытов над собственным телом стоил ей жизни. Ноиси спустилась к Нерико и вымолила душу ученицы, даровав ей искру Возвышения. С тех пор Песико заботится о телах смертных, как ее сестра Эори заботится об их душах."
	worshippers = "Лекари, хирурги, травники, ученые, больные."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/pestra
	titles = list("Pesiko", "Песико")
	rusgodnames = list("Песико")
	confess_lines = list("ПЕСИКО НЕ ОСТАВИТ СТРАЖДУЩИХ!", "Я ПОСВЯЩУ СВОЙ ТРУД ИСЦЕЛЕНИЮ!", "ЗАБОТА О ТЕЛЕ - МОЙ ДОЛГ!")

/datum/patron/inhumen/matthios/kazengun_matoko
	parent_type = /datum/patron
	name = "Matoko"
	translated_name = "Матоко"
	domain = "Свобода воли, перемены, Мятежный Дух, ответственность власти."
	desc = "Сын Сайдона и Айсаты, похитивший искру Божественной Мощи и выковавший из нее Мятежный Дух. Матоко научил смертных сомневаться и выбирать свой путь. Айсата порицала его дерзость, но увидела, что свобода породила обязательства и для господ, а не только для слуг. Так возник Народный Порядок, а перемены, прежде считавшиеся ересью, могли стать праведными."
	worshippers = "Вольнодумцы, реформаторы, торговцы, непокорные подданные, борцы за справедливость."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/inhumen/matthios
	titles = list("Matoko", "Матоко")
	rusgodnames = list("Матоко")
	confess_lines = list("ДАЖЕ ГОСПОДА ОТВЕЧАЮТ ПЕРЕД ПОРЯДКОМ!", "МАТОКО ДАРОВАЛ МНЕ ПРАВО ВЫБИРАТЬ!", "НЕ ВСЯКАЯ ПЕРЕМЕНА ЕСТЬ ЕРЕСЬ!")

/datum/patron/inhumen/baotha/kazengun_baosumi
	parent_type = /datum/patron
	name = "Baosumi"
	translated_name = "Баосуми"
	domain = "Радость, отдых, удовольствия плоти и разума, желания."
	desc = "Последняя дочь Айсаты, увидевшая, что в устроенном богами мире смертные знают труд, но не знают счастья. Она даровала им Радость и Удовольствие. Ее дары следует принимать с мерой, возвращаясь к Порядку, когда желания затмевают разум. Иные предания гласят, что Баосуми сама обрела Возвышение, обратив чужую любовь себе на пользу."
	worshippers = "Музыканты, актеры, любовники, гедонисты, содержатели питейных заведений."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/inhumen/baotha
	titles = list("Baosumi", "Баосуми")
	rusgodnames = list("Баосуми")
	confess_lines = list("БАОСУМИ ДАРОВАЛА НАМ РАДОСТЬ!", "НЕ ОДНИМ ТРУДОМ ЖИВЕТ СМЕРТНЫЙ!", "Я ВКУШУ НАГРАДУ ЗА СВОИ ТРУДЫ!")

/datum/patron/divine/xylix/kazengun_ksaiji
	parent_type = /datum/patron
	name = "Ksaiji"
	translated_name = "Ксайджи"
	domain = "Хитрость, собственная воля."
	desc = "Ксайджи, бывший соратник и Длань Зимико, наделен хитростью и собственной волей. Столетиями он служил своей госпоже, пока ее замыслы не заставили его усомниться. В час гибели Сайдона он выкрал осколок Мощи Владыки и передал его Айсате, лишив предательницу части желанного могущества. Позднее он помог склонить враждующих богов к миру."
	worshippers = "Шулеры, дипломаты, пройдохи, бродячие артисты, странники."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/xylix
	titles = list("Ksaiji", "Ксайджи")
	rusgodnames = list("Ксайджи")
	confess_lines = list("КСАЙДЖИ УЧИТ МЕНЯ ХИТРОСТИ!", "МОЯ ВОЛЯ ПРИНАДЛЕЖИТ МНЕ!", "ДАЖЕ ВЕЛИКИЕ МОГУТ БЫТЬ ОБМАНУТЫ!")

/datum/patron/divine/undivided/kazengun
	parent_type = /datum/patron
	name = "Undivided"
	translated_name = "Неделимый Порядок"
	domain = "Порядок Айсаты, единство Пантеона."
	desc = "Боги, единые под сенью Порядка Айсаты. Почитающий их не избирает единственного покровителя, но чтит Сайдона, Деву Солнца и признанных хранителей мироздания. Каждый из них ведает своей частью бытия, и соблюдение их заветов сохраняет Порядок, вновь скрепленный после Войны Пожирающего Огня."
	worshippers = "Миряне, комусо, монахи, чиновники."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/divine/undivided
	titles = list("Undivided", "Order of Aisata", "Порядок Айсаты", "Неделимый Порядок")
	rusgodnames = list("Порядок", "Порядка", "Порядку", "Порядком", "Порядке", "Неделимый Порядок", "Пантеон", "Пантеона", "Пантеону", "Пантеоном", "Пантеоне")
	confess_lines = list("Я СЛУЖУ ПОРЯДКУ АЙСАТЫ!", "САЙДОН СОТВОРИЛ МИР, АЙСАТА ДАЛА ЕМУ ПОРЯДОК!", "ПОРЯДОК НЕДЕЛИМ!")

/datum/patron/inhumen/zizo/kazengun_zimiko
	parent_type = /datum/patron
	name = "Zimiko"
	translated_name = "Зимико"
	domain = "Запретные знания, кореджутсу, власть над смертью, искушение."
	desc = "Предательница, возжелавшая Айсату и Мощь Владыки. Она обещала искоренить пороки смертных, подчинив даже смерть, и искушала Айсату черным искусством кореджутсу, позволяющее духам Морие овладевать телами умерших. Расколов сущность Сайдона, Зимико попыталась обрести его Мощь, но была изгнана сплоченным Пантеоном. Она не мертва и ждет своего часа."
	worshippers = "Некроманты, искатели запретных тайн, жаждущие бессмертия, отступники."
	associated_faith = /datum/faith/kazengun_heresy
	mechanical_patron = /datum/patron/inhumen/zizo
	titles = list("Zimiko", "Зимико")
	rusgodnames = list("Зимико")
	confess_lines = list("ДАЖЕ СМЕРТЬ СКЛОНИТСЯ ПЕРЕД ЗИМИКО!", "ЗАПРЕТНЫЕ ТАЙНЫ СТАНУТ МОИМИ!", "ЗИМИКО ВОССТАНЕТ ИЗ ТЬМЫ!")

/datum/patron/inhumen/graggar/kazengun_gaiyuke
	parent_type = /datum/patron
	name = "Gaiyuke"
	translated_name = "Гайюке"
	domain = "Ненависть, хаос, смерть, жестокость."
	desc = "Последний Бог, рожденный ненавистью и страданиями Войны Пожирающего Огня. Он сам обрел Возвышение, вырвав Мощь из угасающей сущности Сайдона. Одни предания выводят его из гнева богов, другие гласят, что смертные создали его в отчаянии, дабы противостоять им. Гайюке жаждет Беспорядка и Смерти, презирая Порядок, некогда обрушившийся на собственный народ."
	worshippers = "Жестокие воители, мстители, разрушители Порядка, озлобленные изгнанники."
	associated_faith = /datum/faith/kazengun_heresy
	mechanical_patron = /datum/patron/inhumen/graggar
	titles = list("Gaiyuke", "Гайюке")
	rusgodnames = list("Гайюке", "Гаюке")
	confess_lines = list("ГАЙЮКЕ СОКРУШИТ ПОРЯДОК!", "ПУСТЬ ПОРЯДОК СГОРИТ В ПОЖИРАЮЩЕМ ОГНЕ!", "БОГИ ПОВЕРНУЛИ ОРУЖИЕ ПРОТИВ НАС!")

/datum/patron/old_god/kazengun_saidon
	parent_type = /datum/patron
	name = "Saidon"
	translated_name = "Сайдон"
	domain = "Творение, мироздание, божественная мощь."
	desc = "Первозданный Владыка, восставший из бескрайней пустоты и сотворивший мир. Он даровал Айсате солнце и связал с ней судьбу узами Первого Брака. После удара Зимико Божественная Магия стала покидать мир; Нерико отвела душу Сайдона в Священные Небеса, а его останки были погребены под горами Кюко. Его творение живет под Порядком Айсаты."
	worshippers = "Богословы, монахи, хранители древних преданий."
	associated_faith = /datum/faith/kazengun
	mechanical_patron = /datum/patron/old_god
	titles = list("Saidon", "Сайдон")
	rusgodnames = list("Сайдон", "Сайдона", "Сайдону", "Сайдоном", "Сайдоне", "Владыка", "Владыки", "Владыке", "Владыку", "Владыкой")
	confess_lines = list("САЙДОН СОТВОРИЛ НАШ МИР!", "ПОРЯДОК АЙСАТЫ ХРАНИТ ТВОРЕНИЕ ВЛАДЫКИ!", "ЧЕСТЬ ПЕРВОЗДАННОМУ ВЛАДЫКЕ!")

/datum/patron/old_god/grenzelhoft_psydon
	parent_type = /datum/patron
	name = "Psydon"
	translated_name = "Псайдон"
	domain = "Творение, власть Архитектора, жертва."
	desc = "Архитектор Сущего, Всеотец и Мученик. Когда Архивраг нанес ему рану, Десять встали на защиту его творения и приняли попечение о Псайдонии от его имени. Жизнь и смерть божеств не подобны смертным: для Церкви Одиннадцати достоинство Всеотца остается неизменным. Он слышит молитвы верующих, а те чтут его и признают божественность Десяти."
	worshippers = "Магистры Старой Веры, имперские подданные, воины, ветераны, мученики."
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/old_god
	titles = list("Psydon", "Allfather", "Architect", "Creator", "Псайдон", "Всеотец")
	rusgodnames = list("Псайдон", "Псайдона", "Псайдону", "Псайдоном", "Псайдоне", "Всеотец", "Всеотца", "Всеотцу", "Всеотцом", "Всеотце", "Архитектор", "Архитектора", "Архитектору", "Архитектором", "Архитекторе")
	confess_lines = list("ВО СЛАВУ ВСЕОТЦА И ДЕСЯТИ!", "ДЕСЯТЬ ПРАВЯТ ОТ ИМЕНИ АРХИТЕКТОРА!", "КЛЯНУСЬ ПРЕД ЛИКОМ ОДИННАДЦАТИ!")

/datum/patron/divine/abyssor/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/abyssor

/datum/patron/divine/astrata/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/astrata

/datum/patron/divine/dendor/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/dendor

/datum/patron/divine/eora/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/eora

/datum/patron/divine/malum/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/malum

/datum/patron/divine/necra/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/necra

/datum/patron/divine/noc/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/noc

/datum/patron/divine/pestra/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/pestra

/datum/patron/divine/ravox/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/ravox

/datum/patron/divine/undivided/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/undivided

/datum/patron/divine/xylix/grenzelhoft
	parent_type = /datum/patron
	associated_faith = /datum/faith/grenzelhoft
	mechanical_patron = /datum/patron/divine/xylix

/datum/patron/old_god/naledi_al_psilla
	parent_type = /datum/patron
	name = "Al-Psilla"
	translated_name = "Аль-Псилла"
	domain = "Творение, Судьба, милость, искупление, защита."
	desc = "Всеведущий Творец, раненый Иблис, но не поверженный. Он предвидел ее удар и оставил небесный престол, дабы странствовать среди смертных до часа своего возвращения. Он даровал народу второй лик и аркану в защиту от Великого Зла. «Не пролей воды, не выбрось корку хлебную, но подай нуждающемуся». Не оставляй путника в беде: быть может, перед тобой сам Всемилостивый Творец."
	worshippers = "Правоверные жители Наледи, странники, ремесленники, благотворители, маги Ордена Золотого Креста."
	associated_faith = /datum/faith/naledi
	mechanical_patron = /datum/patron/old_god
	titles = list("Al-Psilla", "Аль-Псилла")
	rusgodnames = list("Аль-Псилла", "Аль-Псиллы", "Аль-Псилле", "Аль-Псиллу", "Аль-Псиллой", "Творец", "Творца", "Творцу", "Творцом", "Творце", "Хранитель", "Хранителя", "Хранителю")
	confess_lines = list("АЛЬ-ПСИЛЛА ЖИВ И ХОДИТ СРЕДИ НАС!", "ЛИШЬ ТВОРЕЦ ЗНАЕТ НАШУ СУДЬБУ!", "ВСЕМИЛОСТИВЫЙ, НЕ ОСТАВЬ МЕНЯ!")

/datum/patron/divine/noc/naledi_noc
	parent_type = /datum/patron
	name = "Noc, Al-Sayf"
	translated_name = "Нок Аль-Сайф"
	domain = "Аркана, знание, защита от зла."
	desc = "Любимая дочь Аль-Псиллы, единственная из Десяти, вставшая на путь Судьбы. Не богиня, но приближенная к божественности, она получила от Всеведущего Творца древнейшую из тайн, дабы открыть глаза смертным и оградить его детей от Великого Зла. Правоверные чтут ее за благой дар арканы, вознося молитвы единственному Творцу."
	worshippers = "Наледийские чародеи, ученые, лекари, защитники странников."
	associated_faith = /datum/faith/naledi
	mechanical_patron = /datum/patron/divine/noc
	titles = list("Noc, Al-Sayf", "Нок Аль-Сайф")
	rusgodnames = list("Нок Аль-Сайф", "Нок, Аль-Сайф", "Нок", "Аль-Сайф")
	confess_lines = list("НОК АЛЬ-САЙФ, ОТКРОЙ МОИ ГЛАЗА!", "АРКАНА - ДАР ТВОРЦА!", "ДА ПОСЛУЖИТ МОЕ ЗНАНИЕ ЗАЩИТОЙ ОТ ЗЛА!")

/datum/patron/inhumen/zizo/naledi_iblis
	parent_type = /datum/patron
	name = "Iblis"
	translated_name = "Иблис"
	domain = "Искушение, скверна, запретное знание, нежизнь."
	desc = "Великий Враг Аль-Псиллы и прародительница трех слуг. Иблис нанесла Творцу рану, но не сумела одолеть его. Правоверные верят, что она насылает джиннов и ифритов и искушает смертных запретной мощью. Но для ищущих ее покровительства Иблис обещает сокровенное знание и власть над смертью. Даже золотой лик не спасет того, кто сам откроет разум Великой Искусительнице."
	worshippers = "Некроманты, искатели запретных знаний и бессмертия, отступники."
	associated_faith = /datum/faith/naledi_heresy
	mechanical_patron = /datum/patron/inhumen/zizo
	titles = list("Iblis", "Иблис")
	rusgodnames = list("Иблис")
	confess_lines = list("ХВАЛА ИБЛИС!", "ИБЛИС ОТКРОЕТ МНЕ ЗАПРЕТНУЮ ИСТИНУ!", "ИБЛИС ОСВОБОДИТ НАС ОТ ОКОВ СУДЬБЫ!")

/datum/patron/inhumen/graggar/naledi_al_ghul
	parent_type = /datum/patron
	name = "Al-Ghul"
	translated_name = "Аль-Гуль"
	domain = "Сила, власть, насилие, жестокость."
	desc = "Порождение Иблис, воплощение жажды власти. Аль-Гуль сулит господство тем, кто способен завоевать его собственной силой. Его последователи презирают власть, полученную по праву рождения, и видят в победе право повелевать слабыми. Правоверные же считают даже вынужденное убийство грехом и отвергают соблазн жестокости."
	worshippers = "Жестокие воители, властолюбцы, разбойники, завоеватели."
	associated_faith = /datum/faith/naledi_heresy
	mechanical_patron = /datum/patron/inhumen/graggar
	titles = list("Al-Ghul", "Аль-Гуль")
	rusgodnames = list("Аль-Гуль", "Аль-Гуля", "Аль-Гулю", "Аль-Гулем", "Аль-Гуле")
	confess_lines = list("Я ПОКЛОНЯЮСЬ АЛЬ-ГУЛЮ!", "СЛАБЫЕ СОЗДАНЫ СЛУЖИТЬ СИЛЬНЫМ!", "АЛЬ-ГУЛЬ ТРЕБУЕТ КРОВИ!")

/datum/patron/inhumen/baotha/naledi_al_silat
	parent_type = /datum/patron
	name = "Al-Silat"
	translated_name = "Аль-Силат"
	domain = "Искушение, наслаждение, страсти, индивидуализм."
	desc = "Слуга Иблис, сулящая смертным наслаждения без оглядки на предписания Судьбы. Ее последователи не желают прожить жизнь в лишениях ради чужих заповедей и ставят собственные желания превыше долга. Правоверные видят в этом коварство: второй лик оберегает от злых духов, но не от искушения, принятого по своей воле."
	worshippers = "Гедонисты, соблазнители, избалованные богачи, искатели запретных удовольствий."
	associated_faith = /datum/faith/naledi_heresy
	mechanical_patron = /datum/patron/inhumen/baotha
	titles = list("Al-Silat", "Аль-Силат")
	rusgodnames = list("Аль-Силат")
	confess_lines = list("АЛЬ-СИЛАТ - МОЯ РАДОСТЬ!", "АЛЬ-СИЛАТ ТРЕБУЕТ НАСЛАЖДЕНИЙ!", "НЕ СУДЬБЕ РЕШАТЬ, ЧЕГО МНЕ ЖЕЛАТЬ!")

/datum/patron/inhumen/matthios/naledi_al_shaytan
	parent_type = /datum/patron
	name = "Al-Shaytan"
	translated_name = "Аль-Шайтан"
	domain = "Свобода, равенство, мятеж, борьба с тиранией."
	desc = "Порождение Иблис, обещающее свободу от предначертанной Судьбы. Для его последователей он освободитель от оков рабства и тирании, зовущий угнетенных к братству равных. Правоверные видят в его речах искушение, способное отвратить смертного от Творца. Учение Судьбы велит быть снисходительным к нуждающимся, но осуждает отречение от Аль-Псиллы."
	worshippers = "Беглые рабы, мятежники, вольнодумцы, борцы против тирании."
	associated_faith = /datum/faith/naledi_heresy
	mechanical_patron = /datum/patron/inhumen/matthios
	titles = list("Al-Shaytan", "Аль-Шайтан")
	rusgodnames = list("Аль-Шайтан", "Аль-Шайтана", "Аль-Шайтану", "Аль-Шайтаном", "Аль-Шайтане")
	confess_lines = list("ВСЕ ТИРАНЫ УМРУТ В ОДИНОЧЕСТВЕ!", "АЛЬ-ШАЙТАН РАЗОРВЕТ ОКОВЫ СУДЬБЫ!", "МЫ СРАВНЯЕМ СОБОРЫ И ТЮРЬМЫ С ЗЕМЛЕЙ!")

/datum/patron/divine/abyssor/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/abyssor

/datum/patron/divine/astrata/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/astrata

/datum/patron/divine/dendor/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/dendor

/datum/patron/divine/eora/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/eora

/datum/patron/divine/malum/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/malum

/datum/patron/divine/necra/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/necra

/datum/patron/divine/noc/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/noc

/datum/patron/divine/pestra/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/pestra

/datum/patron/divine/ravox/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/ravox

/datum/patron/divine/undivided/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/undivided

/datum/patron/divine/xylix/zybantian
	parent_type = /datum/patron
	associated_faith = /datum/faith/zybantian
	mechanical_patron = /datum/patron/divine/xylix

/proc/initialize_regional_patron_display()
	for(var/path in GLOB.preference_patrons)
		var/datum/patron/aspect = GLOB.preference_patrons[path]
		if(aspect.name || !aspect.mechanical_patron)
			continue
		var/datum/patron/original = GLOB.patronlist[aspect.mechanical_patron]
		if(!original)
			continue
		aspect.name = original.name
		aspect.translated_name = original.translated_name
		aspect.domain = original.domain
		aspect.desc = original.desc
		aspect.worshippers = original.worshippers
		aspect.titles = original.titles?.Copy()
		aspect.rusgodnames = original.rusgodnames?.Copy()
		aspect.confess_lines = original.confess_lines?.Copy()
		if(aspect.associated_faith == /datum/faith/zybantian)
			switch(aspect.mechanical_patron)
				if(/datum/patron/divine/noc)
					aspect.desc = "Лунная Дева, первая среди Десяти и владычица арканы. Увидав Луну, она нарекла ее своим владением и возносит над Гриморией, освещая путь ищущим знания. Монахи Новой Луны несут ее мудрость смертным без различия сословий, а Сноходцы ищут путь в царство грез, где, по их вере, обитает сама Нок."
					aspect.worshippers = "Жрецы Патриархата Двергейла, маги, ученые, писцы, исследователи, монахи Новой Луны и Сноходцы."
					aspect.confess_lines = list("НОК ВЕДЕТ ДЕСЯТЬ!", "ЛУННАЯ ДЕВА ОСВЕЩАЕТ ПУТЬ К ЗНАНИЮ!", "Я ИЩУ ТАЙНЫ ЛУНЫ!")
				if(/datum/patron/divine/astrata)
					aspect.desc = "Лучезарная Богиня Солнца, сестра-близнец Нок. В отсутствие Всеотца она несет тяжкое бремя защиты Гримории от сил мрака и хаоса. Зибантийцы чтут ее за свет, порядок и правосудие, но первенство среди Десяти отдают Лунной Деве."
					aspect.worshippers = "Зибантийские жрецы Астраты, дворяне, чиновники, офицеры, крестьяне и земледельцы."
					aspect.confess_lines = list("АСТРАТА - МОЙ СВЕТ!", "АСТРАТА ПРИНОСИТ ПОРЯДОК!", "СЛАВА СОЛНЦЕЛИКОЙ!")
				if(/datum/patron/divine/undivided)
					aspect.desc = "Десять, единые под началом Лунной Девы. Неделимые чтут каждого из богов как хранителя одной из сторон мироздания, не избирая единственного покровителя. Первенство Нок не умаляет достоинства остальных, а аркана почитается как дар Пантеона смертным."
					aspect.worshippers = "Миряне и жрецы Патриархата Двергейла, рыцари Клятвы."
					aspect.confess_lines = list("Я СЛУЖУ ДЕСЯТИ!", "ЛУННАЯ ДЕВА ВЕДЕТ ПАНТЕОН!", "СВЯЩЕННАЯ ДЕКАГРАММА ЗАЩИТИТ МОЮ ДУШУ!")
			continue
		if(aspect.associated_faith != /datum/faith/grenzelhoft)
			continue
		if(aspect.mechanical_patron == /datum/patron/divine/astrata)
			aspect.desc = "Лучезарная Богиня Солнца, первая среди Десяти и наместница Архитектора. С благословения раненого Всеотца она приняла на себя тяжкое бремя заботы о Псайдонии и борьбы с силами, стремящимися погрузить мир во мрак и хаос."
			aspect.worshippers = "Жрецы Пантеона Грензельхофта, дворяне, офицеры, крестьяне, земледельцы."
		else if(aspect.mechanical_patron == /datum/patron/divine/noc)
			aspect.worshippers = "Имперские маги, жрецы Пантеона, ученые, писцы, исследователи, мастера арканы."
		else if(aspect.mechanical_patron == /datum/patron/divine/undivided)
			aspect.desc = "Десять, единые в служении воле Всеотца. Церковь Одиннадцати признает божественность всех наместников Архитектора и позволяет почитать Пантеон целиком, не отрекаясь от Творца."
			aspect.worshippers = "Жрецы Пантеона Грензельхофта, рыцари Клятвы, миряне Церкви Одиннадцати."
			aspect.confess_lines = list("КЛЯНУСЬ ПРЕД ЛИКОМ ОДИННАДЦАТИ!", "ВО СЛАВУ ВСЕОТЦА И ДЕСЯТИ!", "ДЕСЯТЬ ХРАНЯТ ТВОРЕНИЕ АРХИТЕКТОРА!")

/proc/get_regional_patron(patron_type, origin_type)
	if(!patron_type || !origin_type)
		return null
	if(origin_type == /datum/virtue/origin/gronn && patron_type == /datum/patron/inhumen/zizo)
		return GLOB.preference_patrons[/datum/patron/inhumen/zizo/gronn_wolf]
	for(var/path in GLOB.preference_patrons)
		var/datum/patron/candidate = GLOB.preference_patrons[path]
		if(candidate.mechanical_patron != patron_type)
			continue
		var/datum/faith/faith = GLOB.preference_faiths[candidate.associated_faith]
		if(faith && (origin_type in faith.required_origins))
			return candidate
	return null

/datum/preferences
	var/datum/patron/regional_patron

/datum/preferences/proc/get_display_patron()
	RETURN_TYPE(/datum/patron)
	return regional_patron || selected_patron

/datum/preferences/proc/set_selected_patron(datum/patron/picked)
	if(!picked)
		picked = GLOB.patronlist[default_patron]
	regional_patron = picked?.mechanical_patron ? picked : null
	selected_patron = regional_patron ? GLOB.patronlist[regional_patron.mechanical_patron] : picked

/datum/preferences/proc/can_select_patron(datum/patron/picked)
	if(!picked?.name || !picked.preference_accessible)
		return FALSE
	if(picked.mechanical_patron)
		var/datum/faith/faith = GLOB.preference_faiths[picked.associated_faith]
		return faith && (virtue_origin?.type in faith.required_origins)
	return !get_regional_patron(picked.type, virtue_origin?.type)

/datum/preferences/proc/get_available_patron_types()
	var/list/available = list()
	for(var/path in GLOB.preference_patrons)
		if(can_select_patron(GLOB.preference_patrons[path]))
			available += path
	return available

/datum/preferences/proc/validate_regional_patron(mob/user)
	if(!selected_patron)
		return FALSE
	if(regional_patron?.mechanical_patron == selected_patron.type && can_select_patron(regional_patron))
		return FALSE
	var/datum/patron/replacement = get_regional_patron(selected_patron.type, virtue_origin?.type)
	if(regional_patron == replacement)
		return FALSE
	regional_patron = replacement
	if(user)
		to_chat(user, span_notice("Имя покровителя изменено в соответствии с происхождением: [get_display_patron()?.name]."))
	return TRUE

/mob/living
	var/datum/patron/regional_patron
	var/patron_culture

/mob/living/proc/get_patron_aspect(patron_type)
	if(!patron_type)
		patron_type = ispath(patron) ? patron : patron?.type
	if(!patron_type)
		return null
	if(regional_patron?.mechanical_patron == patron_type)
		return regional_patron
	return get_regional_patron(patron_type, patron_culture) || GLOB.patronlist[patron_type]

/mob/living/proc/get_display_patron()
	RETURN_TYPE(/datum/patron)
	return get_patron_aspect() || patron

/mob/living/proc/get_gronn_amulet()
	var/datum/patron/display = get_display_patron()
	return display?.regional_amulet

/mob/living/proc/uses_original_miracle_names()
	if(job)
		var/datum/job/current_job = SSjob.GetJob(job)
		if(current_job?.department_flag == CHURCHMEN)
			return TRUE
	if(mind?.assigned_role && mind.assigned_role != job)
		var/datum/job/assigned_job = SSjob.GetJob(mind.assigned_role)
		if(assigned_job?.department_flag == CHURCHMEN)
			return TRUE
	return FALSE

/mob/proc/regionalize_miracle_invocation(message)
	if(!istext(message) || !length(message))
		return message
	var/mob/living/caster = src
	if(!istype(caster) || !caster.patron_culture || caster.uses_original_miracle_names())
		return message

	var/static/list/patrons_by_name = list()
	if(!length(patrons_by_name))
		for(var/patron_type in ALL_DIVINE_PATRONS + ALL_INHUMEN_PATRONS + list(/datum/patron/old_god))
			var/datum/patron/canonical = GLOB.patronlist[patron_type]
			if(!canonical?.name)
				continue
			patrons_by_name[lowertext(canonical.name)] = canonical
			if(canonical.translated_name)
				patrons_by_name[lowertext(canonical.translated_name)] = canonical

	var/static/regex/word_pattern = regex(@"[A-Za-zА-Яа-яЁё0-9_]+")
	var/scan_position = 1
	var/copied_until = 1
	var/result = ""
	while(scan_position <= length(message))
		var/match_start = word_pattern.Find(message, scan_position)
		if(!match_start)
			break
		var/word = word_pattern.match
		scan_position = match_start + length(word)
		var/word_lower = lowertext(word)
		var/datum/patron/canonical = patrons_by_name[word_lower]
		if(!canonical)
			continue
		var/datum/patron/aspect = caster.get_patron_aspect(canonical.type)
		if(!aspect || aspect.mechanical_patron != canonical.type)
			continue
		var/russian = canonical.translated_name && word_lower == lowertext(canonical.translated_name)
		var/replacement = russian ? aspect.translated_name : aspect.name
		if(!replacement)
			continue
		if(russian && caster.patron_culture == /datum/virtue/origin/gronn)
			var/comma = findtext(replacement, ",")
			if(comma)
				replacement = copytext(replacement, 1, comma)
		if(word == uppertext(word))
			replacement = uppertext(replacement)
		else if(word == word_lower)
			replacement = lowertext(replacement)
		if(replacement == word)
			continue
		result += copytext(message, copied_until, match_start) + replacement
		copied_until = scan_position
	return copied_until == 1 ? message : result + copytext(message, copied_until)
