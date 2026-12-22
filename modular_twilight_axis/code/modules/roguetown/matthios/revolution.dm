GLOBAL_VAR_INIT(matthios_revolution_min_population, 50)
GLOBAL_VAR_INIT(matthios_revolution_unlocked, FALSE)
#define MATTHIOS_REVOLUTION_DURATION (25 MINUTES)
#define MATTHIOS_REVOLUTION_MILITIA 8
#define MATTHIOS_REVOLUTION_SSD (15 MINUTES)

GLOBAL_LIST_EMPTY(matthios_revolution_tasks)
GLOBAL_LIST_EMPTY(matthios_revolution_gift_recipients)
GLOBAL_LIST_EMPTY(matthios_revolution_counted_windows)
GLOBAL_VAR_INIT(matthios_revolution_shop_until, 0)

/proc/matthios_revolution_discount()
	return world.time < GLOB.matthios_revolution_shop_until ? 5 : 0

/proc/matthios_revolution_population()
	return get_active_player_count(alive_check = TRUE, afk_check = TRUE, human_check = TRUE)

/proc/matthios_revolution_open(population = null)
	if(SSticker.current_state != GAME_STATE_PLAYING)
		return FALSE
	if(!GLOB.matthios_revolution_unlocked)
		if(isnull(population))
			population = matthios_revolution_population()
		if(population >= GLOB.matthios_revolution_min_population)
			GLOB.matthios_revolution_unlocked = TRUE
	return GLOB.matthios_revolution_unlocked

/proc/matthios_revolution_init()
	if(length(GLOB.matthios_revolution_tasks) || !matthios_revolution_open())
		return
	for(var/path in subtypesof(/datum/matthios_revolution_task))
		for(var/datum/matthios_revolution_task/R as anything in matthios_revolution_create_slots(path))
			GLOB.matthios_revolution_tasks[R.slot_id()] = R

/proc/matthios_revolution_create_slots(path)
	var/datum/matthios_revolution_task/first = new path
	var/list/slots = list()
	var/list/pillory_targets
	if(istype(first, /datum/matthios_revolution_task/pillory))
		first.prepare()
		pillory_targets = first.candidates.Copy()
	var/count = max(1, first.limit)
	for(var/i in 1 to count)
		var/datum/matthios_revolution_task/R = first
		if(i > 1)
			R = new path
		R.slot_index = i
		R.slot_count = count
		R.limit = 1
		if(!isnull(pillory_targets))
			R.candidates = i <= length(pillory_targets) ? list(pillory_targets[i]) : list()
		else if(i > 1 && !R.book_type)
			R.candidates = first.candidates.Copy()
		else
			R.prepare()
		slots += R
	return slots

/proc/matthios_revolution_active(datum/mind/M)
	if(!M)
		return
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		if(R.owner == M)
			return R

/proc/matthios_revolution_ui(mob/living/carbon/human/H)
	var/population = matthios_revolution_population()
	var/open = matthios_revolution_open(population)
	if(open)
		matthios_revolution_init()
	var/datum/matthios_revolution_task/active = matthios_revolution_active(H?.mind)
	if(!open && !active)
		return list("open" = FALSE, "minimum" = GLOB.matthios_revolution_min_population, "population" = population, "rows" = list(), "discount" = !!matthios_revolution_discount())
	var/list/rows = list()
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		var/mine = R.owner && R.owner == H?.mind
		if(!open && !mine)
			continue
		var/available = open && R.can_offer()
		rows += list(list(
			"key" = key,
			"kind" = R.key,
			"name" = R.display_name(),
			"desc" = R.task_description(),
			"site" = R.site_name(),
			"points" = R.points,
			"favor" = R.favor,
			"credit" = R.credit,
			"remaining" = R.remaining_count(),
			"exhausted" = R.is_exhausted(),
			"has_target" = !!available,
			"mine" = mine,
			"busy" = !!R.owner,
			"available" = open && !active && available,
			"progress" = R.progress,
			"planted" = !!R.banner,
		))
	return list("open" = open, "minimum" = GLOB.matthios_revolution_min_population, "population" = population, "rows" = rows, "discount" = world.time < GLOB.matthios_revolution_shop_until)

/datum/matthios_revolution_task
	var/key
	var/name
	var/description
	var/points
	var/favor
	var/credit
	var/limit = 1
	var/slot_index = 1
	var/slot_count = 1
	var/completed = 0
	var/one_use_started = FALSE
	var/list/area_types = list()
	var/target_type
	var/any_site = FALSE
	var/tool_type
	var/book_type
	var/list/candidates = list()
	var/datum/mind/owner
	var/atom/target
	var/area/destination_area
	var/obj/item/tool
	var/obj/item/book/rogue/book
	var/obj/structure/matthios_revolution_banner/banner
	var/list/recipients = list()
	var/progress = 0
	var/serial = 0
	var/ta_econ_accepted_at = null

/datum/matthios_revolution_task/proc/slot_id()
	return slot_count > 1 ? "[key]:[slot_index]" : key

/datum/matthios_revolution_task/proc/display_name()
	return slot_count > 1 ? "[name] ([slot_index]/[slot_count])" : name

/datum/matthios_revolution_task/proc/owner_ssd_expired(mob/living/carbon/human/H, now = world.time)
	return !QDELETED(H) && !H.client && H.last_logout_time && now - H.last_logout_time >= MATTHIOS_REVOLUTION_SSD

/datum/matthios_revolution_task/proc/area_allowed(area/A)
	if(!A)
		return FALSE
	for(var/area_type in area_types)
		if(istype(A, area_type))
			return TRUE
	return FALSE

/datum/matthios_revolution_task/proc/floor_allowed(turf/T)
	return istype(T, /turf/open/floor) && is_station_level(T.z) && !is_blocked_turf(T, TRUE)

/datum/matthios_revolution_task/proc/find_floor(area/A, randomize = FALSE)
	var/turf/chosen
	var/seen = 0
	var/list/occupied
	if(randomize && key == "banner")
		occupied = list()
		for(var/slot_key in GLOB.matthios_revolution_tasks)
			var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[slot_key]
			if(R != src && R.key == key && R.owner && R.target)
				occupied |= get_turf(R.target)
	for(var/turf/T in A)
		if(!floor_allowed(T))
			continue
		if(occupied && ((T in occupied) || (locate(/obj/structure/matthios_revolution_banner) in T)))
			continue
		if(!randomize)
			return T
		seen++
		if(rand(1, seen) == 1)
			chosen = T
	return chosen

/datum/matthios_revolution_task/proc/object_allowed(obj/O)
	if(QDELETED(O) || !istype(O, target_type) || !O.anchored || O.obj_destroyed || (O.resistance_flags & INDESTRUCTIBLE))
		return FALSE
	var/turf/T = get_turf(O)
	if(!T || !isturf(O.loc) || !is_station_level(T.z) || !area_allowed(get_area(T)))
		return FALSE
	if(istype(O, /obj/structure/pillory))
		var/obj/structure/pillory/P = O
		if(P.makeshift)
			return FALSE
	return TRUE

/datum/matthios_revolution_task/proc/task_description()
	return description

/datum/matthios_revolution_task/proc/remaining_count()
	return is_exhausted() ? 0 : max(0, limit - completed)

/datum/matthios_revolution_task/proc/is_exhausted()
	return one_use_started && !owner && completed < limit

/datum/matthios_revolution_task/proc/current_book_type()
	return book_type

/datum/matthios_revolution_task/proc/book_burn_area_allowed(area/A)
	return area_allowed(A)

