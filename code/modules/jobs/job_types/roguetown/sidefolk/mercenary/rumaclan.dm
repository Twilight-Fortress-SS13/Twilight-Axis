#define RUMA_GUNIN_STATS list(STATKEY_CON = 3, STATKEY_WIL = 3, STATKEY_STR = 2, STATKEY_PER = 1, STATKEY_SPD = -1)
#define RUMA_SASU_STATS list(STATKEY_SPD = 4, STATKEY_PER = 2, STATKEY_WIL = 2, STATKEY_STR = -1, STATKEY_CON = -1)
#define RUMA_SASU_SKILLS \
	/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT, \
	/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT, \
	/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT, \
	/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT, \
	/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN, \
	/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN

/datum/advclass/mercenary/rumaclan
	name = "Ruma Clan Warrior"
	tutorial = "A warrior from a band of Kazengite foreigners. The Ruma Clan were outcasts from the Xinyi Dynasty, believed to be associated with the rebels at the time. The clan departed to avoid repercussion. It is no organized group of soldiers, but rather a loose collection of experienced fighters. Your chosen weapon decides whether you fight as a Gun-in blade or a Sasu skirmisher."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_SMALL) //no dwarf sprites
	outfit = /datum/outfit/job/roguetown/mercenary/rumaclan
	subclass_languages = list(/datum/language/kazengunese)
	class_select_category = CLASS_CAT_KAZENGUN
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD, CTAG_MERCPARTY_MARKSMAN)
	subclass_choices = list(
		/datum/class_choice/rumaclan_tattoos,
		/datum/class_choice/rumaclan_attire,
		/datum/class_choice/rumaclan_weapon,
	)
	traits_applied = list(TRAIT_CRITICAL_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_HONORBOUND) //TA EDIT
	cmode_music = sound("sound/music/combat_Kazengun_Runaway_Chariot.ogg") //'sound/music/combat_Kazengun_Overlord.ogg' also exists.
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "This subclass is race-limited from: Dwarves."

/datum/outfit/job/roguetown/mercenary/rumaclan/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a warrior of the Clan. So long as the coin is good, you have no problem taking up most jobs on behalf of either yourself, your leading Seonjang, or the Clan as a whole."))
	belt = /obj/item/storage/belt/rogue/leather
	cloak = /obj/item/clothing/cloak/eastcloak1
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma //light brigadine.
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves2
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/lantern = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/roguekey/mercenary = 1,
		)
	H.merctype = 9

/datum/class_choice/rumaclan_tattoos
	name = "Tattoos"
	desc = "WHAT MARKS DO YOU CARRY?"
	options = list(
		"Defiant (Blacksteel, fragile)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/blacksteel, //200 blacksteel
		),
		"Harmonious (Plate, balanced)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma, //250 plate
		),
		"Enduring (Padded, durable)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/padded, //300 padded
			"skills" = list(/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE), //you're going to need it.
		),
	)

/datum/class_choice/rumaclan_attire
	name = "Attire"
	desc = "WHAT SILK SWATHES YOU?"
	slot = "l_hand"
	options = list(
		"White Foreign Shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2,
		"Black Foreign Shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1,
		"Foreign Robes" = /obj/item/clothing/suit/roguetown/shirt/dress/captainrobe,
	)

/datum/class_choice/rumaclan_weapon
	name = "Weapon"
	desc = "WHEN STEEL MUST SPEAK..."
	options = list(
		"Gun-in: Ruma Hwando (Onehanded sabre)" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/steel,
			"beltl" = /obj/item/rogueweapon/sword/sabre/mulyeog/rumahench,
		),
		"Gun-in: Samjeongdo" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/gold,
			"beltl" = /obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain,
		),
		"Gun-in: Ssangsudo (Heavy sword)" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/noparry,
			"beltl" = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo,
		),
		"Gun-in: Nodachi (Two-Handed sword)" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/nodachi,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap/nodachi,
		),
		"Gun-in: Naginata & Tanto (Polearm & dagger)" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(
				/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
			),
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Gun-in: Kodachi & Tanto (Shortsword & dagger)" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Gun-in: Longbow & Kodachi" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN,
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
		),
		"Gun-in: Longbow & Tanto" = list(
			"stats" = RUMA_GUNIN_STATS,
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Sasu: Bow & Tanto" = list(
			"stats" = RUMA_SASU_STATS,
			"skills" = list(
				RUMA_SASU_SKILLS,
				/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Sasu: Bow & Kodachi" = list(
			"stats" = RUMA_SASU_STATS,
			"skills" = list(
				RUMA_SASU_SKILLS,
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
		),
		"Sasu: Kodachi & Tanto" = list(
			"stats" = RUMA_SASU_STATS,
			"skills" = list(
				RUMA_SASU_SKILLS,
				/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Sasu: Kodachi, Tanto, & Tossblades" = list(
			"stats" = RUMA_SASU_STATS,
			"skills" = list(
				RUMA_SASU_SKILLS,
				/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"belt" = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun, //uses iron throwing stars for now, no sprite for steel ones.
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Sasu: Blacksteel Tanto" = list(
			"stats" = RUMA_SASU_STATS,
			"skills" = list(
				RUMA_SASU_SKILLS,
				/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/blacksteel/kazengun,
		),
	)

#undef RUMA_GUNIN_STATS
#undef RUMA_SASU_STATS
#undef RUMA_SASU_SKILLS
