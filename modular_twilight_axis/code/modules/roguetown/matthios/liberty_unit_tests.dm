/datum/unit_test/proc/matthios_allocate_datum(datum_type)
	var/datum/instance = new datum_type()
	allocated += instance
	return instance

/datum/unit_test/ta_matthios_defense_compass/Run()
	var/datum/quest/kill/raid/Q = matthios_allocate_datum(/datum/quest/kill/raid)
	var/datum/matthios_racket/R = matthios_allocate_datum(/datum/matthios_racket)
	var/obj/effect/landmark/quest_spawner/generic/landmark = allocate(/obj/effect/landmark/quest_spawner/generic)
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	var/obj/item/old_compass/C = allocate(/obj/item/old_compass)
	R.id = 41
	R.subroute = /datum/trade_subroute/rossan_coast
	R.started_day = matthios_intercept_day()
	Q.source = QUEST_SOURCE_DEFENSE
	Q.region = get_subroute_threat_region(R.subroute)
	Q.pending_landmark_ref = WEAKREF(landmark)
	var/list/old_operations = GLOB.matthios_rackets
	GLOB.matthios_rackets = list()
	GLOB.matthios_rackets[R.subroute] = R
	Q.matthios_toll_ids = list(R.id)
	var/unsigned_destination = Q.matthios_defense_destination()
	Q.quest_receiver_reference = WEAKREF(H)
	C.defense_target = WEAKREF(Q)
	var/claimed_destination = C.get_bearing_destination()
	Q.engaged = TRUE
	var/engaged_destination = C.get_bearing_destination()
	Q.complete = TRUE
	var/completed_destination = C.get_bearing_destination()
	Q.complete = FALSE
	R.id++
	var/replaced_destination = C.get_bearing_destination()
	GLOB.matthios_rackets = old_operations
	TEST_ASSERT_NULL(unsigned_destination, "Compass exposed an unsigned contract")
	TEST_ASSERT_EQUAL(claimed_destination, get_turf(landmark), "Compass did not locate the claimed contract")
	TEST_ASSERT_EQUAL(engaged_destination, get_turf(landmark), "Compass lost an active battle")
	TEST_ASSERT_NULL(completed_destination, "Compass retained a completed contract")
	TEST_ASSERT_NULL(replaced_destination, "Compass tracked a contract for a replaced operation")

/datum/unit_test/ta_matthios_access/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/godless)
	var/datum/crafting_recipe/roguetown/engineering/old_compass/compass_recipe = new
	var/datum/crafting_recipe/roguetown/structure/idol_of_liberty/idol_recipe = new
	allocated += compass_recipe
	allocated += idol_recipe
	TEST_ASSERT(!compass_recipe.can_craft_by(H), "Non-follower can craft compass")
	TEST_ASSERT(!idol_recipe.can_craft_by(H), "Non-follower can craft idol")
	H.mind.teach_crafting_recipe(compass_recipe.type)
	TEST_ASSERT(!compass_recipe.can_craft_by(H), "Learned recipe bypasses faith requirement")
	H.set_patron(/datum/patron/inhumen/matthios)
	TEST_ASSERT(compass_recipe.can_craft_by(H), "Matthios follower cannot craft compass")
	TEST_ASSERT(idol_recipe.can_craft_by(H), "Matthios follower cannot craft idol")
	TEST_ASSERT(compass_recipe.type in H.mind.learned_recipes, "Compass recipe not learned on conversion")
	TEST_ASSERT(idol_recipe.type in H.mind.learned_recipes, "Idol recipe not learned on conversion")
	TEST_ASSERT_NULL(H.mind.special_items["old compass"], "Compass granted on conversion instead of post_equip")
	H.patron.post_equip(H)
	TEST_ASSERT_EQUAL(H.mind.special_items["old compass"], /obj/item/old_compass, "Compass not granted by patron post_equip")
	H.mind.special_items -= "old compass"
	H.set_patron(/datum/patron/godless)
	TEST_ASSERT(!(compass_recipe.type in H.mind.learned_recipes), "Compass recipe kept after conversion away")
	TEST_ASSERT(!(idol_recipe.type in H.mind.learned_recipes), "Idol recipe kept after conversion away")
	TEST_ASSERT(!compass_recipe.can_craft_by(H), "Former follower can craft compass")
	TEST_ASSERT(!idol_recipe.can_craft_by(H), "Former follower can craft idol")
	H.set_patron(/datum/patron/inhumen/matthios)
	TEST_ASSERT_NULL(H.mind.special_items["old compass"], "Claimed compass granted again by conversion")