/datum/matthios_revolution_task/proc/table_allowed(obj/structure/table/T)
	if(QDELETED(T) || !T.anchored || T.obj_destroyed || !istype(T.loc, /turf/open/floor))
		return FALSE
	var/turf/location = T.loc
	return is_station_level(location.z) && area_allowed(get_area(location))

/datum/matthios_revolution_task/proc/prepare()
	candidates.Cut()
	for(var/area/A as anything in GLOB.sortedAreas)
		if(!area_allowed(A))
			continue
		if(book_type)
			for(var/turf/T in A)
				for(var/obj/structure/table/B in T)
					if(table_allowed(B))
						candidates += WEAKREF(B)
			continue
		if(!target_type)
			if(find_floor(A))
				candidates += WEAKREF(A)
			continue
		for(var/turf/T in A)
			if(!is_station_level(T.z))
				continue
			for(var/obj/O in T)
				if(object_allowed(O))
					candidates += WEAKREF(O)

/datum/matthios_revolution_task/proc/candidate_valid(datum/weakref/candidate_ref)
	var/atom/A = candidate_ref.resolve()
	if(QDELETED(A))
		return FALSE
	if(istype(A, /area))
		var/area/target_area = A
		return area_allowed(target_area) && !!find_floor(target_area)
	if(book_type)
		var/obj/structure/table/T = A
		return istype(T) && table_allowed(T)
	if(isobj(A))
		var/obj/O = A
		return object_allowed(O)
	return FALSE

/datum/matthios_revolution_task/proc/can_offer()
	if(owner || !remaining_count() || is_exhausted())
		return FALSE
	if(!length(area_types))
		return TRUE
	for(var/datum/weakref/candidate_ref as anything in candidates)
		if(candidate_valid(candidate_ref))
			return TRUE
	return FALSE

/datum/matthios_revolution_task/proc/site_name()
	if(owner && destination_area)
		return destination_area.name
	return ""

/datum/matthios_revolution_task/proc/choose_target()
	var/list/options = candidates.Copy()
	while(length(options))
		var/datum/weakref/candidate_ref = pick_n_take(options)
		var/atom/A = candidate_ref.resolve()
		if(QDELETED(A))
			candidates -= candidate_ref
			continue
		if(istype(A, /area))
			var/area/target_area = A
			if(!area_allowed(target_area))
				continue
			var/turf/T = find_floor(target_area, TRUE)
			if(T)
				return T
		else if(book_type)
			var/obj/structure/table/B = A
			if(istype(B) && table_allowed(B))
				return B
		else if(isobj(A))
			var/obj/O = A
			if(object_allowed(O))
				return O

/datum/matthios_revolution_task/proc/accept(mob/living/carbon/human/H)
	if(!matthios_revolution_open() || !is_matthios_follower(H) || !H.mind || !H.client || H.stat || H.incapacitated() || matthios_revolution_active(H.mind) || !can_offer())
		return FALSE
	if(length(area_types) && !any_site)
		target = choose_target()
		if(!target)
			return FALSE
		destination_area = get_area(target)
	owner = H.mind
	serial++
	ta_econ_accepted_at = world.time
	ta_econ_record("revolution", key, list("accepted" = 1))
	if(book_type)
		var/path = current_book_type()
		book = new path(get_turf(target))
		book.matthios_book_assignment = WEAKREF(src)
		book.sellprice = 0
		if(key == "church" && slot_index == 1)
			book.name = "Book of Astrata's Orders"
			book.desc = "A volume of ecclesiastical ordinances."
		else if(key == "church")
			book.name = "Book of Otavan Doctrine"
		target = book
	if(tool_type)
		tool = new tool_type(H.drop_location())
		if(istype(tool, /obj/item/matthios_revolution_tool))
			var/obj/item/matthios_revolution_tool/R = tool
			R.assignment = src
			R.assignment_serial = serial
		H.put_in_hands(tool)
	addtimer(CALLBACK(src, PROC_REF(expire), serial), MATTHIOS_REVOLUTION_DURATION)
	addtimer(CALLBACK(src, PROC_REF(check_active), serial), 15 SECONDS)
	to_chat(H, span_notice("Поручение принято: [name].[destination_area ? " Место: [destination_area.name]." : ""]"))
	var/turf/log_location = get_turf(target ? target : H)
	log_admin("[key_name(H)] accepted Matthios assignment [key] at [AREACOORD(log_location)].")
	return TRUE

/datum/matthios_revolution_task/proc/valid_user(mob/living/carbon/human/H)
	return SSticker.current_state == GAME_STATE_PLAYING && !QDELETED(H) && H.mind && H.mind == owner && H.client && !H.stat && !H.incapacitated() && is_matthios_follower(H)

/datum/matthios_revolution_task/proc/valid_site(turf/T)
	return T && get_area(T) == destination_area && floor_allowed(T)

/datum/matthios_revolution_task/proc/expire(expected)
	if(owner && serial == expected && !banner)
		close("expired")

/datum/matthios_revolution_task/proc/check_active(expected)
	if(!owner || serial != expected)
		return
	var/mob/living/carbon/human/H = owner.current
	if(!istype(H) || QDELETED(H) || H.stat == DEAD || !is_matthios_follower(H))
		close("owner no longer eligible")
		return
	if(owner_ssd_expired(H))
		close("owner disconnected for 15 minutes")
		return
	if((length(area_types) && !any_site && QDELETED(target)) || (tool_type && !book_type && !banner && QDELETED(tool)))
		close("assignment item or target destroyed")
		return
	if(banner && banner.has_missing_guards())
		close("an undefeated militia guard disappeared")
		return
	if(target_type && !any_site)
		var/obj/O = target
		if(!object_allowed(O) || get_area(O) != destination_area)
			close("target no longer eligible")
			return
	addtimer(CALLBACK(src, PROC_REF(check_active), expected), 15 SECONDS)

/datum/matthios_revolution_task/proc/close(reason)
	var/datum/mind/M = owner
	if(M && !isnull(ta_econ_accepted_at))
		ta_econ_record("revolution", key, list("closed" = 1, "completed" = (reason == "completed" ? 1 : 0), "abandoned" = (reason == "abandoned" ? 1 : 0), "failed" = (reason != "completed" && reason != "abandoned" ? 1 : 0), "duration_seconds" = round(max(0, world.time - ta_econ_accepted_at) / 10, 0.1)))
		ta_econ_record("revolution_close_reasons", "[key]:[reason]", list("count" = 1))
	ta_econ_accepted_at = null
	owner = null
	serial++
	progress = 0
	recipients.Cut()
	target = null
	destination_area = null
	var/obj/structure/matthios_revolution_banner/old_banner = banner
	banner = null
	if(reason == "completed" && !QDELETED(tool) && istype(tool, /obj/item/flint))
		tool = null
	else
		QDEL_NULL(tool)
	QDEL_NULL(book)
	if(!QDELETED(old_banner))
		old_banner.assignment = null
		old_banner.retire_guards()
	if(book_type && reason == "completed" && completed < limit)
		prepare()
	if(M?.current && reason != "completed")
		to_chat(M.current, span_notice("Поручение «[name]» прекращено."))
	log_game("MATTHIOS REVOLUTION: [key] closed: [reason].")

