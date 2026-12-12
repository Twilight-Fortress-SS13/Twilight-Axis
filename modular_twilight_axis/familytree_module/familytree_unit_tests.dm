#if defined(UNIT_TESTS) || defined(SPACEMAN_DMM)

#define FT_SOURCE replacetext(__FILE__, "\\", "/")
#define FT_ASSERT(assertion, reason) if(!(assertion)) { return Fail("Assertion failed: [reason || "no reason"]", FT_SOURCE, __LINE__) }
#define FT_ASSERT_EQUAL(a, b, reason) do { var/_lhs = ##a; var/_rhs = ##b; if(_lhs != _rhs) { return Fail("Expected [isnull(_lhs) ? "null" : _lhs] == [isnull(_rhs) ? "null" : _rhs]: [reason || "no reason"]", FT_SOURCE, __LINE__) } } while(FALSE)
#define FT_ASSERT_NOTNULL(a, reason) if(isnull(a)) { return Fail("Expected non-null: [reason || "no reason"]", FT_SOURCE, __LINE__) }
#define FT_ASSERT_NULL(a, reason) if(!isnull(a)) { return Fail("Expected null: [reason || "no reason"]", FT_SOURCE, __LINE__) }

/datum/unit_test/familytree
	abstract_type = /datum/unit_test/familytree
	var/static/ft_test_serial = 0
	var/list/ft_test_houses

/datum/unit_test/familytree/proc/ft_spawn_player(family_pref = FAMILY_PARTIAL, relative_role = RELATIVE_ANY, synthetic_ckey = TRUE)
	var/turf/spot = run_loc_floor_bottom_left
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human, spot)
	if(!H)
		return null
	ft_test_serial++
	if(synthetic_ckey)
		H.ckey = "FTTEST_[ft_test_serial]"
		if(!H.mind)
			H.mind = new /datum/mind(H.ckey)
	H.familytree_pref = family_pref
	H.desired_relative_role = relative_role
	H.setspouse = ""
	return H

/datum/unit_test/familytree/proc/ft_track_house(datum/heritage/house)
	if(!house)
		return
	LAZYADD(ft_test_houses, house)

/datum/unit_test/familytree/Destroy()
	for(var/datum/heritage/house as anything in ft_test_houses)
		SSfamilytree.families -= house
	ft_test_houses = null
	return ..()

/datum/unit_test/familytree/pref_masks/Run()
	FT_ASSERT_EQUAL(familytree_pref_mask(FAMILY_NONE), FAMILYTREE_MODE_DISABLED, "FAMILY_NONE must resolve to a disabled mask")
	FT_ASSERT(!familytree_pref_enabled(FAMILY_NONE), "FAMILY_NONE must not be treated as enabled")

	var/partial_mask = familytree_pref_mask(FAMILY_PARTIAL)
	FT_ASSERT(partial_mask & FAMILYTREE_MODE_JOIN, "FAMILY_PARTIAL must include JOIN")
	FT_ASSERT(partial_mask & FAMILYTREE_MODE_CREATE, "FAMILY_PARTIAL must include CREATE")

	FT_ASSERT_EQUAL(familytree_pref_mask(FAMILY_FULL), FAMILYTREE_MODE_LEGACY_SPOUSE, "FAMILY_FULL must map to the legacy spouse mode")
	FT_ASSERT(familytree_pref_is_create(FAMILY_PARTIAL), "FAMILY_PARTIAL must count as a create-capable pref")
	FT_ASSERT(!familytree_pref_is_join_only(FAMILY_PARTIAL), "FAMILY_PARTIAL is join+create, never join-only")

/datum/unit_test/familytree/forced_role_mapping/Run()
	FT_ASSERT_EQUAL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_SIBLING), "sibling", "sibling role mapping drifted")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_PARENT), "parent", "parent role mapping drifted")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_CHILD), "child", "child role mapping drifted")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_UNCLE_AUNT), "uncle_aunt", "uncle/aunt role mapping drifted")
	FT_ASSERT_NULL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_ANY), "RELATIVE_ANY must not force a role")
	FT_ASSERT_NULL(SSfamilytree.familytree_forced_role_from_relative_role(RELATIVE_SPOUSE), "spouse is handled by the newlywed path, not a forced relative role")

/datum/unit_test/familytree/round_prefs_capture/Run()
	var/mob/living/carbon/human/H = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SIBLING)
	FT_ASSERT_NOTNULL(H, "could not allocate a test human")

	FT_ASSERT(!SSfamilytree.familytree_has_round_prefs(H), "a fresh mob must not have round prefs before capture")

	var/datum/familytree_prefs/locked = SSfamilytree.familytree_get_round_prefs(H, TRUE)
	FT_ASSERT_NOTNULL(locked, "round prefs must be created on demand for a test ckey")
	FT_ASSERT(SSfamilytree.familytree_has_round_prefs(H), "round prefs must be discoverable after capture")
	FT_ASSERT_EQUAL(locked.family_pref, FAMILY_PARTIAL, "captured family pref must match the mob at capture time")
	FT_ASSERT_EQUAL(locked.desired_relative_role, RELATIVE_SIBLING, "captured relative role must match the mob at capture time")
	FT_ASSERT_EQUAL(locked.owner_ckey, H.ckey, "round prefs must remember their owner ckey")

