/mob/living/simple_animal/hostile/retaliate/rogue/spider
	anatomy_type = /datum/anatomy/spider
	attack_aim = MOB_AIM_GROUND
	icon = 'icons/roguetown/mob/monster/spider.dmi'
	name = "beespider"
	desc = "An invasive species of oversized spider known both for its dangerous venom and its production of bee-like honey. While occasionally domesticated in some parts of the world, feral specimens are reputedly dangerous and best avoided. Makes for a poor mount."
	icon_state = "honeys"
	icon_living = "honeys"
	icon_dead = "honeys-dead"
	gender = MALE
	blood_toll_bucket = STATS_KILLED_GREATER_BEASTS
	speak_chance = 1
	see_in_dark = 6
	base_intents = list(/datum/intent/simple/bite/honeyspider)
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 1,
							/obj/item/natural/silk = 2,
							/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 1,
							/obj/item/alch/viscera = 1)
	perfect_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 2,
							/obj/item/natural/silk = 3,
							/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 2,
							/obj/item/alch/viscera = 1)
	head_butcher = /obj/item/natural/head/honeyspider
	faction = list(FACTION_SPIDERS)
	threat_point = THREAT_LOW
	ambush_faction = "mirespiders"
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	attack_sound = 'sound/combat/wooshes/punch/punchwoosh (2).ogg'
	health = HONEYSPIDER_HEALTH
	maxHealth = HONEYSPIDER_HEALTH
	melee_damage_lower = 17
	melee_damage_upper = 21
	environment_smash = ENVIRONMENT_SMASH_NONE
	animal_species = /mob/living/simple_animal/hostile/retaliate/rogue/spider // TA EDIT
	food_type = list(/obj/item/reagent_containers/food/snacks/rogue/meat,
					//obj/item/bodypart,
					/obj/item/organ,
					)
	tame_food_type = list(/obj/item/reagent_containers/food/snacks/rogue/meat) // TA EDIT
	tame_chance = 15 // TA EDIT
	bonus_tame_chance = 10 // TA EDIT
	footstep_type = FOOTSTEP_MOB_BAREFOOT
	STACON = 6
	STASTR = 9
	STASPD = 10
	deaggroprob = 0
	attack_sound = list('sound/vo/mobs/spider/attack (1).ogg','sound/vo/mobs/spider/attack (2).ogg','sound/vo/mobs/spider/attack (3).ogg','sound/vo/mobs/spider/attack (4).ogg')
	aggressive = 1
	var/fixed_gender = FALSE // TA EDIT

	//new ai, old ai off
	ai_controller = /datum/ai_controller/spider
	move_base_delay = MOVEMENT_DELAY_SPD_10

/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated
	threat_point = THREAT_HIGH
	icon = 'icons/roguetown/mob/monster/spider.dmi'
	name = "skallax spider"
	desc = "This appears to be a beespider mutated by some unnatural force into a writhing, asymmetrical horror! You should probably put this thing out of its misery."
	icon_state = "skallax"
	icon_living = "skallax"
	icon_dead = "skallax-dead"
	base_intents = list(/datum/intent/simple/bite)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 2,
					/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 1,
					/obj/item/natural/hide = 1)
	health = HONEYSPIDER_MUTATED_HEALTH
	maxHealth = HONEYSPIDER_MUTATED_HEALTH
	animal_species = null // TA EDIT
	breedchildren = 0 // TA EDIT

/mob/living/simple_animal/hostile/retaliate/rogue/spider/Initialize(mapload)
	. = ..()
	if(ai_controller) // TA EDIT START
		AddComponent(/datum/component/ai_aggro_system)
	if(!fixed_gender && !livestock_profile)
		gender = prob(33) ? FEMALE : MALE
	if(!livestock_profile && gender == FEMALE && !adult_growth && domestic_profile)
		childtype = list(
			/mob/living/simple_animal/hostile/retaliate/rogue/spider/spiderling = 67,
			/mob/living/simple_animal/hostile/retaliate/rogue/spider/spiderling/female = 33,
		)
	else if(!livestock_profile || adult_growth || gender != FEMALE)
		childtype = null
	update_icon()
	if(ai_controller)
		ai_controller.set_blackboard_key(BB_BASIC_FOODS, food_typecache) // TA EDIT END
	ADD_TRAIT(src, TRAIT_KNEESTINGER_IMMUNITY, INNATE_TRAIT)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/male // TA EDIT START
	fixed_gender = TRUE
	gender = MALE

