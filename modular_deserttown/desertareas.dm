#define DT_LOOT_BUDGET_NECRAN_LABYRINTH 2550
#define DT_LOOT_BUDGET_MINOTAUR_FORT 1100
#define DT_LOOT_BUDGET_BOGMANFORT 1450
#define DT_LOOT_BUDGET_TARICHEA_MANOR 950

#define DETAIL_TEXT_BIZZARE_BAZAARE "Известный в узкий кругах подземный рынок-порт контрабандистов, разместившийся в древней гробнице. Товары и рабы, в основном, доставляются с помощью секретной сети подземных рек. Местным рейдерам всё равно, кого выставлять на продажу, что часто приводит к бедам."
//desert areas

/area/rogue/outdoors/desert
	name = "Inner Dunes"
	icon_state = "desert"
	threat_region = THREAT_REGION_DESERT_NEAR
	soundenv = 19
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	ambush_mobs = list(
		/mob/living/carbon/human/species/human/northern/dunewell_raider/ambush = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/stalker = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/badger  = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/wormling = 25,
		/mob/living/simple_animal/hostile/retaliate/rogue/bobcat = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/fox = 30,
		/mob/living/carbon/human/species/skeleton/npc/supereasy = 30)
	first_time_text = "Al-Ashur Dunes"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	deathsight_message = "somewhere in the dunes, next to towering walls"
	warden_area = TRUE

/area/rogue/outdoors/desert/river
	name = "river"
	icon_state = "river"
	ambientsounds = AMB_RIVERDAY
	ambientnight = AMB_RIVERNIGHT
	spookysounds = SPOOKY_FROG
	spookynight = SPOOKY_FOREST

/area/rogue/outdoors/desert/oasis
	name = "Oasis"
	first_time_text = "Forgotten Oasis"
	icon_state = "river"
	ambientsounds = AMB_RIVERDAY
	ambientnight = AMB_RIVERNIGHT
	spookysounds = SPOOKY_FROG
	spookynight = SPOOKY_FOREST

/area/rogue/outdoors/desert/mirage
	name = "Fleeting Repose"
	first_time_text = "Fleeting Repose"
	icon_state = ""
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	droning_sound = 'sound/newmusic/lovecraft2.ogg'
	droning_sound_dusk = 'sound/newmusic/lovecraft2.ogg'
	droning_sound_night = 'sound/newmusic/lovecraft2.ogg'

/area/rogue/outdoors/desertdeep
	name = "Deep Dunes"
	icon_state = "desertdeep"
	threat_region = THREAT_REGION_DESERT_DEEP
	warden_area = TRUE
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	first_time_text = "Deep Dunes"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	ambush_mobs = list(
		/mob/living/carbon/human/species/skeleton/npc/ambush = 30,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/ambush = 60,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/better_gear/ambush = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/antlion = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/lamia = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/wormling = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/stalker = 40,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/elder = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/headless = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf_undead = 10,
		/mob/living/simple_animal/hostile/rogue/dragger = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated = 15)
	converted_type = /area/rogue/indoors/shelter/desertdeep
	deathsight_message = "an empty, parched desert"


/area/rogue/indoors/shelter/desertdeep
	name = "Deep Desert (shelter)"
	icon_state = "desertdeep"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'

/area/rogue/indoors/shelter/desertdeepfortnoc
	name = "Deep Desert (Fort Noc)"
	icon_state = "desertdeep"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	first_time_text = "Fort Noc"

/area/rogue/outdoors/desertdeep/safe
	name = "Desert Pass"
	ambush_mobs = null

/area/rogue/outdoors/desertdeep/above
	name = "deep desert above"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	soundenv = 17
	first_time_text = null
	ambush_mobs = null

/area/rogue/outdoors/desertdeepwest
	name = "Deep Western Dunes"
	icon_state = "desertdeep"
	threat_region = THREAT_REGION_DESERT_DEEP_WEST
	warden_area = TRUE
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	first_time_text = "Deep Western Dunes"
	droning_sound = 'sound/music/area/desert/EternalOceansofSand.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	ambush_mobs = list(
		/mob/living/carbon/human/species/skeleton/npc/ambush = 30,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/ambush = 60,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/better_gear/ambush = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/antlion = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/lamia = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/wormling = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/stalker = 40,
		/mob/living/simple_animal/hostile/retaliate/rogue/sandworm/elder = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/headless = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf_undead = 10,
		/mob/living/simple_animal/hostile/rogue/dragger = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated = 15)
	converted_type = /area/rogue/indoors/shelter/desertdeepwest
	deathsight_message = "an empty, parched desert"

