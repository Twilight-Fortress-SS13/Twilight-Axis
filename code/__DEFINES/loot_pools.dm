// Loot Pool Defines
// All values are in mammons (copper coins). Tune everything from here.
// Reference: copper=1, silver=5, gold=10, iron ingot=15, steel ingot=20
// Leather armor=20-25, chainmail=50-80, plate=300-400
// Iron sword=10, steel sword=30, decorated=140, spellbook=50+

// ---- Area Loot Budgets ----
// Total mammon value of loot that can spawn per area. Spawners compete for budget.
// When budget runs out, remaining spawners get junk instead of real loot.
#define LOOT_BUDGET_CAVE_DEFAULT		600
#define LOOT_BUDGET_HIS_VAULT			4500
#define LOOT_BUDGET_FORSAKEN_CATHEDRAL	300
#define LOOT_BUDGET_LICH_ARENA			1450
#define LOOT_BUDGET_UNDEAD_MANOR		550
#define LOOT_BUDGET_GOBLIN_DUNGEON		300
#define LOOT_BUDGET_SKELETON_CRYPT		450
#define LOOT_BUDGET_SEWERS				450
#define LOOT_BUDGET_UNDERCOAST			550
#define LOOT_BUDGET_TERRORBOG_SOUTH		650
#define LOOT_BUDGET_UNDERDARK			650
#define LOOT_BUDGET_MELTED_UNDERCITY	650
#define LOOT_BUDGET_DECAP_SHELTERS		450
#define LOOT_BUDGET_MOUNT_DECAP			450
#define LOOT_BUDGET_HOT_SPRINGS			300
#define LOOT_BUDGET_UNDERGROVE			750
#define LOOT_BUDGET_AZURE_COAST			300
#define LOOT_BUDGET_TARICHEA			300
#define LOOT_BUDGET_ARAIGNEE			450

//PILGRIM
#define LOOT_BUDGET_GRIMBOG_SOUTH		400
#define LOOT_BUDGET_GRIMBOG_SOUTHEAST	500
#define LOOT_BUDGET_MOUNT_GRYMSPYRE		600
#define LOOT_BUDGET_GRYMSPYRE_SHELTERS	600
#define LOOT_BUDGET_GRYMSPYRE_DEPTHS	600
#define LOOT_BUDGET_WATEMPLE			1350
#define LOOT_BUDGET_WATEMPLE_ONE		1350
#define LOOT_BUDGET_WATEMPLE_TWO		700
#define LOOT_BUDGET_WATEMPLE_THREE		800
#define LOOT_BUDGET_WATEMPLELOOTROOM	1100
#define LOOT_BUDGET_LOSTCRYPT			250
#define LOOT_BUDGET_HAMTUNNELS			600
#define LOOT_BUDGET_FALLEN_MANOR		1100
#define LOOT_BUDGET_GRIMSKELLYFORT		2150
#define LOOT_BUDGET_LICH_MANOR			2700
#define LOOT_BUDGET_LICH_LAB			1950
#define LOOT_BUDGET_DWARFSHOP			2250
//PILGRIM END
#define LOOT_BUDGET_BIZZARE_BAZAARE     1500 //TA DT Edit
#define LOOT_BUDGET_DESERT_PYRAMID		2000 //TA DT Edit
#define LOOT_BUDGET_DESERTDARK			1000 //TA DT Edit
#define LOOT_BUDGET_IFRITDUNGEON		550 //TA DT Edit
//ROCKHILL_TA
#define LOOT_BUDGET_RH_TOWN				500
#define LOOT_BUDGET_RH_TOWN_INDOORS		1500
#define LOOT_BUDGET_RH_HARBOR			350
#define LOOT_BUDGET_RH_SEWERS			800
#define LOOT_BUDGET_RH_SEA				400
#define LOOT_BUDGET_RH_UNDERCITY		500
#define LOOT_BUDGET_RH_UNDER_VILLAGE	500
#define LOOT_BUDGET_RH_UNDER_BOG		400
#define LOOT_BUDGET_RH_SEA_RAIDERS		500
#define LOOT_BUDGET_RH_WEST_LAVA		500
#define LOOT_BUDGET_RH_EAST_LAVA		500
#define LOOT_BUDGET_RH_VILLAGE			200
#define LOOT_BUDGET_RH_EAST_MOUNTAINS	500
#define LOOT_BUDGET_RH_WEST_MOUNTAINS	500
#define LOOT_BUDGET_RH_SOUTH_MOUNTAINS	500
#define LOOT_BUDGET_RH_VILL_INDOORS		1350
#define LOOT_BUDGET_RH_FOREST_NORTH		500
#define LOOT_BUDGET_RH_FOREST_SOUTH		500
#define LOOT_BUDGET_RH_DROW_VILLAGE		1500
#define LOOT_BUDGET_RH_ZIZO_CHURCH		1300
#define LOOT_BUDGET_RH_DEEP_LAIR		1000
#define LOOT_BUDGET_RH_WIZARD_DUNGEON	2000
#define LOOT_BUDGET_RH_BOG_NORTH		500
#define LOOT_BUDGET_RH_BOG_EAST			500
#define LOOT_BUDGET_RH_BOG_WEST			500
#define LOOT_BUDGET_RH_BOG_SOUTH		500
#define LOOT_BUDGET_RH_BOG_MIRE			1000
#define LOOT_BUDGET_RH_BOG_CAVES		500
#define LOOT_BUDGET_RH_BOG_SHELTER		1200
#define LOOT_BUDGET_RH_LICH_LAIR		4200
#define LOOT_BUDGET_RH_ROCK_CASTLE		1400
#define LOOT_BUDGET_RH_BOG_FISHMAN		800
#define LOOT_BUDGET_RH_DECAP			9000
#define LOOT_BUDGET_RH_MOUNTAIN_CAVES	800
#define LOOT_BUDGET_RH_ABANDONED_MINES	500
#define LOOT_BUDGET_RH_HELL				1500
#define LOOT_BUDGET_RH_MAZE_DUNGEON		1500
#define LOOT_BUDGET_RH_ORC_DUNGEON		2500
#define LOOT_BUDGET_RH_KING_DUNGEON		2000