/datum/unit_test/ta_matthios_contract_interception/Run()
	var/datum/quest/kill/raid/Q = matthios_allocate_datum(/datum/quest/kill/raid)
	var/datum/matthios_racket/R = matthios_allocate_datum(/datum/matthios_racket)
	R.id = 41
	R.subroute = /datum/trade_subroute/rossan_coast
	R.started_day = matthios_intercept_day()
	Q.region = get_subroute_threat_region(R.subroute)
	Q.source = QUEST_SOURCE_DEFENSE
	TEST_ASSERT(!Q.matthios_contract_tagged(), "Ordinary defense contract flagged")
	TEST_ASSERT(!Q.matthios_matches_toll(R), "Unrelated contract matched active operation")
	Q.matthios_toll_ids = list(R.id)
	TEST_ASSERT(Q.matthios_matches_toll(R), "Tagged defense contract did not match operation")
	R.id++
	TEST_ASSERT(!Q.matthios_matches_toll(R), "Old contract matched a new operation on the same road")
	R.id--
	R.started_day = 0
	TEST_ASSERT(!Q.matthios_matches_toll(R), "Unstarted operation matched")
	R.started_day = matthios_intercept_day()
	Q.source = QUEST_SOURCE_POOL
	TEST_ASSERT(!Q.matthios_matches_toll(R), "Ordinary pool contract affected Free Toll")
	Q.source = QUEST_SOURCE_DEFENSE
	TEST_ASSERT(!Q.matthios_can_intercept(), "Unsigned contract can be intercepted")
	var/mob/living/carbon/human/bearer = allocate(/mob/living/carbon/human)
	Q.quest_receiver_reference = WEAKREF(bearer)
	var/list/old_operations = GLOB.matthios_rackets
	GLOB.matthios_rackets = list()
	GLOB.matthios_rackets[R.subroute] = R
	Q.matthios_toll_ids = null
	Q.matthios_tag_tolls()
	var/tagged = Q.matthios_matches_toll(R)
	var/interceptable = Q.matthios_can_intercept()
	R.intercepted_until = world.time + 5 MINUTES
	var/cooldown = matthios_toll_reissue_time(QUEST_RAID, Q.region)
	var/ordinary_cooldown = matthios_toll_reissue_time(QUEST_BLOCKADE_DEFENSE, Q.region)
	Q.engaged = TRUE
	var/engaged_interceptable = Q.matthios_can_intercept()
	Q.engaged = FALSE
	Q.complete = TRUE
	var/completed_interceptable = Q.matthios_can_intercept()
	GLOB.matthios_rackets = old_operations
	TEST_ASSERT(tagged, "Issuing defense contract did not capture operation ID")
	TEST_ASSERT(interceptable, "Signed precombat contract not interceptable")
	TEST_ASSERT(!engaged_interceptable, "Engaged contract can be intercepted")
	TEST_ASSERT(!completed_interceptable, "Completed contract can be intercepted")
	TEST_ASSERT_EQUAL(cooldown, 5 MINUTES, "Reissue cooldown lost")
	TEST_ASSERT_EQUAL(ordinary_cooldown, 0, "Reissue cooldown affects unrelated contracts")
	TEST_ASSERT_EQUAL(matthios_contract_compensation(1000), 250, "Surrender compensation is not 25 percent")
	TEST_ASSERT_EQUAL(matthios_contract_compensation(3), 0, "Compensation rounds above 25 percent")
	TEST_ASSERT_EQUAL(matthios_contract_favor(500), 50, "Incorrect stolen contract favor")
	TEST_ASSERT_EQUAL(matthios_contract_favor(2000), 200, "Stolen contract favor incorrectly capped")

/datum/unit_test/ta_matthios_contract_surrender_parties/Run()
	var/datum/quest/kill/raid/Q = matthios_allocate_datum(/datum/quest/kill/raid)
	var/mob/living/carbon/human/bearer = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/receiver = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/stranger = allocate(/mob/living/carbon/human)
	bearer.mind_initialize()
	bearer.set_patron(/datum/patron/godless)
	receiver.mind_initialize()
	receiver.set_patron(/datum/patron/inhumen/matthios)
	stranger.mind_initialize()
	stranger.set_patron(/datum/patron/godless)
	TEST_ASSERT(!Q.matthios_surrender_parties_valid(receiver, bearer), "Unsigned contract accepted for surrender")
	Q.quest_receiver_reference = WEAKREF(bearer)
	TEST_ASSERT(Q.matthios_surrender_parties_valid(receiver, bearer), "Signed owner's handover to follower rejected")
	TEST_ASSERT(!Q.matthios_surrender_parties_valid(receiver, stranger), "Non-owner allowed to offer voluntary surrender")
	TEST_ASSERT(!Q.matthios_surrender_parties_valid(stranger, bearer), "Non-follower allowed to approve surrender")
	Q.fellowship_roster = list(WEAKREF(receiver))
	TEST_ASSERT(!Q.matthios_surrender_parties_valid(receiver, bearer), "Fellowship member allowed to approve surrender")
	Q.fellowship_roster = list()
	bearer.set_patron(/datum/patron/inhumen/matthios)
	TEST_ASSERT(!Q.matthios_surrender_parties_valid(receiver, bearer), "Follower allowed to surrender own contract")

/datum/unit_test/ta_matthios_contract_neutrality/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/godless)
	var/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/cross = allocate(/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios)
	H.equip_to_slot(cross, SLOT_NECK, TRUE)
	var/datum/quest/kill/raid/Q = matthios_allocate_datum(/datum/quest/kill/raid)
	Q.matthios_toll_ids = list(41)
	TEST_ASSERT(!Q.matthios_neutral_to(H), "Non-follower wearing a cross gained immunity")
	H.set_patron(/datum/patron/inhumen/matthios)
	TEST_ASSERT(Q.matthios_neutral_to(H), "Follower wearing a cross not recognized")
	var/datum/quest/kill/raid/ordinary = matthios_allocate_datum(/datum/quest/kill/raid)
	TEST_ASSERT(!ordinary.matthios_neutral_to(H), "Ordinary contract became neutral")
	H.dropItemToGround(cross)
	TEST_ASSERT(!Q.matthios_neutral_to(H), "Follower without equipped cross gained immunity")
	H.equip_to_slot(cross, SLOT_NECK, TRUE)
	Q.matthios_record_aggressor(H)
	TEST_ASSERT(!Q.matthios_neutral_to(H), "Attacker retained immunity")
	var/datum/quest/kill/blockade_defense/B = matthios_allocate_datum(/datum/quest/kill/blockade_defense)
	TEST_ASSERT(!B.matthios_neutral_to(H), "Ordinary blockade became neutral")
	B.matthios_blockade_contract = TRUE
	TEST_ASSERT(B.matthios_neutral_to(H), "Matthios blockade failed to recognize follower")