/area/rogue/indoors/shelter/desertdeepwest
	name = "Deep Western Desert (shelter)"
	icon_state = "desertdeep"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'

/area/rogue/outdoors/desertdeepwest/safe
	name = "Western Desert Pass"
	ambush_mobs = null

/area/rogue/outdoors/desertdeepwest/above
	name = "deep western desert above"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	soundenv = 17
	first_time_text = null
	ambush_mobs = null

/area/rogue/outdoors/desert/above
	name = "desert above"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	soundenv = 17
	first_time_text = null
	ambush_mobs = null

//

/area/rogue/outdoors/town/desert
	name = "desert town outdoors"
	icon_state = "town"
	soundenv = 16
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	first_time_text = "The City of Al-Ashur"
	town_area = TRUE

/area/rogue/outdoors/town/roofs/desert
	name = "desert roofs"
	icon_state = "roofs"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	soundenv = 17
	first_time_text = null


/area/rogue/indoors/shelter/town/desert
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'

/area/rogue/outdoors/town/manor/desert
	name = "Al-Ashur Palace exterior"
	icon_state = "manor"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = null
	droning_sound_night = 'sound/music/area/desert/Iberia2.ogg'
	first_time_text = "Al-Ashur Palace"
	keep_area = TRUE

/area/rogue/outdoors/town/manor/roofs/desert
	name = "Palace roofs"
	icon_state = "roofs"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	soundenv = 17
	first_time_text = null


/area/rogue/indoors/town/desert/warden
	name = "Warden Fort"
	warden_area = TRUE

/area/rogue/outdoors/banditcamp/desert
	name = "Bandit Camp"
	droning_sound = 'sound/music/area/desert/stronghold.ogg'
	droning_sound_dusk = 'sound/music/area/desert/stronghold.ogg'
	droning_sound_night = 'sound/music/area/desert/stronghold.ogg'
	first_time_text = "A Gathering of Thieves"
	deathsight_message = "hidden among thieves, in the hoard of a dragon"

/area/rogue/indoors/banditcamp/desert
	name = "Bandit Camp"
	droning_sound = 'sound/music/area/desert/stronghold.ogg'
	droning_sound_dusk = 'sound/music/area/desert/stronghold.ogg'
	droning_sound_night = 'sound/music/area/desert/stronghold.ogg'
	deathsight_message = "hidden among thieves, in the hoard of a dragon"

/area/rogue/outdoors/town/desert
	name = "desert town outdoors"
	icon_state = "town"
	soundenv = 16
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	first_time_text = "The City of Al-Ashur"
	town_area = TRUE

/area/rogue/outdoors/town/roofs/desert
	name = "desert roofs"
	icon_state = "roofs"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	soundenv = 17
	first_time_text = null


/area/rogue/indoors/shelter/town/desert
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'

/area/rogue/outdoors/town/manor/desert
	name = "Al-Ashur Palace exterior"
	icon_state = "manor"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = null
	droning_sound_night = 'sound/music/area/desert/Iberia2.ogg'
	first_time_text = "Al-Ashur Palace"
	keep_area = TRUE

/area/rogue/outdoors/town/manor/desert/roofs
	name = "Palace roofs"
	icon_state = "roofs"
	ambientsounds = AMB_MOUNTAIN
	ambientnight = AMB_MOUNTAIN
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	soundenv = 17
	first_time_text = null


/area/rogue/indoors/town/desert
	name = "desert town indoors"
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	converted_type = /area/rogue/outdoors/exposed/town
	deathsight_message = "the city of Al-Ashur and all its bustling souls"

/area/rogue/indoors/town/manor/desert
	name = "Al-Ashur Palace interior"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = null
	droning_sound_night = 'sound/music/area/desert/Iberia2.ogg'
	first_time_text = "Al-Ashur Palace"
	keep_area = TRUE

