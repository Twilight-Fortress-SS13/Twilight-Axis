/* Twilight Axis Localisation */
GLOBAL_LIST_INIT(zone_translations, list(
		BODY_ZONE_HEAD = "голову",
		BODY_ZONE_CHEST = "туловище",
		BODY_ZONE_R_ARM = "правую руку",
		BODY_ZONE_L_ARM = "левую руку",
		BODY_ZONE_R_LEG = "правую ногу",
		BODY_ZONE_L_LEG = "левую ногу",
		BODY_ZONE_PRECISE_R_INHAND = "правую ладонь",
		BODY_ZONE_PRECISE_L_INHAND = "левую ладонь",
		BODY_ZONE_PRECISE_R_FOOT = "правую ступню",
		BODY_ZONE_PRECISE_L_FOOT = "левую ступню",
		BODY_ZONE_PRECISE_SKULL = "череп",
		BODY_ZONE_PRECISE_EARS = "уши",
		BODY_ZONE_PRECISE_R_EYE = "правый глаз",
		BODY_ZONE_PRECISE_L_EYE = "левый глаз",
		BODY_ZONE_PRECISE_NOSE = "нос",
		BODY_ZONE_PRECISE_MOUTH = "рот",
		BODY_ZONE_PRECISE_NECK = "шею",
		BODY_ZONE_PRECISE_STOMACH = "живот",
		BODY_ZONE_PRECISE_GROIN = "пах"
	))

/datum/emote/living/blush
	key_third_person = "краснеет"
	message = "краснеет."
	emote_type = EMOTE_VISIBLE

/mob/living/carbon/human/verb/emote_blush()
	set name = "Краснеть"
	set category = "Emotes"

	emote("blush", intentional = TRUE)

/datum/emote/living/pray
	key_third_person = "молится"
	message = "произносит молитву."

/datum/emote/living/meditate
	key_third_person = "медитирует"
	message = "медитирует."

/datum/emote/living/bow
	key_third_person = "кланяется"
	message = "кланяется."
	message_param = "кланяется %t."

/datum/emote/living/burp
	key_third_person = "рыгает"
	message = "рыгает."
	message_muffled = "издает приглушенный звук."

/datum/emote/living/choke
	key_third_person = "задыхается"
	message = "задыхается!"

/datum/emote/living/cross
	key_third_person = "скрещивает руки"
	message = "скрещивает руки."

/datum/emote/living/collapse
	key_third_person = "теряет сознание"
	message = "теряет сознание."

/datum/emote/living/whisper
	key_third_person = "шепчет"
	message = "шепчет."
	message_mime = "что-то шепчет."

/datum/emote/living/cough
	key_third_person = "кашляет"
	message = "кашляет."

/datum/emote/living/clearthroat
	key_third_person = "прочищает горло"
	message = "прочищает горло."
	message_muffled = "издает приглушенный звук."

/datum/emote/living/dance
	key_third_person = "танцует"
	message = "танцует."

/datum/emote/living/drool
	key_third_person = "пускает слюни"
	message = "пускает слюни."

/datum/emote/living/faint
	key_third_person = "валится с ног"
	message = "валится с ног."

/datum/emote/living/frown
	key_third_person = "хмурится"
	message = "хмурится."

/datum/emote/living/gag
	key_third_person = "давится"
	message = "давится."

/datum/emote/living/gasp
	key_third_person = "ахает"
	message = "ахает!"
	message_muffled = "приглушённо ахает."

/datum/emote/living/breathgasp
	key_third_person = "ловит ртом воздух"
	message = "ловит ртом воздух!"

/datum/emote/living/giggle
	key_third_person = "хихикает"
	message = "хихикает."

/datum/emote/living/chuckle
	key_third_person = "усмехается"
	message = "усмехается."

/datum/emote/living/glare
	key_third_person = "сверлит взглядом"
	message = "сверлит взглядом."
	message_param = "сверлит взглядом %t."

/datum/emote/living/grin
	key_third_person = "ухмыляется"
	message = "ухмыляется."

/datum/emote/living/groan
	key_third_person = "тяжело вздыхает"
	message = "тяжело вздыхает."
	message_muffled = "издает приглушенный вздох."

/datum/emote/living/grimace
	key_third_person = "морщится"
	message = "морщится."

/datum/emote/living/jump
	key_third_person = "прыгает"
	message = "прыгает!"

/datum/emote/living/leap
	key_third_person = "скачет"
	message = "скачет!"

/datum/emote/living/kiss
	key_third_person = "целует"

/datum/emote/living/lick
	key_third_person = "облизывает"
	message = "облизывается."
	message_param = "облизывает %t."

/datum/emote/living/spit
	key_third_person = "плюет"
	message = "плюет на землю."
	message_param = "плюет в %t."

/datum/emote/living/spit/run_emote(mob/user, params, type_override, intentional)
	message_param = initial(message_param) 
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.mouth)
			if(H.mouth.spitoutmouth)
				H.visible_message(span_warning("[H] выплевывает [H.mouth]."))
				H.dropItemToGround(H.mouth, silent = FALSE)
			return
	..()

/datum/emote/living/hug
	key_third_person = "обнимает"
	message_param = "обнимает %t."

/datum/emote/living/slap
	key_third_person = "шлепает"
	message_param = "отвешивает пощечину %t."

/datum/emote/living/slap/run_emote(mob/user, params, type_override, intentional)
	message_param = initial(message_param)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.zone_selected == BODY_ZONE_PRECISE_GROIN)
			message_param = "шлепает %t по заднице."
		else if(H.zone_selected == BODY_ZONE_PRECISE_SKULL)
			message_param = "отвешивает подзатыльник %t."
		else if(H.zone_selected == BODY_ZONE_PRECISE_L_HAND || H.zone_selected == BODY_ZONE_PRECISE_R_HAND)
			message_param = "шлепает по руке %t."
		else if(H.zone_selected == BODY_ZONE_CHEST)
			message_param = "шлепает %t по груди."
	..()

/datum/emote/living/pinch
	message_param = "щиплет %t."

/datum/emote/living/pinch/run_emote(mob/user, params, type_override, intentional)
	message_param = initial(message_param)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.zone_selected == BODY_ZONE_HEAD)
			message_param = "щиплет %t за щеку."
		else if(H.zone_selected == BODY_ZONE_PRECISE_L_HAND || H.zone_selected == BODY_ZONE_PRECISE_R_HAND)
			message_param = "щиплет %t за руку."
		else if(H.zone_selected == BODY_ZONE_CHEST)
			message_param = "щиплет %t за грудь."
		else
			var/ru_zone_selected = GLOB.zone_translations[user.zone_selected]
			message_param = "щиплет %t за [ru_zone_selected]."
	..()

/datum/emote/living/laugh
	key_third_person = "смеется"
	message = "смеется."
	message_mime = "беззвучно смеется!"
	message_muffled = "приглушенно смеется."

/datum/emote/living/look
	key_third_person = "смотрит"
	message = "смотрит."
	message_param = "разглядывает %t."

/mob/living/carbon/human/verb/emote_look()
	set name = "Смотреть"
	set category = "Emotes"

	emote("look", intentional = TRUE)

/datum/emote/living/nod
	key_third_person = "кивает"
	message = "кивает."
	message_param = "кивает %t."

/datum/emote/living/point
	key_third_person = "указывает"
	message = "указывает."
	message_param = "указывает на %t."

/datum/emote/living/pout
	key_third_person = "дуется"
	message = "дуется."

/mob/living/carbon/human/verb/emote_pout()
	set name = "Дуться"
	set category = "Emotes"

	emote("pout", intentional = TRUE)

/datum/emote/living/scream
	key_third_person = "кричит"
	message = "кричит!"
	message_mime = "делает вид, что кричит!"
	message_muffled = "издает сдавленный звук в попытке закричать."

/datum/emote/living/scream/painscream
	message = "кричит от боли!"

/datum/emote/living/scream/strain
	message = "перенапрягается!"