/datum/unit_test/ta_matthios_inventory/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/obj/structure/fluff/statue/matthios/idol = allocate(/obj/structure/fluff/statue/matthios)
	var/obj/structure/fluff/statue/evil/legacy_idol = allocate(/obj/structure/fluff/statue/evil)
	TEST_ASSERT(idol in GLOB.matthios_idols, "Matthios idol not registered")
	TEST_ASSERT(!(legacy_idol in GLOB.matthios_idols), "Legacy bandit idol registered as a Matthios idol")
	var/list/supply_stock = idol.liberty_supply_stock()
	TEST_ASSERT_EQUAL(supply_stock[/datum/supply_pack/rogue/Things/goldenapple], 300, "Ambrosia cost is not 300 brotherhood points")
	var/obj/item/storage/backpack/rogue/satchel/satchel = allocate(/obj/item/storage/backpack/rogue/satchel)
	var/obj/item/storage/belt/rogue/pouch/pouch = allocate(/obj/item/storage/belt/rogue/pouch)
	var/obj/item/roguecoin/gold/coins = allocate(/obj/item/roguecoin/gold)
	var/obj/item/roguecoin/gold/ground_coins = allocate(/obj/item/roguecoin/gold)
	H.equip_to_slot(satchel, SLOT_BACK_L, TRUE)
	var/datum/component/storage/outer_storage = satchel.GetComponent(/datum/component/storage)
	var/datum/component/storage/inner_storage = pouch.GetComponent(/datum/component/storage)
	TEST_ASSERT(outer_storage && inner_storage, "Inventory test storage components missing")
	outer_storage.maximum_depth = 3
	TEST_ASSERT(outer_storage.handle_item_insertion(pouch, TRUE), "Could not set up nested pouch")
	TEST_ASSERT(inner_storage.handle_item_insertion(coins, TRUE), "Could not set up coins in pouch")
	TEST_ASSERT(coins in idol.liberty_inventory(H), "Nested coins missing from inventory scan")
	TEST_ASSERT(idol.liberty_item_accessible(coins, H), "Own nested coins not accessible")
	TEST_ASSERT(!(ground_coins in idol.liberty_inventory(H)), "Ground coins included in inventory scan")
	TEST_ASSERT(!idol.liberty_item_accessible(ground_coins, H), "Ground coins accepted as own inventory")
	outer_storage.locked = TRUE
	TEST_ASSERT(!(coins in idol.liberty_inventory(H)), "Coins in locked outer storage exposed")
	TEST_ASSERT(!idol.liberty_item_accessible(coins, H), "Locked ancestor not checked")
	outer_storage.locked = FALSE
	var/original_price = coins.sellprice
	coins.sellprice = 0
	TEST_ASSERT_EQUAL(idol.liberty_listed_value(coins, H), 0, "Worthless coins listed")
	coins.sellprice = 9
	TEST_ASSERT(idol.can_offer_liberty(coins, H), "Cheap treasure rejected by shared offering filter")
	TEST_ASSERT_EQUAL(idol.liberty_listed_value(coins, H), 0, "Cheap treasure listed")
	coins.sellprice = 10
	TEST_ASSERT_EQUAL(idol.liberty_listed_value(coins, H), 10, "Treasure worth ten not listed")
	coins.sellprice = original_price
	var/obj/item/roguekey/key = allocate(/obj/item/roguekey)
	TEST_ASSERT(!idol.liberty_can_donate(key), "Ordinary key accepted as treasure")
	TEST_ASSERT(idol.liberty_remove_offer(coins, H), "Could not remove coins using storage component")
	TEST_ASSERT(!(coins in inner_storage.contents()), "Coins remained in storage after removal")
	TEST_ASSERT(!idol.liberty_item_accessible(coins, H), "Removed coins still accessible")
	TEST_ASSERT(!(coins in idol.liberty_inventory(H)), "Removed coins still present in inventory scan")
	var/credit_before = H.mind.matthios_credit
	var/favor_before = GLOB.matthios_favor
	var/points_before = GLOB.matthios_points
	coins.sellprice = 5
	coins.set_quantity(1)
	H.put_in_hands(coins, forced = TRUE)
	TEST_ASSERT(coins in H.held_items, "Could not hold coins for direct deposit")
	TEST_ASSERT_EQUAL(idol.liberty_listed_value(coins, H), 0, "Cheap coins listed before direct deposit")
	TEST_ASSERT(idol.liberty_offer_by_hand(coins, H), "Direct deposit failed")
	TEST_ASSERT_EQUAL(H.mind.matthios_credit, credit_before + 5, "Direct coin deposit charged a commission or credited incorrectly")
	TEST_ASSERT(QDELETED(coins), "Deposited coins not consumed")
	var/obj/item/ingot/gold/treasure = allocate(/obj/item/ingot/gold)
	H.put_in_hands(treasure, forced = TRUE)
	TEST_ASSERT(treasure in H.held_items, "Could not hold treasure for direct sale")
	treasure.static_price = TRUE
	treasure.unmintable = TRUE
	treasure.atc_sealed = TRUE
	TEST_ASSERT(idol.can_offer_liberty(treasure, H), "ATC-sealed town treasure rejected")
	treasure.stockpile_stamped = TRUE
	TEST_ASSERT(treasure.stockpile_stamp_applies(), "Gold ingot must have an active stockpile stamp")
	TEST_ASSERT(idol.can_offer_liberty(treasure, H), "Stockpile-stamped town treasure rejected")
	var/expected_payout = floor(treasure.get_real_price() * (100 - idol.liberty_commission()) / 100)
	TEST_ASSERT(expected_payout > 0, "Direct sale test treasure has no payout")
	TEST_ASSERT(idol.liberty_offer_by_hand(treasure, H), "Direct treasure sale failed")
	TEST_ASSERT_EQUAL(H.mind.matthios_credit, credit_before + 5 + expected_payout, "Direct treasure sale credited wrong payout")
	TEST_ASSERT(QDELETED(treasure), "Sold treasure not consumed")
	for(var/candlestick_type in list(/obj/item/candle/candlestick/silver, /obj/item/candle/candlestick/silver/single, /obj/item/candle/candlestick/gold, /obj/item/candle/candlestick/gold/single))
		var/obj/item/candle/candlestick = allocate(candlestick_type)
		candlestick.unmintable = TRUE
		candlestick.static_price = TRUE
		H.put_in_hands(candlestick, forced = TRUE)
		TEST_ASSERT(idol.can_offer_liberty(candlestick, H), "Map-placed candlestick rejected")
		var/listed_value = idol.liberty_listed_value(candlestick, H)
		TEST_ASSERT(listed_value >= 10, "Map-placed candlestick missing from offerings")
		var/candlestick_payout = floor(listed_value * (100 - idol.liberty_commission()) / 100)
		var/balance_before = H.mind.matthios_credit
		TEST_ASSERT(idol.liberty_offer_by_hand(candlestick, H), "Map-placed candlestick sale failed")
		TEST_ASSERT_EQUAL(H.mind.matthios_credit, balance_before + candlestick_payout, "Candlestick sale credited wrong payout")
		TEST_ASSERT(QDELETED(candlestick), "Sold candlestick not consumed")
	var/obj/item/candle/candlestick/silver/contraband = allocate(/obj/item/candle/candlestick/silver)
	contraband.unmintable = TRUE
	contraband.atc_sealed = TRUE
	contraband.stockpile_stamped = TRUE
	contraband.mark_matthios_contraband()
	H.put_in_hands(contraband, forced = TRUE)
	TEST_ASSERT(!idol.can_offer_liberty(contraband, H), "Contraband candlestick accepted")
	TEST_ASSERT_EQUAL(GLOB.matthios_favor, favor_before, "Direct sale or deposit increased favor")
	TEST_ASSERT_EQUAL(GLOB.matthios_points, points_before, "Direct sale or deposit increased brotherhood points")

