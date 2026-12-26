/datum/unit_test/ta_matthios_revolution_catalogue/Run()
	var/list/keys = list()
	for(var/path in subtypesof(/datum/matthios_revolution_task))
		var/datum/matthios_revolution_task/R = new path
		allocated += R
		TEST_ASSERT(R.key && !(R.key in keys), "Missing or duplicate task key")
		keys += R.key
		TEST_ASSERT(R.points > 0 && R.favor > 0 && R.credit > 0, "Invalid reward")
		TEST_ASSERT(R.limit > 0, "Invalid task limit")
	TEST_ASSERT_EQUAL(length(keys), 10, "Unexpected number of revolutionary tasks")
	var/datum/matthios_revolution_task/statue/S = matthios_allocate_datum(/datum/matthios_revolution_task/statue)
	TEST_ASSERT_EQUAL(S.target_type, /obj/structure/fluff/statue/astrata, "Incorrect statue type")
	TEST_ASSERT_EQUAL(length(S.area_types), 1, "Statue task must be restricted to churches")
	TEST_ASSERT(/area/rogue/indoors/town/church in S.area_types, "Missing church restriction")

/datum/unit_test/ta_matthios_revolution_limits/Run()
	var/list/slots = matthios_revolution_create_slots(/datum/matthios_revolution_task/gifts)
	allocated += slots
	TEST_ASSERT_EQUAL(length(slots), 4, "Gift assignment must have four independent slots")
	var/datum/matthios_revolution_task/gifts/R = slots[1]
	var/datum/matthios_revolution_task/gifts/other = slots[2]
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.mind_initialize()
	R.owner = H.mind
	TEST_ASSERT(!R.can_offer(), "Another player can claim an occupied slot")
	TEST_ASSERT(other.can_offer(), "Claiming one gift slot blocks another")
	var/mob/living/carbon/human/H2 = allocate(/mob/living/carbon/human)
	H2.mind_initialize()
	other.owner = H2.mind
	var/list/old_tasks = GLOB.matthios_revolution_tasks
	GLOB.matthios_revolution_tasks = list()
	for(var/datum/matthios_revolution_task/slot as anything in slots)
		GLOB.matthios_revolution_tasks[slot.slot_id()] = slot
	var/datum/matthios_revolution_task/active1 = matthios_revolution_active(H.mind)
	var/datum/matthios_revolution_task/active2 = matthios_revolution_active(H2.mind)
	GLOB.matthios_revolution_tasks = old_tasks
	TEST_ASSERT_EQUAL(active1, R, "First player received the wrong assignment")
	TEST_ASSERT_EQUAL(active2, other, "Second player received the wrong assignment")
	other.owner = null
	R.close("abandoned")
	TEST_ASSERT(R.can_offer(), "Cancellation before offering a gift spent a slot")
	R.completed = 1
	R.one_use_started = TRUE
	R.close("completed")
	TEST_ASSERT_EQUAL(R.remaining_count(), 0, "Completed slot still has supplies")
	TEST_ASSERT(other.can_offer(), "Completed slot prevents another gift assignment")
	other.one_use_started = TRUE
	other.close("abandoned")
	TEST_ASSERT(other.is_exhausted(), "Cancellation after giving a gift did not consume the slot")
	var/datum/matthios_revolution_task/gifts/third = slots[3]
	TEST_ASSERT(third.can_offer(), "Failed slot exhausted all gifts")