/datum/unit_test/familytree/round_prefs_are_immutable/Run()
	var/mob/living/carbon/human/H = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SIBLING)
	FT_ASSERT_NOTNULL(H, "could not allocate a test human")

	var/datum/familytree_prefs/locked = SSfamilytree.familytree_get_round_prefs(H, TRUE)
	FT_ASSERT_NOTNULL(locked, "round prefs must be created before the tamper check")

	H.familytree_pref = FAMILY_FULL
	H.desired_relative_role = RELATIVE_SPOUSE
	H.setspouse = "Someone Else"

	SSfamilytree.load_familytree_runtime_preferences(H, null)

	FT_ASSERT_EQUAL(H.familytree_pref, FAMILY_PARTIAL, "runtime load must restore the locked family pref, not keep tampered state")
	FT_ASSERT_EQUAL(H.desired_relative_role, RELATIVE_SIBLING, "runtime load must restore the locked relative role")
	FT_ASSERT_EQUAL(H.setspouse, "", "runtime load must restore the locked spouse target; this is the relog exploit guard")
	FT_ASSERT_EQUAL(locked.desired_relative_role, RELATIVE_SIBLING, "the datum itself must never absorb tampered mob state")

/datum/unit_test/familytree/round_prefs_survive_new_body/Run()
	var/mob/living/carbon/human/first_body = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_CHILD)
	FT_ASSERT_NOTNULL(first_body, "could not allocate the first test human")

	var/datum/familytree_prefs/locked = SSfamilytree.familytree_get_round_prefs(first_body, TRUE)
	FT_ASSERT_NOTNULL(locked, "round prefs must be created for the first body")

	var/mob/living/carbon/human/second_body = ft_spawn_player(FAMILY_NONE, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(second_body, "could not allocate the second test human")
	second_body.ckey = first_body.ckey

	var/datum/familytree_prefs/resolved = SSfamilytree.familytree_get_round_prefs(second_body, FALSE)
	FT_ASSERT_EQUAL(resolved, locked, "the same ckey must resolve the same locked datum in a new body")

	resolved.apply_to(second_body)
	FT_ASSERT_EQUAL(second_body.desired_relative_role, RELATIVE_CHILD, "a new body must inherit the locked role, not its own fresh state")

/datum/unit_test/familytree/round_prefs_required_for_matching/Run()
	var/mob/living/carbon/human/H = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY, synthetic_ckey = FALSE)
	FT_ASSERT_NOTNULL(H, "could not allocate a test human")
	H.ckey = null

	FT_ASSERT(!SSfamilytree.familytree_has_round_prefs(H), "a mob with no ckey must never own round prefs")
	FT_ASSERT_NULL(SSfamilytree.familytree_get_round_prefs(H, TRUE), "round prefs must not be synthesised for a mob with no player")

	SSfamilytree.AddLocal(H, FAMILY_PARTIAL)
	FT_ASSERT_NULL(H.family_datum, "AddLocal must refuse to service a mob without round prefs")

/datum/unit_test/familytree/round_prefs_setspouse_reset/Run()
	var/mob/living/carbon/human/H = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(H, "could not allocate a test human")
	H.setspouse = "Target Name"

	var/datum/familytree_prefs/locked = SSfamilytree.familytree_get_round_prefs(H, TRUE)
	FT_ASSERT_NOTNULL(locked, "round prefs must be created before the reset check")
	FT_ASSERT_EQUAL(locked.setspouse, "Target Name", "the locked datum must carry the spouse target")

	locked.clear_setspouse()
	locked.apply_to(H)
	FT_ASSERT_EQUAL(H.setspouse, "", "clearing the target on the datum must reach the mob, otherwise the timeout reset silently rolls back")

/datum/unit_test/familytree/log_level_defaults_to_debug/Run()
	var/was_verbose = SSfamilytree.verbose_logging
	SSfamilytree.verbose_logging = FALSE

	var/before = SSfamilytree.ftlog_counter
	SSfamilytree.ftlog("familytree unit test: this tracing line must stay silent")
	var/after_default = SSfamilytree.ftlog_counter

	SSfamilytree.ftlog("familytree unit test: this outcome line must be written", FTLOG_INFO)
	var/after_info = SSfamilytree.ftlog_counter

	SSfamilytree.verbose_logging = was_verbose

	FT_ASSERT_EQUAL(after_default, before, "ftlog() must default to DEBUG and stay silent while verbose logging is off")
	FT_ASSERT_EQUAL(after_info, before + 1, "an explicit INFO line must always be written")

/datum/unit_test/familytree/house_target_count_math/Run()
	var/target = SSfamilytree.familytree_target_player_house_count()
	FT_ASSERT(target >= 1, "the target house count must never drop below one")

	var/online = SSfamilytree.familytree_online_player_count()
	var/expected = max(1, CEILING(online / FAMILYTREE_PLAYERS_PER_TARGET_HOUSE, 1))
	FT_ASSERT_EQUAL(target, expected, "target house count must stay tied to the online population")

	var/active = SSfamilytree.familytree_active_player_house_count()
	FT_ASSERT(active >= 0, "the active house count must never be negative")

/datum/unit_test/familytree/found_house_chain/Run()
	var/mob/living/carbon/human/H = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(H, "could not allocate a test human")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(H, TRUE), "round prefs must exist before founding a house")

	var/datum/heritage/house = SSfamilytree.familytree_found_new_house(H, "unit test house")
	ft_track_house(house)

	FT_ASSERT_NOTNULL(house, "founding a new house must return the heritage datum")
	FT_ASSERT_EQUAL(H.family_datum, house, "the founder must be bound to the house they founded")
	FT_ASSERT_NOTNULL(house.founder, "a founded house must record its founder")
	FT_ASSERT_NOTNULL(house.house_leader, "a founded house must always have a leader")
	FT_ASSERT(house.member_nodes.len >= 1, "a founded house must contain at least the founder as a graph node")
	FT_ASSERT(house in SSfamilytree.families, "a founded house must be registered with the subsystem")
	FT_ASSERT(!H.familytree_assignment_scheduled, "founding a house must stop the assignment loop for that player")

