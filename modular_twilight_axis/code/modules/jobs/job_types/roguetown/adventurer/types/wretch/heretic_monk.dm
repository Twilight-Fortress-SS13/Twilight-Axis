
/datum/advclass/wretch/heretic/monk
	name = "Heretic Monk"
	tutorial = "Strong in body and spirit, you spread the truth through violence and word in equal measures. You eschew burdening armor in favor of physical prowess."
	allowed_sexes = list(MALE, FEMALE)
	outfit = /datum/outfit/job/roguetown/wretch/hereticmonk
	class_select_category = CLASS_CAT_CLERIC
	category_tags = list(CTAG_WRETCH)
	traits_applied = list(TRAIT_RITUALIST, TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN)
	maximum_possible_slots = 2
	//+9 weighted stat total. Atgervi Shaman's stats 1:1.
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 2,
		STATKEY_WIL = 1,
		STATKEY_SPD = 1,
		STATKEY_INT = -1,
		STATKEY_PER = -1
	)
	subclass_skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE, //As a treat.
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/sewing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/labor/farming = SKILL_LEVEL_APPRENTICE,
	) //Similar-ish to Church Acolyte's. You get a bunch of utility skills because you are, THEORETICALLY, less of a turbo fragger class than your speedy and tanky cousins.
	extra_context = "This subclass gain the Wound Heal miracle and the Convert Heretic spell."
	subclass_choices = list(
		/datum/class_choice/ta_wretch_heretic_monk_subtype,
		/datum/class_choice/ta_wretch_heretic_monk_weapon/eastern,
		/datum/class_choice/ta_wretch_heretic_monk_weapon/atgervi,
		/datum/class_choice/ta_wretch_heretic_monk_weapon/disgraced,
		/datum/class_choice/ta_wretch_heretic_monk_weapon/itirenant,
	)
/datum/outfit/job/roguetown/wretch/hereticmonk
	has_loadout = TRUE

/datum/outfit/job/roguetown/wretch/hereticmonk/pre_equip(mob/living/carbon/human/H)
	..()
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/rogueweapon/huntingknife
	if(HAS_TRAIT(H, TRAIT_PSYDONIAN_GRIT))
		backl = /obj/item/storage/backpack/rogue/satchel/otavan
	else
		backl = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/ritechalk = 1,
		/obj/item/flashlight/flare/torch/lantern/prelit = 1,
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot = 1,	//Small health vial
		)
	H.set_blindness(0)
	if(H.mind)
		if(H.mind.current)
			H.mind.current.faction += "[H.name]_faction"
		var/datum/devotion/C = new /datum/devotion(H, H.patron)
		C.grant_miracles(H, cleric_tier = CLERIC_T3, passive_gain = CLERIC_REGEN_MAJOR, devotion_limit = CLERIC_REQ_3, start_maxed = FALSE)
		wretch_select_bounty(H)

	// You can convert those the church has shunned.
	H.mind?.AddSpell(new /datum/action/cooldown/spell/convert_heretic)
	H.mind?.AddSpell(new /datum/action/cooldown/spell/miracle/intervention)
	if(istype (H.patron, /datum/patron/inhumen/zizo))
		if(H.mind)
			H.mind.current.faction += "[H.name]_faction"
		ADD_TRAIT(H, TRAIT_GRAVEROBBER, TRAIT_GENERIC)