/datum/unit_test/ta_matthios_revolution_gift_type/Run()
	var/obj/item/matthios_revolution_tool/gifts/G = allocate(/obj/item/matthios_revolution_tool/gifts)
	var/datum/supply_pack/rogue/Things/goldenapple/P = matthios_allocate_datum(/datum/supply_pack/rogue/Things/goldenapple)
	TEST_ASSERT_EQUAL(G.gift_type, /obj/item/reagent_containers/food/snacks/grown/apple/gold, "Wrong gift")
	TEST_ASSERT(G.gift_type in P.contains, "Revolutionary gift differs from idol supply")
	var/datum/matthios_revolution_task/gifts/R = matthios_allocate_datum(/datum/matthios_revolution_task/gifts)
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/mob/living/carbon/human/recipient = allocate(/mob/living/carbon/human)
	recipient.set_species(/datum/species/human/northern)
	recipient.mind_initialize()
	recipient.set_patron(/datum/patron/godless)
	R.owner = H.mind
	G.assignment = R
	TEST_ASSERT(!R.eligible_recipient(H), "Assignment owner can consume their own gift")
	TEST_ASSERT(!G.consume_gift(H, H), "Assignment owner received ambrosia")
	recipient.set_patron(/datum/patron/inhumen/matthios)
	TEST_ASSERT(!R.eligible_recipient(recipient), "Matthios follower can receive a gift")
	TEST_ASSERT(!G.consume_gift(H, recipient), "Matthios follower consumed a quest gift")
	recipient.set_patron(/datum/patron/godless)
	TEST_ASSERT(R.eligible_recipient(recipient), "Non-follower cannot receive a gift")
	var/medicine_before = recipient.reagents.get_reagent_amount(/datum/reagent/medicine/stronghealth)
	TEST_ASSERT(G.consume_gift(H, recipient), "Eligible recipient could not consume ambrosia")
	TEST_ASSERT(recipient.reagents.get_reagent_amount(/datum/reagent/medicine/stronghealth) > medicine_before, "Gift did not deliver ambrosia's medicine")
	TEST_ASSERT_EQUAL(R.progress, 1, "Successful gift must advance assignment progress")
	TEST_ASSERT(R.one_use_started, "Successful gift must spend supplies")
	TEST_ASSERT(!R.eligible_recipient(recipient), "One recipient can count twice in the same assignment")
	TEST_ASSERT(!G.consume_gift(H, recipient), "Repeat recipient consumed another gift")
	TEST_ASSERT(!(locate(/obj/item/reagent_containers/food/snacks/grown/apple/gold) in recipient.contents), "Gift created a transferable apple")
	var/datum/matthios_revolution_task/gifts/other = matthios_allocate_datum(/datum/matthios_revolution_task/gifts)
	other.owner = H.mind
	R.close("abandoned")
	var/already_received = other.previous_recipient(recipient)
	var/repeat_eligible = other.eligible_recipient(recipient)
	GLOB.matthios_revolution_gift_recipients -= recipient.mind
	if(recipient.ckey)
		GLOB.matthios_revolution_gift_recipients -= recipient.ckey
	TEST_ASSERT(already_received && !repeat_eligible, "Recipient became eligible again in another slot")
	other.owner = null
	R.owner = null
	G.assignment = null
	var/datum/matthios_revolution_task/laws/L = matthios_allocate_datum(/datum/matthios_revolution_task/laws)
	var/datum/matthios_revolution_task/church/C = matthios_allocate_datum(/datum/matthios_revolution_task/church)
	TEST_ASSERT_EQUAL(L.book_type, /obj/item/book/rogue/law, "Law book must reuse an existing type")
	TEST_ASSERT_EQUAL(C.book_type, /obj/item/book/rogue/bookofpriests, "Church book must reuse an existing type")