/datum/emote/living/scream/agony
	message = "кричит в агонии!"

/datum/emote/living/haltyell
	message = "требует остановиться!"

/datum/emote/living/rage
	message = "кричит в ярости!"

/datum/emote/living/attnwhistle
	message = "привлекает внимание свистом!"
	message_muffled = "издает приглушенный звук."

/datum/emote/living/wwhistle
	key_third_person = "присвистывает!"
	message = "одобрительно присвистывает!"
	message_muffled = "издает приглушенный звук."

/datum/emote/living/iwhistle
	key_third_person = "присвистывает."
	message = "изумлённо присвистывает."
	message_muffled = "издает приглушенный звук."

/datum/emote/living/scowl
	key_third_person = "смотрит исподлобья"
	message = "смотрит исподлобья."

/mob/living/carbon/human/verb/emote_scowl()
	set name = "Смотреть исподлобья"
	set category = "Emotes"

	emote("scowl", intentional = TRUE)

/datum/emote/living/shakehead
	key_third_person = "качает головой"
	message = "качает головой."

/datum/emote/living/shake
	key_third_person = "мотает головой"
	message = "мотает головой."

/datum/emote/living/shiver
	key_third_person = "дрожит"
	message = "дрожит."

/datum/emote/living/sigh
	key_third_person = "вздыхает"
	message = "вздыхает."
	message_muffled = "приглушенно вздыхает."

/datum/emote/living/whistle
	key_third_person = "насвистывает"
	message = "насвистывает."
	message_muffled = "издает приглушенный звук."

/datum/emote/living/hmm
	key_third_person = "хмыкает"
	message = "хмыкает."
	message_muffled = "приглушенно хмыкает."

/datum/emote/living/huh
	key_third_person = "хмыкает?"
	message_muffled = "издает приглушенный звук."

/datum/emote/living/hum
	key_third_person = "напевает"
	message = "напевает."
	message_muffled = "приглушенно напевает."

/datum/emote/living/smile
	key_third_person = "улыбается"
	message = "улыбается."

/datum/emote/living/sneeze
	key_third_person = "чихает"
	message = "чихает."
	message_muffled = "приглушенно чихает."

/datum/emote/living/hmph
	key_third_person = "хмыкает!"
	message = "хмыкает!"
	message_muffled = "приглушенно хмыкает."

/mob/living/carbon/human/verb/emote_hmph()
	set name = "Хмыкнуть!"
	set category = "Emotes.Noises"

	emote("hmph", intentional = TRUE)

/datum/emote/living/shh
	key_third_person = "шикает"
	message = "шикает."
	message_muffled = "приглушенно шикает."

/datum/emote/living/smug
	key_third_person = "самодовольно ухмыляется"
	message = "самодовольно ухмыляется."

/mob/living/carbon/human/verb/emote_smug()
	set name = "Самодовольно ухмыляться"
	set category = "Emotes"

	emote("smug", intentional = TRUE)

/datum/emote/living/sniff
	key_third_person = "нюхает"
	message = "нюхает."

/mob/living/carbon/human/verb/emote_sniff()
	set name = "Нюхать"
	set category = "Emotes"

	emote("sniff", intentional = TRUE)

/datum/emote/living/snore
	key_third_person = "храпит"
	message = "храпит."
	message_mime = "сопит."

/datum/emote/living/stare
	key_third_person = "пристально смотрит"
	message = "пристально смотрит."
	message_param = "пристально смотрит на %t."

/mob/living/carbon/human/verb/emote_stare()
	set name = "Пристально смотреть"
	set category = "Emotes"

	emote("stare", intentional = TRUE)

/datum/emote/living/strech
	key_third_person = "потягивается"
	message = "потягивается."

/mob/living/carbon/human/verb/emote_strech()
	set name = "Потягиваться"
	set category = "Emotes"

	emote("stretch", intentional = TRUE)

/datum/emote/living/sway
	key_third_person = "шатается"
	message = "шатается."

/mob/living/carbon/human/verb/emote_sway()
	set name = "Шататься"
	set category = "Emotes"

	emote("sway", intentional = TRUE)

/datum/emote/living/tremble
	key_third_person = "дрожит"
	message = "дрожит от страха!"

/mob/living/carbon/human/verb/emote_tremble()
	set name = "Дрожать от страха"
	set category = "Emotes"

	emote("tremble", intentional = TRUE)

/datum/emote/living/twitch
	key_third_person = "дергается"
	message = "судорожно подергивается."

/datum/emote/living/twitch_s
	message = "дергается."

/datum/emote/living/warcry
	key_third_person = "издает боевой клич!"
	message = "выкрикивает вдохновляющий боевой клич!"
	message_muffled = "издает приглушенный крик."

/datum/emote/living/wave
	key_third_person = "машет"
	message = "машет."

/datum/emote/living/whimper
	key_third_person = "хнычет"
	message = "хнычет."
	message_mime = "страдальчески кривится."
	message_muffled = "приглушённо хнычет."

/datum/emote/living/wsmile
	key_third_person = "слабо улыбается"
	message = "слабо улыбается."

/mob/living/carbon/human/verb/emote_wsmile()
	set name = "Слабо улыбнуться"
	set category = "Emotes"

	emote("wsmile", intentional = TRUE)

/datum/emote/living/yawn
	key_third_person = "зевает"
	message = "зевает."
	message_muffled = "приглушенно зевает."

/datum/emote/living/squint
	key_third_person = "прищуривается"
	message = "прищуривается."

/datum/emote/living/snap
	key_third_person = "щёлкает пальцами"
	message = "щёлкает пальцами!"

/datum/emote/living/blink
	key_third_person = "моргает."
	message = "моргает."

/datum/emote/living/stomp
	key_third_person = "топает"
	message = "топает!"

/datum/emote/living/snap2
	key_third_person = "дважды щёлкает пальцами"
	message = "дважды щёлкает пальцами!"

/datum/emote/living/snap3
	key_third_person = "трижды щёлкает пальцами"
	message = "трижды щёлкает пальцами!"

/datum/emote/living/fsalute
	key_third_person = "превозносит свою веру"
	message = "превозносит свою веру."

/datum/emote/living/ffsalute
	key_third_person = "превозносит свою веру"
	message = "превозносит свою веру."

/mob/living/carbon/human/verb/emote_pale()
	set name = "Побледнеть"
	set category = "Emotes"

	emote("pale", intentional = TRUE)

/mob/living/carbon/human/verb/emote_raise()
	set name = "Поднять руку"
	set category = "Emotes"

	emote("raise", intentional = TRUE)

/mob/living/carbon/human/verb/emote_salute()
	set name = "Салютовать"
	set category = "Emotes"

	emote("salute", intentional = TRUE)

/mob/living/carbon/human/verb/emote_shrug()
	set name = "Пожать плечами"
	set category = "Emotes"

	emote("shrug", intentional = TRUE)

/datum/emote/living/softmoan
	key = "softmoan"
	key_third_person = "мягко стонет"
	message = "мягко стонет."
	message_muffled = "приглушенно стонет."
	emote_type = EMOTE_AUDIBLE
	show_runechat = TRUE

/mob/living/carbon/human/verb/emote_softmoan()
	set name = "Мягко стонать"
	set category = "Emotes.Noises"

	emote("softmoan", intentional = TRUE)

/mob/living/carbon/human/verb/emote_moan()
	set name = "Стонать"
	set category = "Emotes.Noises"

	emote("moan", intentional = TRUE)

/datum/emote/living/cpurr
	key = "cpurr"
	key_third_person = "мурчит!"
	message = "мурчит!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "издает приглушенный звук!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_cpurr()
	set name = TA_EMOTE_NAME_EMOTE_CPURR
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("cpurr", intentional = TRUE, animal = TRUE)

/datum/emote/living/lmeow
	key = "lmeow"
	key_third_person = "громко мяукает!"
	message = "громко мяукает!"
	emote_type = EMOTE_AUDIBLE | EMOTE_VISIBLE
	message_muffled = "издает приглушенный звук!"
	vary = TRUE
	show_runechat = FALSE
	is_animal = TRUE

