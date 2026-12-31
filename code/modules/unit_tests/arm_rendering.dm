/datum/unit_test/arm_rendering/Run()
	var/marking_file = 'icons/mob/body_markings/plain_markings.dmi'
	var/limb_file = 'icons/roguetown/mob/bodies/f/fm.dmi'
	for(var/side in list("l", "r"))
		var/marking_state = "plain_[side]_arm_f"
		var/hand_state = "[side]_hand"
		var/list/split = get_arm_marking_icons(marking_file, marking_state, limb_file, hand_state)
		TEST_ASSERT_EQUAL(length(split), 2, "Expected two marking resources")
		var/icon/body_marking = icon(split[1])
		var/icon/hand_marking = icon(split[2])
		var/icon/original = icon(marking_file, marking_state)
		var/icon/hand = icon(limb_file, hand_state)
		var/foreground_pixels = 0
		for(var/direction in list(SOUTH, NORTH, EAST, WEST))
			for(var/x in 1 to original.Width())
				for(var/y in 1 to original.Height())
					var/source_pixel = original.GetPixel(x, y, null, direction)
					var/body_pixel = body_marking.GetPixel(x, y, "", direction)
					var/hand_pixel = hand_marking.GetPixel(x, y, "", direction)
					if(source_pixel && hand.GetPixel(x, y, null, direction))
						TEST_ASSERT_EQUAL(hand_pixel, source_pixel, "Marking must follow the foreground hand sprite")
						TEST_ASSERT_NULL(body_pixel, "Foreground marking must not be duplicated")
						foreground_pixels++
					else
						TEST_ASSERT_EQUAL(body_pixel, source_pixel, "Other marking pixels must remain on the body layer")
						TEST_ASSERT_NULL(hand_pixel, "Unexpected foreground marking pixel")
		TEST_ASSERT(foreground_pixels > 0, "Expected visible side arm markings")
		TEST_ASSERT_EQUAL(get_arm_marking_icons(marking_file, marking_state, limb_file, hand_state), split, "Split resources should be cached")

/datum/unit_test/armor_sleeve_rendering/Run()
	var/mob/living/carbon/human/H = allocate(/mob/living/carbon/human)
	var/obj/item/clothing/cloak/poncho/fancycoat/coat = allocate(/obj/item/clothing/cloak/poncho/fancycoat)
	TEST_ASSERT(icon_exists(coat.sleeved, "r_fancycoat"), "Right coat sleeve missing")
	TEST_ASSERT(icon_exists(coat.sleeved, "l_fancycoat"), "Left coat sleeve missing")
	TEST_ASSERT(icon_exists(coat.sleeved, "r_fancycoat_f"), "Right slim coat sleeve missing")
	TEST_ASSERT(icon_exists(coat.sleeved, "l_fancycoat_f"), "Left slim coat sleeve missing")
	var/obj/item/clothing/shirt = allocate(/obj/item/clothing/suit/roguetown/shirt)
	shirt.body_parts_covered = CHEST | ARMS
	shirt.sleeved = null
	H.equip_to_slot(shirt, SLOT_SHIRT, TRUE)
	H.equip_to_slot(coat, SLOT_ARMOR, TRUE)
	TEST_ASSERT_EQUAL(H.wear_shirt, shirt, "Shirt was not equipped")
	TEST_ASSERT_EQUAL(H.wear_armor, coat, "Coat was not equipped")
	TEST_ASSERT(!H.should_hide_sleeves_for_layer(ARMORSLEEVE_LAYER), "An inner shirt must not suppress outer armor sleeves")