/datum/unit_test/ta_matthios_revolution_otava/Run()
	var/datum/matthios_revolution_task/otava/R = matthios_allocate_datum(/datum/matthios_revolution_task/otava)
	TEST_ASSERT_EQUAL(length(R.poo_items), 0, "Unaccepted assignment has issued items")
	var/obj/item/storage/belt/rogue/pouch/revolution_filth/B = allocate(/obj/item/storage/belt/rogue/pouch/revolution_filth)
	var/obj/item/storage/belt/rogue/pouch/ordinary = allocate(/obj/item/storage/belt/rogue/pouch)
	TEST_ASSERT_EQUAL(B.name, ordinary.name, "Assignment pouch name must match an ordinary pouch")
	TEST_ASSERT_EQUAL(B.desc, ordinary.desc, "Assignment pouch description must match an ordinary pouch")
	TEST_ASSERT_EQUAL(B.slot_flags, ordinary.slot_flags, "Assignment pouch must be wearable like an ordinary pouch")
	var/obj/item/natural/cloth/C = allocate(/obj/item/natural/cloth)
	TEST_ASSERT(SEND_SIGNAL(B, COMSIG_TRY_STORAGE_INSERT, C, null, TRUE, TRUE), "Assignment pouch must accept ordinary items")
	TEST_ASSERT_EQUAL(C.loc, B, "Ordinary item was not inserted")
	C.forceMove(run_loc_floor_bottom_left)
	for(var/i in 1 to 6)
		var/obj/item/natural/poo/P = allocate(/obj/item/natural/poo)
		TEST_ASSERT(SEND_SIGNAL(B, COMSIG_TRY_STORAGE_INSERT, P, null, TRUE, TRUE), "Nightsoil does not fit in the pouch")
		TEST_ASSERT_EQUAL(P.loc, B, "Nightsoil was not inserted")
		R.poo_items += WEAKREF(P)
	TEST_ASSERT_EQUAL(length(B.contents), 6, "Pouch must fit six portions")
	TEST_ASSERT_EQUAL(length(R.scattered_portions()), 0, "Stored items must not count as scattered")

/datum/unit_test/ta_matthios_revolution_nightsoil_stench/Run()
	var/obj/item/natural/poo/P = allocate(/obj/item/natural/poo)
	var/obj/item/storage/belt/rogue/pouch/revolution_filth/B = allocate(/obj/item/storage/belt/rogue/pouch/revolution_filth)
	TEST_ASSERT(!P.GetComponent(/datum/component/matthios_nightsoil_stench), "Ordinary nightsoil must not have the assignment effect")
	var/datum/component/matthios_nightsoil_stench/C = P.AddComponent(/datum/component/matthios_nightsoil_stench)
	TEST_ASSERT(C && C.is_exposed(), "Issued nightsoil on the ground must emit a smell")
	TEST_ASSERT(SEND_SIGNAL(B, COMSIG_TRY_STORAGE_INSERT, P, null, TRUE, TRUE), "Nightsoil must fit in the pouch")
	TEST_ASSERT(!C.is_exposed(), "Stored nightsoil must not emit a smell")
	P.forceMove(run_loc_floor_bottom_left)
	TEST_ASSERT(C.is_exposed(), "Dropped nightsoil must emit a smell again")
	var/datum/stressevent/matthios_nightsoil_stench/E = matthios_allocate_datum(/datum/stressevent/matthios_nightsoil_stench)
	TEST_ASSERT_EQUAL(E.max_stacks, 1, "Nearby portions must not stack stress")

/datum/unit_test/ta_matthios_revolution_banner_progress/Run()
	var/obj/structure/matthios_revolution_banner/B = allocate(/obj/structure/matthios_revolution_banner)
	TEST_ASSERT_EQUAL(B.layer, ABOVE_ALL_MOB_LAYER, "Planted banner must render above mobs")
	TEST_ASSERT_EQUAL(B.plane, GAME_PLANE_UPPER, "Planted banner must use the upper game plane like statues")
	var/datum/matthios_revolution_task/banner/R = matthios_allocate_datum(/datum/matthios_revolution_task/banner)
	B.assignment = R
	R.banner = B
	var/mob/living/carbon/human/G = allocate(/mob/living/carbon/human)
	var/datum/weakref/guard_ref = WEAKREF(G)
	B.guards += guard_ref
	B.pending_guards += guard_ref
	var/mob/living/carbon/human/other = allocate(/mob/living/carbon/human)
	B.guards += WEAKREF(other)
	B.pending_guards += WEAKREF(other)
	B.on_guard_death(G, FALSE)
	TEST_ASSERT_EQUAL(R.progress, 1, "Assigned militia death must advance progress")
	B.on_guard_death(G, FALSE)
	TEST_ASSERT_EQUAL(R.progress, 1, "A repeated death must not advance progress")
	B.assignment = null
	R.banner = null
	B.guards.Cut()
	B.pending_guards.Cut()