/datum/unit_test/ta_matthios_donation_isolation/Run()
	var/mob/living/carbon/human/donor = allocate(/mob/living/carbon/human)
	donor.set_species(/datum/species/human/northern)
	donor.mind_initialize()
	donor.set_patron(/datum/patron/inhumen/matthios)
	var/mob/living/carbon/human/bandit = allocate(/mob/living/carbon/human)
	bandit.set_species(/datum/species/human/northern)
	bandit.mind_initialize()
	var/datum/antagonist/bandit/B = matthios_allocate_datum(/datum/antagonist/bandit)
	B.owner = bandit.mind
	LAZYADD(bandit.mind.antag_datums, B)
	var/obj/structure/fluff/statue/matthios/idol = allocate(/obj/structure/fluff/statue/matthios)
	TEST_ASSERT(bandit.mind.has_antag_datum(/datum/antagonist/bandit) == B, "Bandit fixture has no antagonist datum")
	var/old_favor = GLOB.matthios_favor
	var/old_points = GLOB.matthios_points
	var/old_bandit_favor = B.favor
	var/old_bandit_donated = B.totaldonated
	var/list/old_players = GLOB.player_list
	var/list/old_stats = GLOB.azure_round_stats
	var/old_state = SSticker.current_state
	GLOB.player_list = list(donor, bandit)
	GLOB.azure_round_stats = list()
	SSticker.current_state = GAME_STATE_PLAYING
	idol.liberty_apply_donation(donor, 100)
	var/favor_delta = GLOB.matthios_favor - old_favor
	var/points_delta = GLOB.matthios_points - old_points
	var/recorded_donation = GLOB.azure_round_stats[STATS_MATTHIOS_BROTHERHOOD_DONATED]
	GLOB.matthios_favor = old_favor
	GLOB.matthios_points = old_points
	GLOB.player_list = old_players
	GLOB.azure_round_stats = old_stats
	SSticker.current_state = old_state
	TEST_ASSERT_EQUAL(favor_delta, 100, "Donation did not increase Matthios favor")
	TEST_ASSERT_EQUAL(points_delta, 100, "Donation did not increase brotherhood points")
	TEST_ASSERT_EQUAL(recorded_donation, 100, "Donation did not update brotherhood round statistic")
	TEST_ASSERT_EQUAL(B.favor, old_bandit_favor, "Matthios donation increased bandit favor")
	TEST_ASSERT_EQUAL(B.totaldonated, old_bandit_donated, "Matthios donation inflated bandit loot")

/datum/unit_test/ta_matthios_provenance/Run()
	var/obj/item/folding_table_stored/original = allocate(/obj/item/folding_table_stored)
	var/obj/structure/table/wood/folding/deployed = allocate(/obj/structure/table/wood/folding)
	var/obj/item/folding_table_stored/packed = allocate(/obj/item/folding_table_stored)
	deployed.inherit_matthios_contraband(original)
	TEST_ASSERT(!deployed.matthios_contraband, "A clean kit tainted a clean table")
	original.mark_matthios_contraband()
	deployed.inherit_matthios_contraband(original)
	TEST_ASSERT(deployed.matthios_contraband, "Deployment lost contraband provenance")
	TEST_ASSERT_NULL(deployed.debris, "Contraband furniture can produce clean debris")
	TEST_ASSERT_NULL(deployed.static_debris, "Contraband furniture can produce clean static debris")
	packed.inherit_matthios_contraband(deployed)
	TEST_ASSERT(packed.matthios_contraband, "Folding lost contraband provenance")
	TEST_ASSERT_EQUAL(packed.get_real_price(), 0, "Folded contraband can be sold")
	TEST_ASSERT(!packed.is_smeltable(), "Folded contraband can be smelted")
	var/obj/item/customblank/blank = allocate(/obj/item/customblank)
	var/obj/item/roguekey/custom/key = allocate(/obj/item/roguekey/custom)
	blank.mark_matthios_contraband()
	key.inherit_matthios_contraband(blank)
	TEST_ASSERT(key.matthios_contraband, "Key lost contraband provenance")
	TEST_ASSERT_EQUAL(key.get_real_price(), 0, "Contraband key can be sold")
	var/obj/item/roguecoin/gold/genuine = allocate(/obj/item/roguecoin/gold, run_loc_floor_bottom_left, 5)
	var/obj/item/roguecoin/gold/counterfeit/fake = allocate(/obj/item/roguecoin/gold/counterfeit, run_loc_floor_bottom_left, 5)
	genuine.merge(fake)
	fake.merge(genuine)
	TEST_ASSERT_EQUAL(genuine.quantity, 5, "Genuine coin stack merged with counterfeit coins")
	TEST_ASSERT_EQUAL(fake.quantity, 5, "Counterfeit coin stack merged with genuine coins")
	TEST_ASSERT_EQUAL(fake.get_real_price(), 0, "Counterfeit coins have real value")
	TEST_ASSERT(!genuine.can_merge_coin(fake), "Pouch merge predicate accepted counterfeit coins")
	TEST_ASSERT(!fake.can_merge_coin(genuine), "Pouch merge predicate accepted genuine coins into counterfeit stack")
	TEST_ASSERT_EQUAL(matthios_counterfeit_type("Rockhill"), /obj/item/roguecoin/goldkrona/counterfeit, "Rockhill uses wrong counterfeit currency")
	TEST_ASSERT_EQUAL(matthios_counterfeit_type("Desert Town"), /obj/item/roguecoin/gold/counterfeit/dinar, "Desert Town uses wrong counterfeit currency")
	var/obj/item/roguecoin/krona = allocate(/obj/item/roguecoin/goldkrona/counterfeit, run_loc_floor_bottom_left, 5)
	var/obj/item/roguecoin/dinar = allocate(/obj/item/roguecoin/gold/counterfeit/dinar, run_loc_floor_bottom_left, 5)
	TEST_ASSERT(krona.matthios_counterfeit && dinar.matthios_counterfeit, "Regional counterfeit flag lost")
	TEST_ASSERT_EQUAL(krona.get_real_price(), 0, "Counterfeit kronas have real value")
	TEST_ASSERT_EQUAL(dinar.get_real_price(), 0, "Counterfeit dinars have real value")