/datum/matthios_revolution_task/proc/complete(mob/living/carbon/human/H, turf/T, allow_absent = FALSE)
	if(!owner || completed >= limit || SSticker.current_state != GAME_STATE_PLAYING || QDELETED(H) || H.stat == DEAD || H.mind != owner || !is_matthios_follower(H))
		return FALSE
	if(owner_ssd_expired(H))
		close("owner disconnected for 15 minutes")
		return FALSE
	if(!allow_absent && !valid_user(H))
		return FALSE
	completed++
	GLOB.matthios_points += points
	GLOB.matthios_favor += favor
	owner.matthios_credit += credit
	ta_econ_record("revolution", key, list("points_awarded" = points, "favor_awarded" = favor, "credit_awarded" = credit))
	ta_econ_record("brotherhood", "revolution", list("count" = 1, "points_earned" = points, "favor_earned" = favor))
	ta_econ_record("idol_credit", "revolution", list("in" = credit))
	to_chat(H, span_notice("Поручение «[name]» выполнено! Братство: +[points] очков, +[favor] благосклонности. На личный счет: [credit] маммон."))
	log_admin("[key_name(H)] completed Matthios assignment [key] at [AREACOORD(T)]: [points] points, [favor] favor, [credit] mammon.")
	message_admins("[ADMIN_LOOKUPFLW(H)] completed Matthios assignment [key] at [ADMIN_VERBOSEJMP(T)].")
	close("completed")
	return TRUE

/datum/matthios_revolution_task/statue
	key = "statue"
	name = "Падение идола"
	description = "Разрушьте указанную статую Астраты внутри церкви."
	points = 1100
	favor = 1100
	credit = 800
	area_types = list(/area/rogue/indoors/town/church)
	target_type = /obj/structure/fluff/statue/astrata

/datum/matthios_revolution_task/otava
	key = "otava"
	name = "Позор Отавы"
	description = "Разбросайте шесть выданных порций нечистот на территории инквизиции."
	points = 150
	favor = 150
	credit = 113
	area_types = list(/area/rogue/indoors/inq)
	var/obj/item/storage/belt/rogue/pouch/revolution_filth/poo_bag
	var/list/poo_items = list()

/datum/matthios_revolution_task/otava/area_allowed(area/A)
	return ..() && !istype(A, /area/rogue/indoors/inq/import)

/datum/matthios_revolution_task/otava/site_name()
	return owner ? "Территория инквизиции" : ""

/datum/matthios_revolution_task/otava/accept(mob/living/carbon/human/H)
	if(!..())
		return FALSE
	poo_bag = new(H.drop_location())
	for(var/i in 1 to 6)
		var/obj/item/natural/poo/P = new(H.drop_location())
		P.bundletype = null
		P.AddComponent(/datum/component/matthios_nightsoil_stench)
		poo_items += WEAKREF(P)
		if(!SEND_SIGNAL(poo_bag, COMSIG_TRY_STORAGE_INSERT, P, null, TRUE, TRUE) || P.loc != poo_bag)
			close("failed to fill the assignment pouch")
			return FALSE
	H.put_in_hands(poo_bag)
	addtimer(CALLBACK(src, PROC_REF(check_poo), serial), 2 SECONDS)
	return TRUE

/datum/matthios_revolution_task/otava/proc/scattered_portions()
	var/list/portions = list()
	for(var/datum/weakref/item_ref as anything in poo_items)
		var/obj/item/natural/poo/P = item_ref.resolve()
		if(QDELETED(P) || !istype(P.loc, /turf/open/floor) || P.throwing)
			continue
		var/turf/T = P.loc
		if(is_station_level(T.z) && area_allowed(get_area(T)))
			portions |= P
	return portions

/datum/matthios_revolution_task/otava/proc/check_poo(expected)
	if(!owner || serial != expected)
		return
	for(var/datum/weakref/item_ref as anything in poo_items)
		var/obj/item/natural/poo/P = item_ref.resolve()
		if(QDELETED(P))
			close("issued nightsoil destroyed")
			return
	var/list/portions = scattered_portions()
	progress = length(portions)
	var/mob/living/carbon/human/H = owner.current
	if(progress >= 6 && istype(H))
		if(complete(H, get_turf(portions[1]), TRUE))
			return
	addtimer(CALLBACK(src, PROC_REF(check_poo), expected), 2 SECONDS)

/datum/matthios_revolution_task/otava/close(reason)
	for(var/datum/weakref/item_ref as anything in poo_items)
		var/obj/item/natural/poo/P = item_ref.resolve()
		if(QDELETED(P))
			continue
		if(reason == "completed")
			P.bundletype = initial(P.bundletype)
		else
			qdel(P)
	poo_items.Cut()
	if(!QDELETED(poo_bag))
		if(reason == "completed")
			poo_bag = null
		else
			poo_bag.emptyStorage()
			QDEL_NULL(poo_bag)
	return ..()

/datum/component/matthios_nightsoil_stench
	var/last_buzz = -6 SECONDS
	var/next_mood_tick = 0

/datum/component/matthios_nightsoil_stench/Initialize()
	if(!istype(parent, /obj/item/natural/poo))
		return COMPONENT_INCOMPATIBLE
	START_PROCESSING(SSobj, src)

/datum/component/matthios_nightsoil_stench/Destroy()
	STOP_PROCESSING(SSobj, src)
	return ..()

/datum/component/matthios_nightsoil_stench/proc/is_exposed()
	var/obj/item/natural/poo/P = parent
	return !QDELETED(P) && istype(P.loc, /turf/open) && !P.throwing

/datum/component/matthios_nightsoil_stench/process()
	if(!is_exposed())
		return
	var/obj/item/natural/poo/P = parent
	if(world.time >= next_mood_tick)
		next_mood_tick = world.time + 4 SECONDS
		for(var/mob/living/carbon/human/H in view(2, P))
			if(H.client && H.stat != DEAD && !HAS_TRAIT(H, TRAIT_NOBREATH))
				H.add_stress(/datum/stressevent/matthios_nightsoil_stench)
	if(world.time < last_buzz + 6 SECONDS)
		return

	for(var/obj/item/natural/poo/other in view(2, P))
		if(other == P)
			continue
		var/datum/component/matthios_nightsoil_stench/nearby = other.GetComponent(/datum/component/matthios_nightsoil_stench)
		if(nearby && nearby.is_exposed() && world.time < nearby.last_buzz + 6 SECONDS)
			return
	last_buzz = world.time
	playsound(P, 'sound/misc/fliesloop.ogg', 30, FALSE, extrarange = -4, ignore_walls = FALSE)

/datum/stressevent/matthios_nightsoil_stench
	timer = 15 SECONDS
	stressadd = 2
	max_stacks = 1
	desc = span_warning("Здесь отвратительно воняет нечистотами.")

/obj/item/storage/belt/rogue/pouch/revolution_filth
	component_type = /datum/component/storage/concrete/roguetown/coin_pouch/revolution_filth

/datum/component/storage/concrete/roguetown/coin_pouch/revolution_filth
	screen_max_rows = 6

/datum/matthios_revolution_task/rune
	key = "rune"
	name = "Знак свободы"
	description = "Начертите руну Маттиоса на полу указанного района города."
	points = 150
	favor = 150
	credit = 100
	area_types = list(/area/rogue/outdoors/exposed/town, /area/rogue/outdoors/town)
	tool_type = /obj/item/matthios_revolution_tool/rune

/datum/matthios_revolution_task/banner
	key = "banner"
	name = "Знамя революции"
	description = "Установите знамя в указанной лесной области и уничтожьте восемь прибывших ополченцев. Компас поможет найти оставшихся."
	points = 500
	favor = 500
	credit = 350
	limit = 3
	var/placements = 0
	area_types = list(/area/rogue/outdoors/woods, /area/rogue/outdoors/beach/forest, /area/rogue/outdoors/woodsrat/north, /area/rogue/outdoors/woodsrat/south)
	tool_type = /obj/item/matthios_revolution_tool/banner