/datum/unit_test/ta_matthios_revolution_banner_encounter/Run()
	var/obj/structure/matthios_revolution_banner/B = allocate(/obj/structure/matthios_revolution_banner)
	var/datum/matthios_revolution_task/banner/R = matthios_allocate_datum(/datum/matthios_revolution_task/banner)
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/attacker = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/bystander = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	R.owner = H.mind
	R.banner = B
	R.target = B
	B.assignment = R
	var/turf/first_tile = get_step(run_loc_floor_bottom_left, NORTH)
	var/turf/second_tile = run_loc_floor_top_right
	var/mob/living/carbon/human/species/human/northern/militia/guard/revolution/G1 = B.spawn_guard(first_tile)
	var/mob/living/carbon/human/species/human/northern/militia/guard/revolution/G2 = B.spawn_guard(second_tile)
	var/obj/effect/quest_spawn/S1 = G1.loc
	var/obj/effect/quest_spawn/S2 = G2.loc
	TEST_ASSERT(istype(S1) && istype(S2), "Militia must spawn through the normal contract reveal")
	TEST_ASSERT(S1.revealing && S2.revealing, "Militia reveal did not start")
	TEST_ASSERT_NULL(B.live_guard_target(), "Hidden militia must not be a compass target yet")
	TEST_ASSERT_EQUAL(B.tracking_destination(), get_turf(B), "Compass must locate the banner while militia are arriving")
	TEST_ASSERT(G1.get_filter("quest_item_outline"), "Militia must have a contract outline")
	TEST_ASSERT(!G1.faction_check_mob(H, FALSE), "Militia must be hostile to the banner owner")
	TEST_ASSERT(G1.faction_check_mob(attacker, FALSE), "Militia attacked a neutral character")
	TEST_ASSERT(G2.faction_check_mob(bystander, FALSE), "Militia attacked a bystander")
	S1.finish_reveal()
	S2.finish_reveal()
	SEND_SIGNAL(G1, COMSIG_ATOM_WAS_ATTACKED, attacker, 10)
	TEST_ASSERT(!G1.faction_check_mob(attacker, FALSE), "Attacked militia did not retaliate")
	TEST_ASSERT(!G2.faction_check_mob(attacker, FALSE), "Other militia ignored the attacker")
	TEST_ASSERT(G2.faction_check_mob(bystander, FALSE), "Attack made militia hostile to an unrelated character")
	TEST_ASSERT(G1.faction_check_mob(G2, FALSE), "Militia became hostile to one another")
	var/obj/item/old_compass/C = allocate(/obj/item/old_compass)
	C.forceMove(H)
	C.idol_target = WEAKREF(B)
	var/list/old_tasks = GLOB.matthios_revolution_tasks
	GLOB.matthios_revolution_tasks = list("banner" = R)
	var/turf/before_death = C.get_bearing_destination()
	B.on_guard_death(G1, FALSE)
	var/turf/after_death = C.get_bearing_destination()
	GLOB.matthios_revolution_tasks = old_tasks
	TEST_ASSERT_EQUAL(before_death, first_tile, "Compass did not locate the first living militia member")
	TEST_ASSERT_EQUAL(after_death, second_tile, "Compass did not switch to the next living militia member")
	TEST_ASSERT(!G1.get_filter("quest_item_outline"), "Defeated militia retained its outline")
	var/mob/living/hidden_guard = B.spawn_guard(first_tile)
	var/obj/effect/quest_spawn/pending_spawn = hidden_guard.loc
	B.retire_guards()
	TEST_ASSERT(QDELETED(pending_spawn) && QDELETED(hidden_guard), "Cancellation left an unrevealed militia spawn")
	R.owner = null
	R.banner = null
	B.assignment = null