/area/rogue/indoors/town/manor/desert/toilet
	name = "Sultan Shithole"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = null
	droning_sound_night = 'sound/music/area/desert/Iberia2.ogg'
	first_time_text = "Sultan Shithole"
	keep_area = TRUE

/area/rogue/indoors/town/magician/desert
	name = "Wizard's Tower"
	spookysounds = SPOOKY_MYSTICAL
	spookynight = SPOOKY_MYSTICAL
	droning_sound = 'sound/music/area/magiciantower.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	keep_area = TRUE
	first_time_text = "Al-Fajr al-Thani Tower"

/area/rogue/indoors/town/shop/desert
	name = "Bazaar"
	droning_sound = 'sound/music/area/desert/Caravan.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/dwarfin/desert
	name = "Guild Smithy"
	droning_sound = 'sound/music/area/desert/Sandal.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/physician/desert
	name = "Physician"
// droning_sound = 'sound/music/area/academy.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/academy/desert

/area/rogue/indoors/town/bath/desert
	name = "Baths"
	droning_sound = 'sound/music/area/desert/TenThousandDelights.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/garrison/desert
	name = "Al-Ashur Garrison"
	droning_sound = 'sound/music/area/desert/DarMeshq.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/garrison/desert/cell
	name = "dungeon cell"
	icon_state = "cell"
	spookysounds = SPOOKY_DUNGEON
	spookynight = SPOOKY_DUNGEON
	droning_sound = 'sound/music/area/catacombs.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/town/garrison/desert/cell/outdoor
	name = "dungeon cell"
	icon_state = "cell"
	spookysounds = SPOOKY_DUNGEON
	spookynight = SPOOKY_DUNGEON
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	ceiling_protected = FALSE
	keep_area = TRUE
	cell_area = TRUE

/area/rogue/indoors/town/tavern/desert
	name = "tavern"
	icon_state = "tavern"
	ambientsounds = AMB_INGEN
	ambientnight = AMB_INGEN
	droning_sound = 'sound/silence.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	tavern_area = TRUE

/area/rogue/indoors/town/desert/warden
	name = "Azeb Fort"
	warden_area = TRUE

/area/rogue/under/town/basement/desert
	name = "basement"
	town_area = FALSE
	ceiling_protected = TRUE

/area/rogue/under/town/basement/desert/town
	town_area = TRUE

/area/rogue/under/town/basement/desert/keep
	name = "palace basement"
	keep_area = TRUE
	town_area = TRUE

/area/rogue/indoors/town/desert/arenaview
	name = "Grand Arena"

/area/rogue/indoors/town/church/cavebasement
	icon_state = "church"
	first_time_text = "THE CRYPT OF THE TEN"
	ambientsounds = AMB_CAVEWATER
	ambientnight = AMB_CAVEWATER
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/underdark.ogg'

/area/rogue/indoors/town/church/psy
	name = "church"
	icon_state = "church"
	droning_sound = 'sound/music/area/church.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	holy_area = TRUE
	droning_sound_dawn = 'sound/music/area/churchdawn.ogg'
	converted_type = /area/rogue/outdoors/exposed/church
	deathsight_message = "a hallowed place, sworn to the One"
	first_time_text = "THE HOUSE OF THE ONE"

/area/rogue/under/dungeon/desert

/area/rogue/outdoors/town/roofs/desert/tavern
	color = "#00ff33"
	tavern_area = TRUE

/area/rogue/outdoors/town/roofs/desert/pink
	color = "#fa00f1"

/area/rogue/indoors/town/physician/desert/keep
	keep_area = TRUE

/area/rogue/under/town/basement/desert/town/tavern
	tavern_area = TRUE

/area/rogue/indoors/town/cell/desert_warden
	warden_area = TRUE

