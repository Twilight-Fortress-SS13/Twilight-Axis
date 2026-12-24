//хуйня для работоспособности культа, ктрл+с, ктрл+м, чтобы он хотя-бы работал, как в пре на оффах. Может потом сделаем норм, а может нет.

//хуйня из code/__DEFINES/_globals.dm
//All characters between < a > inclusive of the bracket
GLOBAL_DATUM_INIT(html_tags, /regex, regex(@"<.*?>", "g"))


// code/__DEFINES/dcs/signals/signals_mob.dm
//бля крч там по списку с пра - https://github.com/Azure-Peak/Azure-Peak/pull/5092/files
///From mob/living/proc/wabbajack(): (randomize_type)
#define COMSIG_LIVING_PRE_WABBAJACKED "living_mob_wabbajacked"
	/// Return to stop the rest of the wabbajack from triggering.
	#define STOP_WABBAJACK (1<<0)
///From mob/living/proc/on_wabbajack(): (mob/living/new_mob)
#define COMSIG_LIVING_ON_WABBAJACKED "living_wabbajacked"

// Randomization keys for calling wabbajack with.
// Note the contents of these keys are important, as they're displayed to the player
// Ex: (You turn into a "monkey", You turn into a "xenomorph")
#define WABBAJACK_HUMAN "humanoid"
#define WABBAJACK_ANIMAL "animal"


// randomise_appearance_prefs() and randomize_human_appearance() proc flags
#define RANDOMIZE_GENDER (1<<0)
#define RANDOMIZE_SPECIES (1<<1)
#define RANDOMIZE_PRONOUNS (1<<2)
#define RANDOMIZE_VOICETYPE (1<<3)
#define RANDOMIZE_NAME (1<<4)
#define RANDOMIZE_AGE (1<<5)
#define RANDOMIZE_UNDERWEAR (1<<6)
#define RANDOMIZE_HAIRSTYLE (1<<7)
#define RANDOMIZE_FACIAL_HAIRSTYLE (1<<8)
#define RANDOMIZE_HAIR_COLOR (1<<9)
#define RANDOMIZE_FACIAL_HAIR_COLOR (1<<10)
#define RANDOMIZE_SKIN_TONE (1<<11)
#define RANDOMIZE_EYE_COLOR (1<<12)
#define RANDOMIZE_FEATURES (1<<13)

#define RANDOMIZE_HAIR_FEATURES (RANDOMIZE_HAIRSTYLE | RANDOMIZE_FACIAL_HAIRSTYLE)
#define RANDOMIZE_HAIR_COLORS (RANDOMIZE_HAIR_COLOR | RANDOMIZE_HAIR_COLORS)
#define RANDOMIZE_HAIR_ALL (RANDOMIZE_HAIR_FEATURES | RANDOMIZE_HAIR_COLORS)
//смотрящий глазюк
/obj/item/scrying/eye
	name = "accursed eye"
	desc = "It is pulsating."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/scryeye.dmi'
	icon_state ="scryeye"
	cooldown = 10 MINUTES
/obj/item/scrying/eye/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "EYE")

/obj/item/scrying/eye/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_RELIC))


/obj/item/clothing/cloak/shadowcloak/cult
	name = "ascension's cloak"
	desc = "Those who wear, thy should beware, for those who do; never come back as who they once were again."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/zcloakicon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/on_mob/zcloakonmob.dmi'
	icon_state = "zcloak"
	body_parts_covered = ARMS|CHEST|VITALS
	armor = ARMOR_PADDED

/obj/item/clothing/cloak/shadowcloak/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "CLOAK")

/obj/item/clothing/cloak/shadowcloak/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/leather/studded/cult
	name = "ascension's robe"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM
	allowed_sex = list(MALE, FEMALE)
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/zrobeicon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/on_mob/zrobeonmob.dmi'
	icon_state = "zonmod"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	sellprice = 0
	smeltresult = null

/obj/item/clothing/suit/roguetown/armor/leather/studded/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ROBE")

/obj/item/clothing/suit/roguetown/armor/leather/studded/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/leather/studded/cult/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_ARMOR)
		user.apply_status_effect(/datum/status_effect/buff/cultlight)

/obj/item/clothing/suit/roguetown/armor/leather/studded/cult/dropped(mob/living/carbon/human/user)
	. = ..()
	if(istype(user) && user?.wear_armor == src)
		user.remove_status_effect(/datum/status_effect/buff/cultlight)