/mob/living/carbon/human/proc/emote_lmeow()
	set name = TA_EMOTE_NAME_EMOTE_LMEOW
	set category = "Emotes.Wildtongue"
	var/obj/item/organ/tongue/tongue = getorganslot(ORGAN_SLOT_TONGUE)
	if(!istype(tongue, /obj/item/organ/tongue/wild_tongue) && !istype(tongue, /obj/item/organ/tongue/lizard))
		to_chat(src, span_warning("Your tongue doesn't do that"))
		return
	emote("lmeow", intentional = TRUE, animal = TRUE)

/datum/emote/living/pat
	key = "pat"
	key_third_person = "гладит по голове"
	message = ""
	message_param = "гладит по голове %t."
	emote_type = EMOTE_VISIBLE
	restraint_check = TRUE

/mob/living/carbon/human/verb/emote_pat()
	set name = "Гладить"
	set category = "Emotes"

	emote("pat", intentional = TRUE, targetted = TRUE)

/datum/emote/living/pat/adjacentaction(mob/user, mob/target)
	. = ..()
	if(!user || !target)
		return
	if(ishuman(target))
		playsound(target.loc, 'sound/vo/hug.ogg', 100, FALSE, -1)

/datum/emote/living/vomit
	message = "блюёт!"

/datum/emote/living/cough
	message_muffled = "приглушённо кашляет."

/datum/emote/living/deathgasp
	message = "испускает последний вздох."
	message_simple = "обмякает."

/datum/emote/living/giggle
	message_mime = "беззвучно хихикает!"
	message_muffled = "приглушённо хихикает."

/datum/emote/living/chuckle
	message_muffled = "приглушённо усмехается."

/datum/emote/living/attack
	message_muffled = "приглушённо стонет."

/datum/emote/living/scream/superagony
	message = "кричит в невыносимой агонии!"

/datum/emote/living/pleased
	message = "издаёт довольный звук."
	message_muffled = "издаёт приглушённый звук."

/datum/emote/living/sulk
	message = "уныло поникает."

/datum/emote/beep
	message = "пищит."
	message_param = "пищит в сторону %t."

#define SOCIAL_GLYPHS 'modular_twilight_axis/icons/mob/social_emotes/expressions.dmi'
#define SOCIAL_GLYPH_TIME (1.4 SECONDS)
#define SOCIAL_MOTION_TAG "social_gesture"

/mob/living/carbon/human/proc/social_hands_available()
	if(HAS_TRAIT(src, TRAIT_HANDS_BLOCKED) || HAS_TRAIT(src, TRAIT_RESTRAINED))
		return 0
	var/free = 0
	for(var/i in 1 to length(held_items))
		if(!held_items[i] && has_hand_for_held_index(i))
			free++
	return free

/mob/living/carbon/human/proc/can_show_social_gesture()
	return !stat && !rogue_sneaking && m_intent != MOVE_INTENT_SNEAK

/mob/living/carbon/human/proc/can_start_social_emote()
	return !stat && !incapacitated() && !HAS_TRAIT(src, TRAIT_EMOTEMUTE) && !(client?.prefs?.muted & MUTE_IC) && !GLOB.say_disabled

/mob/living/carbon/human/proc/social_head_offset(base_y = 32)
	var/list/offset_list
	if(is_bulky_offset())
		offset_list = get_offset_features()[OFFSET_HEAD]
	else
		offset_list = get_offset_features()[OFFSET_HEAD_F]
	var/ox = offset_list ? offset_list[1] : 0
	var/oy = (offset_list ? offset_list[2] : 0) + base_y
	return list(ox, oy)

/datum/emote/living/social
	mob_type_allowed_typecache = /mob/living/carbon/human
	show_runechat = TRUE
	snd_vol = 55
	mute_time = SOCIAL_GLYPH_TIME
	var/free_hands = 0
	var/standing = FALSE
	var/vocal = FALSE
	var/voice_key
	var/pose = FALSE

/datum/emote/living/social/proc/blocked_reason(mob/living/carbon/human/performer)
	if(vocal && !performer.can_speak())
		return "Сейчас я не могу издать звук."
	if(standing && (!(performer.mobility_flags & MOBILITY_STAND) || performer.buckled || performer.get_num_legs() < 2))
		return "Для этого нужно стоять на ногах."
	if(free_hands && performer.social_hands_available() < free_hands)
		return free_hands == 2 ? "Мне нужны две свободные руки." : "Мне нужна свободная рука."
	if(key == "salutecup")
		if(!istype(performer.get_active_held_item(), /obj/item/reagent_containers/glass/cup))
			return "Для тоста нужна кружка или кубок в активной руке."

/datum/emote/living/social/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	if(!..() || !ishuman(user))
		return FALSE
	var/mob/living/carbon/human/performer = user
	if(!performer.can_start_social_emote())
		return FALSE
	var/reason = blocked_reason(performer)
	if(reason)
		if(intentional)
			to_chat(performer, span_warning(reason))
		return FALSE
	return TRUE

/datum/emote/living/social/get_sound(mob/living/user)
	if(vocal && !user.can_speak())
		return null
	if(voice_key)
		for(var/datum/emote/source as anything in GLOB.emote_list[voice_key])
			if(source.key == voice_key)
				return source.get_sound(user)
	return sound

/datum/emote/living/social/select_message_type(mob/user, intentional)
	if(key == "salutecup")
		var/obj/item/held = user.get_active_held_item()
		if(held)
			return "поднимает [held] в тосте."
	return ..()

/datum/emote/living/social/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/performer = user
	var/datum/status_effect/social_pose/current = performer.has_status_effect(/datum/status_effect/social_pose)
	if(current && current.gesture == src)
		qdel(current)
		return TRUE
	if(!..(user, null, type_override, intentional, FALSE))
		return FALSE
	performer.remove_status_effect(/datum/status_effect/social_pose)
	if(!performer.can_show_social_gesture())
		return TRUE
	if(pose)
		performer.apply_status_effect(/datum/status_effect/social_pose, null, src)
		to_chat(performer, span_notice("Подвигайтесь или повторите жест, чтобы остановиться."))
	else if(icon_exists(SOCIAL_GLYPHS, key))
		performer.social_glyph(key)
	performer.social_motion(key)
	return TRUE

/mob/living/carbon/human/proc/social_glyph(symbol, duration = SOCIAL_GLYPH_TIME)
	if(!can_show_social_gesture())
		return
	var/list/off = social_head_offset(32)
	var/atom/movable/flick_visual/marker = play_overhead_indicator_flick(SOCIAL_GLYPHS, "", duration, ABOVE_ALL_MOB_LAYER, y_offset = off[2], x_offset = off[1])
	if(marker)
		marker.vis_flags = VIS_INHERIT_ID | VIS_INHERIT_PLANE
		flick(symbol, marker)

/mob/living/carbon/human/var/tmp/social_turning = FALSE

/mob/living/carbon/human/proc/can_turn_slowly()
	return isturf(loc) && (mobility_flags & MOBILITY_STAND) && (mobility_flags & MOBILITY_MOVE) && !cmode && !pulledby && canface() && can_show_social_gesture()

/mob/living/carbon/human/proc/social_slow_turn()
	if(social_turning || !can_turn_slowly())
		return
	social_turning = TRUE
	var/halfway = turn(dir, 90)
	var/destination = turn(dir, 180)
	var/atom/origin = loc
	var/last_step = last_move_time
	var/was_online = !!client
	sleep(0.5 SECONDS)
	for(var/phase in 1 to 4)
		if(QDELETED(src) || loc != origin || last_move_time != last_step || (was_online && !client) || !can_turn_slowly())
			break
		var/next_dir = phase <= 2 ? halfway : destination
		if(phase % 2)
			var/side = next_dir == WEST || dir == EAST ? -1 : 1
			social_motion("pivot", side)
		else
			setDir(next_dir)
		sleep(1.1 SECONDS)
	if(!QDELETED(src))
		social_turning = FALSE