/area/rogue/under/desertdark
	name = "Desert Underdark"
	loot_budget = LOOT_BUDGET_DESERTDARK
	loot_pool_key = "underdark"
	icon_state = "cavewet"
	warden_area = FALSE
	drow_area = TRUE
	first_time_text = "The Underdark"
	ambientsounds = AMB_CAVEWATER
	ambientnight = AMB_CAVEWATER
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/underdark.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated = 20,
				/mob/living/carbon/human/species/elf/dark/drowraider/ambush = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 25,
				/mob/living/carbon/human/species/goblin/npc/ambush/moon = 30,
				/mob/living/simple_animal/hostile/retaliate/rogue/troll = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/drider = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob = 20
	)
	converted_type = /area/rogue/outdoors/caves
	deathsight_message = "an acid-scarred depths"
	detail_text = DETAIL_TEXT_UNDERDARK
	threat_region = THREAT_REGION_DESERTDARK
	ceiling_protected = TRUE

/area/rogue/under/desertdark/north
	name = "Melted Undercity"
	loot_budget = LOOT_BUDGET_MELTED_UNDERCITY
	loot_pool_key = "melted_undercity"
	first_time_text = "MELTED UNDERCITY"
	spookysounds = SPOOKY_MYSTICAL
	spookynight = SPOOKY_MYSTICAL
	droning_sound = 'sound/music/area/underdark.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	detail_text = DETAIL_TEXT_MELTED_UNDERCITY
	threat_region = THREAT_REGION_DESERTDARK_DEEP
	ceiling_protected = TRUE

/area/rogue/under/cave/bizbaz
	name = "Bizzare Bazaare"
	loot_budget = LOOT_BUDGET_BIZZARE_BAZAARE
	icon_state = "under"
	first_time_text = "BIZZARE BAZAARE"
	droning_sound = 'sound/music/freedive_2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	detail_text = DETAIL_TEXT_BIZZARE_BAZAARE

/area/rogue/under/dungeon/desert_pyramid
	name = "Desert Pyramid"
	loot_budget = LOOT_BUDGET_DESERT_PYRAMID
	icon_state = "under"
	first_time_text = "Old Tombs"
	droning_sound = 'sound/music/area/tombs.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/under/cave/dtsanctum
	name = "The Crimson Sanctum"
	loot_budget = DT_LOOT_BUDGET_NECRAN_LABYRINTH
	icon_state = "spidercave"
	first_time_text = "The Crimson Sanctum"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = 'sound/music/area/dungeon2.ogg'
	droning_sound_night = 'sound/music/area/dungeon2.ogg'
	ceiling_protected = TRUE

/area/rogue/under/dungeon/desertgraggar
	name = "Graggar Sanctuary"
	loot_budget = DT_LOOT_BUDGET_MINOTAUR_FORT
	icon_state = "under"
	first_time_text = "Graggar's Sanctuary"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/under/dungeon/desertifrit
	name = "Scorched Ruins"
	loot_budget = LOOT_BUDGET_IFRITDUNGEON
	icon_state = "under"
	first_time_text = "Scorched Ruins"
	droning_sound = 'sound/music/area/desert/Valley-of-Kings.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/indoors/shelter/desertdeepwest/deserterfort
	name = "Fortress of Failure"
	icon_state = "desertdeep"
	first_time_text = "Fortress of Failure"
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	loot_budget = DT_LOOT_BUDGET_BOGMANFORT

/area/rogue/outdoors/desertzoomerzone
	name = "Crimson Dunes"
	icon_state = "desertdeep"
	threat_region = THREAT_REGION_CRIMSON_DUNES
	warden_area = FALSE
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	first_time_text = "Crimson Dunes"
	droning_sound = 'sound/music/area/desert/TheCorruption.ogg'
	droning_sound_dusk = 'sound/music/area/desert/TheCorruption.ogg'
	droning_sound_night = 'sound/music/area/desert/TheCorruption.ogg'
	ambush_mobs = list(
		/mob/living/carbon/human/species/skeleton/npc/ambush = 30,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/ambush = 60,
		/mob/living/carbon/human/species/human/northern/dunewell_raider/better_gear/ambush = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/lamia = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/ifrit = 20,
		/mob/living/simple_animal/hostile/retaliate/rogue/headless = 10,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf_undead = 10,
		/mob/living/simple_animal/hostile/rogue/dragger = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 15,
		/mob/living/simple_animal/hostile/rogue/haunt = 25,
		/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 20,
		/mob/living/carbon/human/species/goblin/npc/ambush/hell = 30,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated = 15)
	converted_type = /area/rogue/indoors/shelter/desertdeepwest
	deathsight_message = "a dangerous, crimson forest"
	var/list/recent_intruders = list()