/mob/living/simple_animal/hostile/retaliate/rogue/spider/female
	fixed_gender = TRUE
	gender = FEMALE

/mob/living/simple_animal/hostile/retaliate/rogue/spider/spiderling
	name = "beespiderling"
	desc = "A young beespider, still too small to pose much of a threat."
	fixed_gender = TRUE
	gender = MALE
	animal_species = null
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/spider/male
	health = 25
	maxHealth = 25
	melee_damage_lower = 1
	melee_damage_upper = 4
	STACON = 3
	STASTR = 2
	STASPD = 7
	mob_size = MOB_SIZE_SMALL
	aggressive = 0
	ai_controller = null
	can_receive_livestock_commands = FALSE
	domestic_profile = null
	can_buckle = FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/spider/spiderling/Initialize(mapload)
	. = ..()
	var/matrix/spiderling_scale = matrix()
	spiderling_scale.Scale(0.65, 0.65)
	transform = spiderling_scale

/mob/living/simple_animal/hostile/retaliate/rogue/spider/spiderling/female
	gender = FEMALE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/spider/female // TA EDIT END

/mob/living/simple_animal/hostile/retaliate/rogue/spider/AttackingTarget()
	. = ..()
	if(. && isliving(target))
		var/mob/living/L = target
		if(L.reagents)
			L.reagents.add_reagent(/datum/reagent/toxin/venom, 1)


/mob/living/simple_animal/hostile/retaliate/rogue/spider/death(gibbed)
	..()
	update_icon()

/mob/living/simple_animal/hostile/retaliate/rogue/spider/update_icon()
	cut_overlays()
	..()
	if(stat != DEAD)
		var/mutable_appearance/eye_lights = mutable_appearance(icon, "honeys-eyes")
		eye_lights.plane = 19
		eye_lights.layer = 19
		add_overlay(eye_lights)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/get_sound(input)
	switch(input)
		if("aggro")
			return pick('sound/vo/mobs/spider/aggro (1).ogg','sound/vo/mobs/spider/aggro (2).ogg','sound/vo/mobs/spider/aggro (3).ogg')
		if("pain")
			return pick('sound/vo/mobs/spider/pain.ogg')
		if("death")
			return pick('sound/vo/mobs/spider/death.ogg')
		if("idle")
			return pick('sound/vo/mobs/spider/idle (1).ogg','sound/vo/mobs/spider/idle (2).ogg','sound/vo/mobs/spider/idle (3).ogg','sound/vo/mobs/spider/idle (4).ogg')

/mob/living/simple_animal/hostile/retaliate/rogue/spider/taunted(mob/user)
	emote("aggro")
	ai_controller?.force_aggro(user)
	return

/mob/living/simple_animal/hostile/retaliate/rogue/spider/Life()
	..()
	if(stat == CONSCIOUS && !livestock_profile)
		if(!target)
			if(production >= 100)
				production = 0
				visible_message(span_alertalien("[src] creates some honey."))
				var/turf/T = get_turf(src)
				playsound(T, pick('sound/vo/mobs/spider/speak (1).ogg','sound/vo/mobs/spider/speak (2).ogg','sound/vo/mobs/spider/speak (3).ogg','sound/vo/mobs/spider/speak (4).ogg'), 100, TRUE, -1)
				new /obj/item/reagent_containers/food/snacks/rogue/honey/spider(T)
				new /obj/item/reagent_containers/food/snacks/rogue/honey/spider(T)
	if(pulledby && !tame)
		if(HAS_TRAIT(pulledby, TRAIT_WEBWALK))
			return
		ai_controller?.force_aggro(pulledby)

/datum/intent/simple/bite/honeyspider
	clickcd = HONEYSPIDER_ATTACK_SPEED