/datum/unit_test/familytree/house_accepts_relative/Run()
	var/mob/living/carbon/human/founder = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(founder, "could not allocate the founder")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(founder, TRUE), "founder needs round prefs")

	var/datum/heritage/house = SSfamilytree.familytree_found_new_house(founder, "unit test house")
	ft_track_house(house)
	FT_ASSERT_NOTNULL(house, "could not found the host house")

	var/starting_members = house.member_nodes.len

	var/mob/living/carbon/human/relative = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SIBLING)
	FT_ASSERT_NOTNULL(relative, "could not allocate the joining relative")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(relative, TRUE), "joining relative needs round prefs")

	SSfamilytree.AddPersonToHouse(house, relative, FALSE, "sibling")

	FT_ASSERT_EQUAL(relative.family_datum, house, "a person added to a house must be bound to it")
	FT_ASSERT(house.member_nodes.len > starting_members, "adding a relative must grow the house graph")
	FT_ASSERT_NOTNULL(relative.family_member_datum, "a joined person must own a family member datum")

/datum/unit_test/familytree/wake_ignores_clientless_seekers/Run()
	var/mob/living/carbon/human/founder = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(founder, "could not allocate the founder")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(founder, TRUE), "founder needs round prefs")

	var/datum/heritage/house = SSfamilytree.familytree_found_new_house(founder, "unit test house")
	ft_track_house(house)
	FT_ASSERT_NOTNULL(house, "could not found the host house")

	var/mob/living/carbon/human/waiter = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(waiter, "could not allocate the waiting seeker")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(waiter, TRUE), "waiting seeker needs round prefs")
	waiter.familytree_module_signal_bound = TRUE
	waiter.familytree_assignment_scheduled = TRUE
	waiter.familytree_wake_timerid = null
	waiter.familytree_next_wake_time = 0

	SSfamilytree.wake_waiting_relative_seekers(house)
	SSfamilytree.wake_waiting_relative_seekers(house)

	FT_ASSERT_NULL(waiter.familytree_wake_timerid, "a seeker with no live client must never be woken; the wake loop only serves real players")
	FT_ASSERT_EQUAL(waiter.familytree_next_wake_time, 0, "a skipped seeker must not have a cooldown armed either")

/datum/unit_test/familytree/wake_runner_clears_its_timer/Run()
	var/mob/living/carbon/human/seeker = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(seeker, "could not allocate the seeker")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(seeker, TRUE), "seeker needs round prefs")

	seeker.familytree_wake_timerid = "fake_timer_id"
	SSfamilytree.familytree_run_wake_assignment(seeker)
	FT_ASSERT_NULL(seeker.familytree_wake_timerid, "the wake runner must release its timer id so the next wake is allowed to arm one")

	var/mob/living/carbon/human/settled = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_ANY)
	FT_ASSERT_NOTNULL(settled, "could not allocate the settled player")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_get_round_prefs(settled, TRUE), "settled player needs round prefs")

	var/datum/heritage/house = SSfamilytree.familytree_found_new_house(settled, "unit test house")
	ft_track_house(house)
	FT_ASSERT_NOTNULL(house, "could not found the house for the settled player")

	settled.familytree_wake_timerid = "fake_timer_id"
	settled.familytree_assignment_scheduled = TRUE
	SSfamilytree.familytree_run_wake_assignment(settled)
	FT_ASSERT_NULL(settled.familytree_wake_timerid, "the wake runner must always release its timer id")
	FT_ASSERT_EQUAL(settled.family_datum, house, "a player who already has a family must not be re-matched by a stale wake")

/datum/unit_test/familytree/dummy_is_never_tracked/Run()
	var/turf/spot = run_loc_floor_bottom_left
	var/mob/living/carbon/human/dummy/mannequin = allocate(/mob/living/carbon/human/dummy, spot)
	FT_ASSERT_NOTNULL(mannequin, "could not allocate the preview dummy")

	FT_ASSERT(!mannequin.familytree_module_signal_bound, "preview dummies must never get subsystem signals bound")
	FT_ASSERT(!SSfamilytree.familytree_has_round_prefs(mannequin), "a dummy must never own round prefs")
	FT_ASSERT_NULL(mannequin.family_datum, "a dummy must never be given a family")

	SSfamilytree.on_mob_created(null, mannequin)

	FT_ASSERT(!mannequin.familytree_module_signal_bound, "a replayed creation signal must not bind a dummy either")

/datum/unit_test/familytree/fresh_body_is_tracked/Run()
	var/turf/spot = run_loc_floor_bottom_left
	var/mob/living/carbon/human/body = allocate(/mob/living/carbon/human, spot)
	FT_ASSERT_NOTNULL(body, "could not allocate the fresh body")

	FT_ASSERT_NULL(body.ckey, "a body straight out of new() owns no ckey yet, exactly like create_character()")
	FT_ASSERT_NULL(body.mind, "a body straight out of new() owns no mind yet")
	FT_ASSERT_NULL(body.client, "a body straight out of new() owns no client yet")
	FT_ASSERT_NULL(body.job, "a body straight out of new() owns no job yet")

	FT_ASSERT(body.familytree_module_signal_bound, "COMSIG_GLOB_MOB_CREATED fires as the first line of /mob/Initialize(), so ckey/client/mind/job are all null for every player character; gating registration on them drops every single player and nothing rebinds them later")