/area/rogue/outdoors/desertzoomerzone/Entered(atom/movable/AM)
	..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players += L.real_name

	if(recent_intruders[L] && recent_intruders[L] > world.time)
		return

	recent_intruders[L] = world.time + 1 MINUTES
	for(var/mob/living/H in GLOB.active_hags)
		to_chat(H, span_boldwarning("The roots of your sanctum shiver... a soul named [L.name] has stepped within [src.name]."))

/area/rogue/outdoors/desertzoomerzone/Exited(atom/movable/AM)
	. = ..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players -= L.real_name

// --- Hag Desertzoomerzone mechanics ---

/datum/status_effect/buff/hag_boon/natural_communion/New()
	..()
	natural_turfs |= list(/turf/open/floor/rogue/crimsondunes, /turf/open/floor/rogue/darkpath)

/datum/status_effect/buff/hag_boon/creeping_moss/New()
	..()
	natural_turfs |= list(/turf/open/floor/rogue/crimsondunes, /turf/open/floor/rogue/darkpath)

/obj/effect/proc_holder/spell/self/wildshape/hag_true_form/cast(list/targets, mob/living/carbon/human/user = usr)
	if(!COOLDOWN_FINISHED(user, hag_transform_lockout))
		to_chat(user, span_warning("My essence is too scattered to reform yet. Wait [DisplayTimeText(COOLDOWN_TIMELEFT(user, hag_transform_lockout))]."))
		revert_cast(user)
		return FALSE

	var/area/A = get_area(user)
	if(!istype(A, /area/rogue/outdoors/bog) && !istype(A, /area/rogue/indoors/shelter/bog) && !istype(A, /area/rogue/indoors/shelter/bog_hag) && !istype(A, /area/rogue/outdoors/bograt) && !istype(A, /area/rogue/under/cavewet) && !istype(A, /area/rogue/outdoors/desertzoomerzone))
		to_chat(user, span_warning("The air here is too pure. I can only reveal my true self within the Terrorbog or my Hut!"))
		revert_cast(user)
		return FALSE

	. = ..()
	return TRUE

/datum/status_effect/debuff/hag_bog_tether/wildshape/tick()
	var/mob/living/carbon/human/species/wildshape/hag/H = owner
	if(!istype(H))
		return

	var/area/A = get_area(H)
	if(!istype(A, /area/rogue/outdoors/bog) && !istype(A, /area/rogue/indoors/shelter/bog) && !istype(A, /area/rogue/indoors/shelter/bog_hag) && !istype(A, /area/rogue/outdoors/bograt) && !istype(A, /area/rogue/under/cavewet) && !istype(A, /area/rogue/outdoors/desertzoomerzone))
		to_chat(H, span_userdanger("The purity of the air shatters my form!"))

		var/mob/living/carbon/human/original = H.stored_mob
		if(original)
			COOLDOWN_START(original, hag_transform_lockout, 2 MINUTES)

		H.wildshape_untransform()
		H.remove_status_effect(/datum/status_effect/debuff/hag_bog_tether/wildshape)

/datum/status_effect/debuff/hag_bog_tether/tick()
	var/mob/living/L = owner
	if(!L)
		return

	var/area/A = get_area(L)

	if(!istype(A, /area/rogue/outdoors/bog) && !istype(A, /area/rogue/indoors/shelter/bog) && !istype(A, /area/rogue/indoors/shelter/bog_hag) && !istype(A, /area/rogue/outdoors/desertzoomerzone))
		to_chat(L, span_userdanger("The air is too pure! My monstrous form cannot sustain itself away from the Mother's roots!"))

		var/obj/shapeshift_holder/H = locate() in L
		if(H)
			var/mob/living/carbon/human/hum = H.stored
			COOLDOWN_START(hum, hag_transform_lockout, 2 MINUTES)
			H.restore()
		return

/mob/living/consider_ambush(always = FALSE, ignore_cooldown = FALSE, min_dist = 1, max_dist = 9, silent = FALSE, budget_multiplier_floor = 0)
	if(!always && HAS_TRAIT(src, TRAIT_BOGWALKER) && istype(get_area(src), /area/rogue/outdoors/desertzoomerzone))
		return FALSE
	return ..()