//котелок, но культа
/obj/item/clothing/head/roguetown/helmet/skullcap/cult
	name = "ascension's hood"
	desc = "It echoes with ominous laughter. Worn over a skullcap"
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/warlock.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/on_mob/warlock.dmi'
	icon_state = "warlockhood"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR
	smeltresult = null
	sellprice = 0

	body_parts_covered = NECK|HAIR|EARS|HEAD

/obj/item/clothing/head/roguetown/helmet/skullcap/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "HOOD")

/obj/item/clothing/head/roguetown/helmet/skullcap/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))
//коса культа.. дайте две
/obj/item/rogueweapon/zizo/neant
	name = "ascend's neant"
	desc = "A dark scythe with a long chain, used to cut the life essence from people, or whip them into shape. The blade is an ominous purple."
	icon_state = "neant"
	icon = 'modular_twilight_axis/icons/roguetown/weapons/polearms64.dmi'
	drop_sound = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sounds/blade_drop.ogg'
	slot_flags = ITEM_SLOT_BACK
	resistance_flags = FIRE_PROOF
	dropshrink = 0.75
	max_blade_int = 200
	max_integrity = 400
	possible_item_intents = list(/datum/intent/spear/cut/oneh)
	gripped_intents = list(/datum/intent/spear/cut/bardiche/cult, /datum/intent/spear/cut/bardiche/cleave, /datum/intent/spear/bash, /datum/intent/shoot/neant)
	thrown_bclass = BCLASS_CUT
	blade_dulling = DULLING_BASHCHOP
	wdefense = 8
	force = 28
	force_wielded = 38
	throwforce = 25
	minstr = 13
	sellprice = 0
	wbalance = WBALANCE_HEAVY
	associated_skill = /datum/skill/combat/polearms
	wlength = WLENGTH_GREAT

	COOLDOWN_DECLARE(fire_projectile)

/datum/intent/spear/cut/bardiche/cult
	penfactor = PEN_MEDIUM

/datum/intent/spear/cut/bardiche/cleave/cult
	penfactor = PEN_MEDIUM

/obj/item/rogueweapon/zizo/neant/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.6,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.3,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/rogueweapon/zizo/neant/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "NEANT")

/obj/item/rogueweapon/zizo/neant/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/zizo/neant/attack(mob/living/M, mob/living/user)
	if(user.used_intent.tranged)
		return
	return ..()

/obj/item/rogueweapon/zizo/neant/afterattack(atom/target, mob/living/user, proximity_flag, click_parameters)
	. = ..()
	if(!HAS_TRAIT(user, TRAIT_CABAL) || !istype(user.patron, /datum/patron/inhumen/zizo))
		return
	if(user.used_intent?.tranged)
		handle_magick(user, target)
		return
	if(!ishuman(target))
		return
	if(check_zone(user.zone_selected) != BODY_ZONE_CHEST)
		return
	var/mob/living/carbon/human/H = target
	if(!H.has_status_effect(/datum/status_effect/debuff/devitalised))
		return
	var/dead = H.stat == DEAD
	if((H.health < H.crit_threshold) || dead)
		var/speed = dead ? 3 SECONDS : 7 SECONDS
		visible_message(user, span_notice("Neant lights up and begins to tear at [target]..."))
		if(!do_after(user, speed, H))
			return
		var/obj/item/bodypart/chest/C = H.get_bodypart(BODY_ZONE_CHEST)
		if(!C)
			return
		playsound(get_turf(user), 'sound/surgery/scalpel2.ogg', 70)
		if(do_after(user, 0.5 SECONDS, target))
			C.add_wound(/datum/wound/slash/incision)

		playsound(get_turf(user), 'sound/surgery/organ2.ogg', 70)
		if(do_after(user, 0.5 SECONDS, target))
			C.add_wound(/datum/wound/fracture/chest)

		new /obj/item/reagent_containers/lux(get_turf(target))

		H.apply_status_effect(/datum/status_effect/debuff/devitalised)
		SEND_SIGNAL(user, COMSIG_LUX_EXTRACTED, target)
		record_featured_stat(FEATURED_STATS_CRIMINALS, user)
		record_round_statistic(STATS_LUX_HARVESTED)

		H.add_splatter_floor()
		H.adjustBruteLoss(20)
		visible_message(user, span_notice("Neant's blade draws the lux from [target]!"))

