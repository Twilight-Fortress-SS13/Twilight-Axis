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

/datum/unit_test/ta_matthios_inventory/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	H.set_species(/datum/species/human/northern)
	H.mind_initialize()
	H.set_patron(/datum/patron/inhumen/matthios)
	var/obj/structure/fluff/statue/matthios/idol = allocate(/obj/structure/fluff/statue/matthios)
	var/obj/structure/fluff/statue/evil/legacy_idol = allocate(/obj/structure/fluff/statue/evil)
	TEST_ASSERT(idol in GLOB.matthios_idols, "Matthios idol not registered")
	TEST_ASSERT(!(legacy_idol in GLOB.matthios_idols), "Legacy bandit idol registered as a Matthios idol")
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
	var/expected_payout = floor(treasure.get_real_price() * (100 - idol.liberty_commission()) / 100)
	TEST_ASSERT(expected_payout > 0, "Direct sale test treasure has no payout")
	TEST_ASSERT(idol.liberty_offer_by_hand(treasure, H), "Direct treasure sale failed")
	TEST_ASSERT_EQUAL(H.mind.matthios_credit, credit_before + 5 + expected_payout, "Direct treasure sale credited wrong payout")
	TEST_ASSERT(QDELETED(treasure), "Sold treasure not consumed")
	TEST_ASSERT_EQUAL(GLOB.matthios_favor, favor_before, "Direct sale or deposit increased favor")
	TEST_ASSERT_EQUAL(GLOB.matthios_points, points_before, "Direct sale or deposit increased brotherhood points")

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