/datum/unit_test/ta_matthios_market/Run()
	var/datum/matthios_market_stock/stock = new
	allocated += stock
	stock.reserve_limit = 5
	var/datum/trade_ship/first = new
	var/datum/trade_ship/second = new
	allocated += first
	allocated += second
	first.dock_state = TRADE_SHIP_STATE_DOCKED
	stock.register_arrival(first)
	TEST_ASSERT(stock.take(20), "Active supplier did not provide unlimited stock")
	TEST_ASSERT_EQUAL(stock.remaining, 5, "Active purchase consumed reserve")
	first.dock_state = TRADE_SHIP_STATE_AVAILABLE
	TEST_ASSERT(stock.take(3), "Post-departure reserve was unavailable")
	TEST_ASSERT_EQUAL(stock.remaining, 2, "Post-departure purchase did not reduce reserve")
	TEST_ASSERT(!stock.take(3), "Oversold the reserve")
	TEST_ASSERT_EQUAL(stock.remaining, 2, "Rejected purchase consumed reserve")
	second.dock_state = TRADE_SHIP_STATE_DOCKED
	stock.register_arrival(second)
	stock.register_arrival(second)
	TEST_ASSERT_EQUAL(stock.remaining, 5, "Repeated arrival did not replenish or stacked reserves")
	second.dock_state = TRADE_SHIP_STATE_DEPARTING
	TEST_ASSERT(stock.has_active_supplier(), "Still-present departing ship is unavailable")
	qdel(second)
	TEST_ASSERT(!stock.has_active_supplier(), "Deleted ship still provides unlimited goods")
	TEST_ASSERT_EQUAL(matthios_market_price(90), 54, "Market price used the cultural discount")
	var/datum/supply_pack/rogue/etrusca/falchion/pack = new
	allocated += pack
	pack.cost = 1
	TEST_ASSERT_EQUAL(matthios_market_pack_price(pack), 54, "Market price used a randomized merchant price")
	TEST_ASSERT_EQUAL(matthios_market_item_reserve(/obj/item/rogueweapon/sword/short/falchion), 5, "Weapon reserve is not five")
	TEST_ASSERT_EQUAL(matthios_market_item_reserve(/obj/item/quiver/bolt/standard), 20, "Ammo reserve is not twenty")
	TEST_ASSERT_EQUAL(matthios_market_item_reserve(/obj/item/reagent_containers/food/snacks/sugar), 30, "Food reserve is not thirty")

/datum/unit_test/ta_matthios_racket_payout/Run()
	TEST_ASSERT_EQUAL(matthios_racket_payout(500, 1), 50, "Incorrect base toll")
	TEST_ASSERT_EQUAL(matthios_racket_payout(500, 3), 150, "Incorrect threat scaling")
	TEST_ASSERT_EQUAL(matthios_racket_payout(2000, 3), 300, "Caravan cap exceeded")
	TEST_ASSERT_EQUAL(matthios_racket_payout(0, 3), 0, "Empty caravan paid")
	TEST_ASSERT_EQUAL(matthios_racket_payout(-100, 2), 0, "Negative caravan paid")
	TEST_ASSERT_EQUAL(matthios_racket_payout(500, 10), 150, "Threat multiplier cap exceeded")
	TEST_ASSERT_EQUAL(matthios_racket_payout(9, 1), 0, "Rounded payout upwards")
	TEST_ASSERT_EQUAL(matthios_racket_share(150, 0, 250), 75, "Incorrect 50% share")
	TEST_ASSERT_EQUAL(matthios_racket_share(150, 250, 400), 45, "Incorrect 30% share")
	TEST_ASSERT_EQUAL(matthios_racket_share(150, 400, 500), 30, "Incorrect 20% share")
	var/whole = matthios_racket_share(7, 0, 166) + matthios_racket_share(7, 166, 333) + matthios_racket_share(7, 333, 500)
	TEST_ASSERT_EQUAL(whole, 7, "Rounding lost or created mammons")

/datum/unit_test/ta_matthios_racket_duration/Run()
	TEST_ASSERT_EQUAL(matthios_racket_days_left(0, 1), 0, "Draft became active")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(3, 2), 0, "Operation activated before start")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(3, 3), 1, "Incorrect initial duration")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(3, 4), 0, "Operation did not expire after one trading day")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(3, 5), 0, "Expired operation reactivated")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(3, 6), 0, "Expired operation reactivated")

/datum/unit_test/ta_matthios_racket_daily_limit/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.mind_initialize()
	var/datum/mind/M = H.mind
	M.matthios_credit = 1000
	TEST_ASSERT(M.matthios_racket_commit(150, 0, 1), "First operation rejected a valid pledge")
	TEST_ASSERT(!M.matthios_racket_commit(101, 0, 1), "Second operation bypassed daily limit")
	TEST_ASSERT_EQUAL(M.matthios_credit, 850, "Rejected pledge consumed funds")
	TEST_ASSERT(M.matthios_racket_commit(100, 200, 1), "Second operation rejected remaining allowance")
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(1), 250, "Daily commitment counted incorrectly")
	M.matthios_credit += 400
	TEST_ASSERT(!M.matthios_racket_commit(1, 0, 1), "Caravan income restored the daily allowance")
	M.matthios_racket_refund(100, 1, 1)
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(1), 150, "Same-day refund failed to release pledge allowance")
	TEST_ASSERT_EQUAL(M.matthios_credit, 1250, "Refund did not restore credit")
	TEST_ASSERT(!M.matthios_racket_commit(51, 450, 1), "Operation overfunded")
	TEST_ASSERT(M.matthios_racket_commit(50, 450, 1), "Exact remaining operation funding rejected")
	TEST_ASSERT(M.matthios_racket_commit(50, 0, 1), "Refunded allowance unavailable on other route")
	TEST_ASSERT(!M.matthios_racket_commit(1, 0, 1), "Cumulative daily cap exceeded after refund")
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(1), 250, "Daily allowance not exhausted")
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(2), 0, "Next trading day did not restore allowance")
	TEST_ASSERT(M.matthios_racket_commit(250, 0, 2), "New trading day rejected full allowance")
	M.matthios_racket_refund(150, 1, 2)
	TEST_ASSERT_EQUAL(M.matthios_credit, 1050, "Previous-day refund did not restore credit")
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(2), 250, "Previous-day refund released today's allowance")
	TEST_ASSERT(!M.matthios_racket_commit(1, 0, 2), "Previous-day refund bypassed today's cap")
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(3), 0, "Third trading day did not restore allowance")
	M.matthios_racket_refund(100, 2, 3)
	TEST_ASSERT_EQUAL(M.matthios_racket_invested_today(3), 0, "Old refund altered unused daily allowance")
	TEST_ASSERT(M.matthios_racket_commit(250, 0, 3), "Full allowance unavailable after old refund")

