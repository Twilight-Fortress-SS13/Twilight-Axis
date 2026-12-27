// Класс вреча-антагониста: Красноармеец из 1918 года

/datum/advclass/wretch/ta_red_army
	name = "Red Army Rifleman"
	tutorial = "A blinding flash tore you straight out of a muddy 1918 \
		frontline trench and threw you into a feudal nightmare of kings, \
		priests, and monsters. Your Mosin-Nagant still smells of cordite, \
		your cartridge pouch holds precious few rounds, and your steel \
		bayonet never runs dry. Bring iron discipline to these reactionaries."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/wretch/ta_red_army
	subclass_choices = list(/datum/class_choice/ta_red_army_headgear)
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_blackpowder.ogg")
	class_select_category = CLASS_CAT_RANGER
	category_tags = list(CTAG_WRETCH)
	maximum_possible_slots = 1
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_FIREARMS_MARKSMAN)
	// Баланс на уровне сильных антагов (Heretic Spy / Corsair: 8 статов)
	subclass_stats = list(
		STATKEY_PER = 3,
		STATKEY_WIL = 2,
		STATKEY_CON = 2,
		STATKEY_STR = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/twilight_firearms = SKILL_LEVEL_MASTER,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/engineering = SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" = /obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	extra_context = "Wields a 5-round bolt-action Mosin-Nagant M1891 with \
		detachable spike bayonet and limited 7.62x54mm R ammunition."

/datum/outfit/job/roguetown/wretch/ta_red_army/pre_equip(mob/living/carbon/human/H)
	if(!H || QDELETED(H))
		return
	..()
	H.adjust_blindness(-3)
	H.set_blindness(0)
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/ta_redarmy_greatcoat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/ta_redarmy_gimnasterka
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/ta_redarmy_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/ta_redarmy_boots
	gloves = /obj/item/clothing/gloves/roguetown/leather/ta_redarmy_gloves
	belt = /obj/item/storage/belt/rogue/leather/black
	beltl = /obj/item/quiver/twilight_bullet/ta_mosin_pouch
	beltr = /obj/item/rogueweapon/scabbard/sheath
	backl = /obj/item/storage/backpack/rogue/satchel
	r_hand = /obj/item/gun/ballistic/twilight_firearm/ta_mosin
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/repair_kit = 1,
	)
	to_chat(
		H,
		span_warning("1918 год остался позади. В руках — трёхлинейка со штыком, \
			в подсумке — счётные патроны. ПКМ по винтовке передёргивает \
			затвор, Alt+ПКМ или Shift+ПКМ снимает штык.")
	)
	if(H.mind)
		// Форсируем веру в Маттиоса при появлении
		H.set_patron(/datum/patron/inhumen/matthios)
		wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/red_army(H)

/datum/class_choice/ta_red_army_headgear
	name = "Headgear"
	options = list(
		"Budenovka" = list(
			"desc" = "Warm wool bogatyrka helmet with red star. Grants +1 SPD.",
			"head" = /obj/item/clothing/head/roguetown/helmet/leather/ta_redarmy_budenovka,
			"stats" = list(STATKEY_SPD = 1),
		),
		"Adrian M1915 Steel Helmet" = list(
			"desc" = "Olive-steel infantry helmet with comb and red star. Grants +1 CON.",
			"head" = /obj/item/clothing/head/roguetown/helmet/skullcap/ta_redarmy_adrian,
			"stats" = list(STATKEY_CON = 1),
		),
		"Service Cap" = list(
			"desc" = "Light peaked cap with clear field of view. Grants +1 PER, +1 SPD.",
			"head" = /obj/item/clothing/head/roguetown/armingcap/ta_redarmy_cap,
			"stats" = list(STATKEY_PER = 1, STATKEY_SPD = 1),
		),
	)

/datum/wanted_bounty/wretch/ta_optional/red_army/apply_unknown(mob/living/carbon/human/H)
	if(!H)
		return
	to_chat(
		H,
		span_warning("Местные ещё не знают ни моего имени, ни грома моей винтовки.")
	)

/datum/wanted_bounty/wretch/ta_optional/red_army/apply_wanted_bonus(
	mob/living/carbon/human/H,
	list/answers
)
	if(!H)
		return
	H.change_stat(STATKEY_WIL, 1)
	H.change_stat(STATKEY_SPD, 1)
	// Дополнительный запас из 5 патронов за известность и розыск
	for(var/i in 1 to TA_MOSIN_MAG_SIZE)
		var/obj/item/round = new /obj/item/ammo_casing/caseless/rogue/ta_mosin_762()
		H.equip_to_slot_or_del(round, SLOT_IN_BACKPACK, TRUE)
	to_chat(
		H,
		span_warning("Слухи о чужаке с громовой палкой уже разлетелись по округе. \
			За пазухой нашлась лишняя обойма.")
	)

#undef TA_MOSIN_CALIBER
#undef TA_MOSIN_MAG_SIZE
#undef TA_MOSIN_POUCH_MAX
#undef TA_MOSIN_POUCH_START
#undef TA_MOSIN_BULLET_DAMAGE
#undef TA_MOSIN_BULLET_BURN
#undef TA_MOSIN_EFFECTIVE_RANGE
#undef TA_MOSIN_BOLT_BASE
#undef TA_MOSIN_BOLT_MIN
#undef TA_MOSIN_BOLT_SKILL_STEP
#undef TA_MOSIN_LOAD_TIME
#undef TA_MOSIN_BAYONET_ATTACH_TIME
#undef TA_MOSIN_BAYONET_DETACH_TIME
#undef TA_MOSIN_FORCE_BASE
#undef TA_MOSIN_FORCE_WIELDED
#undef TA_MOSIN_FORCE_BAYONET
#undef TA_MOSIN_FORCE_BAYONET_WIELDED
#undef TA_MOSIN_POWDER_NAME