/datum/matthios_revolution_task/banner/remaining_count()
	return max(0, limit - placements + !!banner)

/datum/matthios_revolution_task/banner/is_exhausted()
	return !owner && placements >= limit && completed < limit

/datum/matthios_revolution_task/gifts
	key = "gifts"
	name = "Дары свободы"
	description = "Угостите амброзией двух разных персонажей, не поклоняющихся Маттиосу. Для этого используйте выданный мешочек на них. Получатель должен согласиться принять угощение."
	points = 100
	favor = 100
	credit = 75
	limit = 4
	tool_type = /obj/item/matthios_revolution_tool/gifts
	var/failed_attempts = 0

/datum/matthios_revolution_task/gifts/remaining_count()
	return max(0, limit - completed - failed_attempts)

/datum/matthios_revolution_task/gifts/is_exhausted()
	return !owner && completed < limit && !remaining_count()

/datum/matthios_revolution_task/gifts/close(reason)
	if(one_use_started && reason != "completed")
		failed_attempts++
	one_use_started = FALSE
	return ..()

/datum/matthios_revolution_task/gifts/proc/previous_recipient(mob/living/carbon/human/recipient)
	return !QDELETED(recipient) && ((recipient.mind && (recipient.mind in GLOB.matthios_revolution_gift_recipients)) || (recipient.ckey && (recipient.ckey in GLOB.matthios_revolution_gift_recipients)))

/datum/matthios_revolution_task/gifts/proc/eligible_recipient(mob/living/carbon/human/recipient)
	return owner && !QDELETED(recipient) && recipient.mind && recipient.mind != owner && !recipient.stat && !is_matthios_follower(recipient) && !(recipient.mind in recipients) && !previous_recipient(recipient) && !istype(recipient, /mob/living/carbon/human/species/familiar/fae)

/datum/matthios_revolution_task/laws
	key = "laws"
	name = "Пепел законов"
	description = "Найдите книгу законов и сожгите ее."
	points = 350
	favor = 350
	credit = 200
	limit = 2
	area_types = list(/area/rogue/indoors/town/manor, /area/rogue/under/town/basement/keep, /area/rogue/indoors/town/garrison)
	book_type = /obj/item/book/rogue/law
	tool_type = /obj/item/flint

/datum/matthios_revolution_task/laws/display_name()
	return slot_index == 1 ? "[name]: замок" : "[name]: гарнизон"

/datum/matthios_revolution_task/laws/area_allowed(area/A)
	if(slot_index == 1)
		return istype(A, /area/rogue/indoors/town/manor) || istype(A, /area/rogue/under/town/basement/keep)
	return slot_index == 2 && istype(A, /area/rogue/indoors/town/garrison)

/datum/matthios_revolution_task/laws/book_burn_area_allowed(area/A)
	return ..() || (slot_index == 1 && istype(A, /area/rogue/outdoors/exposed/town/keep))

/datum/matthios_revolution_task/laws/task_description()
	if(slot_index == 1)
		return "Найдите книгу законов на столе в замке и сожгите ее в пределах замка."
	return "Найдите книгу законов на столе в гарнизоне и сожгите ее в пределах гарнизона."

/datum/matthios_revolution_task/church
	key = "church"
	name = "Отвержение догм"
	description = "Найдите в храме книгу церковных порядков и сожгите ее."
	points = 300
	favor = 300
	credit = 200
	limit = 2
	area_types = list(/area/rogue/indoors/town/church, /area/rogue/indoors/inq)
	book_type = /obj/item/book/rogue/bookofpriests
	tool_type = /obj/item/flint

/datum/matthios_revolution_task/church/display_name()
	return slot_index == 1 ? "[name]: храм" : "[name]: Отава"

/datum/matthios_revolution_task/church/area_allowed(area/A)
	if(slot_index == 1)
		return istype(A, /area/rogue/indoors/town/church) && !istype(A, /area/rogue/indoors/town/church/import)
	return slot_index == 2 && istype(A, /area/rogue/indoors/inq) && !istype(A, /area/rogue/indoors/inq/import)

/datum/matthios_revolution_task/church/current_book_type()
	return slot_index == 2 ? /obj/item/book/rogue/bibble/psy : book_type

/datum/matthios_revolution_task/church/task_description()
	if(slot_index == 1)
		return "Найдите на столе в храме книгу церковных порядков и сожгите ее в пределах храма."
	return "Найдите на столе в поместье Отавы книгу инквизиции и сожгите ее на территории инквизиции."

/datum/matthios_revolution_task/windows
	key = "windows"
	name = "Звон свободы"
	description = "Разбейте пять разных окон в храме, замке, гарнизоне, казначействе или поместье Отавы."
	points = 250
	favor = 250
	credit = 150
	limit = 3
	any_site = TRUE
	target_type = /obj/structure/roguewindow
	area_types = list(/area/rogue/indoors/town/church, /area/rogue/outdoors/exposed/church, /area/rogue/indoors/town/manor, /area/rogue/outdoors/exposed/town/keep, /area/rogue/outdoors/town/roofs/keep, /area/rogue/under/town/basement/keep, /area/rogue/outdoors/town/manor, /area/rogue/under/town/basement/desert/keep, /area/rogue/indoors/town/garrison, /area/rogue/indoors/town/steward, /area/rogue/indoors/town/bath/grim/steward, /area/rogue/indoors/town/warehouse, /area/rogue/indoors/town/vault, /area/rogue/indoors/inq, /area/rogue/outdoors/beach/inqshipout)

/datum/matthios_revolution_task/windows/area_allowed(area/A)
	return ..() && !istype(A, /area/rogue/indoors/town/church/import) && !istype(A, /area/rogue/indoors/inq/import)

/datum/matthios_revolution_task/windows/object_allowed(obj/O)
	var/obj/structure/roguewindow/W = O
	return istype(W) && ..() && W.matthios_map_window && !W.obj_broken && !W.brokenstate && !(WEAKREF(W) in GLOB.matthios_revolution_counted_windows)