/datum/unit_test/familytree/courtier_draft_estates/Run()
	var/mob/living/carbon/human/mage = ft_spawn_player()
	var/mob/living/carbon/human/commoner = ft_spawn_player()
	var/mob/living/carbon/human/noble = ft_spawn_player()
	var/mob/living/carbon/human/knight = ft_spawn_player()
	var/mob/living/carbon/human/outlaw = ft_spawn_player()
	mage.mind.assigned_role = allocate(/datum/job/roguetown/magician)
	commoner.mind.assigned_role = allocate(/datum/job/roguetown/servant)
	noble.mind.assigned_role = allocate(/datum/job/roguetown/councillor)
	knight.mind.assigned_role = allocate(/datum/job/roguetown/knight)
	outlaw.mind.assigned_role = allocate(/datum/job/roguetown/wretch)
	ADD_TRAIT(noble, TRAIT_NOBLE, FT_SOURCE)
	knight.noble_rank = NOBLE_RANK_GENTRY

	FT_ASSERT_EQUAL(familytree_get_estate(mage), ESTATE_COMMONER, "court magician is a commoner")
	FT_ASSERT_EQUAL(familytree_get_estate(noble), ESTATE_NOBLE, "noble trait must determine estate")
	FT_ASSERT_EQUAL(familytree_get_estate(knight), ESTATE_NOBLE, "noble rank must determine estate")
	FT_ASSERT(familytree_draft_estates_compatible(mage, commoner, TRUE), "court commoners can marry commoners")
	FT_ASSERT(familytree_draft_estates_compatible(commoner, mage, TRUE), "matching must be symmetric")
	FT_ASSERT(familytree_draft_estates_compatible(noble, knight, TRUE), "court nobles can marry non-court nobles")
	FT_ASSERT(!familytree_draft_estates_compatible(noble, commoner, TRUE), "court noble cannot marry commoner")
	FT_ASSERT_NULL(noble.MarryTo(commoner), "direct marriage must enforce estate rules")
	FT_ASSERT_NULL(noble.spouse_mob, "rejected marriage must not mutate noble spouse pointer")
	FT_ASSERT_NULL(commoner.spouse_mob, "rejected marriage must not mutate commoner spouse pointer")
	noble.allow_cross_estate_marriage = TRUE
	FT_ASSERT(!familytree_draft_estates_compatible(commoner, noble, TRUE), "court noble cannot bypass estate check")
	FT_ASSERT(!familytree_draft_estates_compatible(knight, commoner, TRUE), "non-court noble defaults to noble-only")
	commoner.allow_cross_estate_marriage = TRUE
	FT_ASSERT(!familytree_draft_estates_compatible(knight, commoner, TRUE), "commoner cannot override noble preference")
	knight.allow_cross_estate_marriage = TRUE
	FT_ASSERT(familytree_draft_estates_compatible(knight, commoner, TRUE), "non-court noble can allow mixed marriage")
	FT_ASSERT(familytree_draft_estates_compatible(commoner, knight, TRUE), "mixed marriage must be symmetric")
	FT_ASSERT(familytree_draft_estates_compatible(knight, commoner), "cross estate option must allow mixed relatives")
	FT_ASSERT(familytree_draft_estates_compatible(commoner, knight), "mixed relative matching must be symmetric")
	FT_ASSERT(!familytree_draft_estates_compatible(commoner, noble), "court nobles must not allow mixed relatives")
	FT_ASSERT(!familytree_role_tiers_compatible(mage, outlaw), "high and low status roles must remain incompatible")
	FT_ASSERT(!familytree_draft_estates_compatible(noble, outlaw, TRUE), "court nobles cannot marry outlaws outside their estate")

	mage.mind.assigned_role = allocate(/datum/job/roguetown/seneschal)
	FT_ASSERT_EQUAL(familytree_get_estate(mage), ESTATE_COMMONER, "seneschal without nobility is a commoner")
	mage.mind.assigned_role = allocate(/datum/job/roguetown/archivist)
	FT_ASSERT_EQUAL(familytree_get_estate(mage), ESTATE_COMMONER, "archivist without nobility is a commoner")
	commoner.mind.assigned_role = allocate(/datum/job/roguetown/mercenary)
	ADD_TRAIT(commoner, TRAIT_DEFILED_NOBLE, FT_SOURCE)
	FT_ASSERT_EQUAL(familytree_get_estate(commoner), ESTATE_NOBLE, "defiled nobles must retain political nobility")
	REMOVE_TRAIT(commoner, TRAIT_DEFILED_NOBLE, FT_SOURCE)
	ADD_TRAIT(commoner, TRAIT_NOBLE, FT_SOURCE)
	FT_ASSERT_EQUAL(familytree_get_estate(commoner), ESTATE_NOBLE, "noble subclass or virtue must count regardless of job")