/mob/living/carbon/human/proc/social_look_around()
	var/atom/origin = loc
	var/facing = dir
	var/expected = facing
	var/list/delays = list(1, 3, 1, 4)
	var/list/directions = list(turn(facing, 90), facing, turn(facing, -90), facing)
	for(var/i in 1 to length(directions))
		sleep(delays[i])
		if(QDELETED(src) || loc != origin || dir != expected || cmode || pulledby || !canface() || !can_show_social_gesture() || !(mobility_flags & MOBILITY_STAND))
			return
		expected = directions[i]
		setDir(expected)

/mob/living/carbon/human/proc/social_motion(gesture_key, side)
	if(!can_show_social_gesture())
		return
	if(!(mobility_flags & MOBILITY_STAND) || buckled || !(mobility_flags & MOBILITY_MOVE))
		return
	if(gesture_key == "slowturn")
		INVOKE_ASYNC(src, PROC_REF(social_slow_turn))
		return
	if(gesture_key == "doubletake" && !cmode && !pulledby)
		INVOKE_ASYNC(src, PROC_REF(social_look_around))

	var/static/list/motions = list(
		"tilt" = list(list(3, -1, 0, -3), list(3, -3, 0, -12), list(4, -3, 0, -12), list(3, 0, 0, 0)),
		"ponder" = list(list(5, 1, 0, 3), list(5, 2, -1, 7), list(9, 2, -1, 7), list(4, 1, 0, 4), list(5, 0, 0, 0)),
		"rubhands" = list(list(3, 1, 0, 3), list(2, 1, -1, 4), list(2, 1, 0, 3), list(2, 1, -1, 4), list(4, 0, 0, 0)),
		"foottap" = list(list(2, 1, 0, 3), list(1, 1, 1, 3), list(2, 1, 0, 3), list(1, 1, 1, 3), list(2, 1, 0, 3), list(1, 1, 1, 3), list(3, 0, 0, 0)),
		"sideeye" = list(list(2, -1, 0, -3), list(2, -2, 0, -6, 0.93, 1), list(5, -2, 0, -6, 0.93, 1), list(3, 0, 0, 0)),
		"dustoff" = list(list(3, 1, 0, 4), list(2, -1, -1, -4), list(3, 1, 0, 3), list(2, -1, -1, -3), list(3, 0, 0, 0)),
		"scratchhead" = list(list(4, -2, 0, -7), list(2, -1, 0, -4), list(2, -2, 0, -7), list(2, -1, 0, -4), list(3, 0, 0, 0)),
		"handheart" = list(list(3, 0, 0, 0, 1, 1.03), list(3, 1, -1, 5, 1, 0.95), list(3, 1, -1, 5, 1, 0.95), list(4, 0, 0, 0)),
		"beg" = list(list(5, 1, -1, 4, 1, 0.94), list(4, 2, -2, 8, 1, 0.88), list(9, 2, -2, 8, 1, 0.88), list(3, 2, -1, 6, 1, 0.93), list(7, 0, 0, 0)),
		"flinch" = list(list(1, -3, 1, -11), list(2, -4, -1, -14, 1, 0.93), list(2, -2, 0, -7), list(2, 1, 0, 2), list(4, 0, 0, 0)),
		"hideface" = list(list(3, 0, -1, 0, 1, 0.96), list(3, 2, -1, 8, 1, 0.94), list(4, 2, -1, 8, 1, 0.94), list(3, 0, 0, 0)),
		"tsk" = list(list(1, 1, 0, 4), list(2, -1, 0, -4), list(3, 0, 0, 0)),
		"snicker" = list(list(2, 1, 0, 4), list(2, 1, -1, 5, 1, 0.96), list(1, 1, 0, 3), list(2, 1, -1, 6, 1, 0.95), list(2, 1, 0, 5), list(4, 0, 0, 0)),
		"doubletake" = list(list(1, 0, 0, 0, 0.82, 1), list(1, 2, 0, 7), list(2, 2, 0, 6), list(1, 0, 0, 0, 0.8, 1), list(1, -2, 0, -8), list(3, -2, 0, -6), list(1, 0, 0, 0, 0.85, 1), list(2, 0, 0, 0)),
		"flex" = list(list(3, 0, -1, 0, 1, 0.96), list(3, 0, 1, 0, 1.06, 1.04), list(4, 0, 1, 0, 1.06, 1.04), list(3, 0, 0, 0)),
		"crackneck" = list(list(3, -2, 0, -9), list(1, -3, 0, -13), list(2, 0, -1, 0, 1, 0.94), list(3, 2, 0, 9), list(1, 3, 0, 13), list(3, 0, 0, 0)),
		"surrender" = list(list(4, -1, 0, -3), list(5, -1, 1, -4, 1, 1.05), list(9, -1, 1, -4, 1, 1.05), list(4, -1, 0, -3), list(6, 0, 0, 0)),
		"fingerwag" = list(list(3, 1, 0, 3), list(3, 0, 0, 0), list(3, 1, 0, 3), list(4, 0, 0, 0)),
		"money" = list(list(4, 1, 0, 4), list(4, 1, 0, 4), list(5, 0, 0, 0)),
		"blowkiss" = list(list(3, -1, 0, -3), list(3, 2, 0, 7), list(3, 2, 0, 7), list(4, 0, 0, 0)),
		"salutecup" = list(list(3, -1, 0, -4), list(3, -1, 1, -5, 1, 1.04), list(4, -1, 1, -5, 1, 1.04), list(3, 0, 0, 0)),
		"slowblink" = list(list(4, 0, -1, 0, 1, 0.96), list(4, 0, -1, 0, 1, 0.96), list(4, 0, 0, 0)),
		"crossfingers" = list(list(4, 0, -1, 0, 1, 0.96), list(4, 0, -1, 0, 1, 0.96), list(4, 0, 0, 0)),
		"dramatic" = list(list(2, 1, 0, 3), list(4, -3, 0, -13), list(3, -3, 0, -13), list(4, 0, 0, 0)),
		"pant" = list(list(3, 1, -1, 4, 1, 0.93), list(3, 0, 0, 1), list(3, 1, -1, 4, 1, 0.93), list(3, 0, 0, 0)),
		"iwhistle" = list(list(3, 1, 1, 3, 1, 1.03), list(3, 1, 1, 3, 1, 1.03), list(4, 0, 0, 0)),
		"wwhistle" = list(list(3, 2, 0, 6), list(3, 2, 0, 6), list(4, 0, 0, 0)),
		"pat" = list(list(3, 2, 0, 7), list(2, 2, -1, 8), list(2, 2, 0, 7), list(2, 2, -1, 8), list(4, 0, 0, 0)),
		"highfive" = list(list(2, -1, -1, -3, 1, 0.96), list(3, 4, 2, 7), list(1, 4, 2, 7), list(3, 1, -1, 3, 1, 0.96), list(4, 0, 0, 0)),
		"fistbump" = list(list(3, -1, 0, -3), list(2, 4, 0, 9), list(2, 4, 0, 9), list(3, 1, 0, 3), list(3, 0, 0, 0)),
		"slaphands" = list(list(3, 1, 0, 4), list(2, 3, -1, 8), list(3, 1, 0, 3), list(2, 3, -1, 8), list(3, 1, 0, 3), list(2, 3, -1, 8), list(4, 0, 0, 0)),
		"thumbwar" = list(list(3, 1, 0, 4), list(3, 2, -1, 7), list(3, 1, 0, 3), list(3, 2, -1, 7), list(3, 1, 0, 3), list(4, 0, 0, 0)),
		"armwrestle" = list(list(3, 2, 0, 6), list(3, 4, -1, 12), list(4, 1, 0, 3), list(4, 3, -1, 11), list(4, 0, 0, 0)),
		"winner" = list(list(2, 0, -1, 0, 1.03, 0.95), list(3, 0, 3, 0, 1, 1.04), list(2, 0, 1, 0), list(3, 0, 0, 0)),
		"pivot" = list(list(4, -1, 0, -3), list(4, 0, -1, 0, 0.92, 0.96), list(3, 1, 0, 3, 0.76, 1), list(3, 2, 0, 5, 0.85, 1), list(4, 2, 0, 6, 0.96, 1), list(4, 0, 0, 0)),
	)
	var/list/frames = motions[gesture_key]
	if(!frames)
		return
	if(!side)
		side = (dir & WEST) ? -1 : 1
	var/rest_x = pixel_x
	var/rest_y = pixel_y
	var/matrix/rest = matrix(transform)
	for(var/i in 1 to length(frames))
		var/list/frame = frames[i]
		var/matrix/pose = matrix(rest)
		if(length(frame) == 6)
			pose.Scale(frame[5], frame[6])
		if(frame[4])
			pose.Turn(side * frame[4])
		var/shift = rest_x + side * frame[2]
		var/rise = rest_y + frame[3]
		if(i == 1)
			animate(src, transform = pose, pixel_x = shift, pixel_y = rise, time = frame[1], easing = SINE_EASING, tag = SOCIAL_MOTION_TAG)
		else
			animate(transform = pose, pixel_x = shift, pixel_y = rise, time = frame[1], easing = SINE_EASING)