/datum/matthios_revolution_task/windows/can_offer()
	if(owner || !remaining_count())
		return FALSE
	var/required_windows = 5
	for(var/slot_key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/windows/R = GLOB.matthios_revolution_tasks[slot_key]
		if(istype(R) && R.owner)
			required_windows += max(0, 5 - R.progress)
	var/available_windows = 0
	for(var/datum/weakref/candidate_ref as anything in candidates)
		if(candidate_valid(candidate_ref))
			available_windows++
			if(available_windows >= required_windows)
				return TRUE
	return FALSE

/datum/matthios_revolution_task/windows/proc/record_window(datum/weakref/window_ref, mob/living/carbon/human/H, turf/T, allow_absent = FALSE)
	if(!window_ref || !(window_ref in candidates) || (window_ref in GLOB.matthios_revolution_counted_windows) || !owner || !istype(H) || H.mind != owner || H.stat == DEAD || !is_matthios_follower(H))
		return FALSE
	if(owner_ssd_expired(H))
		close("owner disconnected for 15 minutes")
		return FALSE
	if(!allow_absent && !valid_user(H))
		return FALSE
	GLOB.matthios_revolution_counted_windows += window_ref
	progress++
	if(progress >= 5)
		return complete(H, T, allow_absent)
	to_chat(H, span_notice("Разбито окон: [progress] / 5."))
	return TRUE

/proc/matthios_revolution_window_task(obj/structure/roguewindow/W, mob/user)
	var/mob/living/carbon/human/H = user
	var/datum/matthios_revolution_task/windows/R = istype(H) ? matthios_revolution_active(H.mind) : null
	if(istype(R) && istype(H) && R.valid_user(H) && R.object_allowed(W) && (WEAKREF(W) in R.candidates))
		return R

/datum/matthios_revolution_task/sewage
	key = "sewage"
	name = "Нечистый источник"
	description = "Влейте не менее 10 единиц канализационной воды в бочку с питьевой водой на территории храма."
	points = 200
	favor = 200
	credit = 125
	any_site = TRUE
	target_type = /obj/structure/fermentation_keg
	area_types = list(/area/rogue/indoors/town/church, /area/rogue/outdoors/exposed/church)
	var/list/added_sewage = list()

/datum/matthios_revolution_task/sewage/area_allowed(area/A)
	return ..() && !istype(A, /area/rogue/indoors/town/church/import)

/datum/matthios_revolution_task/sewage/object_allowed(obj/O)
	var/obj/structure/fermentation_keg/K = O
	if(!istype(K) || QDELETED(K) || K.obj_destroyed || !isturf(K.loc))
		return FALSE
	var/turf/T = K.loc
	return is_station_level(T.z) && area_allowed(get_area(T))

/datum/matthios_revolution_task/sewage/candidate_valid(datum/weakref/candidate_ref)
	var/obj/structure/fermentation_keg/K = candidate_ref.resolve()
	return object_allowed(K) && K.reagents?.get_reagent_amount(/datum/reagent/water) > 0

/datum/matthios_revolution_task/sewage/close(reason)
	added_sewage.Cut()
	return ..()

/datum/matthios_revolution_task/sewage/proc/record_sewage(obj/structure/fermentation_keg/K, mob/living/carbon/human/H, amount)
	if(amount <= 0 || !valid_user(H) || !object_allowed(K) || !K.reagents?.get_reagent_amount(/datum/reagent/water))
		return FALSE
	var/datum/weakref/keg_ref = WEAKREF(K)
	if(!(keg_ref in candidates))
		return FALSE
	var/remaining = K.reagents.get_reagent_amount(/datum/reagent/water/gross/sewage)
	var/previous = min(added_sewage[keg_ref] || 0, max(0, remaining - amount))
	added_sewage[keg_ref] = min(remaining, previous + amount)
	progress = 0
	for(var/datum/weakref/ref as anything in added_sewage)
		var/obj/structure/fermentation_keg/barrel = ref.resolve()
		if(!object_allowed(barrel) || !barrel.reagents?.get_reagent_amount(/datum/reagent/water))
			added_sewage[ref] = 0
			continue
		added_sewage[ref] = min(added_sewage[ref], barrel.reagents.get_reagent_amount(/datum/reagent/water/gross/sewage))
		progress = max(progress, floor(added_sewage[ref]))
	if(added_sewage[keg_ref] >= 10)
		return complete(H, get_turf(K))
	return TRUE

/proc/matthios_revolution_sewage_task(atom/A, mob/user)
	var/datum/matthios_revolution_task/sewage/R = GLOB.matthios_revolution_tasks["sewage"]
	var/obj/structure/fermentation_keg/K = A
	var/mob/living/carbon/human/H = user
	if(R && istype(K) && istype(H) && R.valid_user(H) && R.object_allowed(K) && (WEAKREF(K) in R.candidates) && K.reagents?.get_reagent_amount(/datum/reagent/water))
		return R

/datum/matthios_revolution_task/pillory
	key = "pillory"
	name = "Разорванные оковы"
	description = "Разрушьте указанные колодки в городе."
	points = 200
	favor = 200
	credit = 125
	area_types = list(/area/rogue/outdoors/exposed/town, /area/rogue/outdoors/town, /area/rogue/indoors/town, /area/rogue/under/town)
	target_type = /obj/structure/pillory

/datum/matthios_revolution_task/pillory/area_allowed(area/A)
	var/area/rogue/R = A
	return ..() || (istype(R) && R.town_area)

/datum/matthios_revolution_task/pillory/prepare()
	..()

	limit = length(candidates)

/datum/matthios_revolution_task/pillory/remaining_count()
	var/count = 0
	for(var/datum/weakref/candidate_ref as anything in candidates)
		if(candidate_valid(candidate_ref))
			count++
	return min(count, ..())

/datum/matthios_revolution_task/pillory/close(reason)
	if(reason == "completed")
		for(var/datum/weakref/candidate_ref as anything in candidates.Copy())
			if(!candidate_valid(candidate_ref) || candidate_ref.resolve() == target)
				candidates -= candidate_ref
	return ..()

/proc/matthios_revolution_attack(mob/living/user, obj/O, task_key)
	var/mob/living/carbon/human/H = user
	var/datum/matthios_revolution_task/R = istype(H) ? matthios_revolution_active(H.mind) : null
	if(R && R.key == task_key && R.target == O && R.object_allowed(O) && istype(H) && R.valid_user(H) && get_area(O) == R.destination_area)
		return R

/obj/structure/fluff/statue/astrata/attacked_by(obj/item/I, mob/living/user)
	var/datum/matthios_revolution_task/R = matthios_revolution_attack(user, src, "statue")
	var/serial = R?.serial
	var/turf/T = get_turf(src)
	. = ..()
	if(R && R.serial == serial && (QDELETED(src) || obj_destroyed))
		var/mob/living/carbon/human/H = user
		R.complete(H, T)

/obj/structure/pillory/attacked_by(obj/item/I, mob/living/user)
	var/datum/matthios_revolution_task/R = matthios_revolution_attack(user, src, "pillory")
	var/serial = R?.serial
	var/turf/T = get_turf(src)
	. = ..()
	if(R && R.serial == serial && (QDELETED(src) || obj_destroyed))
		var/mob/living/carbon/human/H = user
		R.complete(H, T)

/obj/item/matthios_revolution_tool
	icon = 'icons/roguetown/misc/rituals.dmi'
	icon_state = "chalk"
	w_class = WEIGHT_CLASS_SMALL
	item_flags = NOBLUDGEON
	force = 0
	throwforce = 0
	sellprice = 0
	var/datum/matthios_revolution_task/assignment
	var/assignment_serial

/obj/item/matthios_revolution_tool/proc/can_use(mob/living/carbon/human/H)
	return !QDELETED(src) && assignment && assignment.tool == src && assignment.serial == assignment_serial && assignment.valid_user(H) && loc == H && (src in H.held_items)

/obj/item/matthios_revolution_tool/attack_self(mob/user)
	var/mob/living/carbon/human/H = user
	if(istype(H) && can_use(H))
		use_on(H, get_turf(H))

/obj/item/matthios_revolution_tool/pre_attack(atom/A, mob/living/user, params)
	var/mob/living/carbon/human/H = user
	if(istype(H) && can_use(H) && H.Adjacent(A))
		use_on(H, A)
	return TRUE

/obj/item/matthios_revolution_tool/proc/use_on(mob/living/carbon/human/H, atom/A)
	return

/obj/item/matthios_revolution_tool/rune
	name = "chalk"
	desc = "Simple white chalk. A useful tool for rites."
	grid_width = 32
	grid_height = 32

/obj/item/matthios_revolution_tool/rune/use_on(mob/living/carbon/human/H, atom/A)
	var/turf/T = get_turf(A)
	if(!isturf(A) || !assignment.valid_site(T) || (locate(/obj/structure/ritualcircle) in T))
		to_chat(H, span_warning("Здесь нельзя начертить руну поручения."))
		return
	H.visible_message(span_notice("[H] начинает чертить руну."))
	if(!do_after(H, 8 SECONDS, target = T) || !can_use(H) || !H.Adjacent(T) || !assignment.valid_site(T) || (locate(/obj/structure/ritualcircle) in T))
		return
	playsound(T, 'sound/foley/scribble.ogg', 40, TRUE)
	new /obj/structure/ritualcircle/matthios(T)
	assignment.complete(H, T)

/obj/item/book/rogue
	var/datum/weakref/matthios_book_assignment

/datum/matthios_revolution_task/proc/book_burn_eligible(obj/item/book/rogue/B)
	return owner && book == B && book_type && !QDELETED(B) && book_burn_area_allowed(get_area(B))

/obj/item/book/rogue/burn(amount = 1)
	var/datum/matthios_revolution_task/R = matthios_book_assignment?.resolve()
	var/eligible = !QDELETED(R) && R.book_burn_eligible(src)
	var/expected = R?.serial
	var/turf/T = eligible ? get_turf(src) : null
	. = ..()
	if(eligible && !QDELETED(R) && R.serial == expected && QDELETED(src))
		var/mob/living/carbon/human/H = R.owner?.current
		if(istype(H))
			R.complete(H, T, TRUE)

/obj/item/flint/pre_attack(atom/A, mob/living/user, params)
	if(..())
		return TRUE
	var/obj/item/book/rogue/B = A
	var/mob/living/carbon/human/H = user
	if(!istype(B) || !istype(H) || QDELETED(B) || loc != H || !(src in H.held_items) || !H.Adjacent(B))
		return FALSE
	var/datum/matthios_revolution_task/R = B.matthios_book_assignment?.resolve()
	if(QDELETED(R) || R.book != B || !R.valid_user(H))
		return FALSE
	burn_assignment_book(H, B, R)
	return TRUE

/obj/item/flint/proc/burn_assignment_book(mob/living/carbon/human/H, obj/item/book/rogue/B, datum/matthios_revolution_task/R)
	if(!R.book_burn_eligible(B))
		to_chat(H, span_warning("Книгу необходимо сжечь на территории, указанной в поручении."))
		return
	var/expected = R.serial
	H.visible_message(span_warning("[H] начинает предавать книгу огню."))
	playsound(H, 'sound/items/flint.ogg', 100, FALSE)
	flick("flintstrike", src)
	if(!do_after(H, 10 SECONDS, target = B) || QDELETED(src) || QDELETED(B) || QDELETED(R) || R.serial != expected || !R.valid_user(H) || loc != H || !(src in H.held_items) || !H.Adjacent(B) || !R.book_burn_eligible(B))
		return
	var/turf/T = get_turf(B)
	H.visible_message(span_warning("[H] сжигает [B]!"))
	playsound(T, 'sound/misc/enflame.ogg', 70, TRUE)
	B.fire_act()
	if(!QDELETED(B))
		H.log_arson(B, src)
		B.burn()

/obj/item/matthios_revolution_tool/gifts
	name = "pouch of ambrosia"
	desc = "A small sack containing ambrosia."
	var/gift_type = /obj/item/reagent_containers/food/snacks/grown/apple/gold
	var/offering = FALSE
	icon = 'icons/roguetown/clothing/storage.dmi'
	icon_state = "pouch"

/obj/item/matthios_revolution_tool/gifts/use_on(mob/living/carbon/human/H, atom/A)
	if(offering)
		return
	var/datum/matthios_revolution_task/gifts/R = assignment
	var/mob/living/carbon/human/recipient = A
	if(istype(R) && istype(recipient) && R.previous_recipient(recipient))
		to_chat(H, span_notice("Этот персонаж уже получал амброзию от братства в этом раунде."))
		return
	if(!istype(R) || !istype(recipient) || !recipient.client || recipient.incapacitated() || !R.eligible_recipient(recipient))
		to_chat(H, span_warning("Этот персонаж не подходит для поручения."))
		return
	offering = TRUE
	var/choice = tgui_alert(recipient, "[H] предлагает вам съесть амброзию. Принять угощение?", "Амброзия", list("Принять", "Отказаться"), 15 SECONDS)
	if(QDELETED(src))
		return
	offering = FALSE
	if(choice != "Принять")
		to_chat(H, span_notice("Угощение не принято."))
		return
	if(!can_use(H) || QDELETED(recipient) || !H.Adjacent(recipient) || !recipient.client || recipient.incapacitated())
		return
	if(R.previous_recipient(recipient))
		to_chat(H, span_notice("Этот персонаж уже получал амброзию от братства в этом раунде."))
		return
	if(!R.eligible_recipient(recipient))
		return
	if(!consume_gift(H, recipient))
		to_chat(H, span_warning("Получатель сейчас не может съесть амброзию."))
		return
	recipient.visible_message(span_notice("[H] угощает [recipient] амброзией."))
	if(R.progress >= 2)
		R.complete(H, get_turf(H))
	else
		to_chat(H, span_notice("Осталось угостить еще одного персонажа."))

/obj/item/matthios_revolution_tool/gifts/proc/consume_gift(mob/living/carbon/human/H, mob/living/carbon/human/recipient)
	var/datum/matthios_revolution_task/gifts/R = assignment
	if(!istype(R) || QDELETED(H) || !H.mind || R.owner != H.mind || !R.eligible_recipient(recipient) || R.progress >= 2 || !R.remaining_count())
		return FALSE
	var/obj/item/reagent_containers/food/snacks/grown/apple/gold/gift = new gift_type(null)
	if(QDELETED(gift) || !gift.reagents || !gift.canconsume(recipient, recipient, TRUE) || !recipient.reagents || recipient.reagents.maximum_volume - recipient.reagents.total_volume < gift.reagents.total_volume)
		qdel(gift)
		return FALSE
	R.one_use_started = TRUE
	R.recipients += recipient.mind
	GLOB.matthios_revolution_gift_recipients |= recipient.mind
	if(recipient.ckey)
		GLOB.matthios_revolution_gift_recipients |= recipient.ckey
	R.progress = length(R.recipients)
	gift.trash = null
	gift.bitecount = gift.bitesize
	playsound(recipient.loc, 'sound/misc/eat.ogg', 40, TRUE)
	gift.reagents.trans_to(recipient, gift.reagents.total_volume, transfered_by = H, method = INGEST)
	gift.On_Consume(recipient)
	if(!QDELETED(gift))
		qdel(gift)
	recipient.add_stress(/datum/stressevent/matthios_revolution_gift)
	return TRUE

/datum/stressevent/matthios_revolution_gift
	timer = 5 MINUTES
	stressadd = -2
	desc = span_green("Даже в трудные времена люди не оставляют друг друга.")

/obj/structure/ritualcircle/matthios
	var/next_mood_tick = 0

/obj/structure/ritualcircle/matthios/Initialize(mapload)
	. = ..()
	START_PROCESSING(SSobj, src)

/obj/structure/ritualcircle/matthios/process()
	if(world.time < next_mood_tick)
		return
	next_mood_tick = world.time + 5 SECONDS
	for(var/mob/living/carbon/human/H in view(5, src))
		if(H.client && H.stat != DEAD && HAS_TRAIT(H, TRAIT_NOBLE) && !is_matthios_follower(H))
			H.add_stress(/datum/stressevent/matthios_revolution_rune)

/obj/structure/ritualcircle/matthios/Destroy()
	STOP_PROCESSING(SSobj, src)
	return ..()

/datum/stressevent/matthios_revolution_rune
	timer = 15 SECONDS
	stressadd = 2
	desc = span_warning("Символ мятежного братства оскорбляет мое достоинство.")

/obj/item/matthios_revolution_tool/banner
	name = "people's banner"
	desc = "The banner of those who would stand against tyranny and oppression, proudly bearing the sigil of Matthios, Father of Freedom"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	icon_state = "matthios_standard"
	pixel_x = -16
	pixel_y = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	w_class = WEIGHT_CLASS_NORMAL

/obj/item/matthios_revolution_tool/banner/use_on(mob/living/carbon/human/H, atom/A)
	var/turf/T = get_turf(A)
	if(!isturf(A) || !assignment.valid_site(T) || is_blocked_turf(T, TRUE) || (locate(/obj/structure/matthios_revolution_banner) in T))
		to_chat(H, span_warning("Установите знамя в указанном районе на свободной земле."))
		return
	H.visible_message(span_notice("[H] начинает устанавливать знамя братства."))
	if(!do_after(H, 10 SECONDS, target = T) || !can_use(H) || !H.Adjacent(T) || !assignment.valid_site(T) || is_blocked_turf(T, TRUE) || (locate(/obj/structure/matthios_revolution_banner) in T))
		return
	var/list/spawns = matthios_revolution_banner_spawns(T)
	if(length(spawns) < MATTHIOS_REVOLUTION_MILITIA)
		to_chat(H, span_warning("Здесь недостаточно места для ополченцев."))
		return
	var/datum/matthios_revolution_task/banner/R = assignment
	if(!istype(R) || R.placements >= R.limit)
		return
	var/obj/structure/matthios_revolution_banner/B = new(T)
	B.assignment = R
	R.placements++
	assignment.banner = B
	assignment.target = B
	B.begin(spawns)
	to_chat(H, span_notice("Знамя установлено. Скоро прибудут восемь ополченцев. Компас укажет на оставшихся в живых."))
	log_admin("[key_name(H)] planted Matthios revolutionary banner at [AREACOORD(T)].")
	message_admins("[ADMIN_LOOKUPFLW(H)] planted Matthios revolutionary banner at [ADMIN_VERBOSEJMP(T)].")
	assignment.tool = null
	qdel(src)

/obj/structure/matthios_revolution_banner
	name = "people's banner"
	desc = "The banner of those who would stand against tyranny and oppression, proudly bearing the sigil of Matthios, Father of Freedom"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	icon_state = "matthios_standard"
	pixel_x = -16
	pixel_y = 0
	layer = ABOVE_ALL_MOB_LAYER
	plane = GAME_PLANE_UPPER
	anchored = TRUE
	density = FALSE
	max_integrity = 150
	obj_flags = CAN_BE_HIT
	var/datum/matthios_revolution_task/assignment
	var/list/guards = list()
	var/list/pending_guards = list()
	var/list/guard_spawners = list()
	var/list/aggressors = list()
	var/victorious = FALSE

/obj/structure/matthios_revolution_banner/Initialize(mapload)
	. = ..()

	transform = matrix(-45, MATRIX_ROTATE)

/proc/matthios_revolution_banner_spawns(turf/center)
	var/list/spawns = list()
	for(var/turf/open/floor/T in range(3, center))
		if(T != center && get_area(T) == get_area(center) && !is_blocked_turf(T))
			spawns += T
	return spawns

/obj/structure/matthios_revolution_banner/proc/begin(list/spawns)
	for(var/i in 1 to min(MATTHIOS_REVOLUTION_MILITIA, length(spawns)))
		var/turf/T = pick_n_take(spawns)
		spawn_guard(T)
	addtimer(CALLBACK(src, PROC_REF(send_report)), rand(5, 10) * (1 MINUTES))

/obj/structure/matthios_revolution_banner/proc/spawn_guard(turf/T)
	var/obj/effect/quest_spawn/S = new(T)
	var/mob/living/carbon/human/species/human/northern/militia/guard/revolution/G = new(S)
	S.contained_atom = G
	guard_spawners += WEAKREF(S)
	G.revolution_owner = WEAKREF(assignment.owner)
	G.revolution_banner = WEAKREF(src)
	G.add_filter("quest_item_outline", 2, list("type" = "outline", "color" = "#ff0000", "size" = 0.5))
	G.request_attack_relay()
	var/datum/weakref/guard_ref = WEAKREF(G)
	guards += guard_ref
	pending_guards += guard_ref
	RegisterSignal(G, COMSIG_LIVING_DEATH, PROC_REF(on_guard_death))
	RegisterSignal(G, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_guard_attacked))
	S.reveal_contained()
	return G

