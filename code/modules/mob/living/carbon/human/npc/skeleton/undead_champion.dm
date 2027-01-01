/mob/living/carbon/human/species/skeleton/conjured/undead/champion
	MAP_LABEL("SKEL - CHAMP")
	skel_fragile = FALSE
	undead_job = "Undead Champion"

/datum/outfit/job/roguetown/undead_champion/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.STASTR = 12
	H.STASPD = 11
	H.STACON = 13
	H.STAWIL = 13
	H.STAPER = 10
	H.STAINT = 10
	H.STALUC = 10
	H.adjust_skillrank_up_to(/datum/skill/combat/unarmed, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/wrestling, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/misc/swimming, SKILL_LEVEL_JOURNEYMAN, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/misc/climbing, SKILL_LEVEL_JOURNEYMAN, TRUE)
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/paalloy
	armor = /obj/item/clothing/suit/roguetown/armor/plate/paalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/paalloy
	gloves = /obj/item/clothing/gloves/roguetown/plate/paalloy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/paalloy
	neck = /obj/item/clothing/neck/roguetown/gorget/paalloy
	head = /obj/item/clothing/head/roguetown/helmet/heavy/knight/paalloy

/datum/outfit/job/roguetown/undead_champion/khopesh/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/sword/sabre/palloy
	l_hand = /obj/item/rogueweapon/shield/tower/metal/palloy

/datum/outfit/job/roguetown/undead_champion/greatsword/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/swords, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/greatsword/paalloy

/datum/outfit/job/roguetown/undead_champion/bardiche/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/halberd/bardiche/paalloy

/datum/outfit/job/roguetown/undead_champion/spear/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/polearms, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/spear/paalloy

/datum/outfit/job/roguetown/undead_champion/mace/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank_up_to(/datum/skill/combat/shields, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/mace/steel/palloy
	l_hand = /obj/item/rogueweapon/shield/tower/metal/palloy

/datum/outfit/job/roguetown/undead_champion/grand_mace/pre_equip(mob/living/carbon/human/H, visualsOnly)
	. = ..()
	H.adjust_skillrank_up_to(/datum/skill/combat/maces, SKILL_LEVEL_EXPERT, TRUE)
	r_hand = /obj/item/rogueweapon/mace/goden/steel/paalloy

/datum/npc_voice/ta_forgottenking //TA EDIT START
	engage = list(
		"И грядет мое царствие...",
		"Я же БОГ. Как ты намереваешься убить БОГА?",
		"Я правил этой землей. И буду править снова!",
		"ТЫ УМРЕШЬ ЗА ЭТУ ДЕРЗОСТЬ!!!",
		"Склонись перед своим Королем!",
		"Ты будешь служить мне в смерти!",
		"Ваша ярость длится мгновения. Моя - вечно.",
		"ЗАБЫТЫЙ?! Я НЕ БЫЛ ЗАБЫТ! Я был... Я был...",
		"Сюда, смертные. Я обрушу на вас свой гнев!",
		"Сражаешься как герой! Именно поэтому ты умрешь первым.",
		"Я не могу пасть!",
		"*laugh",
	)

/datum/npc_voice/ta_forgottenking/New()
	. = ..()
	taunt = engage

/datum/npc_voice/ta_forgottenking/pick_death_line(has_allies, outnumbered)
	var/datum/npc_voice/fighter/voice = GLOB.npc_voices[/datum/npc_voice/fighter]
	return voice?.pick_death_line(has_allies, outnumbered)

/mob/living/carbon/human/species/skeleton/npc/dungeon/forgottenking/Initialize()
	. = ..()
	set_species(/datum/species/human/northern)
	transform = transform.Scale(1.25, 1.25)
	transform = transform.Translate(0, 0.25 * 16)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/skeleton/npc/dungeon/forgottenking
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	threat_point = THREAT_ELITE
	gender = MALE
	skel_fragile = FALSE
	faction = list(FACTION_UNDEAD)
	npc_archetype = /datum/npc_archetype/skeleton/caster/forgottenking

/mob/living/carbon/human/species/skeleton/npc/dungeon/forgottenking/after_creation()
	..()
	AddComponent(/datum/component/ai_aggro_system)
	AddComponent(/datum/ai_controller/human_npc/caster/melee)
	AddComponent(/datum/npc_archetype/skeleton/caster/forgottenking)
	AddComponent(/datum/component/npc_barks, /datum/npc_voice/ta_forgottenking)
	name = "Forgotten King"
	real_name = name
	job = "King Dungeon Boss"
	gender = MALE
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BADTRAINER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_SELF_SUSTENANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_INFINITE_STAMINA, TRAIT_GENERIC)

	for(var/obj/item/equipped_item in get_equipped_items() + held_items)
		equipped_item.AddComponent(/datum/component/item_on_drop/dust)
	for(var/obj/item/held_item in held_items)
		ADD_TRAIT(held_item, TRAIT_NODROP, TRAIT_GENERIC)
	def_intent_change(INTENT_PARRY)
	dna.species.handle_body(src)
	src.regenerate_icons() //Fixes the weird body with random genders for NPCs.

/mob/living/carbon/human/species/skeleton/npc/dungeon/forgottenking/death(gibbed, nocutscene = FALSE)
	. = ..()
	if(!gibbed)
		dust(FALSE, FALSE, TRUE)
	for(var/mob/M in range(7,src))
		shake_camera(M, 7, 1)
	var/turf/T = get_turf(src)
	new /obj/item/roguekey/mage/forgottenking(T)

/obj/effect/oneway
	name = "one way effect"
	desc = ""
	icon = 'icons/effects/mapping_helpers.dmi'
	icon_state = "field_dir"
	invisibility = INVISIBILITY_MAXIMUM
	anchored = TRUE

/obj/effect/oneway/CanPass(atom/movable/mover, turf/target)
	var/turf/T = get_turf(src)
	var/turf/MT = get_turf(mover)
	return ..() && (T == MT || get_dir(MT,T) == dir)

/obj/effect/oneway/forgottenking //one way barrier to the boss room. Can be despawned with the key the boss drops.
	name = "magical barrier"
	max_integrity = 99999
	desc = "Victory or death - once you pass this point you will either triumph or fall. Recommended 3 players or more."
	icon = 'icons/effects/effects.dmi'
	icon_state = "smoke"
	invisibility = SEE_INVISIBLE_LIVING
	anchored = TRUE

/obj/effect/oneway/forgottenking/attackby(obj/item/W, mob/user, params)
	. = ..()
	if(istype(W, /obj/item/roguekey/mage/forgottenking))
		visible_message(span_boldannounce("The magical barrier disperses!"))
		qdel(src)

//Loot
/obj/item/roguekey/mage/forgottenking
	name = "forgotten king' key"
	desc = "An offputting key the King dropped."
	icon_state = "toothkey"
	lockid = "forgottenking" //TA EDIT END
