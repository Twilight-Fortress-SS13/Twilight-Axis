/obj/item/book/rogue/bibble
	name = "The Verses and Acts of the Ten"
	desc = "<font color='cfa446'>'ДЕСЯТЬ направляют нас сквозь тьму. ДЕСЯТЬ БОГОВ превыше всего.'</font> \
	</br>Священная книга Церкви Десяти, распространяемая Святыми Престолами по всей Гримории. Разделена на три Завета в хронологическом порядке. \
	</br>ЛЕВИТ - Первый Завет, повествующий о временах Становления и Первородной Эры. </br>ДЕКАНОМИКОН - Второй Завет, повествующий о Войне в Небесах, что сотрясла наш мир до основания. </br>НОВЫЙ РАССВЕТ - Третий Завет, повествующий о становлении Божественного Порядка и о Неделимом Пантеоне."
	icon_state = "bibble_0"
	base_icon_state = "bibble"
	title = "The Verses and Acts of the Ten"
	dat = "gott.json"
	possible_item_intents = list(
		/datum/intent/use,
		/datum/intent/bless,
	)

/obj/item/book/rogue/bibble/read(mob/user)
	if(!open)
		to_chat(user, span_info("Open me first."))
		return FALSE
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return
	if(!user.can_read(src))
		return
	if(in_range(user, src) || isobserver(user))
		user.changeNext_move(CLICK_CD_MELEE)
		var/list/choices = list("ЛЕВИТ", "ДЕКАНОМИКОН", "НОВЫЙ РАССВЕТ")
		var/section_choice = tgui_input_list(user, "Мудростью какого Завета я буду делиться?", "БОЖЕСТВЕННОЕ ПРОСВЕЩЕНИЕ", choices)
		var/chosentxt
		switch(section_choice)
			if("ЛЕВИТ")
				chosentxt = 'modular_twilight_axis/lore/strings/visage.txt'
			if("ДЕКАНОМИКОН")
				chosentxt = 'modular_twilight_axis/lore/strings/decanomicon.txt'
			if("НОВЫЙ РАССВЕТ")
				chosentxt = 'modular_twilight_axis/lore/strings/newdawn.txt'
			else
				return
		var/list/verses = world.file2list(chosentxt)
		var/m = tgui_input_list(user, "Какой стих я зачитаю?", "БОЖЕСТВЕННОЕ ПРОСВЕЩЕНИЕ", verses)
		if(m)
			user.say(m)
		else
			m = pick(verses)
			user.say(m)

/obj/item/book/rogue/bibble/psy
	desc = "<font color='3bb5d3'>'И Он плачет. Не за тебя, не за себя, но за всех нас.'</font> \
	</br>Том в кожаном переплете, содержащий учения Церкви Всеотца. Книга разделена на четыре Завета, отражающих верования наиболее крупных и значимых конфессий псайдонитской веры. \
	</br>ЗАВЕТ ПСАЙДОНА - учение Старой Веры, что вело праведных во времена до Архипредательства. \
	</br>ЖИТИЁ ПСАЙДОНА - сотворение Псайдонии такой, какой мы её знаем. \
	</br>ЗАВЕТ ОТАВИКА - истина новой эпохи, поведанная нам Великим Магистром Отаванским. \
	</br>ЗАВЕТ СУДЬБЫ - учение жителей Наледи, союзников в борьбе со злом, что захватило наш грешный мир."

/obj/item/book/rogue/bibble/psy/read(mob/living/carbon/human/user)
	if(!open)
		to_chat(user, span_info("Open it first."))
		return FALSE
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return
	if(!user.can_read(src))
		return
	if(in_range(user, src) || isobserver(user))
		user.changeNext_move(CLICK_CD_MELEE)
		if(sect)
			var/list/verses = world.file2list("modular_twilight_axis/lore/strings/psy[sect].txt")
			var/m = tgui_input_list(user, "Какой стих я зачитаю?", "БОЖЕСТВЕННОЕ ПРОСВЕЩЕНИЕ", verses)
			if(m)
				if(prob(1) && sect == "sect1")
					user.playsound_local(user, 'sound/misc/psydong.ogg', 100, FALSE)
					user.say("ПСАЙ 66:6... +_Всеотец_+ изрёк: «Я прощаю тебя, ибо люблю тебя как отец любит свою дочь». И кровь стекала по лезвию и из груди е- Откуда это здесь?!")
				else
					user.say(m)
			else
				m = pick(verses)
				if(prob(1) && sect == "sect1")
					user.playsound_local(user, 'sound/misc/psydong.ogg', 100, FALSE)
					user.say("ПСАЙ 66:6... +_Всеотец_+ изрёк: «Я прощаю тебя, ибо люблю тебя как отец любит свою дочь». И кровь стекала по лезвию и из груди е- Откуда это здесь?!")
				else
					user.say(m)