// ---- Spawner Loot Values (mammons) ----
// Expected mammon value of what each spawner category rolls.
// General spawners are heavily diluted (mostly junk), so their expected value is low.

// General tier spawners - diluted pools, low expected value per roll
#define LOOT_VALUE_GENERAL_LOW			4
#define LOOT_VALUE_GENERAL_MID			12
#define LOOT_VALUE_GENERAL_HI			25

// Dungeon themed spawners - focused category pools
#define LOOT_VALUE_DUNGEON_MIXED		15
#define LOOT_VALUE_DUNGEON_MATERIALS	8
#define LOOT_VALUE_DUNGEON_CLOTHING		8
#define LOOT_VALUE_DUNGEON_MONEY		30	// actual avg ~30 from coin piles
#define LOOT_VALUE_DUNGEON_MISC			3
#define LOOT_VALUE_DUNGEON_MEDICAL		5
#define LOOT_VALUE_DUNGEON_WEAPONS		20
#define LOOT_VALUE_DUNGEON_TOOLS		8
#define LOOT_VALUE_DUNGEON_ARMOR		20
#define LOOT_VALUE_DUNGEON_FOOD			3
#define LOOT_VALUE_DUNGEON_SPELLS		50
#define LOOT_VALUE_SEWERS				5
#define LOOT_VALUE_DUNGEON_CURIO		95

// Equipment spawners - armor (focused pools, higher expected value)
#define LOOT_VALUE_LIGHT_ARMOR			22
#define LOOT_VALUE_MEDIUM_ARMOR			60
#define LOOT_VALUE_HEAVY_ARMOR			190
#define LOOT_VALUE_HELMET				20
#define LOOT_VALUE_GLOVES				15
#define LOOT_VALUE_BOOTS				15
#define LOOT_VALUE_WRISTS				15
#define LOOT_VALUE_HORNY_ARMOR			25

// Equipment spawners - weapons (focused pools)
#define LOOT_VALUE_PEASANT_WEAPON		10
#define LOOT_VALUE_IRON_COPPER_WEAPON	15
#define LOOT_VALUE_STEEL_WEAPON			40
#define LOOT_VALUE_SILVER_WEAPON		80
#define LOOT_VALUE_DECREPIT_EQUIPMENT	33
#define LOOT_VALUE_ANCIENT_EQUIPMENT	111
#define LOOT_VALUE_ELVEN_EQUIPMENT		100
#define LOOT_VALUE_BLACKSTEEL_EQUIPMENT	200

// Clutter spawners - audited against actual sellprices
#define LOOT_VALUE_CHEAP_CLUTTER		10	// actual avg ~9 (statues pull it up)
#define LOOT_VALUE_VALUABLE_CLUTTER		40	// actual avg ~40 (gold statues, glass statue)
#define LOOT_VALUE_CHEAP_CANDLE			1	// actual avg 0 (no sellprices)
#define LOOT_VALUE_VALUABLE_CANDLE		40	// actual avg 40 (gold/silver candlesticks)
#define LOOT_VALUE_CHEAP_TABLEWARE		1	// actual avg 0 (no sellprices)
#define LOOT_VALUE_VALUABLE_TABLEWARE	50	// actual avg ~50 (gold bowl 90, silver cup 40)
#define LOOT_VALUE_CHEAP_JEWELRY		15	// actual avg ~13 (psicrosses + rings)
#define LOOT_VALUE_VALUABLE_JEWELRY		140	// actual avg ~140 (gem rings 155-270, amulets 100-222)
#define LOOT_VALUE_CHEAP_CARVEDGEM		7	// TA DT edit
#define LOOT_VALUE_VALUABLE_CARVEDGEM	30	// TA DT edit

// Loot chests
#define LOOT_VALUE_CHEST				80
#define LOOT_VALUE_CHEST_LOCKED			120
#define LOOT_VALUE_CHEST_INDESTRUCTIBLE	150

// Gem and special loot spawners
#define LOOT_VALUE_RANDOM_GEM			56	// actual weighted avg ~56 from gem sellprices
#define LOOT_VALUE_SPIDER_CAVE_LOOT		80	// steel/plate armor and weapons
#define LOOT_VALUE_BLACKSTEEL_INGOT		100
#define LOOT_VALUE_DRAGON_HOARD			100
#define LOOT_VALUE_CRYPT_TREASURE		240
#define LOOT_VALUE_CRYPT_RELIC			85

// Potion spawners
#define LOOT_VALUE_POTION_VITALS		20
#define LOOT_VALUE_POTION_POISONS		15
#define LOOT_VALUE_POTION_INGREDIENT	3
#define LOOT_VALUE_POTION_STATS			30

// Summoning material component spawners
#define LOOT_VALUE_COMPONENTS_MIXED	50 // averaged out value of adding together all sell values in trade_goods.dm
#define LOOT_VALUE_COMPONENTS_TIER1	4 // rest of these are from trade_goods.dm. ADJUST IF NEEDED.
#define LOOT_VALUE_COMPONENTS_TIER2	20
#define LOOT_VALUE_COMPONENTS_TIER3	60
#define LOOT_VALUE_COMPONENTS_TIER4	120
#define LOOT_VALUE_IMPLEMENT_STAFF	40