/datum/status_effect/social_pose
	id = "social_pose"
	alert_type = null
	tick_interval = 0.5 SECONDS
	on_remove_on_mob_delete = TRUE
	var/datum/emote/living/social/gesture
	var/next_motion

/datum/status_effect/social_pose/on_creation(mob/living/new_owner, duration_override, datum/emote/living/social/chosen)
	gesture = chosen
	return ..()

/datum/status_effect/social_pose/on_apply()
	if(!..() || !ishuman(owner) || !gesture?.pose)
		return FALSE
	next_motion = world.time + 4 SECONDS
	RegisterSignal(owner, list(COMSIG_MOB_LOGOUT), PROC_REF(end_pose))
	return TRUE

/datum/status_effect/social_pose/proc/end_pose()
	SIGNAL_HANDLER
	qdel(src)

/datum/status_effect/social_pose/tick()
	var/mob/living/carbon/human/performer = owner
	if(!performer || performer.stat || !(performer.mobility_flags & MOBILITY_STAND) || !performer.can_show_social_gesture() || !gesture?.can_run_emote(performer))
		qdel(src)
		return
	if(world.time >= next_motion)
		next_motion = world.time + 4 SECONDS
		performer.social_motion(gesture.key)

/datum/status_effect/social_pose/on_remove()
	UnregisterSignal(owner, list(COMSIG_MOB_LOGOUT))
	gesture = null
	return ..()

#undef SOCIAL_GLYPHS
#undef SOCIAL_GLYPH_TIME
#undef SOCIAL_MOTION_TAG

#define EMOTE_VISUAL_ICON 'modular_twilight_axis/icons/mob/social_emotes/emote_visuals.dmi'

/mob/living/carbon/human/proc/show_visual_emote_overlay(visual_state, duration = 5 SECONDS, draw_color = null, draw_alpha = 255)
	if(!visual_state || stat)
		return
	var/list/off = social_head_offset(0)
	var/mutable_appearance/overlay = mutable_appearance(EMOTE_VISUAL_ICON, visual_state, ABOVE_MOB_LAYER)
	overlay.pixel_x += off[1]
	overlay.pixel_y += off[2]
	overlay.color = draw_color
	overlay.alpha = draw_alpha
	overlay.appearance_flags = RESET_COLOR
	var/atom/movable/flick_visual/marker = flick_overlay_view(overlay, duration)
	if(marker)
		marker.vis_flags = VIS_INHERIT_ID | VIS_INHERIT_PLANE

/datum/emote/living/carbon/human/glasses
	key = "glasses"
	key_third_person = "поправляет очки"
	message = "поправляет очки."
	emote_type = EMOTE_VISIBLE

/datum/emote/living/carbon/human/glasses/can_run_emote(mob/user, status_check = TRUE, intentional = FALSE)
	var/mob/living/carbon/human/H = user
	if(!istype(H) || !istype(H.wear_mask, /obj/item/clothing/mask/rogue/spectacles))
		return FALSE
	return ..()

/datum/emote/living/carbon/human/glasses/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/H = user
		H.show_visual_emote_overlay("glasses", 2.5 SECONDS)

/mob/living/carbon/human/verb/emote_glasses()
	set name = "Поправить очки"
	set category = "Emotes.Анимированные"
	emote("glasses", intentional = TRUE)

/datum/emote/living/tongue
	key = "tongue"
	key_third_person = "показывает язык"
	message = "показывает язык."
	emote_type = EMOTE_VISIBLE

/datum/emote/living/tongue/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/H = user
		H.show_visual_emote_overlay("tongue", 5.2 SECONDS, "#ff6ea0", 255)

/mob/living/carbon/human/verb/emote_tongue()
	set name = "Показать язык"
	set category = "Emotes.Анимированные"
	emote("tongue", intentional = TRUE)

/datum/emote/living/blush/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/H = user
		H.show_visual_emote_overlay("blush", 5.2 SECONDS, "#DE5D83", 200)

/datum/emote/living/carbon/human/cry/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/H = user
		H.show_visual_emote_overlay("tears", 12.8 SECONDS, "#008B8B", 255)

/datum/emote/living/sigh/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/H = user
		H.show_visual_emote_overlay("sigh", 2.5 SECONDS)

#undef EMOTE_VISUAL_ICON

/datum/emote/living/social/tilt
	key = "tilt"
	key_third_person = "склоняет голову"
	message = "склоняет голову набок."

/mob/living/carbon/human/verb/emote_tilt()
	set name = "Склонить голову"
	set category = "Emotes.Анимированные"
	emote("tilt", intentional = TRUE)

/datum/emote/living/social/ponder
	key = "ponder"
	key_third_person = "размышляет"
	message = "задумчиво потирает подбородок."
	free_hands = 1
	pose = TRUE

/mob/living/carbon/human/verb/emote_ponder()
	set name = "Задуматься"
	set category = "Emotes.Анимированные"
	emote("ponder", intentional = TRUE)

/datum/emote/living/social/rubhands
	key = "rubhands"
	key_third_person = "потирает руки"
	message = "потирает руки в предвкушении."
	free_hands = 2
	sound = 'sound/foley/cloth_wipe (1).ogg'

/mob/living/carbon/human/verb/emote_rubhands()
	set name = "Потереть руки"
	set category = "Emotes.Анимированные"
	emote("rubhands", intentional = TRUE)

/datum/emote/living/social/foottap
	key = "foottap"
	key_third_person = "притоптывает"
	message = "нетерпеливо притоптывает ногой."
	standing = TRUE
	sound = 'modular_twilight_axis/sound/foley/footsteps/heelsteps/wood1.ogg'

/mob/living/carbon/human/verb/emote_foottap()
	set name = "Притоптывать ногой"
	set category = "Emotes.Анимированные"
	emote("foottap", intentional = TRUE)

/datum/emote/living/social/sideeye
	key = "sideeye"
	key_third_person = "косится"
	message = "бросает подозрительный взгляд в сторону."

/mob/living/carbon/human/verb/emote_sideeye()
	set name = "Покоситься"
	set category = "Emotes.Анимированные"
	emote("sideeye", intentional = TRUE)

/datum/emote/living/social/dustoff
	key = "dustoff"
	key_third_person = "отряхивается"
	message = "стряхивает пыль с одежды."
	free_hands = 1
	sound = 'sound/foley/cloth_wipe (3).ogg'

/mob/living/carbon/human/verb/emote_dustoff()
	set name = "Отряхнуться"
	set category = "Emotes.Анимированные"
	emote("dustoff", intentional = TRUE)

/datum/emote/living/social/scratchhead
	key = "scratchhead"
	key_third_person = "чешет затылок"
	message = "озадаченно чешет затылок."
	free_hands = 1