/datum/unit_test/ta_matthios_racket_multi_route_cap/Run()
	TEST_ASSERT_EQUAL(matthios_racket_capped_share(150, 0, 100), 100, "Uncapped operation lost payout")
	TEST_ASSERT_EQUAL(matthios_racket_capped_share(150, 100, 150), 50, "Uncapped second operation lost payout")
	var/first = matthios_racket_capped_share(350, 0, 200)
	var/second = matthios_racket_capped_share(350, 200, 300)
	var/third = matthios_racket_capped_share(350, 300, 350)
	TEST_ASSERT_EQUAL(first, 171, "Incorrect proportional first route cap")
	TEST_ASSERT_EQUAL(second, 86, "Incorrect proportional second route cap")
	TEST_ASSERT_EQUAL(third, 43, "Incorrect proportional third route cap")
	TEST_ASSERT_EQUAL(first + second + third, 300, "Shared caravan cap exceeded or lost payout")
	TEST_ASSERT_EQUAL(matthios_racket_capped_share(0, 0, 0), 0, "Empty trip allocated payout")

/datum/unit_test/ta_matthios_racket_first_dawn/Run()
	TEST_ASSERT_EQUAL(matthios_racket_day(0), 1, "Roundstart trading day is not one")
	TEST_ASSERT_EQUAL(matthios_racket_day(1), 2, "First dawn did not advance trading day")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(matthios_racket_day(1), matthios_racket_day(1)), 1, "First dawn operation not active")
	TEST_ASSERT_EQUAL(matthios_racket_days_left(matthios_racket_day(1), matthios_racket_day(2)), 0, "First dawn operation did not expire")

/datum/unit_test/ta_matthios_trade_intelligence/Run()
	var/route_a = /datum/trade_subroute/rossan_coast
	var/route_b = /datum/trade_subroute/eastern_shores
	var/list/routes = list("request" = route_a, "offer" = route_b, "tribute" = route_a)
	var/list/revenues = matthios_trade_trip_revenues(routes, 1000, 400, 200)
	TEST_ASSERT_EQUAL(length(revenues), 2, "Mixed trip counted more routes than visited")
	TEST_ASSERT_EQUAL(revenues[route_a], 1200, "Multiple cargo components on one route not combined")
	TEST_ASSERT_EQUAL(revenues[route_b], 400, "Revenue leaked across routes")
	var/list/unmonetized = matthios_trade_trip_revenues(list("offer" = route_a), 0, 0, 0)
	TEST_ASSERT_EQUAL(length(unmonetized), 1, "Non-monetized trip missing")
	TEST_ASSERT_EQUAL(unmonetized[route_a], 0, "Non-monetized trip acquired revenue")
	var/list/row = list("caravans" = 0, "monetized_caravans" = 0, "revenue" = 0, "potential" = list(0, 0, 0))
	matthios_trade_record_revenue(row, 2000)
	matthios_trade_record_revenue(row, 500)
	matthios_trade_record_revenue(row, 0)
	TEST_ASSERT_EQUAL(row["caravans"], 3, "All returned caravans not counted")
	TEST_ASSERT_EQUAL(row["monetized_caravans"], 2, "Zero-income return counted as monetized")
	TEST_ASSERT_EQUAL(row["revenue"], 2500, "Incorrect accumulated trade revenue")
	var/list/potential = row["potential"]
	TEST_ASSERT_EQUAL(potential[1], 250, "Incorrect historical toll at 10%")
	TEST_ASSERT_EQUAL(potential[2], 400, "Incorrect historical toll at 20%")
	TEST_ASSERT_EQUAL(potential[3], 450, "Historical toll did not apply cap per caravan")

/datum/unit_test/ta_matthios_blockade_income/Run()
	TEST_ASSERT_EQUAL(matthios_blockade_income_share(900, 3, 1), 300, "Equal share incorrect")
	var/first = matthios_blockade_income_share(1000, 3, 1)
	var/second = matthios_blockade_income_share(1000, 3, 2)
	var/third = matthios_blockade_income_share(1000, 3, 3)
	TEST_ASSERT_EQUAL(first + second + third, 1000, "Rounding lost blockade income")
	TEST_ASSERT_EQUAL(matthios_blockade_income_share(0, 3, 1), 0, "Zero revenue created payment")
	TEST_ASSERT_EQUAL(matthios_blockade_income_share(1000, 0, 1), 0, "Paid an empty roster")
	var/datum/economic_region/ER = matthios_allocate_datum(/datum/economic_region)
	ER.region_id = "ta_blockade_test"
	ER.subroute = /datum/trade_subroute/rossan_coast
	var/datum/economic_region/other = matthios_allocate_datum(/datum/economic_region)
	other.region_id = "ta_blockade_other"
	other.subroute = /datum/trade_subroute/eastern_shores
	var/datum/standing_order/request/O = matthios_allocate_datum(/datum/standing_order/request)
	O.region_id = ER.region_id
	O.required_items[TRADE_GOOD_WOOD] = 2
	O.day_issued = 1
	O.day_expires = 3
	var/datum/standing_order/request/petition = matthios_allocate_datum(/datum/standing_order/request)
	petition.region_id = ER.region_id
	petition.required_items[TRADE_GOOD_WOOD] = 100
	petition.day_issued = 1
	petition.day_expires = 3
	petition.petitioned = TRUE
	var/datum/standing_order/request/unrelated = matthios_allocate_datum(/datum/standing_order/request)
	unrelated.region_id = other.region_id
	unrelated.required_items[TRADE_GOOD_WOOD] = 100
	unrelated.day_issued = 1
	unrelated.day_expires = 3
	var/list/old_regions = GLOB.economic_regions
	var/list/old_orders = GLOB.standing_order_pool
	var/list/old_offers = GLOB.region_offer_pool
	GLOB.economic_regions = list()
	GLOB.economic_regions[ER.region_id] = ER
	GLOB.economic_regions[other.region_id] = other
	GLOB.standing_order_pool = list(O, petition, unrelated)
	GLOB.region_offer_pool = list()
	var/expected = SSeconomy.compute_order_payout(O)
	var/list/preview = matthios_blockade_income_quote(ER.subroute, 1)
	var/preview_preserved = (O in GLOB.standing_order_pool)
	var/list/payment = matthios_blockade_income_quote(ER.subroute, 1, TRUE)
	var/order_preserved = (O in GLOB.standing_order_pool)
	var/petition_preserved = (petition in GLOB.standing_order_pool)
	var/unrelated_preserved = (unrelated in GLOB.standing_order_pool)
	var/list/repeat = matthios_blockade_income_quote(ER.subroute, 1, TRUE)
	GLOB.economic_regions = old_regions
	GLOB.standing_order_pool = old_orders
	GLOB.region_offer_pool = old_offers
	TEST_ASSERT(expected > 0, "Fixture has no trade value")
	TEST_ASSERT(preview_preserved, "Preview consumed a trade opportunity")
	TEST_ASSERT_EQUAL(preview["total"], expected, "Preview includes unrelated or petitioned orders")
	TEST_ASSERT_EQUAL(payment["total"], expected, "Payment differs from preview")
	TEST_ASSERT(!order_preserved, "Captured order remains available to the crown")
	TEST_ASSERT(petition_preserved, "Paid petition was captured")
	TEST_ASSERT(unrelated_preserved, "Unrelated route order was captured")
	TEST_ASSERT_EQUAL(repeat["total"], 0, "Captured order paid twice")