/obj/structure/matthios_revolution_banner/proc/on_guard_attacked(mob/living/G, atom/attacker, damage)
	SIGNAL_HANDLER
	if(!assignment || assignment.banner != src || G.stat == DEAD || !isliving(attacker) || attacker == G || HAS_TRAIT(attacker, TRAIT_NOPVE))
		return
	var/datum/weakref/attacker_ref = WEAKREF(attacker)
	if(attacker_ref in guards)
		return
	aggressors |= attacker_ref
	var/mob/living/hostile = attacker
	if(!G.client)
		G.ai_controller?.force_aggro(hostile)

/obj/structure/matthios_revolution_banner/proc/live_guard_target()
	for(var/datum/weakref/guard_ref as anything in pending_guards)
		var/mob/living/G = guard_ref.resolve()
		if(!QDELETED(G) && G.stat != DEAD && !istype(G.loc, /obj/effect/quest_spawn) && get_turf(G))
			return G
	return null

/obj/structure/matthios_revolution_banner/proc/tracking_destination()
	if(!assignment || assignment.banner != src)
		return null
	var/mob/living/G = live_guard_target()
	if(G)
		return get_turf(G)
	for(var/datum/weakref/spawner_ref as anything in guard_spawners)
		var/obj/effect/quest_spawn/S = spawner_ref.resolve()
		if(!QDELETED(S) && !QDELETED(S.contained_atom))
			return get_turf(src)
	return null

