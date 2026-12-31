/// Minimum time between natural ambushes in the same region. Signal horn bypasses this.
#define AMBUSH_REGION_COOLDOWN (5 MINUTES) // TA EDIT

/// Fraction of the latent_ambush pool spent as budget per ambush.
/// TA region budget balance is preserved while the upstream ambush mechanics are enabled.
#define AMBUSH_BUDGET_PCT_REGULAR 0.03 // TA EDIT
#define AMBUSH_BUDGET_PCT_SAFE_REGION 0.02 // TA EDIT
#define AMBUSH_BUDGET_FLOOR 16
#define AMBUSH_MIXED_CHANCE 15

#define AMBUSH_AGGRO_DELAY (1.5 SECONDS)
// Make them focus their original target for a little bit first
#define AMBUSH_AGGRO_THREAT 15

/// Backwards-compatible default budget percentage for older TA code paths.
#define AMBUSH_BUDGET_PCT AMBUSH_BUDGET_PCT_REGULAR

/// Minimum budget (in TP) for the signal horn's budget_floor parameter.
/// budget_floor of N guarantees at least (N * AMBUSH_BUDGET_FLOOR_UNIT) TP budget.
#define AMBUSH_BUDGET_FLOOR_UNIT 10

/// Display thresholds - percentage of max_ambush for each danger level label.
#define DANGER_PCT_SAFE 15 // 0% to this = Safe (green)
#define DANGER_PCT_LOW 35 // to this = Low (yellow)
#define DANGER_PCT_MODERATE 55 // to this = Moderate (orange)
#define DANGER_PCT_DANGEROUS 80 // to this = Dangerous (red), above = Bleak (purple)

/// Tick rate multipliers - fraction of max_ambush added per SS tick.
/// SS fires every 30 minutes = 6 ticks per 3-hour round.
/// Highpop: 10% of max per tick -> full refill in 10 ticks (5 hours).
/// Lowpop: 5% of max per tick -> full refill in 20 ticks (10 hours).
#define THREAT_HIGHPOP_TICK_RATE 0.1
#define THREAT_LOWPOP_TICK_RATE 0.05
#define THREAT_GROWTH_BASE_PCT 120
#define THREAT_GROWTH_ARTIFACT_CUT_PCT 10
#define THREAT_GROWTH_MIN_PCT 50

#define THREAT_SPAWNER_COOLDOWN_MIN (10 MINUTES)
#define THREAT_SPAWNER_COOLDOWN_MAX (17 MINUTES)
#define THREAT_SPAWNER_RETRY_DELAY (1 MINUTES)
#define THREAT_SPAWNER_INITIAL_COOLDOWN (30 MINUTES)
#define THREAT_SPAWNER_INITIAL_COOLDOWN_LONG (45 MINUTES)
#define THREAT_SPAWNER_INITIAL_COOLDOWN_SHORT (15 MINUTES)
#define THREAT_SPAWNER_INITIAL_COOLDOWN_INSTANT (1 SECONDS)
#define THREAT_SPAWNER_RANGE 5
#define THREAT_SPAWNER_PLAYER_CHECK_RANGE (THREAT_SPAWNER_RANGE + 7)
#define THREAT_SPAWNER_BUDGET_FLOOR 10
#define THREAT_SPAWNER_FALLBACK_LATENT 50
#define THREAT_SPAWNER_BUDGET_FLOOR_MULT 0.5
#define THREAT_SPAWNER_MAX_MOBS 6