/mob/living/simple_animal/hostile/retaliate/rogue/spider
	var/domestic_profile = /datum/livestock_profile/beespider
	can_buckle = TRUE
	buckle_lying = 0
	ride_move_delay = BEESPIDER_RIDE_DELAY

/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated
	domestic_profile = null
	tame_chance = 0
	bonus_tame_chance = 0
	childtype = null
	can_buckle = FALSE

/mob/living/simple_animal/hostile/retaliate/rogue/spider/rock
	icon_state = "spiderrock"
	icon_living = "spiderrock"
	icon_dead = "spiderrock-dead"
	name = "rockspider"
	desc = "A spider with rock-hardened chitin, not native to Azuria."

	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1,
							/obj/item/natural/silk = 2,
							/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 1,
							/obj/item/alch/viscera = 1)
	perfect_butcher_results = list (/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 2,
							/obj/item/natural/silk = 3,
							/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 1,
							/obj/item/alch/viscera = 1)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/proc/setup_spider_mount()
	setup_mount(
		list(TEXT_NORTH = list(0, 4), TEXT_SOUTH = list(0, 4), TEXT_EAST = list(-2, 4), TEXT_WEST = list(2, 4)),
		MOB_LAYER+0.1,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tamed(mob/user)
	ai_controller?.clear_aggro() // TA EDIT
	. = ..()
	setup_spider_mount()
	if(livestock_profile || !domestic_profile || stat == DEAD || adult_growth || !tame) // TA EDIT
		return
	var/mob/living/domestic_type = gender == FEMALE ? /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame : /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male
	name = initial(domestic_type.name)
	real_name = name
	livestock_profile = domestic_profile
	var/mob/living/simple_animal/domestic_spider = domestic_type // TA EDIT START
	var/list/domestic_children = initial(domestic_spider.childtype)
	childtype = gender == FEMALE && domestic_children ? domestic_children.Copy() : null // TA EDIT END
	diet = BEESPIDER_DIET
	food_type = feed_types(diet)
	food_typecache = feed_typecache(diet)
	var/datum/component/domestic_animal/domestic = AddComponent(/datum/component/domestic_animal, livestock_profile)
	var/mob/living/carbon/human/tamer = user // TA EDIT START
	if(istype(tamer) && domestic && !domestic.brand)
		domestic.set_brand(tamer.get_livestock_brand())
	if(genetics && !ispath(genetics))
		genetic_base_foods = food_type.Copy()
		genetics.refresh() // TA EDIT END
	ai_controller?.set_blackboard_key(BB_BASIC_FOODS, food_typecache)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame
	name = "beespider queen"
	gender = FEMALE
	tame = TRUE
	pet_passive = TRUE
	livestock_profile = /datum/livestock_profile/beespider
	childtype = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling = 50,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling/male = 50,
	)
	diet = BEESPIDER_DIET
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1)
	butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 2,
		/obj/item/natural/silk = 2,
		/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 1,
		/obj/item/alch/viscera = 1,
	)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 2,
		/obj/item/natural/silk = 3,
		/obj/item/reagent_containers/food/snacks/rogue/honey/spider = 2,
		/obj/item/alch/viscera = 1,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/Initialize(mapload)
	. = ..()
	setup_spider_mount()
	ai_controller?.set_blackboard_key(BB_BASIC_FOODS, food_typecache)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male
	name = "beespider drone"
	gender = MALE

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling
	name = "spiderling"
	desc = "A young beespider, not yet grown enough to make honey."
	gender = FEMALE
	health = BEESPIDER_SPIDERLING_HEALTH
	maxHealth = BEESPIDER_SPIDERLING_HEALTH
	melee_damage_lower = 1
	melee_damage_upper = 6
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	can_buckle = FALSE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame
	botched_butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1)
	butcher_results = list(/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1)
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/spider = 1,
		/obj/item/natural/silk = 1,
	)

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling/Initialize(mapload)
	. = ..()
	var/matrix/small = matrix()
	small.Scale(BEESPIDER_SPIDERLING_SCALE)
	transform = small

/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling/male
	gender = MALE
	adult_growth = /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male