/obj/structure/matthios_revolution_banner/proc/on_guard_death(mob/living/G, gibbed)
	SIGNAL_HANDLER
	if(!assignment || assignment.banner != src || !(WEAKREF(G) in pending_guards))
		return
	pending_guards -= WEAKREF(G)
	G.remove_filter("quest_item_outline")
	UnregisterSignal(G, COMSIG_LIVING_DEATH)
	assignment.progress = length(guards) - length(pending_guards)
	if(!length(pending_guards))
		addtimer(CALLBACK(src, PROC_REF(finish)), 1)

/obj/structure/matthios_revolution_banner/proc/has_missing_guards()
	for(var/datum/weakref/guard_ref as anything in pending_guards)
		var/mob/living/G = guard_ref.resolve()
		if(QDELETED(G))
			return TRUE
	return FALSE

/mob/living/carbon/human/species/human/northern/militia/guard/revolution
	var/datum/weakref/revolution_owner
	var/datum/weakref/revolution_banner

/mob/living/carbon/human/species/human/northern/militia/guard/revolution/faction_check_mob(mob/target, exact_match)
	if(exact_match)
		return ..()
	if(QDELETED(target) || target == src || HAS_TRAIT(target, TRAIT_NOPVE))
		return TRUE
	if(target.mind && target.mind == revolution_owner?.resolve())
		return FALSE
	var/obj/structure/matthios_revolution_banner/B = revolution_banner?.resolve()
	if(B && (WEAKREF(target) in B.aggressors))
		return FALSE
	return TRUE