/datum/unit_test/ta_matthios_revolution_stage_limits/Run()
	var/list/laws = matthios_revolution_create_slots(/datum/matthios_revolution_task/laws)
	var/list/church = matthios_revolution_create_slots(/datum/matthios_revolution_task/church)
	var/list/banners = matthios_revolution_create_slots(/datum/matthios_revolution_task/banner)
	var/list/windows = matthios_revolution_create_slots(/datum/matthios_revolution_task/windows)
	allocated += laws
	allocated += church
	allocated += banners
	allocated += windows
	TEST_ASSERT_EQUAL(length(laws), 2, "Two independent law book slots")
	TEST_ASSERT_EQUAL(length(church), 2, "Two independent doctrine book slots")
	TEST_ASSERT_EQUAL(length(banners), 3, "Three independent banner slots")
	TEST_ASSERT_EQUAL(length(windows), 3, "Three independent window slots")
	var/datum/matthios_revolution_task/laws/L = laws[1]
	var/datum/matthios_revolution_task/laws/L2 = laws[2]
	var/datum/matthios_revolution_task/church/C = church[1]
	var/datum/matthios_revolution_task/church/C2 = church[2]
	TEST_ASSERT(L.slot_id() != L2.slot_id(), "Law books share an id")
	TEST_ASSERT(L.task_description() != L2.task_description(), "Law books share the same location")
	TEST_ASSERT_EQUAL(C.current_book_type(), /obj/item/book/rogue/bookofpriests, "First doctrine book belongs to the church")
	TEST_ASSERT_EQUAL(C2.current_book_type(), /obj/item/book/rogue/bibble/psy, "Second doctrine book belongs to Otava")
	L.completed = 1
	C.completed = 1
	TEST_ASSERT_EQUAL(L.remaining_count(), 0, "First law slot remains open")
	TEST_ASSERT_EQUAL(L2.remaining_count(), 1, "Second law slot consumed by first completion")
	TEST_ASSERT_EQUAL(C2.remaining_count(), 1, "Otava slot consumed by church completion")
	var/datum/matthios_revolution_task/banner/B = banners[1]
	var/datum/matthios_revolution_task/banner/B2 = banners[2]
	B.placements = 1
	TEST_ASSERT(B.is_exhausted(), "Failed banner does not consume its slot")
	TEST_ASSERT_EQUAL(B2.remaining_count(), 1, "Failed banner consumes another slot")
	var/datum/matthios_revolution_task/statue/S = matthios_allocate_datum(/datum/matthios_revolution_task/statue)
	var/datum/matthios_revolution_task/otava/O = matthios_allocate_datum(/datum/matthios_revolution_task/otava)
	TEST_ASSERT_EQUAL(S.points, 1100, "Incorrect statue brotherhood reward")
	TEST_ASSERT_EQUAL(S.favor, 1100, "Incorrect statue favor reward")
	TEST_ASSERT_EQUAL(S.credit, 800, "Incorrect statue personal reward")
	TEST_ASSERT_EQUAL(O.points, 150, "Otava reward increased")
	TEST_ASSERT_EQUAL(O.favor, 150, "Otava favor increased")
	TEST_ASSERT_EQUAL(O.credit, 113, "Otava personal reward rounded to whole mammon")

/datum/unit_test/ta_matthios_revolution_hidden/Run()
	var/old_minimum = GLOB.matthios_revolution_min_population
	var/old_unlocked = GLOB.matthios_revolution_unlocked
	GLOB.matthios_revolution_unlocked = FALSE
	GLOB.matthios_revolution_min_population = INFINITY
	var/list/data = matthios_revolution_ui(null)
	GLOB.matthios_revolution_min_population = old_minimum
	GLOB.matthios_revolution_unlocked = old_unlocked
	TEST_ASSERT(!data["open"], "Revolutionary assignments opened below the population threshold")
	TEST_ASSERT_EQUAL(length(data["rows"]), 0, "Hidden assignments were still sent to the UI")