/datum/outfit/job/roguetown/wretch/hereticmonk/choose_loadout(mob/living/carbon/human/H)
	. = ..()
	var/gronnic_loadout = class_answers && class_answers["Monk Subtype"] == "Atgervi Shaman"
	var/static/list/gronnic_crosses = list(
		/datum/patron/inhumen/zizo = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn,
		/datum/patron/inhumen/matthios = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn,
		/datum/patron/inhumen/baotha = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn,
		/datum/patron/inhumen/graggar = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn,
		/datum/patron/divine/abyssor = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn,
		/datum/patron/divine/dendor = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn,
	)
	switch(H.patron?.type)
		if(/datum/patron/inhumen/zizo)
			H.cmode_music = 'sound/music/combat_heretic.ogg'
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/inhumen/iron, SLOT_RING, TRUE)
			H.equip_to_slot_or_del(new /obj/item/book/rogue/bibble/zizo,SLOT_IN_BACKPACK, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
		if(/datum/patron/inhumen/matthios)
			H.cmode_music = 'sound/music/combat_matthios.ogg'
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/misc/stealing, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/sneaking, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/lockpicking, 1, TRUE)
		if(/datum/patron/inhumen/baotha)
			H.cmode_music = 'sound/music/combat_baotha.ogg'
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/misc/medicine, 1, TRUE)
			H.adjust_skillrank(/datum/skill/craft/cooking, 2, TRUE)
			H.adjust_skillrank(/datum/skill/craft/alchemy, 1, TRUE)
		if(/datum/patron/inhumen/graggar)
			H.cmode_music = 'sound/music/combat_graggar.ogg'
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, 1, TRUE)
		if(/datum/patron/divine/astrata)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/astrata, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
		if(/datum/patron/divine/abyssor)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/abyssor, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/labor/fishing, 2, TRUE)
			H.grant_language(/datum/language/abyssal)
			ADD_TRAIT(H, TRAIT_WATERBREATHING, TRAIT_GENERIC)
		if(/datum/patron/divine/xylix)
			H.cmode_music = 'sound/music/combat_jester.ogg'
			H.adjust_skillrank(/datum/skill/misc/climbing, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/lockpicking, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/music, 1, TRUE)
		if(/datum/patron/divine/dendor)
			H.cmode_music = 'sound/music/cmode/garrison/combat_warden.ogg'
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/dendor, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/labor/farming, 1, TRUE)
			H.adjust_skillrank(/datum/skill/misc/climbing, 1, TRUE)
		if(/datum/patron/divine/necra)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/necra, SLOT_RING, TRUE)
			ADD_TRAIT(H, TRAIT_GRAVEROBBER, TRAIT_GENERIC)
			H.adjust_skillrank_up_to(/datum/skill/misc/medicine, 2, TRUE)
		if(/datum/patron/divine/pestra)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/pestra, SLOT_RING, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/medicine, 4, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, 3, TRUE)
			ADD_TRAIT(H, TRAIT_NOSTINK, TRAIT_GENERIC)
			ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC)
		if(/datum/patron/divine/eora)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/eora, SLOT_RING, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/misc/medicine, 4, TRUE)
			H.adjust_skillrank_up_to(/datum/skill/craft/alchemy, 3, TRUE)
			H.adjust_skillrank(/datum/skill/labor/farming, 2, TRUE)
			H.equip_to_slot(new /obj/item/reagent_containers/eoran_seed, SLOT_HANDS, TRUE)
		if(/datum/patron/divine/noc)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/noc, SLOT_RING, TRUE)
			ADD_TRAIT(H, TRAIT_ALCHEMY_EXPERT, TRAIT_GENERIC)
			H.adjust_skillrank(/datum/skill/misc/reading, 3, TRUE)
			H.adjust_skillrank(/datum/skill/craft/alchemy, 1, TRUE)
			H.adjust_skillrank(/datum/skill/magic/arcane, 1, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
		if(/datum/patron/divine/ravox)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/ravox, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/misc/athletics, 1, TRUE)
			H.adjust_skillrank(/datum/skill/magic/holy, 1, TRUE)
		if(/datum/patron/divine/malum)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/malum, SLOT_RING, TRUE)
			H.adjust_skillrank(/datum/skill/craft/blacksmithing, 1, TRUE)
			H.adjust_skillrank(/datum/skill/craft/armorsmithing, 1, TRUE)
			H.adjust_skillrank(/datum/skill/craft/weaponsmithing, 1, TRUE)
			H.adjust_skillrank(/datum/skill/craft/smelting, 1, TRUE)
			H.adjust_skillrank(/datum/skill/labor/lumberjacking, 2, TRUE)
			ADD_TRAIT(H, TRAIT_SMITHING_EXPERT, TRAIT_GENERIC)
		if(/datum/patron/old_god)
			H.change_stat(STATKEY_WIL, 2)
			H.equip_to_slot_or_del(new /obj/item/clothing/neck/roguetown/psicross/silver, SLOT_RING, TRUE)
	if(gronnic_loadout)
		var/cross_type = gronnic_crosses[H.patron?.type]
		if(cross_type)
			var/obj/item/clothing/neck/equipped_cross = H.get_item_by_slot(SLOT_RING)
			if(equipped_cross)
				qdel(equipped_cross)
			H.equip_to_slot_or_del(new cross_type, SLOT_RING, TRUE)