/obj/item/book/rogue/bibble/psy/MiddleClick(mob/user, params)
	var/sects = list("ЗАВЕТ ПСАЙДОНА", "ЖИТИЁ ПСАЙДОНА", "ЗАВЕТ ОТАВИКА", "ЗАВЕТ СУДЬБЫ")
	var/sect_choice = input(user, "Выберите Завет", "О ПСАЙДОНИИ") as anything in sects
	switch(sect_choice)
		if("ЗАВЕТ ПСАЙДОНА")
			sect = "sect1"
		if("ЖИТИЁ ПСАЙДОНА")
			sect = "sect2"
		if("ЗАВЕТ ОТАВИКА")
			sect = "sect3"
		if("ЗАВЕТ СУДЬБЫ")
			sect = "sect4"
	return

/obj/item/book/rogue/bibble/zizo
	name = "Lexicon of Her Truth"
	desc = "<font color='ff0000'>'Познавая Её учение, однажды мы пройдем по Её стопам.'</font> \
	</br>Том, запрещенный к прочтению Святым Престолом, содержащий пересказ смертной жизни и вознесения Зизо, Госпожи Тьмы - или, по крайней мере, ту версию оных, которой придерживаются культисты Спасения. Подозрительно пахнет засохшей кровью.</br>"
	icon_state = "zible_0"
	base_icon_state = "zible"
	title = "Lexicon of Her Truth"
	dat = "gott.json"

/obj/item/book/rogue/bibble/zizo/attack(mob/living/M, mob/user)
	return

/obj/item/book/rogue/bibble/zizo/MiddleClick(mob/user, params)
	return

/obj/item/book/rogue/bibble/zizo/get_mechanics_examine(mob/user)
	return

/obj/item/book/rogue/bibble/zizo/read(mob/living/carbon/human/user)
	if(!open)
		to_chat(user, span_info("Open it first."))
		return FALSE
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return
	if(!user.can_read(src))
		return
	if(in_range(user, src) || isobserver(user))
		user.changeNext_move(CLICK_CD_MELEE)
		var/list/verses = world.file2list("modular_twilight_axis/lore/strings/zizo.txt")
		var/m = tgui_input_list(user, "Какой стих я зачитаю?", "БОЖЕСТВЕННОЕ ПРОСВЕЩЕНИЕ", verses)
		if(m)
			user.say(m)
		else
			m = pick(verses)
			user.say(m)

/obj/item/book/rogue/bibble/baotha
	name = "Book of Revelry"
	desc = "<font color='b8326a'>'Потворствуй желаниям своим, ибо что есть жизнь без наслаждения?'</font> \
	</br>Том в переплёте из тёмно-винной кожи, украшенный серебряным тиснением виноградной лозы, обвивающей кубок. Книга, запрещённая к прочтению Святым Престолом, содержащая Песни, Плачи и Откровения Баоты, Госпожи Удовольствий. Её строки воспевают упоение страстью, сладость разбитого сердца и бесконечный пир излишеств, маня отверженных, скорбящих и верных отбросить стыд и предаться каждому чувству.</br>"
	icon = 'modular_twilight_axis/lore/icons/booksbaotha.dmi'
	icon_state = "baothabible_0"
	base_icon_state = "baothabible"
	title = "Book of Revelry"
	dat = "gott.json"

/obj/item/book/rogue/bibble/baotha/attack(mob/living/M, mob/user)
	return

/obj/item/book/rogue/bibble/baotha/MiddleClick(mob/user, params)
	return

/obj/item/book/rogue/bibble/baotha/get_mechanics_examine(mob/user)
	return

/obj/item/book/rogue/bibble/baotha/read(mob/living/carbon/human/user)
	if(!open)
		to_chat(user, span_info("Open it first."))
		return FALSE
	if(!user.client || !user.hud_used)
		return
	if(!user.hud_used.reads)
		return
	if(!user.can_read(src))
		return
	if(in_range(user, src) || isobserver(user))
		user.changeNext_move(CLICK_CD_MELEE)
		var/list/verses = world.file2list("modular_twilight_axis/lore/strings/baotha.txt")
		var/m = tgui_input_list(user, "Какой стих я зачитаю?", "БОЖЕСТВЕННОЕ ПРОСВЕЩЕНИЕ", verses)
		if(m)
			user.say(m)
		else
			m = pick(verses)
			user.say(m)