/mob/living/carbon/human/verb/emote_scratchhead()
	set name = "Почесать затылок"
	set category = "Emotes.Анимированные"
	emote("scratchhead", intentional = TRUE)

/datum/emote/living/social/handheart
	key = "handheart"
	key_third_person = "прикладывает руку к сердцу"
	message = "торжественно прикладывает руку к сердцу."
	free_hands = 1

/mob/living/carbon/human/verb/emote_handheart()
	set name = "Рука на сердце"
	set category = "Emotes.Анимированные"
	emote("handheart", intentional = TRUE)

/datum/emote/living/social/beg
	key = "beg"
	key_third_person = "умоляет"
	message = "протягивает обе руки в мольбе."
	free_hands = 2
	pose = TRUE

/mob/living/carbon/human/verb/emote_beg()
	set name = "Умолять"
	set category = "Emotes.Анимированные"
	emote("beg", intentional = TRUE)

/datum/emote/living/social/flinch
	key = "flinch"
	key_third_person = "вздрагивает"
	message = "резко вздрагивает и отшатывается."

/mob/living/carbon/human/verb/emote_flinch()
	set name = "Вздрогнуть"
	set category = "Emotes.Анимированные"
	emote("flinch", intentional = TRUE)

/datum/emote/living/social/hideface
	key = "hideface"
	key_third_person = "закрывает лицо"
	message = "прячет лицо в ладонях."
	free_hands = 2

/mob/living/carbon/human/verb/emote_hideface()
	set name = "Спрятать лицо"
	set category = "Emotes.Анимированные"
	emote("hideface", intentional = TRUE)

/datum/emote/living/social/tsk
	key = "tsk"
	key_third_person = "цокает языком"
	message = "неодобрительно цокает языком."
	emote_type = EMOTE_AUDIBLE
	vocal = TRUE
	sound = 'sound/misc/click.ogg'

/mob/living/carbon/human/verb/emote_tsk()
	set name = "Цокнуть языком"
	set category = "Emotes.Анимированные"
	emote("tsk", intentional = TRUE)

/datum/emote/living/social/snicker
	key = "snicker"
	key_third_person = "посмеивается"
	message = "сдержанно посмеивается, прикрыв рот рукой."
	free_hands = 1
	emote_type = EMOTE_AUDIBLE
	vocal = TRUE
	voice_key = "chuckle"

/mob/living/carbon/human/verb/emote_snicker()
	set name = "Посмеяться в кулак"
	set category = "Emotes.Анимированные"
	emote("snicker", intentional = TRUE)

/datum/emote/living/social/doubletake
	key = "doubletake"
	key_third_person = "оглядывается"
	message = "резко оглядывается сначала в одну сторону, затем в другую."
	standing = TRUE

/mob/living/carbon/human/verb/emote_doubletake()
	set name = "Оглянуться по сторонам"
	set category = "Emotes.Анимированные"
	emote("doubletake", intentional = TRUE)

/datum/emote/living/social/flex
	key = "flex"
	key_third_person = "напрягает мышцы"
	message = "играет мышцами."
	free_hands = 2

/mob/living/carbon/human/verb/emote_flex()
	set name = "Показать мышцы"
	set category = "Emotes.Анимированные"
	emote("flex", intentional = TRUE)

/datum/emote/living/social/crackneck
	key = "crackneck"
	key_third_person = "хрустит шеей"
	message = "разминает шею с отчётливым хрустом."
	emote_type = EMOTE_AUDIBLE
	sound = 'sound/vo/knuckles.ogg'

/mob/living/carbon/human/verb/emote_crackneck()
	set name = "Хрустнуть шеей"
	set category = "Emotes.Анимированные"
	emote("crackneck", intentional = TRUE)

/datum/emote/living/social/surrender
	key = "surrender"
	key_third_person = "поднимает руки"
	message = "поднимает обе руки ладонями вперёд."
	free_hands = 2

/mob/living/carbon/human/verb/emote_surrender()
	set name = "Поднять руки (сдаться)"
	set category = "Emotes.Анимированные"
	emote("surrender", intentional = TRUE)

/datum/emote/living/social/fingerwag
	key = "fingerwag"
	key_third_person = "грозит пальцем"
	message = "неодобрительно грозит пальцем."
	free_hands = 1

/mob/living/carbon/human/verb/emote_fingerwag()
	set name = "Погрозить пальцем"
	set category = "Emotes.Анимированные"
	emote("fingerwag", intentional = TRUE)

/datum/emote/living/social/money
	key = "money"
	key_third_person = "просит денег"
	message = "потирает большой палец о кончики пальцев, намекая на плату."
	free_hands = 1

/mob/living/carbon/human/verb/emote_money()
	set name = "Намекнуть на плату"
	set category = "Emotes.Анимированные"
	emote("money", intentional = TRUE)

/datum/emote/living/social/blowkiss
	key = "blowkiss"
	key_third_person = "шлёт воздушный поцелуй"
	message = "посылает воздушный поцелуй."
	free_hands = 1
	sound = 'sound/vo/kiss (1).ogg'

/mob/living/carbon/human/verb/emote_blowkiss()
	set name = "Воздушный поцелуй"
	set category = "Emotes.Анимированные"
	emote("blowkiss", intentional = TRUE)

/datum/emote/living/social/salutecup
	key = "salutecup"
	key_third_person = "поднимает кружку"
	message = "поднимает кружку в тосте."
	sound = 'sound/misc/clink_drink.ogg'

/mob/living/carbon/human/verb/emote_salutecup()
	set name = "Поднять тост"
	set category = "Emotes.Анимированные"
	emote("salutecup", intentional = TRUE)

/datum/emote/living/social/slowblink
	key = "slowblink"
	key_third_person = "медленно моргает"
	message = "очень медленно моргает."

/mob/living/carbon/human/verb/emote_slowblink()
	set name = "Медленно моргнуть"
	set category = "Emotes.Анимированные"
	emote("slowblink", intentional = TRUE)

/datum/emote/living/social/crossfingers
	key = "crossfingers"
	key_third_person = "скрещивает пальцы"
	message = "скрещивает пальцы на удачу."
	free_hands = 1

/mob/living/carbon/human/verb/emote_crossfingers()
	set name = "Скрестить пальцы"
	set category = "Emotes.Анимированные"
	emote("crossfingers", intentional = TRUE)

/datum/emote/living/social/dramatic
	key = "dramatic"
	key_third_person = "прижимает ладонь ко лбу"
	message = "театрально прижимает тыльную сторону ладони ко лбу."
	free_hands = 1

/mob/living/carbon/human/verb/emote_dramatic()
	set name = "Драматичный жест"
	set category = "Emotes.Анимированные"
	emote("dramatic", intentional = TRUE)

/datum/emote/living/social/pant
	key = "pant"
	key_third_person = "тяжело дышит"
	message = "тяжело дышит, пытаясь отдышаться."
	vocal = TRUE
	emote_type = EMOTE_AUDIBLE
	voice_key = "fatigue"

/mob/living/carbon/human/verb/emote_pant()
	set name = "Тяжело дышать"
	set category = "Emotes.Анимированные"
	emote("pant", intentional = TRUE)

/datum/emote/living/social/slowturn
	key = "slowturn"
	key_third_person = "медленно оборачивается"
	message = "медленно оборачивается."
	standing = TRUE

/mob/living/carbon/human/verb/emote_slowturn()
	set name = "Медленно обернуться"
	set category = "Emotes.Анимированные"
	emote("slowturn", intentional = TRUE)

/datum/emote/living/pat/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/performer = user
		performer.social_motion("pat")

/datum/emote/living/iwhistle/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/performer = user
		performer.social_motion("iwhistle")

/datum/emote/living/wwhistle/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && ishuman(user))
		var/mob/living/carbon/human/performer = user
		performer.social_motion("wwhistle")