/datum/unit_test/familytree/house_relative_estates/Run()
	var/mob/living/carbon/human/noble = ft_spawn_player()
	var/mob/living/carbon/human/commoner = ft_spawn_player()
	var/mob/living/carbon/human/noble_relative = ft_spawn_player()
	var/mob/living/carbon/human/commoner_relative = ft_spawn_player()
	noble.mind.assigned_role = allocate(/datum/job/roguetown/mercenary)
	noble_relative.mind.assigned_role = allocate(/datum/job/roguetown/mercenary)
	ADD_TRAIT(noble, TRAIT_NOBLE, FT_SOURCE)
	ADD_TRAIT(noble_relative, TRAIT_NOBLE, FT_SOURCE)
	noble.allow_relatives_in_family = TRUE
	commoner.allow_relatives_in_family = TRUE
	noble_relative.allow_relatives_in_family = TRUE
	commoner_relative.allow_relatives_in_family = TRUE
	commoner_relative.allow_cross_estate_marriage = TRUE
	noble.age = AGE_ADULT
	commoner_relative.age = AGE_ADULT

	var/datum/heritage/house = SSfamilytree.familytree_found_new_house(noble, "unit test noble house")
	ft_track_house(house)
	FT_ASSERT_NOTNULL(house, "noble house must exist")
	FT_ASSERT(SSfamilytree.house_allows_relatives(house, noble_relative), "noble relatives must be allowed")
	FT_ASSERT(!SSfamilytree.house_allows_relatives(house, commoner_relative), "commoner cannot override noble preference")
	for(var/role in list("child", "parent", "sibling", "uncle_aunt"))
		FT_ASSERT_NULL(SSfamilytree.familytree_pick_random_relative_assignment(house, commoner_relative, role), "strict noble house must reject every commoner relative role")
		FT_ASSERT_NULL(SSfamilytree.familytree_apply_relative_role_to_anchor(house, commoner_relative, noble.family_member_datum, role), "final assignment must enforce estate rules")
	FT_ASSERT(!SSfamilytree.familytree_new_family_relation_valid(noble, commoner_relative, "sibling"), "mixed siblings require noble opt-in")
	noble.allow_cross_estate_marriage = TRUE
	FT_ASSERT(SSfamilytree.house_allows_relatives(house, commoner_relative), "opted-in noble can accept commoner relatives")
	FT_ASSERT(SSfamilytree.familytree_new_family_relation_valid(noble, commoner_relative, "sibling"), "mixed siblings must be allowed after opt-in")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_pick_random_relative_assignment(house, commoner_relative, "sibling"), "opted-in house must offer mixed sibling role")
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_pick_random_relative_assignment(house, commoner_relative, "uncle_aunt"), "opted-in house must offer mixed uncle/aunt role")
	noble.age = AGE_MIDDLEAGED
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_pick_random_relative_assignment(house, commoner_relative, "child"), "opted-in house must offer mixed child role")
	noble.age = AGE_ADULT
	commoner_relative.age = AGE_MIDDLEAGED
	FT_ASSERT_NOTNULL(SSfamilytree.familytree_pick_random_relative_assignment(house, commoner_relative, "parent"), "opted-in house must offer mixed parent role")
	commoner_relative.age = AGE_ADULT
	FT_ASSERT_EQUAL(noble.MarryTo(commoner), house, "mixed marriage must remain possible")
	FT_ASSERT_EQUAL(familytree_get_estate(commoner), ESTATE_COMMONER, "marriage must not grant nobility")
	FT_ASSERT(SSfamilytree.house_allows_relatives(house, commoner_relative), "mixed house can accept commoner relatives after opt-in")
	var/datum/family_member/strict_member = house.CreateFamilyMember(noble_relative)
	FT_ASSERT_NOTNULL(strict_member, "second noble must join the test house")
	FT_ASSERT(!SSfamilytree.house_allows_relatives(house, commoner_relative), "one noble cannot override another noble's preference")
	noble_relative.allow_cross_estate_marriage = TRUE
	FT_ASSERT(SSfamilytree.house_allows_relatives(house, commoner_relative), "all opted-in nobles allow mixed relatives")
	noble_relative.mind.assigned_role = allocate(/datum/job/roguetown/councillor)
	FT_ASSERT(!SSfamilytree.house_allows_relatives(house, commoner_relative), "court noble cannot opt into mixed relative draft")

	var/datum/heritage/commoner_house = SSfamilytree.familytree_found_new_house(commoner_relative, "unit test commoner house")
	ft_track_house(commoner_house)
	FT_ASSERT_NOTNULL(commoner_house, "commoner house must exist")
	FT_ASSERT(familytree_house_relative_estates_compatible(commoner_house, commoner), "commoner relatives must remain compatible with commoner houses")
	FT_ASSERT(familytree_house_relative_estates_compatible(commoner_house, noble), "opted-in noble can join commoner house as relative")
	noble.allow_cross_estate_marriage = FALSE
	FT_ASSERT(!familytree_house_relative_estates_compatible(commoner_house, noble), "strict noble cannot join commoner house as relative")

/datum/unit_test/familytree/cross_estate_round_prefs/Run()
	var/mob/living/carbon/human/H = ft_spawn_player()
	H.allow_cross_estate_marriage = TRUE
	var/datum/familytree_prefs/locked = SSfamilytree.familytree_get_round_prefs(H, TRUE)
	FT_ASSERT_NOTNULL(locked, "round preference snapshot required")
	FT_ASSERT(locked.allow_cross_estate_marriage, "snapshot must capture estate preference")
	H.allow_cross_estate_marriage = FALSE
	locked.apply_to(H)
	FT_ASSERT(H.allow_cross_estate_marriage, "snapshot must restore estate preference")