/obj/item/rogueweapon/zizo/neant/proc/handle_magick(mob/living/user, atom/target)
	if(!COOLDOWN_FINISHED(src, fire_projectile))
		return
	var/client/client = user.client
	if(!client?.chargedprog)
		return

	var/startloc = get_turf(src)
	var/obj/projectile/bullet/neant/PJ = new(startloc)
	PJ.aim_peak = 80
	PJ.starting = startloc
	PJ.firer = user
	PJ.fired_from = src
	PJ.original = target
	playsound(get_turf(user),'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sounds/neantspecial.ogg', 70)

	if(user.STAPER > 8)
		PJ.aim_peak += (user.STAPER - 8) * 3

	if(user.STAINT > 10) // Every point over 10 INT adds 10% damage
		PJ.damage = PJ.damage * (user.STAINT / 10)
		PJ.aim_peak += (user.STAINT - 10) * 3

	new /obj/effect/temp_visual/dir_setting/firing_effect/neant(get_step(user, user.dir), user.dir)
	PJ.preparePixelProjectile(target, user)
	PJ.fire()
	user.changeNext_move(CLICK_CD_RANGE)
	COOLDOWN_START(src, fire_projectile, 4 SECONDS)

/obj/projectile/bullet/neant
	name = "Profane Evisceration"
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/special.dmi'
	icon_state = "neantprojectile"
	hitsound = 'sound/combat/hits/hi_arrow2.ogg'
	range = 8
	damage = 25
	armor_penetration = 30
	damage_type = BRUTE
	woundclass = BCLASS_CUT
	flag =  "piercing"
	speed = 1

/obj/effect/temp_visual/dir_setting/firing_effect/neant
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/special.dmi'
	icon_state = "neantspecial"
	duration = 4

/datum/intent/shoot/neant
	name = "shoot"
	icon_state = "inshoot"
	warnie = "aimwarn"
	tranged = TRUE
	chargetime = 2 SECONDS
	no_early_release = TRUE
	noaa = TRUE
	charging_slowdown = 2

/datum/intent/shoot/neant/prewarning()
	if(mastermob)
		mastermob.visible_message(span_warning("[mastermob] draws [masteritem]!"))

/obj/item/rogueweapon/sword/sabre/zizo
	name = "cursed sword"
	desc = "An cursed sword, which can steal life power"
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone.dmi'
	icon_state = "Zsword"
	max_blade_int = 300
	max_integrity = 300
	force = 26
	smeltresult = /obj/item/ingot/steel/zizo

/obj/item/rogueweapon/sword/sabre/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SWORD")
	AddComponent(/datum/component/lifesteal, 15)

/obj/item/rogueweapon/sword/sabre/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed
	name = "cursed dagger"
	desc = "This is a dagger made of cursed steel... What's this smell?"
	force = 23
	max_blade_int = 250
	max_integrity = 200
	wdefense = 6
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone.dmi'
	icon_state = "Zdagger"
	smeltresult = /obj/item/ingot/steel/zizo

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "DAGGER")
	AddElement(/datum/element/envenomed_blade)

/obj/item/rogueweapon/huntingknife/idagger/steel/cursed/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/stoneaxe/battle/zizo
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone.dmi'
	icon_state = "Zaxe"
	name = "cursed battle axe"
	desc = "An axe for battles, which was maden by cursed steel."
	force = 28
	force_wielded = 32
	wdefense = 5
	max_blade_int = 400
	max_integrity = 300
	possible_item_intents = list(/datum/intent/axe/cut/cult, /datum/intent/axe/chop/cult, /datum/intent/axe/bash/battle)
	gripped_intents = list(/datum/intent/axe/cut/cult, /datum/intent/axe/chop/cult, /datum/intent/axe/chop/heavy, /datum/intent/axe/bash/battle)
	smeltresult = /obj/item/ingot/steel/zizo

/datum/intent/axe/chop/cult
	intent_intdamage_factor = 1.3
	demolition_mod = 6
	swingdelay = 5
	damfactor = 1.6

/datum/intent/axe/cut/cult
	demolition_mod = 3
	damfactor = 1.4

/obj/item/rogueweapon/stoneaxe/battle/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "AXE")

/obj/item/rogueweapon/stoneaxe/battle/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/mace/steel/zizo
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone.dmi'
	icon_state = "Zmaul"
	name = "cursed mace"
	force = 25
	force_wielded = 32
	wdefense = 5
	max_integrity = 320
	special = /datum/special_intent/ground_smash/cult

/datum/special_intent/ground_smash/cult
	desc = "Мощный удар по земле, создающий широкую ударную волну перед собой. Отбрасывает пораженные цели в стороны, замедляет их и нарушает равновесие. Если цель уже потеряла равновесие, сбивает ее с ног и заставляет выронить предметы из рук. Делает пораженные цели уязвимыми. Удар направлен в грудь. Требует двуручного хвата."
	requires_wielding = TRUE
	cooldown = 60 SECONDS
	tile_coordinates = list(list(0,0), list(0,1, 0.1 SECONDS), list(0,2, 0.2 SECONDS), list(1,0), list(1,1, 0.1 SECONDS), list(1,2, 0.1 SECONDS), list(-1,0), list(-1,1, 0.1 SECONDS), list(-1,2, 0.1 SECONDS))