/datum/unit_test/ta_matthios_revolution_standard_rune/Run()
	var/obj/structure/ritualcircle/matthios/R = allocate(/obj/structure/ritualcircle/matthios)
	TEST_ASSERT_EQUAL(R.type, /obj/structure/ritualcircle/matthios, "The original ritual rune must be used")
	TEST_ASSERT_EQUAL(R.layer, BELOW_OBJ_LAYER, "The ritual rune must remain on the floor")
	var/datum/stressevent/matthios_revolution_rune/E = matthios_allocate_datum(/datum/stressevent/matthios_revolution_rune)
	TEST_ASSERT_EQUAL(E.max_stacks, 1, "The rune mood effect must not stack")

/datum/unit_test/ta_matthios_revolution_sabotage_tasks/Run()
	var/datum/matthios_revolution_task/windows/W = matthios_allocate_datum(/datum/matthios_revolution_task/windows)
	var/datum/matthios_revolution_task/sewage/S = matthios_allocate_datum(/datum/matthios_revolution_task/sewage)
	TEST_ASSERT_EQUAL(W.limit, 3, "Window assignment has incorrect round limit")
	TEST_ASSERT_EQUAL(S.limit, 1, "Sewage assignment has incorrect round limit")
	TEST_ASSERT_NULL(W.tool_type, "Window assignment must not issue tools")
	TEST_ASSERT_NULL(S.tool_type, "Sewage assignment must not issue tools")
	TEST_ASSERT(W.any_site && S.any_site, "Sabotage tasks must accept any eligible target")
	TEST_ASSERT_EQUAL(W.target_type, /obj/structure/roguewindow, "Wrong window target")
	TEST_ASSERT_EQUAL(S.target_type, /obj/structure/fermentation_keg, "Wrong barrel target")
	W.completed = 3
	TEST_ASSERT(!W.can_offer(), "Window assignment exceeded its round limit")
	S.completed = 1
	TEST_ASSERT(!S.can_offer(), "Sewage assignment exceeded its round limit")

/datum/unit_test/ta_matthios_revolution_supply_retention/Run()
	var/datum/matthios_revolution_task/laws/L = matthios_allocate_datum(/datum/matthios_revolution_task/laws)
	var/obj/item/flint/F = allocate(/obj/item/flint)
	TEST_ASSERT_EQUAL(L.tool_type, /obj/item/flint, "Book assignment must issue an ordinary flint")
	L.tool = F
	L.completed = L.limit
	L.close("completed")
	TEST_ASSERT(!QDELETED(F), "Completed book assignment deleted its flint")
	var/obj/item/flint/cancelled_flint = allocate(/obj/item/flint)
	L.tool = cancelled_flint
	L.close("abandoned")
	TEST_ASSERT(QDELETED(cancelled_flint), "Cancelled book assignment kept its flint")
	var/datum/matthios_revolution_task/otava/O = matthios_allocate_datum(/datum/matthios_revolution_task/otava)
	var/obj/item/storage/belt/rogue/pouch/revolution_filth/B = allocate(/obj/item/storage/belt/rogue/pouch/revolution_filth)
	O.poo_bag = B
	O.close("completed")
	TEST_ASSERT(!QDELETED(B), "Completed Otava assignment deleted the pouch")
	var/obj/item/storage/belt/rogue/pouch/revolution_filth/cancelled_bag = allocate(/obj/item/storage/belt/rogue/pouch/revolution_filth)
	O.poo_bag = cancelled_bag
	O.close("abandoned")
	TEST_ASSERT(QDELETED(cancelled_bag), "Cancelled Otava assignment kept its pouch")
	TEST_ASSERT_EQUAL(O.remaining_count(), 1, "Cancellation exhausted an unfinished Otava assignment")