/obj/structure/matthios_revolution_banner/proc/send_report()
	if(!SSroguemachine)
		return
	var/area/A = get_area(src)
	var/destination
	for(var/obj/structure/roguemachine/mail/M in SSroguemachine.hermailers)
		if(M.mailtag in list("Steward", "Stewardry Office"))
			destination = "#[M.ournum]"
			break
	if(!destination)
		for(var/mob/living/carbon/human/H in GLOB.player_list)
			if(H.stat != DEAD && istype(H.mind?.assigned_role, /datum/job/roguetown/steward))
				destination = H.real_name
				break
	if(destination)
		var/obj/item/paper/P = new()
		P.name = "Scout report"
		P.info = "Дозорные заметили знамя братства Маттиоса. Район: [A?.name]."
		P.update_icon()
		if(!deliver_mail(P, destination, "Дозорные", "Matthios revolution"))
			qdel(P)
	log_game("MATTHIOS REVOLUTION: scout report for banner at [AREACOORD(src)].")

/obj/structure/matthios_revolution_banner/proc/finish()
	var/datum/matthios_revolution_task/R = assignment
	if(!R || R.banner != src || length(guards) != MATTHIOS_REVOLUTION_MILITIA || length(pending_guards))
		return
	var/mob/living/carbon/human/H = R.owner?.current

	R.banner = null
	assignment = null
	if(istype(H) && H.stat != DEAD && R.complete(H, get_turf(src), TRUE))
		victorious = TRUE
		GLOB.matthios_revolution_shop_until = world.time + 30 MINUTES
	else if(R.owner)
		R.close("militia defeated without an eligible owner")
	retire_guards()

/obj/structure/matthios_revolution_banner/proc/retire_guards()
	for(var/datum/weakref/guard_ref as anything in guards)
		var/mob/living/G = guard_ref.resolve()
		if(!QDELETED(G))
			UnregisterSignal(G, list(COMSIG_LIVING_DEATH, COMSIG_ATOM_WAS_ATTACKED))
			G.remove_filter("quest_item_outline")
			var/mob/living/carbon/human/species/human/northern/militia/guard/revolution/militia = G
			if(istype(militia))
				militia.release_attack_relay()
				militia.revolution_owner = null
				militia.revolution_banner = null
			if(!victorious && G.stat != DEAD && !G.client)
				qdel(G)
	for(var/datum/weakref/spawner_ref as anything in guard_spawners)
		var/obj/effect/quest_spawn/S = spawner_ref.resolve()
		if(!QDELETED(S))
			qdel(S)
	guards.Cut()
	pending_guards.Cut()
	guard_spawners.Cut()
	aggressors.Cut()

/obj/structure/matthios_revolution_banner/Destroy()
	retire_guards()
	var/datum/matthios_revolution_task/R = assignment
	assignment = null
	if(R && R.banner == src)
		R.banner = null
		R.close("banner destroyed")
	return ..()

#undef MATTHIOS_REVOLUTION_DURATION
#undef MATTHIOS_REVOLUTION_MILITIA
#undef MATTHIOS_REVOLUTION_SSD

/proc/matthios_revolution_compass_choices(mob/living/carbon/human/H, list/choices)
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		if(R.owner && (R.owner == H.mind || R.banner) && !QDELETED(R.target) && get_turf(R.target))
			choices["Поручение: [R.display_name()]"] = R.target

/proc/matthios_compass_valid_target(atom/A, atom/user_atom)
	if(QDELETED(A) || !get_turf(A))
		return FALSE
	if(istype(A, /obj/structure/fluff/statue/matthios))
		var/obj/structure/fluff/statue/matthios/I = A
		return !I.obj_broken
	var/mob/living/carbon/human/user = user_atom
	if(!istype(user) || !is_matthios_follower(user) || !user.mind)
		return FALSE
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		if(R.owner && R.target == A && (R.owner == user.mind || R.banner))
			return TRUE
	return FALSE

/proc/matthios_compass_target_label(atom/A)
	if(istype(A, /obj/structure/fluff/statue/matthios))
		var/obj/structure/fluff/statue/matthios/I = A
		return I.liberty_label
	for(var/key in GLOB.matthios_revolution_tasks)
		var/datum/matthios_revolution_task/R = GLOB.matthios_revolution_tasks[key]
		if(R.owner && R.target == A)
			if(R.banner?.live_guard_target())
				return "[R.display_name()]: ополченец"
			return R.display_name()
	return A.name

/proc/matthios_revolution_blast_task(obj/O)
	var/task_key
	if(istype(O, /obj/structure/fluff/statue/astrata))
		task_key = "statue"
	else if(istype(O, /obj/structure/pillory))
		task_key = "pillory"
	else if(istype(O, /obj/structure/roguewindow))
		task_key = "windows"
	else
		return
	var/turf/T = get_turf(O)
	if(!T?.explosion_id || !T.explosion_level || !length(O.acted_explosions) || !(T.explosion_id in O.acted_explosions))
		return
	for(var/datum/explosion/E as anything in GLOB.explosions)
		if(E.explosion_id != T.explosion_id)
			continue
		var/mob/living/carbon/human/H = E.bomb_owner
		if(!istype(H) || !H.mind || H.stat == DEAD || !is_matthios_follower(H))
			return
		var/datum/matthios_revolution_task/R = matthios_revolution_active(H.mind)
		if(!R || R.key != task_key || !R.object_allowed(O))
			return
		if(R.any_site)
			if(!(WEAKREF(O) in R.candidates))
				return
		else if(R.target != O || get_area(O) != R.destination_area)
			return
		return R

/obj/structure/roguewindow/bullet_act(obj/projectile/P)
	var/mob/living/carbon/human/H = P.firer
	var/datum/matthios_revolution_task/windows/R = matthios_revolution_window_task(src, H)
	var/datum/weakref/window_ref = R ? WEAKREF(src) : null
	var/turf/T = R ? get_turf(src) : null
	var/serial = R?.serial
	. = ..()
	if(R && R.serial == serial && (QDELETED(src) || obj_broken || obj_destroyed))
		R.record_window(window_ref, H, T)

/obj/structure/roguewindow/hitby(atom/movable/AM, skipcatch, hitpush, blocked, datum/thrownthing/throwingdatum, damage_flag = "blunt")
	var/mob/living/carbon/human/H = throwingdatum?.thrower
	var/datum/matthios_revolution_task/windows/R = matthios_revolution_window_task(src, H)
	var/datum/weakref/window_ref = R ? WEAKREF(src) : null
	var/turf/T = R ? get_turf(src) : null
	var/serial = R?.serial
	. = ..()
	if(R && R.serial == serial && (QDELETED(src) || obj_broken || obj_destroyed))
		R.record_window(window_ref, H, T)

/obj/structure/roguewindow/proc/take_collision_damage(amount, datum/thrownthing/flight)
	var/mob/living/carbon/human/H = flight?.thrower
	var/datum/matthios_revolution_task/windows/R = matthios_revolution_window_task(src, H)
	var/datum/weakref/window_ref = R ? WEAKREF(src) : null
	var/turf/T = R ? get_turf(src) : null
	var/serial = R?.serial
	. = take_damage(amount)
	if(R && R.serial == serial && (QDELETED(src) || obj_broken || obj_destroyed))
		R.record_window(window_ref, H, T)