/datum/unit_test/familytree/royal_draft_exclusion/Run()
	var/mob/living/carbon/human/courtier = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SIBLING)
	var/mob/living/carbon/human/royal = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SIBLING)
	courtier.mind.assigned_role = allocate(/datum/job/roguetown/magician)
	courtier.allow_relatives_in_family = TRUE
	royal.allow_relatives_in_family = TRUE

	for(var/job_type in list(/datum/job/roguetown/lord, /datum/job/roguetown/lady, /datum/job/roguetown/prince, /datum/job/roguetown/suitor, /datum/job/roguetown/sultan, /datum/job/roguetown/harem))
		royal.mind.assigned_role = allocate(job_type)
		FT_ASSERT(SSfamilytree.familytree_is_reserved_royal(royal), "royal job must be reserved for royal flow")
		FT_ASSERT(!SSfamilytree.familytree_is_new_family_candidate(royal), "royal job must not be a new local family candidate")
		FT_ASSERT(!familytree_draft_estates_compatible(courtier, royal), "courtier exception must not include royal jobs")
		FT_ASSERT(!SSfamilytree.familytree_new_family_relation_valid(courtier, royal, "sibling"), "royal job must not enter local sibling flow")

	royal.mind.assigned_role = allocate(/datum/job/roguetown/suitor)
	royal.noble_rank = NOBLE_RANK_GENTRY
	courtier.noble_rank = NOBLE_RANK_GENTRY
	royal.allow_cross_estate_marriage = TRUE
	royal.desired_relative_role = RELATIVE_SPOUSE
	FT_ASSERT(!familytree_draft_estates_compatible(royal, courtier, TRUE), "suitor cannot enter ordinary spouse draft even with compatible estates")
	FT_ASSERT(!familytree_draft_estates_compatible(courtier, royal, TRUE), "suitor cannot be an incoming spouse candidate")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(royal), "blocked", "suitor must be logged as unavailable")
	var/datum/heritage/old_house = royal.family_datum
	royal.family_datum = SSfamilytree.ruling_family
	var/suitor_search_allowed = SSfamilytree.familytree_royal_spouse_search_allowed(royal)
	royal.family_datum = old_house
	FT_ASSERT(!suitor_search_allowed, "suitor cannot start royal spouse search after joining royal house")
	royal.desired_relative_role = RELATIVE_SIBLING

	royal.mind.assigned_role = allocate(/datum/job/roguetown/hand)
	FT_ASSERT(!SSfamilytree.familytree_is_reserved_royal(royal), "hand must remain eligible for local fallback after declining royal offer")
	FT_ASSERT(SSfamilytree.familytree_is_new_family_candidate(royal), "hand must retain local fallback")
	FT_ASSERT(!SSfamilytree.house_allows_relatives(SSfamilytree.ruling_family, courtier), "ruling family must not be available in ordinary draft")

/datum/unit_test/familytree/royal_spouse_search/Run()
	var/mob/living/carbon/human/prince = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SPOUSE)
	prince.mind.assigned_role = allocate(/datum/job/roguetown/prince)
	prince.noble_rank = NOBLE_RANK_ROYAL
	FT_ASSERT(!SSfamilytree.familytree_royal_spouse_search_allowed(prince), "must not search before royal lineage is assigned")
	var/datum/heritage/old_house = prince.family_datum
	prince.family_datum = SSfamilytree.ruling_family
	var/allowed = SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	prince.desired_relative_role = RELATIVE_SIBLING
	var/sibling_allowed = SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	prince.desired_relative_role = RELATIVE_SPOUSE
	prince.familytree_opted_out = TRUE
	var/optout_allowed = SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	prince.familytree_opted_out = FALSE
	prince.familytree_pref = FAMILY_NONE
	var/disabled_allowed = SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	prince.family_datum = old_house
	FT_ASSERT(allowed, "royal prince can search for a spouse after lineage assignment")
	FT_ASSERT(!sibling_allowed, "royal relative role must not create an additional marriage search")
	FT_ASSERT(!optout_allowed, "royal spouse search must honor opt-out")
	FT_ASSERT(!disabled_allowed, "royal spouse search must honor disabled FamilyTree")

/datum/unit_test/familytree/monarch_spouse_draft_exclusion/Run()
	var/mob/living/carbon/human/monarch = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SPOUSE)
	monarch.noble_rank = NOBLE_RANK_ROYAL
	monarch.polygamy_mode = POLYGAMY_ALLOW_BOTH
	var/mob/living/carbon/human/candidate = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SPOUSE)
	candidate.mind.assigned_role = allocate(/datum/job/roguetown/knight)
	candidate.noble_rank = NOBLE_RANK_GENTRY
	var/mob/living/carbon/human/old_owner = SSfamilytree.current_royal_partner_owner
	var/old_mode = SSfamilytree.current_royal_partner_mode
	var/datum/heritage/old_house = monarch.family_datum
	var/all_modes_blocked = TRUE
	for(var/job_type in list(/datum/job/roguetown/lord, /datum/job/roguetown/sultan))
		monarch.mind.assigned_role = allocate(job_type)
		monarch.family_datum = SSfamilytree.ruling_family
		SSfamilytree.current_royal_partner_owner = monarch
		for(var/mode in list("closed", "consort", "suitor", "harem"))
			SSfamilytree.current_royal_partner_mode = mode
			if(SSfamilytree.familytree_royal_spouse_search_allowed(monarch) || SSfamilytree.familytree_royal_spouse_pair_valid(monarch, candidate) || SSfamilytree.familytree_incoming_spouse_status(monarch) != "blocked" || familytree_draft_estates_compatible(candidate, monarch, TRUE))
				all_modes_blocked = FALSE
	SSfamilytree.current_royal_partner_owner = old_owner
	SSfamilytree.current_royal_partner_mode = old_mode
	monarch.family_datum = old_house
	FT_ASSERT(all_modes_blocked, "monarchs cannot enter automatic spouse draft in any royal partner mode")
	FT_ASSERT_EQUAL(SSfamilytree.get_royal_partner_mode_from_preferences(null), "closed", "missing preferences must not open consort slots")

/datum/unit_test/familytree/royal_lineage_role_mapping/Run()
	var/mob/living/carbon/human/royal = ft_spawn_player(FAMILY_NONE, RELATIVE_ANY)
	for(var/job_type in list(/datum/job/roguetown/lord, /datum/job/roguetown/sultan, /datum/job/roguetown/lady, /datum/job/roguetown/harem))
		royal.mind.assigned_role = allocate(job_type)
		var/status = SSfamilytree.get_royal_status(royal)
		FT_ASSERT(status == FAMILY_FATHER || status == FAMILY_MOTHER, "monarch and special spouses retain royal assignment even with FamilyTree disabled")
	royal.mind.assigned_role = allocate(/datum/job/roguetown/prince)
	FT_ASSERT_EQUAL(SSfamilytree.get_royal_status(royal), FAMILY_PROGENY, "princes retain automatic royal lineage with FamilyTree disabled")