/datum/unit_test/ta_matthios_revolution_active_below_population/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.mind_initialize()
	var/datum/matthios_revolution_task/gifts/R = matthios_allocate_datum(/datum/matthios_revolution_task/gifts)
	var/datum/matthios_revolution_task/banner/B = matthios_allocate_datum(/datum/matthios_revolution_task/banner)
	R.owner = H.mind
	var/old_minimum = GLOB.matthios_revolution_min_population
	var/old_unlocked = GLOB.matthios_revolution_unlocked
	var/old_state = SSticker.current_state
	var/list/old_tasks = GLOB.matthios_revolution_tasks
	SSticker.current_state = GAME_STATE_PLAYING
	GLOB.matthios_revolution_min_population = 50
	GLOB.matthios_revolution_unlocked = FALSE
	GLOB.matthios_revolution_tasks = list()
	GLOB.matthios_revolution_tasks[R.key] = R
	GLOB.matthios_revolution_tasks[B.key] = B
	var/before_threshold = matthios_revolution_open(49)
	var/at_threshold = matthios_revolution_open(50)
	GLOB.matthios_revolution_min_population = INFINITY
	var/after_threshold = matthios_revolution_open(0)
	var/list/data = matthios_revolution_ui(H)
	var/list/other_data = matthios_revolution_ui(null)
	GLOB.matthios_revolution_min_population = old_minimum
	GLOB.matthios_revolution_unlocked = old_unlocked
	GLOB.matthios_revolution_tasks = old_tasks
	SSticker.current_state = old_state
	R.owner = null
	TEST_ASSERT(!before_threshold, "Assignments unlocked before the threshold")
	TEST_ASSERT(at_threshold, "Assignments did not unlock at the threshold")
	TEST_ASSERT(after_threshold, "Assignments relocked when population fell")
	var/list/rows = data["rows"]
	TEST_ASSERT(data["open"] && other_data["open"], "Assignments became hidden after the population fell")
	TEST_ASSERT_EQUAL(length(rows), 2, "All assignments must remain visible")
	TEST_ASSERT_EQUAL(length(other_data["rows"]), 2, "Assignments were hidden for other players")
	var/list/row = rows[1]
	TEST_ASSERT_EQUAL(row["key"], R.key, "Wrong accepted task shown")
	TEST_ASSERT(row["mine"] && !row["available"], "Accepted assignment lost its ownership or allowed another task")

/datum/unit_test/ta_matthios_revolution_book_burn/Run()
	var/datum/matthios_revolution_task/laws/R = matthios_allocate_datum(/datum/matthios_revolution_task/laws)
	var/obj/item/book/rogue/law/B = allocate(/obj/item/book/rogue/law)
	var/obj/item/book/rogue/law/unrelated = allocate(/obj/item/book/rogue/law)
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.mind_initialize()
	R.owner = H.mind
	R.book = B
	B.matthios_book_assignment = WEAKREF(R)
	TEST_ASSERT(!R.book_burn_eligible(unrelated), "Unrelated book can complete the assignment")
	TEST_ASSERT_NULL(unrelated.matthios_book_assignment, "Ordinary book is bound to an assignment")
	TEST_ASSERT(!R.book_burn_eligible(null), "Missing book can complete the assignment")
	R.owner = null
	TEST_ASSERT(!R.book_burn_eligible(B), "Inactive task can be completed")
	R.book = null


/datum/unit_test/ta_matthios_revolution_ssd/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/datum/matthios_revolution_task/gifts/R = matthios_allocate_datum(/datum/matthios_revolution_task/gifts)
	R.owner = H.mind
	H.last_logout_time = 1
	TEST_ASSERT(!R.owner_ssd_expired(H, 15 MINUTES), "SSD cancellation happened too early")
	TEST_ASSERT(R.owner_ssd_expired(H, 15 MINUTES + 1), "SSD cancellation did not trigger at 15 minutes")
	H.last_logout_time = 0
	TEST_ASSERT(!R.owner_ssd_expired(H, 30 MINUTES), "Reconnection did not clear SSD time")
	H.last_logout_time = world.time - 15 MINUTES - 1
	R.check_active(R.serial)
	TEST_ASSERT_NULL(R.owner, "SSD player retained the assignment")
	TEST_ASSERT(R.can_offer(), "Unstarted assignment was not reopened")