/obj/item/rogueweapon/mace/steel/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "MACE")

/obj/item/rogueweapon/mace/steel/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/shield/tower/zizo
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone.dmi'
	icon_state = "Zshield"
	name = "cursed shield"
	desc = "A gigantic cursed tower shield, which was maden by cursed steel."
	force = 10
	throwforce = 10
	wdefense = 12
	coverage = 85
	max_integrity = 350
	smeltresult = /obj/item/ingot/steel/zizo

/obj/item/rogueweapon/shield/tower/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SHIELD")

/obj/item/rogueweapon/shield/tower/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/rogueweapon/spear/zizo
	name = "cursed spear"
	desc = "A polearm reforged with cursed steel in the name of Zizo."
	force = 25
	force_wielded = 35
	wdefense = 6
	max_blade_int = 350
	smeltresult = /obj/item/ingot/steel/zizo
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone_twoh.dmi'
	special = /datum/special_intent/zizo_soul_piercer
	icon_state = "Zspear"

/obj/item/rogueweapon/spear/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SPEAR")
	AddElement(/datum/element/envenomed_blade)

/obj/item/rogueweapon/spear/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo
	name = "cursed greataxe"
	desc = "An doublehead axe, which made for kills for Zizo-queen."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone_twoh.dmi'
	icon_state = "Ztaxe"
	special = /datum/special_intent/wave_swing/vicious
	max_blade_int = 400
	max_integrity = 380
	wdefense = 9
	minstr = 11
	force = 20
	force_wielded = 35

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "AXE")

/obj/item/rogueweapon/greataxe/steel/doublehead/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/obj/item/rogueweapon/halberd/glaive/zizo
	name = "cursed glaive"
	desc = "A polearm reforged with cursed steel in the name of Zizo."
	force = 20
	force_wielded = 30
	wdefense = 5
	max_blade_int = 400
	smeltresult = /obj/item/ingot/steel/zizo
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone_twoh.dmi'
	special = /datum/special_intent/zizo_reaping_crescent
	icon_state = "Zglaive"

/obj/item/rogueweapon/halberd/glaive/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "GLAIVE")

/obj/item/rogueweapon/halberd/glaive/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/datum/special_intent/zizo_soul_piercer
	name = "Soul Piercer"
	desc = "Колющий удар по трем клеткам прямо перед собой с отступлением на одну клетку назад. Замедляет пораженные цели на 2 секунды. Можно использовать одной или двумя руками. Удар направлен в выбранную часть тела."
	tile_coordinates = list(list(0,0), list(0,1), list(0,2))
	post_icon_state = "stab"
	sfx_pre_delay = 'sound/combat/polearm_woosh.ogg'
	sfx_post_delay = 'sound/combat/parry/bladed/bladedsmall (3).ogg'
	respect_adjacency = FALSE
	delay = 0.5 SECONDS
	cooldown = 20 SECONDS
	stamcost = 15
	var/dam

/datum/special_intent/zizo_soul_piercer/npc_use_chance(mob/living/user, atom/target)
	return npc_line_chance(user, 3)

/datum/special_intent/zizo_soul_piercer/process_attack()
	var/obj/item/rogueweapon/W = iparent
	dam = W.force_dynamic * (W.wielded ? 1 : 1.6) * max(howner.STASTR / 10, 0.5)
	. = ..()
	var/turf/retreat = get_step(get_turf(howner), turn(howner.dir, 180))
	if(retreat && !retreat.density)
		howner.safe_throw_at(retreat, 1, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)

/datum/special_intent/zizo_soul_piercer/post_delay(list/turfs)
	if(QDELETED(howner) || QDELETED(iparent) || howner.get_active_held_item() != iparent)
		return
	var/list/visible_turfs = view(4, howner)
	. = ..(turfs & visible_turfs)

/datum/special_intent/zizo_soul_piercer/apply_hit(turf/T)
	for(var/mob/living/L in T)
		if(L == howner)
			continue
		apply_generic_weapon_damage(L, dam, "stab", get_aimed_zone(L), bclass = BCLASS_STAB, no_pen = TRUE)
		if(!QDELETED(L))
			L.apply_status_effect(/datum/status_effect/debuff/vulnerable, 2 SECONDS)
			L.apply_slowdown(3 SECONDS)
	..()

