// Класс вреча-антагониста: Красноармеец из 1918 года (Стрелок / Комиссар)

/datum/advclass/wretch/ta_red_army
	name = "Red Army Vanguard"
	tutorial = "A blinding flash tore you straight out of a muddy 1918 \
		frontline trench and threw you into a feudal nightmare of kings, \
		priests, and monsters. Serve as a frontline Rifleman with a 5-round \
		Mosin-Nagant and spike bayonet, or take command as a Commissar in \
		black leather armed with a semi-auto Mauser C96 and a razor-sharp \
		NKVD Finka. Bring iron discipline to these reactionaries."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/wretch/ta_red_army
	subclass_choices = list(
		/datum/class_choice/ta_red_army_role,
		/datum/class_choice/ta_red_army_headgear,
	)
	cmode_music = sound("modular_twilight_axis/firearms/sound/music/combat_blackpowder.ogg")
	class_select_category = CLASS_CAT_RANGER
	category_tags = list(CTAG_WRETCH)
	maximum_possible_slots = 1
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_FIREARMS_MARKSMAN)
	// Базовые статы общие для обоих подклассов (вес 7: STR*2 + PER + WIL + CON)
	// Стрелок добирает +1 PER, +1 CON (+головной убор); Комиссар добирает +2 SPD (ровно +11)
	subclass_stats = list(
		STATKEY_PER = 2,
		STATKEY_WIL = 2,
		STATKEY_CON = 1,
		STATKEY_STR = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/twilight_firearms = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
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
	extra_context = "Choose between Rifleman (Mosin-Nagant M1891 with bayonet) \
		or Commissar (leather coat, semi-auto 10-round Mauser C96, and NKVD Finka)."

/datum/outfit/job/roguetown/wretch/ta_red_army/pre_equip(mob/living/carbon/human/H)
	if(!H || QDELETED(H))
		return
	..()
	H.adjust_blindness(-3)
	H.set_blindness(0)
	// Дефолтная экипировка Стрелка (также используется для превью персонажа)
	head = /obj/item/clothing/head/roguetown/helmet/leather/ta_redarmy_budenovka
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
	if(H.mind)
		// Форсируем веру в Маттиоса при появлении
		H.set_patron(/datum/patron/inhumen/matthios)
		wanted_bounty = new /datum/wanted_bounty/wretch/ta_optional/red_army(H)

/datum/class_choice/ta_red_army_role
	name = "Role"
	desc = "Choose your 1918 specialization."
	options = list(
		"Rifleman" = list(
			"desc" = "Frontline rifleman in greatcoat with 5-round Mosin-Nagant M1891, detachable bayonet, and headgear choice.",
			"stats" = list(
				STATKEY_PER = 1,
				STATKEY_CON = 1,
			),
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN,
			),
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/ta_redarmy_greatcoat,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/ta_redarmy_pants,
			"gloves" = /obj/item/clothing/gloves/roguetown/leather/ta_redarmy_gloves,
			"beltl" = /obj/item/quiver/twilight_bullet/ta_mosin_pouch,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath,
			"r_hand" = /obj/item/gun/ballistic/twilight_firearm/ta_mosin,
		),
		"Commissar" = list(
			"desc" = "Political commissar in black leather coat with 10-round semi-auto Mauser C96 and NKVD Finka dagger.",
			// Итого у Комиссара: SPD +2 (вес 4), STR +1 (вес 2), PER +2, WIL +2, CON +1 = ровно +11
			"stats" = list(
				STATKEY_SPD = 2,
			),
			"skills" = list(
				/datum/skill/combat/knives = SKILL_LEVEL_MASTER,
				/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
			),
			"head" = /obj/item/clothing/head/roguetown/armingcap/ta_commissar_cap,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/ta_commissar_coat,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/ta_commissar_pants,
			"gloves" = /obj/item/clothing/gloves/roguetown/leather/ta_commissar_gloves,
			"beltl" = /obj/item/quiver/twilight_bullet/ta_mauser_pouch,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/ta_finka_nkvd,
			"r_hand" = /obj/item/gun/ballistic/twilight_firearm/arquebus_pistol/ta_mauser_c96,
		),
	)

/datum/class_choice/ta_red_army_role/post_equip(mob/living/carbon/human/H, option)
	if(!H || QDELETED(H))
		return
	if(option == "Commissar")
		to_chat(
			H,
			span_warning("1918 год остался позади, но революционная бдительность \
				при тебе. В руке — десятизарядный самозарядный Маузер, на поясе — \
				наградные ножны с Финкой НКВД и подсумок. Клик подсумком по Маузеру \
				быстро дозаряжает обойму.")
		)
	else
		to_chat(
			H,
			span_warning("1918 год остался позади. В руках — трёхлинейка со штыком, \
				в подсумке — счётные патроны. ПКМ по винтовке передёргивает \
				затвор, Alt+ПКМ или Shift+ПКМ снимает штык.")
		)

/datum/class_choice/ta_red_army_headgear
	name = "Headgear"
	requires = list("Role" = "Rifleman")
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
		span_warning("Местные ещё не знают ни моего имени, ни грома моего оружия.")
	)

/datum/wanted_bounty/wretch/ta_optional/red_army/apply_wanted_bonus(
	mob/living/carbon/human/H,
	list/answers
)
	if(!H)
		return
	H.change_stat(STATKEY_WIL, 1)
	H.change_stat(STATKEY_SPD, 1)
	if(answers?["Role"] == "Commissar")
		// Дополнительная обойма из 10 патронов к Маузеру за известность и розыск
		for(var/i in 1 to 10)
			var/obj/item/round = new /obj/item/ammo_casing/caseless/rogue/ta_mauser_763()
			H.equip_to_slot_or_del(round, SLOT_IN_BACKPACK, TRUE)
		to_chat(
			H,
			span_warning("Весть о комиссаре в чёрной кожанке уже разлетелась по округе. \
				В сумке нашлась запасная обойма к Маузеру.")
		)
	else
		// Дополнительный запас из 5 патронов к Мосинке за известность и розыск
		for(var/i in 1 to 5)
			var/obj/item/round = new /obj/item/ammo_casing/caseless/rogue/ta_mosin_762()
			H.equip_to_slot_or_del(round, SLOT_IN_BACKPACK, TRUE)
		to_chat(
			H,
			span_warning("Слухи о чужаке с громовой палкой уже разлетелись по округе. \
				За пазухой нашлась лишняя обойма.")
		)