#define ROLEPLAY_EMOTE_ICON 'modular_twilight_axis/icons/mob/social_emotes/roleplay_emotes.dmi'
#define ROLEPLAY_EMOTE_VISUAL_DURATION (1.2 SECONDS)
#define ROLEPLAY_EMOTE_INDICATOR_HEIGHT 32
#define ROLEPLAY_EMOTE_MOTION_TAG "roleplay_emote"

/datum/emote/living/bow/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && intentional)
		play_roleplay_emote_visual(user)

/datum/emote/living/dance/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && intentional)
		play_roleplay_emote_visual(user)

/datum/emote/living/nod/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && intentional)
		play_roleplay_emote_visual(user)

/datum/emote/living/curtsy
	key = "curtsy"
	key_third_person = "делает реверанс"
	message = "делает реверанс."
	mob_type_allowed_typecache = /mob/living/carbon/human
	restraint_check = TRUE

/datum/emote/living/curtsy/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && intentional)
		play_roleplay_emote_visual(user)

/mob/living/carbon/human/verb/emote_curtsy()
	set name = "Сделать реверанс"
	set category = "Emotes.Анимированные"
	emote("curtsy", intentional = TRUE)

/datum/emote/living/wipebrow
	key = "wipebrow"
	key_third_person = "вытирает пот со лба"
	message = "вытирает пот со лба."
	mob_type_allowed_typecache = /mob/living/carbon/human

/datum/emote/living/wipebrow/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	. = ..()
	if(. && intentional)
		play_roleplay_emote_visual(user)

/mob/living/carbon/human/verb/emote_wipebrow()
	set name = "Вытереть лоб"
	set category = "Emotes.Анимированные"
	emote("wipebrow", intentional = TRUE)

/mob/living/carbon/human
	COOLDOWN_DECLARE(roleplay_emote_visual_cooldown)

/datum/emote/living/proc/play_roleplay_emote_visual(mob/user)
	if(QDELETED(user) || !ishuman(user))
		return
	var/mob/living/carbon/human/performer = user
	if(performer.stat != CONSCIOUS)
		return
	if(performer.rogue_sneaking || performer.m_intent == MOVE_INTENT_SNEAK)
		return
	if(!COOLDOWN_FINISHED(performer, roleplay_emote_visual_cooldown))
		return

	var/show_indicator = key == "nod" || key == "wipebrow"
	if(key == "wipebrow" && HAS_TRAIT(performer, TRAIT_HANDS_BLOCKED))
		return
	if(!show_indicator && (!(performer.mobility_flags & MOBILITY_STAND) || performer.buckled || !(performer.mobility_flags & MOBILITY_MOVE)))
		return
	COOLDOWN_START(performer, roleplay_emote_visual_cooldown, ROLEPLAY_EMOTE_VISUAL_DURATION)
	if(show_indicator)
		performer.show_roleplay_emote_indicator(key)
		return

	switch(key)
		if("bow")
			performer.animate_roleplay_bow()
		if("dance")
			performer.animate_roleplay_dance()
		if("curtsy")
			performer.animate_roleplay_curtsy()

/mob/living/carbon/human/proc/show_roleplay_emote_indicator(icon_state)
	var/list/off = social_head_offset(ROLEPLAY_EMOTE_INDICATOR_HEIGHT)
	var/atom/movable/flick_visual/indicator = play_overhead_indicator_flick(ROLEPLAY_EMOTE_ICON, "", ROLEPLAY_EMOTE_VISUAL_DURATION, ABOVE_ALL_MOB_LAYER, y_offset = off[2], x_offset = off[1])
	if(indicator)
		indicator.vis_flags = VIS_INHERIT_ID | VIS_INHERIT_PLANE
		flick(icon_state, indicator)

/mob/living/carbon/human/proc/animate_roleplay_bow()
	var/matrix/standing_transform = matrix(transform)
	var/matrix/bend = matrix(1, 0, 0, 0, 0.82, -2)
	if(dir & (EAST | WEST))
		bend = matrix()
		var/facing_east = dir & EAST
		bend.Turn(facing_east ? 18 : -18)
		bend.Translate(facing_east ? 3 : -3, -1)
	animate(src, transform = bend, time = 0.3 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE, tag = ROLEPLAY_EMOTE_MOTION_TAG)
	animate(transform = matrix(), time = 0.2 SECONDS, flags = ANIMATION_RELATIVE)
	animate(transform = standing_transform, time = 0.3 SECONDS, easing = SINE_EASING)

/mob/living/carbon/human/proc/animate_roleplay_dance()
	animate(src, pixel_x = -3, pixel_y = 2, time = 0.2 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE, tag = ROLEPLAY_EMOTE_MOTION_TAG)
	animate(pixel_y = -2, time = 0.1 SECONDS, flags = ANIMATION_RELATIVE)
	animate(pixel_x = 6, pixel_y = 2, time = 0.3 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE)
	animate(pixel_y = -2, time = 0.1 SECONDS, flags = ANIMATION_RELATIVE)
	animate(pixel_x = -3, time = 0.2 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE)

/mob/living/carbon/human/proc/animate_roleplay_curtsy()
	animate(src, pixel_y = -3, time = 0.3 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE, tag = ROLEPLAY_EMOTE_MOTION_TAG)
	animate(pixel_y = 0, time = 0.3 SECONDS, flags = ANIMATION_RELATIVE)
	animate(pixel_y = 3, time = 0.4 SECONDS, easing = SINE_EASING, flags = ANIMATION_RELATIVE)

#undef ROLEPLAY_EMOTE_MOTION_TAG
#undef ROLEPLAY_EMOTE_INDICATOR_HEIGHT
#undef ROLEPLAY_EMOTE_VISUAL_DURATION
#undef ROLEPLAY_EMOTE_ICON

/mob/living
	var/mutable_appearance/quest_marker

/datum/emote/living/quest
	key = "quest"
	key_third_person = "предлагает задание"
	message = "предлагает задание!"
	emote_type = EMOTE_AUDIBLE
	sound = 'modular_twilight_axis/sound/emotes/quest.ogg'

/datum/emote/living/quest/run_emote(mob/living/user, params, type_override, intentional, targetted)
	if(user.quest_marker)
		user.hide_quest_marker()
		to_chat(user, span_notice("Вы больше не предлагаете задание."))
		return TRUE
	. = ..()
	if(!.)
		return
	user.show_quest_marker()
	to_chat(user, span_notice("Над вами появился знак задания. Повторите эмоут, чтобы убрать его."))

/mob/living/proc/show_quest_marker()
	quest_marker = mutable_appearance('modular_twilight_axis/icons/mob/social_emotes/quest_marker.dmi', "quest", ABOVE_ALL_MOB_LAYER)
	quest_marker.appearance_flags = RESET_COLOR
	if(ishuman(src))
		var/mob/living/carbon/human/H = src
		var/list/off = H.social_head_offset(world.icon_size)
		quest_marker.pixel_x += off[1]
		quest_marker.pixel_y += off[2]
	else
		quest_marker.pixel_y = world.icon_size
	add_overlay(quest_marker)

/mob/living/proc/hide_quest_marker()
	cut_overlay(quest_marker)
	quest_marker = null

/mob/living/carbon/human/verb/emote_quest()
	set name = "Предложить задание"
	set category = "Emotes.Анимированные"
	emote("quest", intentional = TRUE)

#define EXERCISE_MOTION_TAG "social_exercise"
#define EXERCISE_REP_TIME (1.2 SECONDS)

/mob/living/carbon/human/proc/exercise_blocked_reason(exercise_key)
	if(buckled || pulledby || pulling || HAS_TRAIT(src, TRAIT_FLOORED) || HAS_TRAIT(src, TRAIT_RESTRAINED))
		return "Сейчас я не могу выполнять упражнения."
	if(get_num_legs() < 2)
		return "Для этого нужны обе ноги."
	if(exercise_key == "squat")
		if(!(mobility_flags & MOBILITY_STAND))
			return "Чтобы приседать, нужно встать."
	else
		if(mobility_flags & MOBILITY_STAND)
			return "Сначала нужно лечь на землю."