/datum/special_intent/zizo_reaping_crescent
	name = "Reaping Crescent"
	desc = "Широкий рубящий взмах по дуге перед собой и по сторонам на расстоянии до двух клеток. Отталкивает пораженные цели на одну клетку. Требует двуручного хвата. Удар направлен в выбранную часть тела."
	tile_coordinates = list(list(-1,-1), list(1,-1), list(-2,0), list(-1,0), list(0,0), list(1,0), list(2,0), list(-1,1), list(0,1), list(1,1))
	post_icon_state = "sweep_fx"
	sfx_pre_delay = 'sound/combat/polearm_woosh.ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'
	requires_wielding = TRUE
	delay = 0.6 SECONDS
	cooldown = 60 SECONDS
	stamcost = 20
	var/dam
	var/list/hit_targets

/datum/special_intent/zizo_reaping_crescent/npc_use_chance(mob/living/user, atom/target)
	return npc_front_chance(user)

/datum/special_intent/zizo_reaping_crescent/process_attack()
	var/obj/item/rogueweapon/W = iparent
	dam = W.force_dynamic * 1.2 * 0.8 * max(howner.STASTR / 10, 0.5)
	. = ..()

/datum/special_intent/zizo_reaping_crescent/post_delay(list/turfs)
	var/obj/item/rogueweapon/W = iparent
	if(QDELETED(howner) || QDELETED(W) || howner.get_active_held_item() != W || !W.wielded)
		return
	var/list/visible_turfs = view(2, howner)
	hit_targets = list()
	. = ..(turfs & visible_turfs)
	hit_targets = null

/datum/special_intent/zizo_reaping_crescent/apply_hit(turf/T)
	for(var/mob/living/L in T)
		if(L == howner || (L in hit_targets))
			continue
		hit_targets += L
		apply_generic_weapon_damage(L, dam, "slash", get_aimed_zone(L), bclass = BCLASS_CUT, no_pen = TRUE)
		if(QDELETED(L))
			continue
		var/throwdir = get_dir(howner, L)
		if(throwdir)
			var/turf/throwtarget = get_ranged_target_turf(get_turf(L), throwdir, 1)
			if(throwtarget)
				L.safe_throw_at(throwtarget, 1, 1, howner, force = MOVE_FORCE_EXTREMELY_STRONG)
	..()

/obj/item/ingot/steel/zizo
	name = "cursed ancient ingot"
	desc = "There are legends about the appearance of this ingot..."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zingot.dmi'
	icon_state = "zalloy"
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0

/obj/item/ingot/steel/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_SUSPICIOUS, HERESYDESC_ZIZO_MISC))

/// Fully randomizes everything in the character.
// Reflect changes in [datum/preferences/proc/randomise_appearance_prefs]
/mob/living/carbon/human/proc/randomize_human_appearance(randomise_flags = ALL, include_donator = TRUE)
	if(!dna)
		return

	if(randomise_flags & RANDOMIZE_SPECIES)
		var/rando_race = GLOB.species_list[pick(get_selectable_species(include_donator))]
		set_species(new rando_race(), FALSE)

	var/datum/species/species = dna.species

	if(NOEYESPRITES in species?.species_traits)
		randomise_flags &= ~RANDOMIZE_EYE_COLOR

	if(randomise_flags & RANDOMIZE_GENDER)
		gender = species.sexes ? pick(MALE, FEMALE) : PLURAL

	if(randomise_flags & RANDOMIZE_AGE)
		age = pick(species.possible_ages)

	if(randomise_flags & RANDOMIZE_NAME)
		real_name = species.random_name(gender, TRUE)

	if(randomise_flags & RANDOMIZE_SKIN_TONE)
		var/list/skin_list = species.get_skin_list()
		skin_tone = pick_assoc(skin_list)

	if(randomise_flags & RANDOMIZE_EYE_COLOR)
		var/obj/item/organ/eyes/eyes = getorganslot(ORGAN_SLOT_EYES)
		eyes.eye_color = random_eye_color()

/mob/living/proc/set_eyes_closed(closed)
	if(eyesclosed == closed)
		return

	eyesclosed = closed

	if(eyesclosed)
		become_blind("eyelids")
	else
		cure_blind("eyelids")

	if(hud_used)
		var/atom/movable/screen/eye_intent/eyet = locate() in hud_used.static_inventory
		eyet.update_icon(UPDATE_ICON)

// Used in polymorph code to shapeshift mobs into other creatures
/**
 * Polymorphs our mob into another mob.
 * If successful, our current mob is qdeleted!
 *
 * what_to_randomize - what are we randomizing the mob into? See the defines for valid options.
 * change_flags - only used for humanoid randomization (currently), what pool of changeflags should we draw from?
 *
 * Returns a mob (what our mob turned into) or null (if we failed).
 */