/datum/class_choice/ta_wretch_heretic_monk_subtype
	name = "Monk Subtype"
	options = list(
		"Itinerant Monk" = list(
			"head" = /obj/item/clothing/head/roguetown/headband/monk,
			"neck" = /obj/item/clothing/neck/roguetown/leather,
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/pugilist,
			"armor" = /obj/item/clothing/suit/roguetown/shirt/robe/monk,
			"shirt" = /obj/item/clothing/suit/roguetown/armor/gambeson,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced,
			),
		"Eastern Custodian" = list(
			"head" = /obj/item/clothing/head/roguetown/mentorhat,
			"gloves" = /obj/item/clothing/gloves/roguetown/eastgloves1,
			"armor" = /obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced,
			),
		"Atgervi Shaman" = list(
			"head" = /obj/item/clothing/head/roguetown/helmet/leather/shaman_hood,
			"gloves" = /obj/item/clothing/gloves/roguetown/angle/gronnfur,
			"armor" = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/atgervi,
			"shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt,
			"pants" = /obj/item/clothing/under/roguetown/trou/leather/atgervi,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/atgervi,
			),
		"Disgraced Disciple (Natural Armor)" = list(
			"head" = /obj/item/clothing/head/roguetown/roguehood/psydon,
			"mask" = /obj/item/clothing/head/roguetown/helmet/blacksteel/psythorns,
			"gloves" = /obj/item/clothing/gloves/roguetown/bandages/weighted,
			"armor" = /obj/item/clothing/suit/roguetown/armor/regenerating/skin/disciple,
			"pants" = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan,
			"wrists" = /obj/item/clothing/wrists/roguetown/bracers/psythorns,
			"cloak" = /obj/item/clothing/cloak/tabard/psydontabard/alt,
			"shoes" = /obj/item/clothing/shoes/roguetown/boots/psydonboots,
			),
	)

/datum/class_choice/ta_wretch_heretic_monk_subtype/get_options(mob/living/carbon/human/H)
	. = ..()
	var/client/player = H?.client
	if(!(H.dna.species.type in NON_DWARVEN_RACE_TYPES))
		. -= "Eastern Custodian"
	if(!istype(player.prefs.virtue_origin, /datum/virtue/origin/gronn))
		. -= "Atgervi Shaman"
	if(!istype(H.patron, /datum/patron/old_god))
		. -= "Disgraced Disciple (Natural Armor)"

/datum/class_choice/ta_wretch_heretic_monk_weapon
	name = "Weapon"
	options = list(
		"Unarmed" = list(
			"traits" = list(TRAIT_CIVILIZEDBARBARIAN),
			"skills" = list(/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT),
		),
		"Glaive" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"backr" = /obj/item/rogueweapon/scabbard/gwstrap,
		),
		"Quarterstaff" = list(
			"skills" = list(/datum/skill/combat/staves = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/woodstaff/quarterstaff/steel,
		),
		"Sword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
		),
		"Faith" = list(
			"traits" = list(TRAIT_HOMESTEAD_EXPERT, TRAIT_ALCHEMY_EXPERT, TRAIT_MEDICINE_EXPERT),
			"skills" = list(/datum/skill/magic/holy = SKILL_LEVEL_MASTER, /datum/skill/misc/medicine = SKILL_LEVEL_MASTER),
		)
	)

/datum/class_choice/ta_wretch_heretic_monk_weapon/eastern
	name = "Eastern Custodian Weapon"
	requires = list("Monk Subtype" = "Eastern Custodian")