/area/rogue/under/dungeon/alLuqmani
	name = "Kuzaim al-Luqmani tomb"
	loot_budget = LOOT_BUDGET_RH_FOREST_SOUTH
	icon_state = "under"
	first_time_text = "Kuzaim al-Luqmani tomb"
	droning_sound = 'sound/music/area/desert/Valley-of-Kings.ogg'
	droning_sound_dusk = null
	droning_sound_night = null

/area/rogue/under/cave/dwarffortress
	name = "Abandoned fortress"
	loot_budget = DT_LOOT_BUDGET_TARICHEA_MANOR
	icon_state = "under"
	first_time_text = "Abandoned fortress"
	droning_sound = 'sound/music/area/grimcaves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	threat_region = THREAT_REGION_DESERTDARK_DEEP
	ceiling_protected = TRUE

/area/rogue/under/town/sewer/alashur
	name = "sewer"
	loot_budget = LOOT_BUDGET_UNDERCOAST
	icon_state = "sewer"
	first_time_text = "Al-Ashur sewers"
	ambientsounds = AMB_CAVEWATER
	ambientnight = AMB_CAVEWATER
	spookysounds = SPOOKY_RATS
	spookynight = SPOOKY_RATS
	droning_sound = 'sound/music/area/desert/alashursewers.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambientrain = RAIN_SEWER
	soundenv = 5
	town_waters = TRUE
	converted_type = /area/rogue/outdoors/exposed/under/sewer

/area/rogue/outdoors/desert/wretch_lair
	warden_area = FALSE
	ambush_mobs = null
	threat_region = ""

/area/rogue/under/dungeon/buried_galleon
	name = "Buried Galleon"
	loot_budget = LOOT_BUDGET_RH_EAST_MOUNTAINS
	icon_state = "under"
	first_time_text = "Buried Galleon"
	spookysounds = SPOOKY_DUNGEON
	spookynight = SPOOKY_DUNGEON
	droning_sound = 'sound/music/area/catacombs.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = null
	ceiling_protected = TRUE

/area/rogue/under/dungeon/psydon_ages
	loot_budget = LOOT_BUDGET_RH_FOREST_SOUTH
	icon_state = "under"
	spookysounds = null
	spookynight = null
	droning_sound = 'sound/music/area/desert/Rust-and-Blood.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = null
	ceiling_protected = TRUE

/area/rogue/under/dungeon/psydon_ages/age_500
	name = "500 Years Years of New Order"
	first_time_text = "500 Years of New Order"

/area/rogue/under/dungeon/psydon_ages/age_1200
	name = "1200 Years Years of New Order"
	first_time_text = "1200 Years of New Order"

/area/rogue/under/dungeon/psydon_ages/age_1526
	name = "1526 Years Years of New Order"
	first_time_text = "1526 Years of New Order"

/area/rogue/under/dungeon/psydon_ages/age_2000
	name = "2000 Years Years of New Order"
	first_time_text = "2000 Years of New Order"

/area/rogue/under/dungeon/desertarena
	loot_budget = LOOT_BUDGET_RH_FOREST_SOUTH
	name = "Ancient Arena"
	first_time_text = "Ancient Arena"
	icon_state = "under"
	spookysounds = null
	spookynight = null
	droning_sound = 'sound/music/area/desert/desertarenaoftime.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = null
	ceiling_protected = TRUE

/area/rogue/under/cavewet/ancientlibrary
	name = "Ancient library"
	first_time_text = "Ancient library"
	spookysounds = SPOOKY_MYSTICAL
	spookynight = SPOOKY_MYSTICAL
	droning_sound = 'modular_twilight_axis/sound/music/area/abandonedwizartorium.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	loot_budget = LOOT_BUDGET_RH_WIZARD_DUNGEON
	loot_pool_key = "rh_wizard_dungeon"
	ambush_mobs = null
	ceiling_protected = TRUE

#undef DT_LOOT_BUDGET_NECRAN_LABYRINTH
#undef DT_LOOT_BUDGET_MINOTAUR_FORT
#undef DT_LOOT_BUDGET_BOGMANFORT
#undef DT_LOOT_BUDGET_TARICHEA_MANOR