/mob/living/proc/wabbajack(what_to_randomize, change_flags = WABBAJACK)
	if(stat == DEAD || (status_flags & GODMODE))
		return

	if(SEND_SIGNAL(src, COMSIG_LIVING_PRE_WABBAJACKED, what_to_randomize) & STOP_WABBAJACK)
		return

	ADD_TRAIT(src,TRAIT_HANDS_BLOCKED, TRAIT_GENERIC)
	icon = null
	cut_overlays()
	invisibility = INVISIBILITY_ABSTRACT

	var/list/item_contents = list()

	for(var/obj/item/item in src)
		if(!dropItemToGround(item))
			qdel(item)
			continue
		item_contents += item

	var/mob/living/new_mob

	var/static/list/possible_results = list(
		WABBAJACK_HUMAN,
		WABBAJACK_ANIMAL,
	)

	// If we weren't passed one, pick a default one
	what_to_randomize ||= pick(possible_results)

	switch(what_to_randomize)

		if(WABBAJACK_ANIMAL)
			var/picked_animal = pick(
				/mob/living/simple_animal/hostile/retaliate/bat,
				/mob/living/simple_animal/hostile/retaliate/rogue/chicken,
				/mob/living/simple_animal/hostile/retaliate/rogue/cow,
				/mob/living/simple_animal/hostile/retaliate/rogue/goat,
				/mob/living/simple_animal/hostile/retaliate/rogue/spider,
				/mob/living/simple_animal/pet/cat,
				/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit,
			)
			new_mob = new picked_animal(loc)

		if(WABBAJACK_HUMAN)
			var/mob/living/carbon/human/new_human = new(loc)

			// 50% chance that we'll also randomice race
			if(prob(50))
				var/list/chooseable_races = list()
				for(var/datum/species/species_type as anything in subtypesof(/datum/species))
					if(initial(species_type.changesource_flags) & change_flags)
						chooseable_races += species_type

				if(length(chooseable_races))
					new_human.set_species(pick(chooseable_races))

			// Randomize everything but the species, which was already handled above.
			new_human.randomize_human_appearance(~RANDOMIZE_SPECIES)
			new_human.update_body()
			new_human.dna.update_dna_identity()
			new_mob = new_human

		else
			stack_trace("wabbajack() was called without an invalid randomization choice. ([what_to_randomize])")

	if(!new_mob)
		return

	to_chat(src, span_hypnophrase(span_big("Your form morphs into that of a [what_to_randomize]!")))


/datum/status_effect/debuff/fleshmend_exhaustion
	id = "fleshmend_tax"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/fleshmend_tax
	effectedstats = list(STATKEY_STR = -2, STATKEY_SPD = -2, STATKEY_CON = -2)

/atom/movable/screen/alert/status_effect/fleshmend_tax
	name = "Истощение плоти"
	desc = "Ваше тело было исцелено магией Зизо, но цена была высока. Сила, выносливость и скорость снижены."
	icon_state = "debuff"


/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult
	name = "zcross of ascension's"
	desc = "This cursed zcross will give something good por followers of Zizo.."
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/on_mob/zcross.dmi'
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/zcross.dmi'
	icon_state = "zcross"
	slot_flags = ITEM_SLOT_RING
	sellprice = 0
	max_integrity = 180
	body_parts_covered = COVERAGE_FULL | COVERAGE_HEAD_NOSE | NECK | HANDS | FEET
	armor = ARMOR_CULTNECK
	blade_dulling = DULLING_BASHCHOP
	blocksound = PLATEHIT
	break_sound = 'sound/foley/breaksound.ogg'
	drop_sound = 'sound/foley/dropsound/armor_drop.ogg'
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = TRUE
	anvilrepair = null
	equip_delay_self = 5 SECONDS
	unequip_delay_self = 5 SECONDS

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	if(!M.can_equip(src, slot, disable_warning, bypass_equip_delay_self))
		return FALSE


	if(slot == SLOT_WRISTS || (wrist_display && slot != SLOT_NECK))
		mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
		sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	else
		mob_overlay_icon = initial(mob_overlay_icon)
		sleeved = initial(sleeved)

	return TRUE

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult/Initialize()
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "CROSS")

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ICON))

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(slot == SLOT_RING || slot == SLOT_NECK || SLOT_WRISTS)
		ADD_TRAIT(user, TRAIT_ZIZOSIGHT, TRAIT_GENERIC)