/mob/living/carbon/human/proc/animate_exercise(exercise_key)
	var/matrix/rest = matrix(transform)
	var/rest_height = pixel_y
	if(exercise_key == "squat")
		var/matrix/crouch = matrix(1, 0, 0, 0, 0.76, 0)
		animate(src, transform = crouch, pixel_y = -3, time = 4, easing = SINE_EASING, flags = ANIMATION_RELATIVE, tag = EXERCISE_MOTION_TAG)
		animate(pixel_y = 0, time = 2, flags = ANIMATION_RELATIVE)
		animate(transform = rest, pixel_y = rest_height, time = 4, easing = SINE_EASING)
		return
	var/angle = 38
	var/height = 5
	var/matrix/bend = matrix()
	bend.Turn((dir & WEST) ? -angle : angle)
	animate(src, transform = bend, pixel_y = height, time = 5, easing = SINE_EASING, flags = ANIMATION_RELATIVE, tag = EXERCISE_MOTION_TAG)
	animate(transform = rest, pixel_y = rest_height, time = 5, easing = SINE_EASING)

/mob/living/carbon/human/proc/do_exercise_emote(exercise_key, verb_text)
	var/reason = exercise_blocked_reason(exercise_key)
	if(reason)
		to_chat(src, span_warning(reason))
		return FALSE
	var/stam_cost = calculate_stamina_loss_per_pushup(FALSE)
	if(stamina + stam_cost >= max_stamina)
		to_chat(src, span_warning("Я слишком устал для этого."))
		return FALSE
	if(!do_after(src, EXERCISE_REP_TIME, src))
		return FALSE
	if(exercise_blocked_reason(exercise_key))
		return FALSE
	visible_message("<b>[src]</b> [verb_text]")
	animate_exercise(exercise_key)
	stamina_add(stam_cost)
	return TRUE

/datum/emote/living/social/squat
	key = "squat"
	key_third_person = "приседает"
	message = "приседает."
	standing = TRUE

/datum/emote/living/social/squat/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	return H.do_exercise_emote("squat", "приседает.")

/mob/living/carbon/human/verb/emote_squat()
	set name = "Присесть"
	set category = "Emotes.Анимированные"
	emote("squat", intentional = TRUE)

/mob/living/carbon/human/proc/can_do_situp()
	if(incapacitated())
		return FALSE
	if(!resting)
		to_chat(src, span_warning("Нужно лечь на пол, чтобы качать пресс."))
		return FALSE
	if(buckling)
		to_chat(src, span_warning("Нужно лечь на пол, чтобы качать пресс."))
		return FALSE
	var/list/missing_limbs = get_missing_limbs()
	if(length(missing_limbs))
		to_chat(src, span_warning("Нельзя качать пресс без конечностей."))
		return FALSE
	if(!isturf(loc))
		to_chat(src, span_warning("Здесь нельзя это сделать!"))
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/stop_situps()
	setDir(null)

/mob/living/carbon/human/proc/execute_situps()
	if(!can_do_situp())
		return FALSE
	setDir(EAST)
	visible_message(span_notice("[src] ложится на спину и начинает качать пресс."), span_notice("Ты начинаешь качать пресс."), span_notice("Слышен шорох."))
	var/situps_in_a_row = 0
	var/matrix/rest = matrix(transform)
	var/stamina_loss = calculate_stamina_loss_per_pushup(FALSE)
	while(stamina + stamina_loss < max_stamina)
		if(!can_do_situp())
			animate(src, transform = rest, pixel_y = 0, time = 0.2 SECONDS, easing = QUAD_EASING)
			stop_situps()
			return TRUE
		var/matrix/bend = matrix(rest)
		bend.Turn(-38)
		animate(src, transform = bend, pixel_y = 5, time = 0.8 SECONDS, easing = QUAD_EASING)
		if(!lying || !do_after(src, 0.6 SECONDS, needhand = FALSE, progress = FALSE))
			visible_message(span_notice("[src] прекращает качать пресс."), span_notice("Ты прекращаешь качать пресс."), span_notice("Слышен шорох."))
			animate(src, transform = rest, pixel_y = 0, time = 0.2 SECONDS, easing = QUAD_EASING)
			stop_situps()
			return TRUE
		animate(src, transform = rest, pixel_y = 0, time = 0.8 SECONDS, easing = QUAD_EASING)
		if(!lying || !do_after(src, 0.6 SECONDS, needhand = FALSE, progress = FALSE))
			visible_message(span_notice("[src] прекращает качать пресс."), span_notice("Ты прекращаешь качать пресс."), span_notice("Слышен шорох."))
			animate(src, transform = rest, pixel_y = 0, time = 0.2 SECONDS, easing = QUAD_EASING)
			stop_situps()
			return TRUE
		situps_in_a_row++
		var/number_words = numberToWords(situps_in_a_row)
		balloon_alert_to_viewers(number_words, number_words, 7, y_offset = -12)
		stamina_add(stamina_loss)
		if(situps_in_a_row % 10 == 0)
			var/obj/item/clothing/suit/roguetown/armor/manual/pushups/skin_armor
			if(istype(wear_shirt, /obj/item/clothing/suit/roguetown/armor/manual/pushups))
				skin_armor = wear_shirt
			else if(istype(wear_armor, /obj/item/clothing/suit/roguetown/armor/manual/pushups))
				skin_armor = wear_armor
			if(skin_armor)
				skin_armor.armour_regen()
	to_chat(src, span_warning("Ты обессиленно валишься на пол, не в силах продолжать."))
	stop_situps()
	return TRUE

/datum/emote/living/social/situp
	key = "situp"
	key_third_person = "качает пресс"
	message = "качает пресс."

/datum/emote/living/social/situp/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	return H.execute_situps()

/mob/living/carbon/human/verb/emote_situp()
	set name = "Качать пресс"
	set category = "Emotes.Анимированные"
	emote("situp", intentional = TRUE)

#undef EXERCISE_REP_TIME
#undef EXERCISE_MOTION_TAG

/mob/living/carbon/human/proc/pick_adjacent_social_partner(prompt_text)
	var/list/candidates = list()
	for(var/mob/living/carbon/human/H in orange(1, src))
		if(H != src && !H.stat && !H.rogue_sneaking && H.name != "Unknown")
			candidates += H
	if(!length(candidates))
		to_chat(src, span_warning("Рядом никого нет."))
		return null
	return tgui_input_list(src, prompt_text, "Выбор цели", candidates)

/datum/emote/living/social/highfive
	key = "highfive"
	key_third_person = "даёт пять"
	message = "поднимает ладонь для «дай пять»."
	free_hands = 1
	standing = TRUE

/datum/emote/living/social/highfive/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	var/mob/living/carbon/human/target = H.pick_adjacent_social_partner("Кому дать пять?")
	if(!target)
		return FALSE
	H.visible_message("<b>[H]</b> хлопает по ладони <b>[target]</b>!")
	H.social_motion("highfive")
	target.social_motion("highfive")
	return TRUE

/mob/living/carbon/human/verb/emote_highfive()
	set name = "Дать пять"
	set category = "Emotes.Анимированные"
	emote("highfive", intentional = TRUE)

/datum/emote/living/social/fistbump
	key = "fistbump"
	key_third_person = "стукает кулаком"
	message = "протягивает кулак."
	free_hands = 1
	standing = TRUE

/datum/emote/living/social/fistbump/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE)
	if(!ishuman(user))
		return FALSE
	var/mob/living/carbon/human/H = user
	var/mob/living/carbon/human/target = H.pick_adjacent_social_partner("С кем стукнуться кулаками?")
	if(!target)
		return FALSE
	H.visible_message("<b>[H]</b> стукается кулаком с <b>[target]</b>.")
	H.social_motion("fistbump")
	target.social_motion("fistbump")
	return TRUE

/mob/living/carbon/human/verb/emote_fistbump()
	set name = "Стукнуться кулаками"
	set category = "Emotes.Анимированные"
	emote("fistbump", intentional = TRUE)