/datum/unit_test/ta_matthios_zero_revenue_caravan/Run()
	var/old_state = SSticker.current_state
	var/list/old_stats = GLOB.azure_round_stats
	var/list/old_metrics = GLOB.ta_econ_metrics
	var/datum/caravan_trip/trip = matthios_allocate_datum(/datum/caravan_trip)
	trip.matthios_racket_operations = list(list("id" = -1, "request" = TRUE, "multiplier" = 1))
	GLOB.azure_round_stats = list()
	GLOB.ta_econ_metrics = list()
	SSticker.current_state = GAME_STATE_PLAYING
	matthios_racket_trip_pay(trip, 0, 0, 0)
	var/caravans = GLOB.azure_round_stats[STATS_MATTHIOS_RACKET_CARAVANS]
	var/paid = GLOB.azure_round_stats[STATS_MATTHIOS_RACKET_PAID] || 0
	var/list/row = ta_econ_row(GLOB.ta_econ_metrics, "free_toll", "operation_-1")
	var/returned = row["caravans_returned"]
	matthios_racket_trip_pay(trip, 0, 0, 0)
	var/after_repeat = GLOB.azure_round_stats[STATS_MATTHIOS_RACKET_CARAVANS]
	SSticker.current_state = old_state
	GLOB.azure_round_stats = old_stats
	GLOB.ta_econ_metrics = old_metrics
	TEST_ASSERT_EQUAL(caravans, 1, "Zero-income caravan was not counted")
	TEST_ASSERT_EQUAL(returned, 1, "Operation statistics missed a caravan")
	TEST_ASSERT_EQUAL(paid, 0, "Zero-income caravan paid out")
	TEST_ASSERT_EQUAL(after_repeat, 1, "Caravan was counted twice")

/datum/unit_test/ta_matthios_failed_blockade_refund/Run()
	var/old_points = GLOB.matthios_points
	var/old_count = GLOB.matthios_blockades_ordered
	var/old_route = GLOB.matthios_blockade_route
	var/list/old_metrics = GLOB.ta_econ_metrics
	var/route = /datum/trade_subroute/rossan_coast
	GLOB.matthios_points = 0
	GLOB.matthios_blockades_ordered = 1
	GLOB.matthios_blockade_route = route
	GLOB.ta_econ_metrics = list()
	var/refunded = matthios_refund_failed_blockade(route)
	var/points = GLOB.matthios_points
	var/count = GLOB.matthios_blockades_ordered
	var/cleared = isnull(GLOB.matthios_blockade_route)
	var/net_spent = ta_econ_metric_total("brotherhood", "points_spent")
	var/repeated = matthios_refund_failed_blockade(route)
	GLOB.matthios_points = old_points
	GLOB.matthios_blockades_ordered = old_count
	GLOB.matthios_blockade_route = old_route
	GLOB.ta_econ_metrics = old_metrics
	TEST_ASSERT(refunded, "Failed blockade was not refunded")
	TEST_ASSERT_EQUAL(points, -net_spent, "Refund and statistics disagree")
	TEST_ASSERT(points > 0, "Failed blockade refund was zero")
	TEST_ASSERT_EQUAL(count, 0, "Failed blockade consumed a round limit")
	TEST_ASSERT(cleared, "Failed blockade kept the global lock")
	TEST_ASSERT(!repeated, "Failed blockade was refunded twice")

/datum/unit_test/ta_matthios_blockade_tribute_once/Run()
	var/datum/economic_region/ER = matthios_allocate_datum(/datum/economic_region)
	ER.region_id = "ta_blockade_tribute"
	ER.subroute = /datum/trade_subroute/rossan_coast
	ER.tribute_goods = list(TRADE_GOOD_WOOD)
	var/datum/roguestock/stockpile/wood/wood = matthios_allocate_datum(/datum/roguestock/stockpile/wood)
	var/list/old_regions = GLOB.economic_regions
	var/list/old_orders = GLOB.standing_order_pool
	var/list/old_offers = GLOB.region_offer_pool
	var/list/old_stock = SStreasury.stockpile_by_trade_good
	GLOB.economic_regions = list()
	GLOB.economic_regions[ER.region_id] = ER
	GLOB.standing_order_pool = list()
	GLOB.region_offer_pool = list()
	SStreasury.stockpile_by_trade_good = list()
	SStreasury.stockpile_by_trade_good[TRADE_GOOD_WOOD] = wood
	var/list/preview = matthios_blockade_income_quote(ER.subroute, 1)
	var/preview_day = ER.tribute_day
	var/list/payment = matthios_blockade_income_quote(ER.subroute, 1, TRUE)
	var/paid_day = ER.tribute_day
	var/list/repeated = matthios_blockade_income_quote(ER.subroute, 1, TRUE)
	var/list/next_day = matthios_blockade_income_quote(ER.subroute, 2)
	GLOB.economic_regions = old_regions
	GLOB.standing_order_pool = old_orders
	GLOB.region_offer_pool = old_offers
	SStreasury.stockpile_by_trade_good = old_stock
	TEST_ASSERT(preview["total"] > 0, "Tribute fixture has no income")
	TEST_ASSERT_EQUAL(preview_day, -1, "Preview consumed tribute")
	TEST_ASSERT_EQUAL(paid_day, 1, "Captured tribute was not marked consumed")
	TEST_ASSERT_EQUAL(payment["total"], preview["total"], "Tribute payment differs from preview")
	TEST_ASSERT_EQUAL(repeated["total"], 0, "Same tribute collected twice")
	TEST_ASSERT(next_day["total"] > 0, "Next day's tribute was blocked")