/datum/unit_test/ta_matthios_pillory_ordinary_combat/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/godless)
	var/obj/structure/pillory/P = allocate(/obj/structure/pillory)
	var/obj/item/rogueweapon/sword/W = allocate(/obj/item/rogueweapon/sword)
	H.put_in_hands(W, forced = TRUE)
	H.used_intent = allocate(/datum/intent/sword/strike, H, W)
	var/integrity_before = P.obj_integrity
	H.cmode = FALSE
	P.attackby(W, H, null)
	TEST_ASSERT_EQUAL(P.obj_integrity, integrity_before, "Noncombat interaction damaged an empty pillory")
	H.cmode = TRUE
	P.attackby(W, H, null)
	TEST_ASSERT(P.obj_integrity < integrity_before, "Ordinary fighter could not damage an empty pillory")
	var/mob/living/carbon/human/victim = allocate(/mob/living/carbon/human)
	P.buckled_mobs += victim
	var/integrity_occupied = P.obj_integrity
	P.attackby(W, H, null)
	var/integrity_after = P.obj_integrity
	P.latched = TRUE
	P.lockid = list("garrison")
	var/obj/item/roguekey/K = allocate(/obj/item/roguekey)
	K.lockid = "garrison"
	P.attackby(K, H, null)
	var/locked_with_key = P.locked
	P.attackby(K, H, null)
	var/unlocked_with_key = !P.locked
	P.buckled_mobs -= victim
	P.latched = FALSE
	TEST_ASSERT_EQUAL(integrity_after, integrity_occupied, "Combat attack damaged an occupied pillory")
	TEST_ASSERT(locked_with_key && unlocked_with_key, "Combat mode prevented ordinary key use")

/datum/unit_test/ta_matthios_unattributed_book_fire/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/datum/matthios_revolution_task/R = matthios_allocate_datum(/datum/matthios_revolution_task)
	var/obj/item/book/rogue/law/B = allocate(/obj/item/book/rogue/law)
	var/area/A = get_area(B)
	TEST_ASSERT(A, "Book fire fixture has no area")
	R.key = "test_book_fire"
	R.name = "Test book fire"
	R.points = 10
	R.favor = 20
	R.credit = 30
	R.owner = H.mind
	R.book = B
	R.book_type = B.type
	R.area_types = list(A.type)
	B.matthios_book_assignment = WEAKREF(R)
	TEST_ASSERT(R.book_burn_eligible(B), "Book fire fixture is not eligible")
	var/old_state = SSticker.current_state
	var/old_points = GLOB.matthios_points
	var/old_favor = GLOB.matthios_favor
	var/old_credit = H.mind.matthios_credit
	var/list/old_metrics = GLOB.ta_econ_metrics
	GLOB.ta_econ_metrics = list()
	SSticker.current_state = GAME_STATE_PLAYING
	B.burn()
	var/points_awarded = GLOB.matthios_points - old_points
	var/favor_awarded = GLOB.matthios_favor - old_favor
	var/credit_awarded = H.mind.matthios_credit - old_credit
	SSticker.current_state = old_state
	GLOB.matthios_points = old_points
	GLOB.matthios_favor = old_favor
	GLOB.ta_econ_metrics = old_metrics
	TEST_ASSERT(QDELETED(B), "Ordinary fire no longer destroys the assignment book")
	TEST_ASSERT_EQUAL(R.completed, 1, "Unattributed fire did not complete the assignment")
	TEST_ASSERT(!R.owner, "Completed book assignment retained its owner")
	TEST_ASSERT_EQUAL(points_awarded, 10, "Incorrect brotherhood points for book fire")
	TEST_ASSERT_EQUAL(favor_awarded, 20, "Incorrect favor for book fire")
	TEST_ASSERT_EQUAL(credit_awarded, 30, "Book fire payout did not reach assignment owner")

/datum/unit_test/ta_matthios_window_collision_damage/Run()
	var/obj/structure/roguewindow/W = allocate(/obj/structure/roguewindow)
	var/integrity_before = W.obj_integrity
	W.take_collision_damage(10, null)
	TEST_ASSERT(W.obj_integrity < integrity_before, "Unattributed collision no longer damages a normal window")
