/obj/item/clothing/neck/roguetown/collar/bell_collar
	icon = 'modular_twilight_axis/icons/obj/leashes_collars.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/mob/collars_leashes.dmi'

/obj/item/clothing/neck/roguetown/gorget/cursed_collar
	leashable = TRUE

// Crafting recipes for collars and leashes

/datum/crafting_recipe/roguetown/leather/neck/catbell_collar
	name = "catbell collar"
	result = /obj/item/clothing/neck/roguetown/collar/bell/catbell
	reqs = list(/obj/item/natural/hide/cured = 1, /obj/item/catbell = 1)
	tools = list(/obj/item/needle)
	time = 10 SECONDS
	category = "Leatherwork"
	subcategory = CAT_NONE
	always_availible = TRUE

/datum/crafting_recipe/roguetown/leather/neck/cowbell_collar
	name = "cowbell collar"
	result = /obj/item/clothing/neck/roguetown/collar/bell/cowbell
	reqs = list(/obj/item/natural/hide/cured = 1, /obj/item/catbell/cow = 1)
	tools = list(/obj/item/needle)
	time = 10 SECONDS
	category = "Leatherwork"
	subcategory = CAT_NONE
	always_availible = TRUE


/datum/crafting_recipe/roguetown/leather/neck/leather_leash
	name = "leather leash"
	result = /obj/item/leash/leather
	reqs = list(/obj/item/natural/hide/cured = 1)
	tools = list(/obj/item/needle)
	time = 10 SECONDS
	category = "Leatherwork"
	subcategory = CAT_NONE
	always_availible = TRUE

/obj/item/clothing/neck/roguetown/loveamulet
	name = "tears of love amulet"
	desc = "This amulet is made in the southern county of the Black Empire called Sudstal. Faceted with black diamonds, this piece of jewelry symbolizes the pain and sadness that lies beneath the surface of happiness and tranquility."
	icon_state = "loveamulet"
	item_state = "loveamulet"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/neck.dmi'

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/moneta
	examine_highlight_severity = EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD
	examine_highlight_desc = "Странный талисман"
	name = "pierced coin amulet"
	desc = "A simple luck charm - a zenny, pierced by a blade and hanging on a thin iron chain. A tiny inscription upon the amulet's edge reads: «All tyrants will die alone.»"
	icon_state = "matthios"
	item_state = "matthios"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/neck.dmi'

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/moneta/examine(mob/user)
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(istype(H.patron, /datum/patron/inhumen/matthios))
			desc = "A recognizible charm of Matthios' own - a coin shattered, a symbol the pure rejection of wealth by those who would be oppressed with it. The amulet contains no power of its own, yet as you hold it in the palm of your hand, you can feel the promise of freedom empowering you. A tiny inscription upon the amulet's edge reads: «All tyrants will die alone.»"
		else
			desc = "A simple luck charm - a zenny, pierced by a blade and hanging on a thin iron chain. A tiny inscription upon the amulet's edge reads: «All tyrants will die alone.»"
	. = ..()

/obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/spider
	name = "carved talisman" //rising spider
	desc = "'Sacrifice, purification through pain, healing through suffering, duty and fate woven together. If you reach out for every perishing soul, the web will tear, and everyone will drown.'  </br>  </br>The Rising Spider stands apart from the other Beasts of Gronn. Her Priestesses preach that the world is sick, and the sickness cannot be burned away without pain. She demands that suffering be accepted as the price of salvation: part of the tree must rot so that the trunk may survive. Due to alarming similarities between these teachings and the outsider Cult of Salvation, most Gronnic harbors and settlements barely tolerate the followers of the Spider: they are allowed to set up small shrines outside the walls, but are rarely accepted into a clan."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/neck.dmi'
	icon_state = "gronnspider"
	item_state = "gronnspider"

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/darksteel
	name = "darksteel chain mantle"
	desc = "A heavy mantle of blackened darksteel rings that guards the neck and shoulders, and can be drawn up to cover the \
	mouth. A raider's throat is the one place no hunter in the Underdark forgives leaving bare."
	icon_state = "bloodchainmantle"
	item_state = "bloodchainmantle"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	smeltresult = /obj/item/ingot/darksteel

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/darksteel/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/darksteel_rejection)

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/darksteel/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/neck/roguetown/psicross/inhumen/darksteel
	name = "darksteel zcross"
	desc = "'The last enemy that shall be destroyed is death.'"
	icon_state = "zcross_blood"
	item_state = "zcross_blood"
	icon = 'modular_twilight_axis/icons/roguetown/clothing/special/bloodraider.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraider.dmi'
	smeltresult = /obj/item/ingot/darksteel

/obj/item/clothing/neck/roguetown/psicross/inhumen/darksteel/Initialize()
	. = ..()
	AddComponent(/datum/component/darksteel_rejection)

/obj/item/clothing/neck/roguetown/psicross/inhumen/darksteel/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/darksteel/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	if(slot == SLOT_WRISTS || (wrist_display && slot != SLOT_NECK))
		mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraidercross.dmi'
		sleeved = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraidercross.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	return ..()

/obj/item/clothing/neck/roguetown/psicross/inhumen/darksteel/attack_right(mob/user)
	if(!ismob(loc))
		return ..()

	wrist_display = !wrist_display
	to_chat(user, span_info("You adjust \the [src] to [wrist_display ? "display on your wrists" : "display around your neck"]."))
	if(wrist_display)
		mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraidercross.dmi'
		sleeved = 'modular_twilight_axis/icons/roguetown/clothing/special/onmob/bloodraidercross.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	if(isliving(loc))
		var/mob/living/L = loc
		L.regenerate_clothes()
	return ..()

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/shadowmantle
	name = "darkmaille mantle"
	desc = "A mantle of lightless links, heavy across the shoulders. A fitting weight for those who answer to something greater."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/neck.dmi'
	icon_state = "shadowmantle"
	smeltresult = /obj/item/ingot/drow

/obj/item/clothing/neck/roguetown/chaincoif/full/shadowcoif
	name = "full darkmaille coif"
	desc = "A hood of darkened rings that shrouds the head and throat. Whatever stares out from behind it is of no concern to the metal."
	icon = 'modular_twilight_axis/icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'modular_twilight_axis/icons/roguetown/clothing/onmob/neck.dmi'
	icon_state = "fshadowcoif"
	smeltresult = /obj/item/ingot/drow

/obj/item/clothing/neck/roguetown/chaincoif/full/shadowcoif/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			adjustable = CADJUSTED
			if(toggle_icon_state)
				icon_state = "shadowcoif"
			flags_inv = HIDEEARS|HIDEHAIR
			body_parts_covered = NECK|HAIR|EARS|HEAD
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED)
			adjustable = CADJUSTED_MORE
			if(toggle_icon_state)
				icon_state = "shadowcoif_t"
			flags_inv = null
			body_parts_covered = NECK
			body_parts_covered_dynamic = body_parts_covered
			if(ishuman(user))
				var/mob/living/carbon/H = user
				H.update_inv_neck()
				H.update_inv_head()
		else if(adjustable == CADJUSTED_MORE)
			ResetAdjust(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_neck()
			H.update_inv_head()