/obj/item/clothing/neck/roguetown/psicross/inhumen/aalloy/cult/dropped(mob/living/carbon/human/user)
	. = ..()
	REMOVE_TRAIT(user, TRAIT_ZIZOSIGHT, TRAIT_GENERIC)

//статус эффекты

/datum/status_effect/debuff/arcynestolen
	id = "arcynestolen"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/arcynestolen
	duration = 30 MINUTES

/datum/status_effect/debuff/arcynestolen/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_SPELLCOCKBLOCK, id)

/datum/status_effect/debuff/arcynestolen/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_SPELLCOCKBLOCK, id)

/atom/movable/screen/alert/status_effect/debuff/arcynestolen
	name = "Stolen arcyne"
	desc = "This cultists is stolen my magic.. Maybe it will come back later.."

/datum/status_effect/buff/cultlight
	id = "cultlight"
	alert_type = /atom/movable/screen/alert/status_effect/buff/cultlight
	effectedstats = list(STATKEY_SPD = 1)

/atom/movable/screen/alert/status_effect/buff/cultlight
	name = "Cult light armor"
	desc = "Robe of my queen makes me speedy!"
	icon_state = "buff"

/atom/proc/prepare_huds_TA()
	hud_list = list()
	for(var/hud in hud_possible)
		var/hint = hud_possible[hud]
		switch(hint)
			if(HUD_LIST_LIST)
				hud_list[hud] = list()
			else
				var/image/I = image('modular_twilight_axis/icons/mob/hud.dmi', src, "")
				I.appearance_flags = RESET_COLOR|RESET_TRANSFORM
				hud_list[hud] = I

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult
	name = "cursed coat of plates"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zheavyicon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zheavyonmob.dmi'
	icon_state = "zcoatofplates"
	item_state = "zcoatofplates"
	max_integrity = 600
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zheavysleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/brigandine/cult
	name = "cursed brigandine"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumonmob.dmi'
	icon_state = "zbrigantine"
	item_state = "zbrigantine"
	max_integrity = 450
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumsleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/brigandine/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult
	name = "cursed hauberk"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumonmob.dmi'
	icon_state = "zhauberk"
	item_state = "zhauberk"
	max_integrity = 400
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_MEDIUM, "fire" = DR_NONE, "bullet" = DR_MEDIUM)
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumsleeves.dmi'
	boobed = FALSE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/under/roguetown/chainlegs/cult
	name = "cursed chain chausses"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumicons.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zmediumonmob.dmi'
	icon_state = "zpants"
	item_state = "zpants"
	max_integrity = 400
	armor = list("blunt" = DR_HEAVY, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_MEDIUM, "fire" = DR_NONE, "bullet" = DR_MEDIUM)
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = null

/obj/item/clothing/under/roguetown/chainlegs/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/chainlegs/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult
	name = "cursed lightweight brigandine"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightonmob.dmi'
	icon_state = "zlbrigantine"
	item_state = "zlbrigantine"
	max_integrity = 325
	armor = ARMOR_BRIGANDINE
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = null
	boobed = TRUE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/suit/roguetown/armor/brigandine/light/cult/attack_right(mob/user)
	return

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult
	name = "cursed besilked haubergeon"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightonmob.dmi'
	icon_state = "zhaubergeon"
	item_state = "zhaubergeon"
	max_integrity = 325
	armor = ARMOR_MAILLE
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightsleeves.dmi'
	boobed = TRUE
	boobed_detail = FALSE
	sleeved_detail = FALSE
	allowed_sex = list(MALE, FEMALE)

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/chainmail/besilked/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/under/roguetown/brigandinelegs/cult
	name = "cursed brigandine chausses"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightonmob.dmi'
	icon_state = "zbpants"
	item_state = "zbpants"
	max_integrity = 275
	armor = ARMOR_BRIGANDINE
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	sleeved = null

/obj/item/clothing/under/roguetown/brigandinelegs/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/brigandinelegs/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/neck/roguetown/gorget/steel/cult
	name = "cursed gorget"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightonmob.dmi'
	icon_state = "zgorget"
	item_state = "zgorget"
	max_integrity = 450
	armor = list("blunt" = DR_MEDIUM, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_HEAVY, "piercing" = DBLOCK_HEAVY, "fire" = DR_NONE, "bullet" = DR_HEAVY)
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0

/obj/item/clothing/neck/roguetown/gorget/steel/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/neck/roguetown/gorget/steel/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))