/datum/unit_test/familytree/polygamy_existing_spouse_consent/Run()
	var/mob/living/carbon/human/hub = ft_spawn_player()
	var/mob/living/carbon/human/first = ft_spawn_player()
	var/mob/living/carbon/human/second = ft_spawn_player()
	var/mob/living/carbon/human/third = ft_spawn_player()
	hub.polygamy_mode = POLYGAMY_ALLOW_MULTIPLE
	first.polygamy_mode = POLYGAMY_DISABLED
	second.polygamy_mode = POLYGAMY_ALLOW_BE_SECOND
	third.polygamy_mode = POLYGAMY_ALLOW_BE_SECOND

	FT_ASSERT(familytree_polygamy_compatible(hub, first), "a monogamous character can marry an unmarried poly character")
	var/datum/heritage/house = hub.MarryTo(first)
	ft_track_house(house)
	FT_ASSERT_NOTNULL(house, "first marriage must succeed")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_spouse_count(hub), 1, "first spouse must be recorded")
	FT_ASSERT(!familytree_can_accept_new_spouse(hub), "first spouse's monogamy must block another marriage")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(hub), "blocked", "incoming spouse status must respect first spouse")
	FT_ASSERT(!familytree_polygamy_compatible(hub, second), "consenting newcomer cannot override first spouse")
	FT_ASSERT(!familytree_polygamy_compatible(second, hub), "veto must be symmetric")
	FT_ASSERT_NULL(hub.MarryTo(second), "direct marriage must not bypass the veto")
	FT_ASSERT_NULL(second.family_datum, "rejected marriage must not add the newcomer to a family")
	FT_ASSERT_EQUAL(hub.spouse_mob, first, "rejected marriage must not change the existing spouse reference")

	first.polygamy_mode = POLYGAMY_ALLOW_BE_SECOND
	FT_ASSERT(familytree_polygamy_compatible(hub, second), "all spouses allow polygamy")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(hub), "possible", "consenting first spouse allows incoming marriage")
	FT_ASSERT_EQUAL(hub.MarryTo(second), house, "second marriage must succeed when all spouses consent")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_spouse_count(hub), 2, "both marriages must be recorded")
	FT_ASSERT(familytree_polygamy_compatible(hub, third), "two consenting spouses allow a third spouse")
	first.polygamy_mode = POLYGAMY_ALLOW_MULTIPLE
	FT_ASSERT(!familytree_polygamy_compatible(hub, third), "a non-consenting spouse must veto even when another spouse consents")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(hub), "blocked", "multiple spouses must all consent")
	FT_ASSERT(hub.family_member_datum.RemoveSpouse(first.family_member_datum, TRUE), "divorce must remove the vetoing spouse")
	FT_ASSERT(familytree_polygamy_compatible(hub, third), "former spouses must not veto")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(hub), "possible", "divorce restores availability when remaining spouses consent")
	third.polygamy_mode = POLYGAMY_DISABLED
	FT_ASSERT(!familytree_polygamy_compatible(hub, third), "new spouse must also consent to joining an existing marriage")

/datum/unit_test/familytree/polygamy_lore_and_legacy_spouse/Run()
	var/mob/living/carbon/human/hub = ft_spawn_player()
	var/mob/living/carbon/human/first = ft_spawn_player()
	var/mob/living/carbon/human/second = ft_spawn_player()
	hub.polygamy_mode = POLYGAMY_DISABLED
	hub.patron = GLOB.patronlist[/datum/patron/inhumen/baotha]
	FT_ASSERT_NOTNULL(hub.patron, "Baotha must be present in the global patron registry")
	first.polygamy_mode = POLYGAMY_DISABLED
	second.polygamy_mode = POLYGAMY_ALLOW_BOTH
	hub.spouse_mob = first
	first.spouse_mob = hub
	FT_ASSERT(familytree_can_have_multiple_spouses(hub), "Baotha must retain lore-based permission")
	FT_ASSERT(!familytree_polygamy_compatible(hub, second), "lore must not override a spouse's veto")
	FT_ASSERT(!familytree_polygamy_compatible(second, hub), "legacy spouse pointer must be respected in either direction")
	first.polygamy_mode = POLYGAMY_ALLOW_BE_SECOND
	FT_ASSERT(familytree_polygamy_compatible(hub, second), "lore permission plus spouse consent must allow polygamy")
	FT_ASSERT_EQUAL(SSfamilytree.familytree_incoming_spouse_status(hub), "possible", "legacy spouse consent must be reflected in logs")
	FT_ASSERT(!familytree_can_accept_new_spouse(first), "additional spouse setting does not grant multiple spouses")
	hub.spouse_mob = null
	first.spouse_mob = null