/datum/unit_test/ta_matthios_caravan_credit/Run()
	var/datum/mind/first = new
	var/datum/mind/second = new
	var/datum/mind/third = new
	allocated += list(first, second, third)
	var/list/shares = list()
	shares[first] = 250
	shares[second] = 150
	shares[third] = 100
	var/datum/caravan_trip/trip = matthios_allocate_datum(/datum/caravan_trip)
	trip.matthios_racket_operations = list(list("id" = -1, "request" = TRUE, "multiplier" = 3, "shares" = shares, "subroute" = /datum/trade_subroute/rossan_coast))
	var/old_state = SSticker.current_state
	var/list/old_stats = GLOB.azure_round_stats
	var/list/old_metrics = GLOB.ta_econ_metrics
	var/list/old_history = GLOB.matthios_caravan_history
	SSticker.current_state = GAME_STATE_PLAYING
	GLOB.azure_round_stats = list()
	GLOB.ta_econ_metrics = list()
	GLOB.matthios_caravan_history = list()
	matthios_racket_trip_pay(trip, 1000, 1000, 1000)
	var/first_credit = first.matthios_credit
	var/second_credit = second.matthios_credit
	var/third_credit = third.matthios_credit
	var/paid = GLOB.azure_round_stats[STATS_MATTHIOS_RACKET_PAID]
	matthios_racket_trip_pay(trip, 1000, 1000, 1000)
	var/after_repeat = first.matthios_credit + second.matthios_credit + third.matthios_credit
	SSticker.current_state = old_state
	GLOB.azure_round_stats = old_stats
	GLOB.ta_econ_metrics = old_metrics
	GLOB.matthios_caravan_history = old_history
	TEST_ASSERT_EQUAL(first_credit, 150, "50 percent investor was not paid")
	TEST_ASSERT_EQUAL(second_credit, 90, "30 percent investor was not paid")
	TEST_ASSERT_EQUAL(third_credit, 60, "20 percent investor was not paid")
	TEST_ASSERT_EQUAL(paid, 300, "Incorrect aggregate payout")
	TEST_ASSERT_EQUAL(after_repeat, 300, "Caravan paid twice")


/datum/unit_test/ta_matthios_idol_destruction/Run()
	var/obj/structure/fluff/statue/matthios/I = allocate(/obj/structure/fluff/statue/matthios)
	var/mob/living/carbon/human/builder = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/visitor = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/other = allocate(/mob/living/carbon/human)
	for(var/mob/living/carbon/human/H as anything in list(builder, visitor, other))
		H.set_species(/datum/species/human/northern)
		H.mind_initialize()
		H.set_patron(/datum/patron/inhumen/matthios)
	I.liberty_builder = WEAKREF(builder.mind)
	I.liberty_record_interaction(builder)
	I.liberty_record_interaction(visitor)
	I.liberty_record_interaction(visitor)
	TEST_ASSERT_EQUAL(length(I.liberty_visitors), 2, "Duplicate idol visits were recorded")
	I.liberty_apply_loss()
	TEST_ASSERT(builder.has_status_effect(/datum/status_effect/debuff/matthios_idol_builder_lost), "Builder did not receive the stronger penalty")
	TEST_ASSERT(!builder.has_status_effect(/datum/status_effect/debuff/matthios_idol_lost), "Builder received both penalties")
	TEST_ASSERT(visitor.has_status_effect(/datum/status_effect/debuff/matthios_idol_lost), "Visitor was not affected")
	TEST_ASSERT(!visitor.has_status_effect(/datum/status_effect/debuff/matthios_idol_builder_lost), "Visitor received the builder penalty")
	TEST_ASSERT(builder.has_stress_event(/datum/stressevent/matthios_idol_builder_lost), "Builder did not receive stress")
	TEST_ASSERT(visitor.has_stress_event(/datum/stressevent/matthios_idol_lost), "Visitor did not receive stress")
	TEST_ASSERT(!other.has_status_effect(/datum/status_effect/debuff/matthios_idol_lost), "Unrelated follower was affected")
	visitor.remove_status_effect(/datum/status_effect/debuff/matthios_idol_lost)
	I.liberty_apply_loss()
	TEST_ASSERT(!visitor.has_status_effect(/datum/status_effect/debuff/matthios_idol_lost), "Idol loss was processed twice")

/datum/unit_test/ta_matthios_idol_combat/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/obj/structure/fluff/statue/matthios/I = allocate(/obj/structure/fluff/statue/matthios)
	var/obj/item/rogueweapon/sword/W = allocate(/obj/item/rogueweapon/sword)
	H.put_in_hands(W, forced = TRUE)
	H.used_intent = allocate(/datum/intent/sword/strike, H, W)
	var/integrity_before = I.obj_integrity
	H.cmode = FALSE
	I.attackby(W, H, null)
	TEST_ASSERT_EQUAL(I.obj_integrity, integrity_before, "Noncombat interaction damaged the idol")
	TEST_ASSERT(!QDELETED(W) && (W in H.held_items), "Sword was consumed by noncombat interaction")
	H.cmode = TRUE
	I.attackby(W, H, null)
	TEST_ASSERT(I.obj_integrity < integrity_before, "Combat pommel strike did not damage the idol")
	TEST_ASSERT(!QDELETED(W) && (W in H.held_items), "Combat attack consumed the sword")