/obj/item/clothing/neck/roguetown/chaincoif/cult
	name = "cursed chain coif"
	desc = "Armor reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlighticon.dmi'
	mob_overlay_icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/clothes/cursed_armor/zlightonmob.dmi'
	icon_state = "zcoif"
	item_state = "zcoif"
	max_integrity = 350
	armor = ARMOR_MAILLE
	smeltresult = /obj/item/ingot/steel/zizo
	sellprice = 0
	body_parts_covered = NECK|MOUTH|NOSE|HAIR|EARS|HEAD
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	equip_delay_self = 6 SECONDS
	unequip_delay_self = 6 SECONDS

/obj/item/clothing/neck/roguetown/chaincoif/cult/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/neck/roguetown/chaincoif/cult/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_ARMOR))


/obj/item/clothing/shoes/roguetown/boots/armor/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT
	armor = ARMOR_PLATE

/obj/item/clothing/gloves/roguetown/plate/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/clothing/wrists/roguetown/bracers/zizo/rite_light
	armor_class = ARMOR_CLASS_LIGHT

/obj/item/rogueweapon/greatsword/zizo
	alt_grips = list(/datum/alt_grip/mordhau/greatsword, /datum/alt_grip/halfsword/greatsword)
	name = "cursed greatsword"
	wdefense_wbonus = 3
	desc = "A massive two-handed sword reforged with cursed steel in the name of Zizo."
	icon = 'modular_twilight_axis/code/modules/roguetown/rogueantagonists/zizo_cult/sprites/zizo_weapone_twoh.dmi'
	icon_state = "zgtsword"
	force = 18
	force_wielded = 42
	wdefense = 6
	minstr = 10
	max_blade_int = 400
	max_integrity = 350
	sellprice = 80
	gripped_intents = list(/datum/intent/sword/cut/zwei, /datum/intent/sword/thrust/zwei, /datum/intent/rend, /datum/intent/sword/chop)
	special = /datum/special_intent/zizo_ruinous_verdict
	smeltresult = /obj/item/ingot/steel/zizo

/obj/item/rogueweapon/greatsword/zizo/Initialize(mapload, ...)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SWORD")

/obj/item/rogueweapon/greatsword/zizo/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON))

/datum/special_intent/zizo_ruinous_verdict
	name = "Ruinous Verdict"
	desc = "Тяжелый рубящий удар по первому противнику на расстоянии до двух клеток перед собой. Обладает высоким бронепробитием. Область удара следует за направлением взгляда и перемещением владельца. Требует двуручного хвата. Позволяет свободно перемещаться во время замаха. Удар направлен в выбранную часть тела."
	tile_coordinates = list(list(0,0), list(0,1))
	post_icon_state = "strike"
	sfx_pre_delay = 'sound/combat/wooshes/bladed/wooshlarge (3).ogg'
	sfx_post_delay = 'sound/combat/sp_gsword_hit.ogg'
	requires_wielding = TRUE
	special_armor_penetration = PEN_HEAVY
	special_standard_penetration = TRUE
	delay = 0.7 SECONDS
	cooldown = 30 SECONDS
	stamcost = 25
	range = 2
	respect_adjacency = FALSE
	var/has_hit = FALSE

/datum/special_intent/zizo_ruinous_verdict/npc_use_chance(mob/living/user, atom/target)
	return npc_line_chance(user, 2)

/datum/special_intent/zizo_ruinous_verdict/check_reqs(mob/living/carbon/human/user, obj/item/I)
	if(!..())
		return FALSE
	if(!ta_melee_ready(user, I))
		to_chat(user, span_warning("I need to use the standard two-handed grip!"))
		return FALSE
	return TRUE

/datum/special_intent/zizo_ruinous_verdict/on_create()
	. = ..()
	has_hit = FALSE
	howner.apply_status_effect(/datum/status_effect/debuff/clickcd, delay)

/datum/special_intent/zizo_ruinous_verdict/_manage_grid()
	var/datum/ta_following_melee_attack/attack = new(src, list(delay))
	attack.start()

/datum/special_intent/zizo_ruinous_verdict/apply_hit(turf/T)
	var/obj/item/rogueweapon/W = iparent
	if(has_hit || cancelled || !ta_melee_ready(howner, W))
		return ..()
	var/dam = W.force_dynamic * 1.6 * max(howner.STASTR / 10, 0.5)
	for(var/mob/living/L in T)
		if(!ta_melee_valid_target(L) || !ta_melee_reachable(T))
			continue
		if(apply_generic_weapon_damage(L, dam, "slash", get_aimed_zone(L), bclass = BCLASS_CUT))
			has_hit = TRUE
			break
	..()

/obj/item/rogueweapon/sword/rapier/avantyne/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "RAPIER")