/datum/unit_test/familytree/royal_lineage_arrival_order/proc/ft_check_royal_arrivals(order, monarch_job, partner_job, partner_count)
	var/datum/heritage/old_house = SSfamilytree.ruling_family
	var/mob/living/carbon/human/old_claimant = SSfamilytree.ta_pending_royal_ancestor
	var/datum/heritage/house = new
	house.housename = "Royal test"
	SSfamilytree.ruling_family = house
	SSfamilytree.ta_pending_royal_ancestor = null

	var/mob/living/carbon/human/monarch = ft_spawn_player(FAMILY_NONE, RELATIVE_ANY)
	monarch.mind.assigned_role = allocate(monarch_job)
	var/mob/living/carbon/human/prince = ft_spawn_player(FAMILY_NONE, RELATIVE_SPOUSE)
	prince.mind.assigned_role = allocate(/datum/job/roguetown/prince)
	var/list/partners = list()
	for(var/i in 1 to partner_count)
		var/mob/living/carbon/human/partner = ft_spawn_player(FAMILY_NONE, RELATIVE_ANY)
		partner.mind.assigned_role = allocate(partner_job)
		partners += partner

	var/list/arrivals
	switch(order)
		if("prince-first")
			arrivals = list(prince) + partners + list(monarch)
		if("partner-first")
			arrivals = partners + list(monarch, prince)
		else
			arrivals = list(monarch, prince) + partners
	var/valid = TRUE
	var/monarch_arrived = FALSE
	var/assigned_partners = 0
	for(var/mob/living/carbon/human/H as anything in arrivals)
		var/datum/family_member/member = house.CreateFamilyMember(H)
		if(!member || !SSfamilytree.familytree_link_royal_member(member, SSfamilytree.get_royal_status(H)))
			valid = FALSE
			break
		if(H == monarch)
			monarch_arrived = TRUE
		else if(H in partners)
			assigned_partners++
		if(H.family_datum != house || H.spouse_mob == H)
			valid = FALSE
		if(monarch_arrived)
			if(SSfamilytree.GetCurrentMonarch() != monarch.family_member_datum || house.founder != monarch.family_member_datum || SSfamilytree.familytree_spouse_count(monarch) != assigned_partners)
				valid = FALSE
		else if(SSfamilytree.GetCurrentMonarch() || !house.founder?.royal_lineage_placeholder || SSfamilytree.familytree_spouse_count(H))
			valid = FALSE

	var/datum/family_member/monarch_member = monarch.family_member_datum
	var/datum/family_member/prince_member = prince.family_member_datum
	if(!monarch_member || !prince_member)
		valid = FALSE
	else
		var/list/parents = prince_member.get_parent_members()
		var/list/spouses = monarch_member.get_spouse_members()
		if(!(monarch_member in parents) || parents.len != (partner_count ? 2 : 1) || spouses.len != partner_count || (monarch_member in spouses) || (prince_member in spouses))
			valid = FALSE
		if(prince_member.generation != monarch_member.generation + 1 || SSfamilytree.familytree_royal_spouse_search_allowed(monarch) || SSfamilytree.familytree_royal_spouse_search_allowed(prince))
			valid = FALSE
		for(var/mob/living/carbon/human/partner as anything in partners)
			if(partner.family_datum != house || !(partner.family_member_datum in spouses) || SSfamilytree.familytree_incoming_spouse_status(partner) != "blocked")
				valid = FALSE
	for(var/datum/family_member/member as anything in house.members)
		if(member.royal_lineage_placeholder)
			valid = FALSE
	var/list/issues = list()
	if(SSfamilytree.graph_validate_house(house, issues))
		valid = FALSE
	for(var/datum/family_member/member as anything in house.members.Copy())
		var/mob/living/carbon/human/person = member.person
		house.RemoveFamilyMember(member)
		qdel(member)
		if(istype(person, /mob/living/carbon/human/dummy))
			qdel(person)
	SSfamilytree.drop_family_graph_cache(house)
	SSfamilytree.ruling_family = old_house
	SSfamilytree.ta_pending_royal_ancestor = old_claimant
	qdel(house)
	return valid

/datum/unit_test/familytree/royal_lineage_arrival_order/Run()
	FT_ASSERT(ft_check_royal_arrivals("monarch-first", /datum/job/roguetown/lord, /datum/job/roguetown/lady, 0), "monarch without consort must remain unmarried")
	FT_ASSERT(ft_check_royal_arrivals("monarch-first", /datum/job/roguetown/lord, /datum/job/roguetown/lady, 1), "late consort must link to the monarch and existing prince")
	FT_ASSERT(ft_check_royal_arrivals("prince-first", /datum/job/roguetown/lord, /datum/job/roguetown/lady, 1), "late monarch must replace temporary founder without self-marriage")
	FT_ASSERT(ft_check_royal_arrivals("partner-first", /datum/job/roguetown/lord, /datum/job/roguetown/lady, 1), "early consort must join the ruling house before monarch arrival")
	FT_ASSERT(ft_check_royal_arrivals("prince-first", /datum/job/roguetown/sultan, /datum/job/roguetown/harem, 2), "explicit harem assignment must survive monogamy settings and late sultan arrival")

/datum/unit_test/familytree/royal_spouse_existing_consent/Run()
	var/mob/living/carbon/human/prince = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SPOUSE)
	var/mob/living/carbon/human/partner = ft_spawn_player(FAMILY_PARTIAL, RELATIVE_SPOUSE)
	prince.mind.assigned_role = allocate(/datum/job/roguetown/prince)
	prince.noble_rank = NOBLE_RANK_ROYAL
	prince.polygamy_mode = POLYGAMY_ALLOW_BOTH
	partner.polygamy_mode = POLYGAMY_DISABLED
	var/datum/heritage/old_house = prince.family_datum
	prince.family_datum = SSfamilytree.ruling_family
	prince.spouse_mob = partner
	var/blocked = !SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	partner.polygamy_mode = POLYGAMY_ALLOW_BE_SECOND
	var/allowed = SSfamilytree.familytree_royal_spouse_search_allowed(prince)
	prince.family_datum = old_house
	prince.spouse_mob = null
	FT_ASSERT(blocked, "royal spouse search must honor the existing spouse's veto")
	FT_ASSERT(allowed, "royal spouse search may resume with existing spouse consent")

#undef FT_SOURCE
#undef FT_ASSERT
#undef FT_ASSERT_EQUAL
#undef FT_ASSERT_NOTNULL
#undef FT_ASSERT_NULL

#endif