/datum/class_choice/ta_wretch_heretic_monk_weapon/eastern/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Unarmed")
			outfit.beltr = /obj/item/clothing/gloves/roguetown/knuckles
		if("Glaive")
			outfit.l_hand = /obj/item/rogueweapon/spear/naginata
		if("Quarterstaff")
			outfit.backr = /obj/item/rogueweapon/woodstaff/quarterstaff/steel
		if("Sword")
			outfit.beltr = /obj/item/rogueweapon/scabbard/sword/kazengun
			outfit.l_hand = /obj/item/rogueweapon/sword/sabre/mulyeog
		if("Faith")
			if(istype(H.patron, /datum/patron/divine))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
			if(istype(H.patron, /datum/patron/inhumen))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
			if(istype(H.patron, /datum/patron/old_god))
				H.mind.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //THROW ZE ROCKS!

/datum/class_choice/ta_wretch_heretic_monk_weapon/atgervi
	name = "Atgervi Shaman Weapon"
	requires = list("Monk Subtype" = "Atgervi Shaman")

/datum/class_choice/ta_wretch_heretic_monk_weapon/atgervi/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Unarmed")
			outfit.l_hand = /obj/item/rogueweapon/handclaw/gronn
		if("Glaive")
			outfit.l_hand = /obj/item/rogueweapon/halberd/glaive
		if("Quarterstaff")
			outfit.backr = /obj/item/rogueweapon/woodstaff/quarterstaff/steel
		if("Sword")
			outfit.beltr = /obj/item/rogueweapon/scabbard/sword
			outfit.l_hand = /obj/item/rogueweapon/sword/short/messer
		if("Faith")
			if(istype(H.patron, /datum/patron/divine))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
			if(istype(H.patron, /datum/patron/inhumen))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
			if(istype(H.patron, /datum/patron/old_god))
				H.mind.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //THROW ZE ROCKS!

/datum/class_choice/ta_wretch_heretic_monk_weapon/disgraced
	name = "Disgraced Disciple Weapon"
	requires = list("Monk Subtype" = "Disgraced Disciple (Natural Armor)")

/datum/class_choice/ta_wretch_heretic_monk_weapon/disgraced/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Unarmed")
			outfit.l_hand = /obj/item/clothing/gloves/roguetown/knuckles/silver/psy
		if("Glaive")
			outfit.l_hand = /obj/item/rogueweapon/halberd/glaive
		if("Quarterstaff")
			outfit.backr = /obj/item/rogueweapon/woodstaff/quarterstaff/steel
		if("Sword")
			outfit.beltr = /obj/item/rogueweapon/scabbard/sword
			outfit.l_hand = /obj/item/rogueweapon/sword/long/oldpsysword
		if("Faith")
			if(istype(H.patron, /datum/patron/divine))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
			if(istype(H.patron, /datum/patron/inhumen))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
			if(istype(H.patron, /datum/patron/old_god))
				H.mind.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //THROW ZE ROCKS!

/datum/class_choice/ta_wretch_heretic_monk_weapon/itirenant
	name = "Itinerant Monk Weapon"
	requires = list("Monk Subtype" = "Itinerant Monk")

/datum/class_choice/ta_wretch_heretic_monk_weapon/itirenant/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	. = ..()
	switch(option)
		if("Unarmed")
			outfit.l_hand = /obj/item/clothing/gloves/roguetown/knuckles
		if("Glaive")
			outfit.l_hand = /obj/item/rogueweapon/halberd/glaive
		if("Quarterstaff")
			outfit.backr = /obj/item/rogueweapon/woodstaff/quarterstaff/steel
		if("Sword")
			outfit.beltr = /obj/item/rogueweapon/scabbard/sword
			outfit.l_hand = /obj/item/rogueweapon/sword/short/messer
		if("Faith")
			if(istype(H.patron, /datum/patron/divine))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
			if(istype(H.patron, /datum/patron/inhumen))
				H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast/inhumen)
			if(istype(H.patron, /datum/patron/old_god))
				H.mind.AddSpell(new /datum/action/cooldown/spell/psydon/enduring_blast) //THROW ZE ROCKS!
