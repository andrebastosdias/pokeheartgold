#include "macros/aicmd.inc"

	.rodata

; Numeric labels are hexadecimal word offsets from gTrainerAITable.
	.public gTrainerAITable
	.type gTrainerAITable, @object
gTrainerAITable:
	AIEntry AI_Basic ; 0
	AIEntry AI_Damage ; 1
	AIEntry AI_MoveEffects ; 2
	AIEntry AI_FirstTurn ; 3
	AIEntry AI_Bit4 ; 4
	AIEntry AI_NoDamageComparison ; 5
	AIEntry AI_BatonPass ; 6
	AIEntry AI_Doubles ; 7
	AIEntry AI_HP ; 8
	AIEntry AI_Weather ; 9
	AIEntry AI_Bit10 ; 10
	AIEntry AI_End ; 11
	AIEntry AI_End ; 12
	AIEntry AI_End ; 13
	AIEntry AI_End ; 14
	AIEntry AI_End ; 15
	AIEntry AI_End ; 16
	AIEntry AI_End ; 17
	AIEntry AI_End ; 18
	AIEntry AI_End ; 19
	AIEntry AI_End ; 20
	AIEntry AI_End ; 21
	AIEntry AI_End ; 22
	AIEntry AI_End ; 23
	AIEntry AI_End ; 24
	AIEntry AI_End ; 25
	AIEntry AI_End ; 26
	AIEntry AI_End ; 27
	AIEntry AI_End ; 28
	AIEntry AI_RoamingPokemon ; 29
	AIEntry AI_Bit30 ; 30
	AIEntry AI_Bit31 ; 31

AI_Basic:
	IfTargetIsPartner AI_End
	IfMoveEqualTo MOVE_FISSURE, Basic_CheckEffectiveness
	IfMoveEqualTo MOVE_HORN_DRILL, Basic_CheckEffectiveness
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedEqualTo AI_NO_COMPARISON_MADE, Basic_CheckSoundproof

Basic_CheckEffectiveness:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, Basic_CheckDamage
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_VOLT_ABSORB, _004E
	IfLoadedEqualTo ABILITY_MOTOR_DRIVE, _004E
	IfLoadedEqualTo ABILITY_WATER_ABSORB, _0055
	IfLoadedEqualTo ABILITY_FLASH_FIRE, _005C
	IfLoadedEqualTo ABILITY_WONDER_GUARD, _0063
	IfLoadedEqualTo ABILITY_LEVITATE, _006B
	IfLoadedEqualTo ABILITY_LEVITATE, _0072
	GoTo Basic_CheckDamage

_004E:
	LoadTypeFrom LOAD_MOVE_TYPE
	IfTempEqualTo TYPE_ELECTRIC, ScoreMinus12
	GoTo Basic_CheckDamage

_0055:
	LoadTypeFrom LOAD_MOVE_TYPE
	IfTempEqualTo TYPE_WATER, ScoreMinus12
	GoTo Basic_CheckDamage

_005C:
	LoadTypeFrom LOAD_MOVE_TYPE
	IfTempEqualTo TYPE_FIRE, ScoreMinus12
	GoTo Basic_CheckDamage

_0063:
	IfMoveEffectivenessEquals TYPE_MULTI_DOUBLE_DAMAGE, Basic_CheckDamage
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, Basic_CheckDamage
	GoTo ScoreMinus12

_006B:
	LoadTypeFrom LOAD_MOVE_TYPE
	IfTempEqualTo TYPE_GROUND, ScoreMinus12
	GoTo Basic_CheckDamage

_0072:
	LoadTypeFrom LOAD_MOVE_TYPE
	IfTempEqualTo TYPE_WATER, ScoreMinus12
	GoTo Basic_CheckDamage

Basic_CheckDamage:
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedEqualTo AI_NO_COMPARISON_MADE, Basic_CheckSoundproof

Basic_CheckSoundproof:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_SOUNDPROOF, Basic_CheckMoveEffect
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, Basic_CheckMoveEffect
	IfMoveEqualTo MOVE_GROWL, ScoreMinus10
	IfMoveEqualTo MOVE_ROAR, ScoreMinus10
	IfMoveEqualTo MOVE_SING, ScoreMinus10
	IfMoveEqualTo MOVE_SUPERSONIC, ScoreMinus10
	IfMoveEqualTo MOVE_SCREECH, ScoreMinus10
	IfMoveEqualTo MOVE_SNORE, ScoreMinus10
	IfMoveEqualTo MOVE_UPROAR, ScoreMinus10
	IfMoveEqualTo MOVE_METAL_SOUND, ScoreMinus10
	IfMoveEqualTo MOVE_GRASS_WHISTLE, ScoreMinus10
	IfMoveEqualTo MOVE_BUG_BUZZ, ScoreMinus10
	IfMoveEqualTo MOVE_CHATTER, ScoreMinus10

Basic_CheckMoveEffect:
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_SLEEP, Basic_StatusSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_DEFENSE, Basic_HalveDefense
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOVER_DAMAGE_SLEEP, Basic_RecoverDamageSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP, Basic_AtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_UP, Basic_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_UP, Basic_SpeedUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP, Basic_SpAtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_UP, Basic_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_UP, Basic_AccUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP, Basic_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DOWN, Basic_AtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_DOWN, Basic_DefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_DOWN, Basic_SpeedDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN, Basic_SpAtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_DOWN, Basic_SpDefDownOrAccDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_DOWN, Basic_AccDownOrEvaDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_DOWN, Basic_EvaDownOrSpDefDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESET_STAT_CHANGES, Basic_CheckStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BIDE, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FORCE_SWITCH, Basic_ForceSwitch
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESTORE_HALF_HP, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_BADLY_POISON, Basic_Poison
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_LIGHT_SCREEN, Basic_SetLightScreen
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ONE_HIT_KO, Basic_OneHitKo
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CHARGE_TURN_HIGH_CRIT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_HP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_40_DAMAGE_FLAT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_STAT_REDUCTION, Basic_PreventStatReduction
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CRIT_UP_2, Basic_CritUp2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_CONFUSE, Basic_CheckConfusion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP_2, Basic_AtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_UP_2, Basic_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_UP_2, Basic_SpeedUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP_2, Basic_SpAtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_UP_2, Basic_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_UP_2, Basic_AccUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP_2, Basic_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DOWN_2, Basic_AtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_DOWN_2, Basic_DefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_DOWN_2, Basic_SpeedDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN_2, Basic_SpAtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_DOWN_2, Basic_SpDefDownOrAccDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_DOWN_2, Basic_AccDownOrEvaDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_DOWN_2, Basic_EvaDownOrSpDefDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_REFLECT, Basic_SetReflect
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_POISON, Basic_Poison
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_PARALYZE, Basic_StatusParalyze
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_SUBSTITUTE, Basic_SetSubstitute
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECHARGE_AFTER, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_LEECH_SEED, Basic_StatusLeechSeed
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DISABLE, Basic_Disable
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LEVEL_DAMAGE_FLAT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_DAMAGE_1_TO_150_LEVEL, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COUNTER, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ENCORE, Basic_Encore
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DAMAGE_WHILE_ASLEEP, Basic_RequiresSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS, Basic_NextAttackAlwaysHits
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USE_RANDOM_LEARNED_MOVE_SLEEP, Basic_RequiresSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_LESS_HP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_ESCAPE, Basic_PreventEscape
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_NIGHTMARE, Basic_StatusNightmare
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP_2_MINIMIZE, Basic_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CURSE, Basic_Curse
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_SPIKES, Basic_SetSpikes
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_IGNORE_EVASION_REMOVE_GHOST_IMMUNE, Basic_IgnoreEvasionRemoveGhostImmune
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ALL_FAINT_3_TURNS, Basic_AllFaint3Turns
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_SANDSTORM, Basic_WeatherSandstorm
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION, Basic_CheckConfusion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INFATUATE, Basic_Infatuate
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_POWER_BASED_ON_FRIENDSHIP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_POWER_MAYBE_HEAL, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_POWER_BASED_ON_LOW_FRIENDSHIP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_STATUS, Basic_PreventStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_POWER_10_CASES, Basic_RandomPower10Cases
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PASS_STATS_AND_STATUS, Basic_PassStatsAndStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_20_DAMAGE_FLAT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_HALF_MORE_IN_SUN, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_133, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_134, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_POWER_BASED_ON_IVS, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_RAIN, Basic_WeatherRain
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_SUN, Basic_WeatherSun
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP, Basic_MaxAtkLoseHalfMaxHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COPY_STAT_CHANGES, Basic_CheckStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MIRROR_COAT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CHARGE_TURN_DEF_UP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_IN_3_TURNS, Basic_HitIn3Turns
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FLEE_FROM_WILD_BATTLE, ScoreMinus10
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_UP_DOUBLE_ROLLOUT_POWER, Basic_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_157, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ALWAYS_FLINCH_FIRST_TURN_ONLY, Basic_AlwaysFlinchFirstTurnOnly
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STOCKPILE, Basic_Stockpile
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPIT_UP, Basic_SpitUpOrSwallow
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWALLOW, Basic_SpitUpOrSwallow
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_HAIL, Basic_WeatherHail
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TORMENT, Basic_Torment
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP_CAUSE_CONFUSION, Basic_CheckConfusion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_BURN, Basic_StatusBurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_AND_ATK_SP_ATK_DOWN_2, Basic_FaintAndAtkSpAtkDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BOOST_ALLY_POWER_BY_50_PERCENT, Basic_BoostAllyPowerBy50Percent
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWITCH_HELD_ITEMS, Basic_SwitchHeldItemsOrRemoveHeldItem
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GROUND_TRAP_USER_CONTINUOUS_HEAL, Basic_GroundTrapUserContinuousHeal
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LOWER_OWN_ATK_AND_DEF, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECYCLE, Basic_Recycle
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_SLEEP_NEXT_TURN, Basic_StatusSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_HELD_ITEM, Basic_SwitchHeldItemsOrRemoveHeldItem
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_HP_EQUAL_TO_USER, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MAKE_SHARED_MOVES_UNUSEABL, Basic_MakeSharedMovesUnusable
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_STATUS, Basic_HealStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_WEIGHT, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_ELECTRIC_DAMAGE, Basic_HalveElectricDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DEF_DOWN, Basic_AtkDefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_SPD_UP, Basic_DefSpdUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DEF_UP, Basic_AtkDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_FIRE_DAMAGE, Basic_HalveFireDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_SP_DEF_UP, Basic_SpAtkSpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_SPD_UP, Basic_AtkSpdUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CAMOUFLAGE, Basic_Camouflage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_HALF_REMOVE_FLYING_TYPE, Basic_CheckFullHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GRAVITY, Basic_Gravity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_IGNORE_EVATION_REMOVE_DARK_IMMUNE, Basic_IgnoreEvasionRemoveDarkImmune
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_POWER_BASED_ON_LOW_SPEED, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_AND_FULL_HEAL_NEXT_MON, Basic_FaintAndFullHealNextMon
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_NATURAL_GIFT, Basic_NaturalGift
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_SPEED_3_TURNS, Basic_DoubleSpeed3Turns
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_STAT_UP_2, Basic_RandomStatUp2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_METAL_BURST, Basic_MetalBurst
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_ITEM_USE, Basic_PreventItemUse
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FLING, Basic_Fling
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TRANSFER_STATUS, Basic_TransferStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIGHER_POWER_WHEN_LOW_PP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_HEALING, Basic_PreventHealing
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_MORE_HP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_ATK_DEF, Basic_SwapAtkDef
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SUPRESS_ABILITY, Basic_SuppressAbility
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_CRITS, Basic_PreventCrits
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USE_LAST_USED_MOVE, Basic_UseLastUsedMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_ATK_SP_ATK_STAT_CHANGES, Basic_SwapAtkSpAtkStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_DEF_SP_DEF_STAT_CHANGES, Basic_SwapDefSpDefStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_MORE_STAT_UP, Basic_CheckImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAIL_IF_NOT_USED_ALL_OTHER_MOVES, Basic_FailIfNotUsedAllOtherMoves
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_ABILITY_TO_INSOMNIA, Basic_SetAbilityToInsomnia
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TOXIC_SPIKES, Basic_ToxicSpikes
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_STAT_CHANGES, Basic_CheckStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESTORE_HP_EVERY_TURN, Basic_RestoreHpEveryTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GIVE_GROUND_IMMUNITY, Basic_GiveGroundImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_HAZARDS_SCREENS_EVA_DOWN, Basic_RemoveHazardsScreensEvaDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TRICK_ROOM, Basic_TrickRoom
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER, Basic_SpAtkDown2OppositeGender
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STEALTH_ROCK, Basic_StealthRock
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_FULL_RESTORE_NEXT_MON, Basic_FaintFullRestoreNextMon
	PopOrEnd

Basic_StatusSleep:
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_INSOMNIA, ScoreMinus10
	IfLoadedEqualTo ABILITY_VITAL_SPIRIT, ScoreMinus10
	PopOrEnd

Basic_HalveDefense:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _0290
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_DAMP, ScoreMinus10

_0290:
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo 0, _029C
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo 0, ScoreMinus10
	GoTo ScoreMinus1

_029C:
	PopOrEnd

Basic_StatusNightmare:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_NIGHTMARE, ScoreMinus10
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, ScoreMinus8
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	PopOrEnd

Basic_RecoverDamageSleep:
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, ScoreMinus8
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	PopOrEnd

Basic_MaxAtkLoseHalfMaxHp:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 51, ScoreMinus10

Basic_AtkUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _02C2
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScoreMinus10
	PopOrEnd

_02C2:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_DefUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _02D3
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_02D3:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_SpeedUp:
	IfFieldConditionActive FIELD_CONDITION_TRICK_ROOM, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _02E7
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_2, ScoreMinus10
	PopOrEnd

_02E7:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_SpAtkUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _02F8
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, ScoreMinus10
	PopOrEnd

_02F8:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_SpDefUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0309
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0309:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_AccUp:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0322
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0322:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ACC, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_EvaUp:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	IfLoadedNotEqualTo ABILITY_SIMPLE, _033B
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_2, ScoreMinus10
	PopOrEnd

_033B:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_6, ScoreMinus10
	PopOrEnd

Basic_AtkDown:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_6, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_HYPER_CUTTER, ScoreMinus10
	GoTo _0395

Basic_DefDown:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_DEF, STAT_DOWN_6, ScoreMinus10
	GoTo _0395

Basic_SpeedDown:
	IfFieldConditionActive FIELD_CONDITION_TRICK_ROOM, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPEED, STAT_DOWN_6, ScoreMinus10
	CheckBattlerAbility AI_BATTLER_DEFENDER, ABILITY_SPEED_BOOST
	IfLoadedEqualTo AI_HAVE, ScoreMinus10
	GoTo _0395

Basic_SpAtkDown:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_6, ScoreMinus10
	GoTo _0395

Basic_SpDefDownOrAccDown2:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_DOWN_6, ScoreMinus10
	GoTo _0395

Basic_AccDownOrEvaDown2:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ACC, STAT_DOWN_6, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_KEEN_EYE, ScoreMinus10
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	GoTo _0395

Basic_EvaDownOrSpDefDown2:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_EVASION, STAT_DOWN_6, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10

_0395:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_CLEAR_BODY, ScoreMinus10
	IfLoadedEqualTo ABILITY_WHITE_SMOKE, ScoreMinus10
	PopOrEnd

Basic_CheckStatChanges:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPEED, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_NEUTRAL, _03E6
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPEED, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ACC, STAT_NEUTRAL, _03E6
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_NEUTRAL, _03E6
	GoTo ScoreMinus10

_03E6:
	PopOrEnd

Basic_ForceSwitch:
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _03F6
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_SUCTION_CUPS, ScoreMinus10

_03F6:
	PopOrEnd

Basic_CheckFullHP:
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _03FD
	AddToMoveScore -8

_03FD:
	PopOrEnd

Basic_Poison:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus10
	IfLoadedEqualTo TYPE_POISON, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus10
	IfLoadedEqualTo TYPE_POISON, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_IMMUNITY, ScoreMinus10
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	IfLoadedEqualTo ABILITY_POISON_HEAL, ScoreMinus10
	IfLoadedNotEqualTo ABILITY_LEAF_GUARD, _0420
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SUNNY, ScoreMinus10

_0420:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_HYDRATION, _0429
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_RAINING, ScoreMinus10

_0429:
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	PopOrEnd

Basic_SetLightScreen:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_LIGHT_SCREEN, ScoreMinus8
	PopOrEnd

Basic_OneHitKo:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _0444
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_STURDY, ScoreMinus10

_0444:
	IfLevel CHECK_LEVEL_LOWER_THAN_TARGET, ScoreMinus10
	PopOrEnd

Basic_RandomPower10Cases:
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, Basic_CheckImmunity
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LEVITATE, ScoreMinus10

Basic_CheckImmunity:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_WONDER_GUARD, _0465
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _0465
	IfMoveEffectivenessEquals TYPE_MULTI_DOUBLE_DAMAGE, _0465
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, _0465
	GoTo ScoreMinus10

_0465:
	PopOrEnd

Basic_PreventStatReduction:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_MIST, ScoreMinus8
	PopOrEnd

Basic_CritUp2:
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_FOCUS_ENERGY, ScoreMinus10
	PopOrEnd

Basic_CheckConfusion:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, ScoreMinus5
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_OWN_TEMPO, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	PopOrEnd

Basic_SetReflect:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_REFLECT, ScoreMinus8
	PopOrEnd

Basic_StatusParalyze:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LIMBER, ScoreMinus10
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _04A0
	IfMoveEqualTo MOVE_THUNDER_WAVE, _0498
	GoTo _04A0

_0498:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MOTOR_DRIVE, ScoreMinus10
	IfLoadedEqualTo ABILITY_VOLT_ABSORB, ScoreMinus10

_04A0:
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	PopOrEnd

Basic_SetSubstitute:
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_SUBSTITUTE, ScoreMinus8
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 26, ScoreMinus10
	PopOrEnd

Basic_StatusLeechSeed:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_GRASS, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_GRASS, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	PopOrEnd

Basic_Disable:
	IfBattlerUnderEffect AI_BATTLER_DEFENDER, CHECK_DISABLE, ScoreMinus8
	PopOrEnd

Basic_Encore:
	IfBattlerUnderEffect AI_BATTLER_DEFENDER, CHECK_ENCORE, ScoreMinus8
	PopOrEnd

Basic_RequiresSleep:
	IfNotStatus AI_BATTLER_ATTACKER, STATUS_SLEEP, ScoreMinus8
	PopOrEnd

Basic_NextAttackAlwaysHits:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LOCK_ON, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_NO_GUARD, ScoreMinus10
	PopOrEnd

Basic_PreventEscape:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_MEAN_LOOK, ScoreMinus10
	PopOrEnd

Basic_Curse:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_GHOST, _050E
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_GHOST, _050E
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0503
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0503:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_6, ScoreMinus8
	PopOrEnd

_050E:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	PopOrEnd

Basic_SetSpikes:
	LoadSpikesLayers AI_BATTLER_DEFENDER, SIDE_CONDITION_SPIKES
	IfLoadedEqualTo 3, ScoreMinus10
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, ScoreMinus10
	PopOrEnd

Basic_IgnoreEvasionRemoveGhostImmune:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_FORESIGHT, ScoreMinus10
	PopOrEnd

Basic_AllFaint3Turns:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_PERISH_SONG, ScoreMinus10
	PopOrEnd

Basic_WeatherSandstorm:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, ScoreMinus8
	PopOrEnd

Basic_Infatuate:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_OBLIVIOUS, ScoreMinus10
	LoadGender AI_BATTLER_ATTACKER
	IfLoadedEqualTo MON_MALE, _0546
	IfLoadedEqualTo MON_FEMALE, _054D
	GoTo ScoreMinus10

_0546:
	LoadGender AI_BATTLER_DEFENDER
	IfLoadedEqualTo MON_FEMALE, _0554
	GoTo ScoreMinus10

_054D:
	LoadGender AI_BATTLER_DEFENDER
	IfLoadedEqualTo MON_MALE, _0554
	GoTo ScoreMinus10

_0554:
	PopOrEnd

Basic_PreventStatus:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_SAFEGUARD, ScoreMinus8
	PopOrEnd

Basic_FaintAndAtkSpAtkDown2:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _0567
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_CLEAR_BODY, ScoreMinus10
	IfLoadedEqualTo ABILITY_WHITE_SMOKE, ScoreMinus10

_0567:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_6, ScoreMinus8
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, ScoreMinus10
	PopOrEnd

Basic_PassStatsAndStatus:
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, ScoreMinus10
	PopOrEnd

Basic_WeatherRain:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_SWIFT_SWIM, _058E
	IfLoadedEqualTo ABILITY_HYDRATION, _058E
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_HYDRATION, _058E
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus8

_058E:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_RAINING, ScoreMinus8
	PopOrEnd

Basic_WeatherSun:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_FLOWER_GIFT, _05A7
	IfLoadedEqualTo ABILITY_LEAF_GUARD, _05A7
	IfLoadedEqualTo ABILITY_SOLAR_POWER, _05A7
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_HYDRATION, _05A7
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10

_05A7:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SUNNY, ScoreMinus8
	PopOrEnd

Basic_HitIn3Turns:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_FUTURE_SIGHT, ScoreMinus12
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_FUTURE_SIGHT, ScoreMinus12
	PopOrEnd

Basic_AlwaysFlinchFirstTurnOnly:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedEqualTo FALSE, ScoreMinus10
	PopOrEnd

Basic_Stockpile:
	LoadStockpileCount AI_BATTLER_ATTACKER
	IfLoadedEqualTo 3, ScoreMinus10
	PopOrEnd

Basic_SpitUpOrSwallow:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadStockpileCount AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, ScoreMinus10
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWALLOW, Basic_CheckFullHP
	PopOrEnd

Basic_WeatherHail:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_HAILING, ScoreMinus8
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_ICE_BODY, _05DF
	AddToMoveScore -8
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_ICE_BODY, _05DF
	AddToMoveScore 8

_05DF:
	PopOrEnd

Basic_Torment:
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_TORMENT, ScoreMinus10
	PopOrEnd

Basic_StatusBurn:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_WATER_VEIL, ScoreMinus10
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	PopOrEnd

Basic_BoostAllyPowerBy50Percent:
	LoadBattleType
	IfLoadedNotMask BATTLE_TYPE_DOUBLES, ScoreMinus10
	PopOrEnd

Basic_SwitchHeldItemsOrRemoveHeldItem:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_STICKY_HOLD, ScoreMinus10
	LoadHeldItem AI_BATTLER_DEFENDER
	IfLoadedEqualTo ITEM_NONE, ScoreMinus10
	PopOrEnd

Basic_GroundTrapUserContinuousHeal:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_INGRAIN, ScoreMinus10
	PopOrEnd

Basic_Recycle:
	LoadRecycleItem AI_BATTLER_ATTACKER
	IfLoadedEqualTo ITEM_NONE, ScoreMinus10
	PopOrEnd

Basic_MakeSharedMovesUnusable:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_IMPRISON_USER, ScoreMinus10
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_IMPRISON, ScoreMinus10
	PopOrEnd

Basic_HealStatus:
	IfNotStatus AI_BATTLER_ATTACKER, STATUS_FACADE_BOOST, ScoreMinus10
	PopOrEnd

Basic_HalveElectricDamage:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_MUD_SPORT, ScoreMinus10
	PopOrEnd

Basic_AtkDefDown:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _063B
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_CLEAR_BODY, ScoreMinus10
	IfLoadedEqualTo ABILITY_WHITE_SMOKE, ScoreMinus10

_063B:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_DEF, STAT_DOWN_6, ScoreMinus8
	PopOrEnd

Basic_DefSpdUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0656
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0656:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_6, ScoreMinus8
	PopOrEnd

Basic_AtkDefUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0671
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0671:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_6, ScoreMinus8
	PopOrEnd

Basic_HalveFireDamage:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_WATER_SPORT, ScoreMinus10
	PopOrEnd

Basic_SpAtkSpDefUp:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _0691
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, ScoreMinus10
	PopOrEnd

_0691:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_6, ScoreMinus8
	PopOrEnd

Basic_AtkSpdUp:
	IfFieldConditionActive FIELD_CONDITION_TRICK_ROOM, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_SIMPLE, _06AF
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_2, ScoreMinus10
	PopOrEnd

_06AF:
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_6, ScoreMinus8
	PopOrEnd

Basic_Camouflage:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_CAMOUFLAGE, ScoreMinus10
	PopOrEnd

Basic_Gravity:
	IfFieldConditionActive FIELD_CONDITION_GRAVITY, ScoreMinus10
	PopOrEnd

Basic_IgnoreEvasionRemoveDarkImmune:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_MIRACLE_EYE, ScoreMinus10
	PopOrEnd

Basic_FaintAndFullHealNextMon:
	AddToMoveScore -20
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, ScoreMinus10
	IfPartyMemberStatus AI_BATTLER_ATTACKER, STATUS_ALL, _06D8
	IfAnyPartyMemberMissingHP AI_BATTLER_ATTACKER, _06D8
	GoTo ScoreMinus10

_06D8:
	PopOrEnd

Basic_NaturalGift:
	LoadHeldItem AI_BATTLER_ATTACKER
	IfLoadedNotInTable Items_06E2, ScoreMinus10
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	PopOrEnd

Items_06E2:
	.word ITEM_CHERI_BERRY
	.word ITEM_CHESTO_BERRY
	.word ITEM_PECHA_BERRY
	.word ITEM_RAWST_BERRY
	.word ITEM_ASPEAR_BERRY
	.word ITEM_LEPPA_BERRY
	.word ITEM_ORAN_BERRY
	.word ITEM_PERSIM_BERRY
	.word ITEM_LUM_BERRY
	.word ITEM_SITRUS_BERRY
	.word ITEM_FIGY_BERRY
	.word ITEM_WIKI_BERRY
	.word ITEM_MAGO_BERRY
	.word ITEM_AGUAV_BERRY
	.word ITEM_IAPAPA_BERRY
	.word ITEM_RAZZ_BERRY
	.word ITEM_BLUK_BERRY
	.word ITEM_NANAB_BERRY
	.word ITEM_WEPEAR_BERRY
	.word ITEM_PINAP_BERRY
	.word ITEM_POMEG_BERRY
	.word ITEM_KELPSY_BERRY
	.word ITEM_QUALOT_BERRY
	.word ITEM_HONDEW_BERRY
	.word ITEM_GREPA_BERRY
	.word ITEM_TAMATO_BERRY
	.word ITEM_CORNN_BERRY
	.word ITEM_MAGOST_BERRY
	.word ITEM_RABUTA_BERRY
	.word ITEM_NOMEL_BERRY
	.word ITEM_SPELON_BERRY
	.word ITEM_PAMTRE_BERRY
	.word ITEM_WATMEL_BERRY
	.word ITEM_DURIN_BERRY
	.word ITEM_BELUE_BERRY
	.word ITEM_OCCA_BERRY
	.word ITEM_PASSHO_BERRY
	.word ITEM_WACAN_BERRY
	.word ITEM_RINDO_BERRY
	.word ITEM_YACHE_BERRY
	.word ITEM_CHOPLE_BERRY
	.word ITEM_KEBIA_BERRY
	.word ITEM_SHUCA_BERRY
	.word ITEM_COBA_BERRY
	.word ITEM_PAYAPA_BERRY
	.word ITEM_TANGA_BERRY
	.word ITEM_CHARTI_BERRY
	.word ITEM_KASIB_BERRY
	.word ITEM_HABAN_BERRY
	.word ITEM_COLBUR_BERRY
	.word ITEM_BABIRI_BERRY
	.word ITEM_CHILAN_BERRY
	.word ITEM_LIECHI_BERRY
	.word ITEM_GANLON_BERRY
	.word ITEM_SALAC_BERRY
	.word ITEM_PETAYA_BERRY
	.word ITEM_APICOT_BERRY
	.word ITEM_LANSAT_BERRY
	.word ITEM_STARF_BERRY
	.word ITEM_ENIGMA_BERRY
	.word ITEM_MICLE_BERRY
	.word ITEM_CUSTAP_BERRY
	.word ITEM_JABOCA_BERRY
	.word ITEM_ROWAP_BERRY
	.word -1

Basic_DoubleSpeed3Turns:
	IfFieldConditionActive FIELD_CONDITION_TRICK_ROOM, ScoreMinus10
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_TAILWIND, ScoreMinus10
	PopOrEnd

Basic_RandomStatUp2:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_SIMPLE, _0754
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_6, ScoreMinus10
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_ACC, STAT_UP_6, ScoreMinus10
	PopOrEnd

_0754:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPEED, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_UP_2, ScoreMinus10
	PopOrEnd

Basic_MetalBurst:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_STALL, ScoreMinus10
	IfHeldItemEqualTo AI_BATTLER_DEFENDER, ITEM_SHINY_STONE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_STALL, _0790
	IfHeldItemEqualTo AI_BATTLER_ATTACKER, ITEM_SHINY_STONE, _0790
	IfSpeedCompareEqualTo 0, ScoreMinus10

_0790:
	PopOrEnd

Basic_PreventItemUse:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_EMBARGO, ScoreMinus10
	LoadRecycleItem AI_BATTLER_DEFENDER
	IfLoadedEqualTo ITEM_NONE, _079E
	LoadBattleType
	IfLoadedMask BATTLE_TYPE_FRONTIER, ScoreMinus10

_079E:
	PopOrEnd

Basic_Fling:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, ScoreMinus10
	LoadFlingPower AI_BATTLER_ATTACKER
	IfLoadedLessThan 10, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MULTITYPE, ScoreMinus10
	LoadHeldItemEffect AI_BATTLER_ATTACKER
	IfLoadedInTable HoldEffects_0859, _07B8
	IfLoadedInTable HoldEffects_085C, _080D
	IfLoadedInTable HoldEffects_085E, _084B
	PopOrEnd

_07B8:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, _07E1
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, _07E1
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_POISON_HEAL, _07E1
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_POISON, _07E1
	IfLoadedEqualTo TYPE_STEEL, _07E1
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_POISON, _07E1
	IfLoadedEqualTo TYPE_STEEL, _07E1
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_IMMUNITY, _07E1
	IfLoadedEqualTo ABILITY_POISON_HEAL, _07E1
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _07E1
	PopOrEnd

_07E1:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_SAFEGUARD, ScoreMinus5
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, ScoreMinus5
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_POISON, ScoreMinus5
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus5
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_POISON, ScoreMinus5
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus5
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_KLUTZ, ScoreMinus5
	IfLoadedEqualTo ABILITY_IMMUNITY, ScoreMinus5
	IfLoadedEqualTo ABILITY_POISON_HEAL, ScoreMinus5
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus5
	IfLoadedEqualTo ABILITY_GUTS, ScoreMinus5
	AddToMoveScore 3
	PopOrEnd

_080D:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, _0828
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, _0828
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, _0828
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, _0828
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _0828
	IfLoadedEqualTo ABILITY_WATER_VEIL, _0828
	PopOrEnd

_0828:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_SAFEGUARD, ScoreMinus5
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, ScoreMinus5
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus5
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus5
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_KLUTZ, ScoreMinus5
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus5
	IfLoadedEqualTo ABILITY_WATER_VEIL, ScoreMinus5
	IfLoadedEqualTo ABILITY_GUTS, ScoreMinus5
	AddToMoveScore 3
	PopOrEnd

_084B:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus5
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus5
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LIMBER, ScoreMinus5
	PopOrEnd

HoldEffects_0859:
	.word HOLD_EFFECT_PSN_USER
	.word HOLD_EFFECT_STRENGTHEN_POISON
	.word -1

HoldEffects_085C:
	.word HOLD_EFFECT_BRN_USER
	.word -1

HoldEffects_085E:
	.word HOLD_EFFECT_PIKA_SPATK_UP
	.word -1

Basic_TransferStatus:
	IfNotStatus AI_BATTLER_ATTACKER, STATUS_ALL, ScoreMinus10
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, ScoreMinus10
	IfStatus AI_BATTLER_ATTACKER, STATUS_POISON_ALL, _087A
	IfStatus AI_BATTLER_ATTACKER, STATUS_BURN, _089C
	IfStatus AI_BATTLER_ATTACKER, STATUS_PARALYSIS, _08B0
	GoTo _08B5

_087A:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_POISON_HEAL, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_POISON, ScoreMinus10
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_POISON, ScoreMinus10
	IfLoadedEqualTo TYPE_STEEL, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_IMMUNITY, ScoreMinus10
	IfLoadedEqualTo ABILITY_POISON_HEAL, ScoreMinus10
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	GoTo _08B5

_089C:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus10
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, ScoreMinus10
	IfLoadedEqualTo ABILITY_WATER_VEIL, ScoreMinus10
	GoTo _08B5

_08B0:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LIMBER, ScoreMinus10

_08B5:
	PopOrEnd

Basic_PreventHealing:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_HEAL_BLOCK, ScoreMinus10
	PopOrEnd

Basic_SwapAtkDef:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_POWER_TRICK, ScoreMinus10
	PopOrEnd

Basic_SuppressAbility:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_ABILITY_SUPPRESSED, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MULTITYPE, ScoreMinus10
	IfLoadedEqualTo ABILITY_TRUANT, ScoreMinus10
	IfLoadedEqualTo ABILITY_SLOW_START, ScoreMinus10
	IfLoadedEqualTo ABILITY_STENCH, ScoreMinus10
	IfLoadedEqualTo ABILITY_RUN_AWAY, ScoreMinus10
	IfLoadedEqualTo ABILITY_PICKUP, ScoreMinus10
	IfLoadedEqualTo ABILITY_HONEY_GATHER, ScoreMinus10
	PopOrEnd

Basic_PreventCrits:
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_LUCKY_CHANT, ScoreMinus10
	PopOrEnd

Basic_UseLastUsedMove:
	LoadTurnCount
	IfLoadedNotEqualTo 0, _08E8
	IfSpeedCompareEqualTo 0, ScoreMinus10

_08E8:
	PopOrEnd

Basic_SwapAtkSpAtkStatChanges:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_ATK
	IfLoadedLessThan 1, _08F1
	GoTo _08F7

_08F1:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPATK
	IfLoadedLessThan 1, ScoreMinus10

_08F7:
	PopOrEnd

Basic_SwapDefSpDefStatChanges:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_DEF
	IfLoadedLessThan 1, _0900
	GoTo _0906

_0900:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPDEF
	IfLoadedLessThan 1, ScoreMinus10

_0906:
	PopOrEnd

Basic_FailIfNotUsedAllOtherMoves:
	IfCanUseLastResort AI_BATTLER_ATTACKER, _090C
	AddToMoveScore -10

_090C:
	PopOrEnd

Basic_SetAbilityToInsomnia:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_TRUANT, ScoreMinus10
	IfLoadedEqualTo ABILITY_INSOMNIA, ScoreMinus10
	IfLoadedEqualTo ABILITY_VITAL_SPIRIT, ScoreMinus10
	IfLoadedEqualTo ABILITY_MULTITYPE, ScoreMinus10
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _0929
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_SLEEP_TALK, _0929
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_SNORE, _0929
	AddToMoveScore -10

_0929:
	PopOrEnd

Basic_ToxicSpikes:
	LoadSpikesLayers AI_BATTLER_DEFENDER, SIDE_CONDITION_TOXIC_SPIKES
	IfLoadedEqualTo 2, ScoreMinus10
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, ScoreMinus10
	PopOrEnd

	; Word 0x0936 is outside the Link entry paths.
	.word 0x0000004D

Basic_RestoreHpEveryTurn:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_AQUA_RING, ScoreMinus10
	PopOrEnd

Basic_GiveGroundImmunity:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_MAGNET_RISE, ScoreMinus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_LEVITATE, ScoreMinus10
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_FLYING, ScoreMinus10
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_FLYING, ScoreMinus10
	PopOrEnd

Basic_RemoveHazardsScreensEvaDown:
	IfStatStageNotEqualTo AI_BATTLER_DEFENDER, STAT_EVASION, STAT_DOWN_6, _0974
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_LIGHT_SCREEN, _0974
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_REFLECT, _0974
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_DEEP_FOG, _0974
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, ScoreMinus10
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SPIKES, _0974
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_STEALTH_ROCKS, _0974
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_TOXIC_SPIKES, _0974
	GoTo ScoreMinus10

_0974:
	PopOrEnd

Basic_TrickRoom:
	IfSpeedCompareEqualTo 0, ScoreMinus10
	IfSpeedCompareEqualTo 2, ScoreMinus10
	PopOrEnd

Basic_SpAtkDown2OppositeGender:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, _098C
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_OBLIVIOUS, ScoreMinus10
	IfLoadedEqualTo ABILITY_CLEAR_BODY, ScoreMinus10
	IfLoadedEqualTo ABILITY_WHITE_SMOKE, ScoreMinus10

_098C:
	LoadGender AI_BATTLER_ATTACKER
	IfLoadedEqualTo MON_MALE, _0996
	IfLoadedEqualTo MON_FEMALE, _099D
	GoTo ScoreMinus10

_0996:
	LoadGender AI_BATTLER_DEFENDER
	IfLoadedEqualTo MON_FEMALE, _09A4
	GoTo ScoreMinus10

_099D:
	LoadGender AI_BATTLER_DEFENDER
	IfLoadedEqualTo MON_MALE, _09A4
	GoTo ScoreMinus10

_09A4:
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_5, ScoreMinus10
	PopOrEnd

Basic_StealthRock:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_STEALTH_ROCKS, ScoreMinus10
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, ScoreMinus10
	PopOrEnd

Basic_FaintFullRestoreNextMon:
	AddToMoveScore -20
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, ScoreMinus10
	IfAnyPartyMemberMissingHP AI_BATTLER_ATTACKER, _09C7
	IfPartyMemberStatus AI_BATTLER_ATTACKER, STATUS_ALL, _09C7
	IfAnyPartyMemberMissingPP AI_BATTLER_ATTACKER, _09C7
	GoTo ScoreMinus10

_09C7:
	PopOrEnd

ScoreMinus1:
	AddToMoveScore -1
	PopOrEnd

ScoreMinus2:
	AddToMoveScore -2
	PopOrEnd

ScoreMinus3:
	AddToMoveScore -3
	PopOrEnd

ScoreMinus5:
	AddToMoveScore -5
	PopOrEnd

	; Word 0x09D4 is outside the Link entry paths.
	.word 0x00000004, 0xFFFFFFFA, 0x0000004D

ScoreMinus8:
	AddToMoveScore -8
	PopOrEnd

ScoreMinus10:
	AddToMoveScore -10
	PopOrEnd

ScoreMinus12:
	AddToMoveScore -12
	PopOrEnd

ScoreMinus30:
	AddToMoveScore -30
	PopOrEnd

ScorePlus1:
	AddToMoveScore 1
	PopOrEnd

ScorePlus2:
	AddToMoveScore 2
	PopOrEnd

ScorePlus3:
	AddToMoveScore 3
	PopOrEnd

ScorePlus5:
	AddToMoveScore 5
	PopOrEnd

ScorePlus10:
	AddToMoveScore 10
	PopOrEnd

AI_MoveEffects:
	IfTargetIsPartner AI_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_SLEEP, Effect_StatusSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOVER_HALF_DAMAGE_DELT, Effect_RecoverHalfDamageDealt
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_DEFENSE, Effect_CheckEvasion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOVER_DAMAGE_SLEEP, Effect_RecoverDamageSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COPY_MOVE, Effect_CopyMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP, Effect_AtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_UP, Effect_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_UP, Effect_SpeedUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP, Effect_SpAtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_UP, Effect_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_UP, Effect_AccUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP, Effect_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BYPASS_ACCURACY, Effect_BypassAccuracy
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DOWN, Effect_AtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_DOWN, Effect_DefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_DOWN, Effect_SpeedDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN, Effect_SpAtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_DOWN, Effect_SpDefDownOrAccDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_DOWN, Effect_AccDownOrEvaDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_DOWN, Effect_EvaDownOrSpDefDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESET_STAT_CHANGES, Effect_ResetStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BIDE, Effect_Bide
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FORCE_SWITCH, Effect_ForceSwitch
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CONVERSION, Effect_Conversion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESTORE_HALF_HP, Effect_RestoreHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_BADLY_POISON, Effect_CheckDamagingMoves
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_LIGHT_SCREEN, Effect_SetLightScreen
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REST, Effect_Rest
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ONE_HIT_KO, Effect_OneHitKo
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CHARGE_TURN_HIGH_CRIT, Effect_ChargeTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_HP, Effect_HalveHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BIND_HIT, Effect_BindHitOrPreventEscape
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIGH_CRITICAL, Effect_HighCritical
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOIL_QUARTER_DAMAGE_DELT, Effect_Recoil
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_CONFUSE, Effect_StatusConfuse
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP_2, Effect_AtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_UP_2, Effect_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_UP_2, Effect_SpeedUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP_2, Effect_SpAtkUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_UP_2, Effect_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_UP_2, Effect_AccUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP_2, Effect_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DOWN_2, Effect_AtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_DOWN_2, Effect_DefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_DOWN_2, Effect_SpeedDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN_2, Effect_SpAtkDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ACC_DOWN_2, Effect_SpDefDownOrAccDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_DOWN_2, Effect_AccDownOrEvaDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_DEF_DOWN_2, Effect_EvaDownOrSpDefDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_REFLECT, Effect_SetReflect
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_POISON, Effect_StatusPoison
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_PARALYZE, Effect_StatusParalyze
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION, Effect_AtkUp2StatusConfusion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LOWER_SPEED_HIT, Effect_LowerSpeedHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CHARGE_TURN_HIGH_CRIT_FLINCH, Effect_ChargeTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PRIORITY_NEG_1_BYPASS_ACCURACY, Effect_PriorityNeg1BypassAccuracy
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_SUBSTITUTE, Effect_SetSubstitute
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECHARGE_AFTER, Effect_RechargeAfter
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_LEECH_SEED, Effect_CheckDamagingMoves
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DISABLE, Effect_Disable
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COUNTER, Effect_Counter
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ENCORE, Effect_Encore
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_AVERAGE_HP, Effect_AverageHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DAMAGE_WHILE_ASLEEP, Effect_DamageWhileAsleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS, Effect_NextAttackAlwaysHits
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USE_RANDOM_LEARNED_MOVE_SLEEP, Effect_UseRandomLearnedMoveSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_KO_MON_THAT_DEFEATED_USER, Effect_KoMonThatDefeatedUser
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_LESS_HP, Effect_IncreasePowerWithLessHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CURE_PARTY_STATUS, Effect_CurePartyStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STEAL_HELD_ITEM, Effect_StealHeldItem
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_ESCAPE, Effect_BindHitOrPreventEscape
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EVA_UP_2_MINIMIZE, Effect_EvaUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CURSE, Effect_Curse
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PROTECT, Effect_Protect
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_SPIKES, Effect_SetSpikes
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_IGNORE_EVASION_REMOVE_GHOST_IMMUNE, Effect_IgnoreEvasionRemoveGhostImmune
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SURVIVE_WITH_1_HP, Effect_SurviveWith1Hp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PASS_STATS_AND_STATUS, Effect_PassStatsAndStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_BEFORE_SWITCH, Effect_HitBeforeSwitch
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_HALF_MORE_IN_SUN, Effect_WeatherRecovery
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_133, Effect_WeatherRecovery
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_134, Effect_WeatherRecovery
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_RAIN, Effect_WeatherRain
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_SUN, Effect_WeatherSun
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP, Effect_MaxAtkLoseHalfMaxHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COPY_STAT_CHANGES, Effect_CopyStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MIRROR_COAT, Effect_MirrorCoat
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_CHARGE_TURN_DEF_UP, Effect_ChargeTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SKIP_CHARGE_TURN_IN_SUN, Effect_ChargeTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SKIP_CHARGE_TURN_IN_SUN, Effect_SkipChargeTurnInSun
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FLY, Effect_CheckPowerHerb
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_UNUSED_157, Effect_RestoreHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ALWAYS_FLINCH_FIRST_TURN_ONLY, Effect_AlwaysFlinchFirstTurnOnly
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPIT_UP, Effect_SpitUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWALLOW, Effect_RestoreHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_HAIL, Effect_WeatherHail
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_UP_CAUSE_CONFUSION, Effect_SpAtkUpCauseConfusion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_AND_ATK_SP_ATK_DOWN_2, Effect_CheckEvasion
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_WHEN_STATUSED, Effect_DoublePowerWhenStatused
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT, Effect_HitLastWhiffIfHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_AND_CURE_PARALYSIS, Effect_DoublePowerAndCureParalysis
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWITCH_HELD_ITEMS, Effect_SwitchHeldItems
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_COPY_ABILITY, Effect_CopyAbilityOrSwitchAbilities
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GROUND_TRAP_USER_CONTINUOUS_HEAL, _1878
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LOWER_OWN_ATK_AND_DEF, Effect_LowerOwnAtkAndDef
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_APPLY_MAGIC_COAT, Effect_ApplyMagicCoat
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECYCLE, Effect_Recycle
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_IF_HIT, Effect_DoublePowerIfHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_SCREENS, Effect_RemoveScreens
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_HELD_ITEM, Effect_RemoveHeldItem
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_HP_EQUAL_TO_USER, Effect_SetHpEqualToUser
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DECREASE_POWER_WITH_LESS_USER_HP, Effect_DecreasePowerWithLessUserHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWITCH_ABILITIES, Effect_CopyAbilityOrSwitchAbilities
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_MAKE_SHARED_MOVES_UNUSEABL, Effect_MakeSharedMovesUnusable
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_STATUS, Effect_HealStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STEAL_STATUS_MOVE, Effect_StealStatusMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOIL_THIRD, Effect_Recoil
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIGH_CRITICAL_BURN_HIT, Effect_HighCritical
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_ELECTRIC_DAMAGE, Effect_HalveElectricDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USER_SP_ATK_DOWN_2, Effect_UserSpAtkDown2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DEF_DOWN, Effect_DefDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_SPD_UP, Effect_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_DEF_UP, Effect_DefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIGH_CRITICAL_POISON_HIT, Effect_HighCritical
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_FIRE_DAMAGE, Effect_HalveFireDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_SP_DEF_UP, Effect_SpDefUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ATK_SPD_UP, Effect_AtkSpdUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HEAL_HALF_REMOVE_FLYING_TYPE, Effect_RestoreHP
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GRAVITY, Effect_Gravity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_IGNORE_EVATION_REMOVE_DARK_IMMUNE, Effect_IgnoreEvasionRemoveDarkImmune
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_HEAL_SLEEP, Effect_DoublePowerHealSleep
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SPEED_DOWN_HIT, Effect_SpeedDownHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_POWER_BASED_ON_LOW_SPEED, _1A3D
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_AND_FULL_HEAL_NEXT_MON, Effect_FaintAndHeal
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_WHEN_BELOW_HALF, Effect_DoublePowerWhenBelowHalf
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_PROTECT, Effect_RemoveProtect
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_EAT_BERRY, Effect_EatBerry
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_SPEED_3_TURNS, Effect_DoubleSpeed3Turns
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_STAT_UP_2, Effect_RandomStatUp2
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_METAL_BURST, Effect_MetalBurst
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWITCH_HIT, Effect_SwitchHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DEF_SPD_DOWN_HIT, Effect_DefSpdDownHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_IF_MOVING_SECOND, Effect_DoublePowerIfMovingSecond
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DOUBLE_POWER_IF_TARGET_HIT, Effect_DoublePowerIfTargetHit
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_ITEM_USE, Effect_PreventItemUse
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FLING, Effect_Fling
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TRANSFER_STATUS, Effect_TransferStatus
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIGHER_POWER_WHEN_LOW_PP, Effect_HigherPowerWhenLowPp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_HEALING, Effect_PreventHealing
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_MORE_HP, Effect_IncreasePowerWithMoreHp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_ATK_DEF, Effect_SwapAtkDef
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SUPRESS_ABILITY, Effect_SuppressAbility
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PREVENT_CRITS, Effect_PreventCrits
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USE_MOVE_FIRST, Effect_UseMoveFirst
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_USE_LAST_USED_MOVE, Effect_UseLastUsedMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_ATK_SP_ATK_STAT_CHANGES, Effect_SwapAtkSpAtkStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_DEF_SP_DEF_STAT_CHANGES, Effect_SwapDefSpDefStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_INCREASE_POWER_WITH_MORE_STAT_UP, Effect_IncreasePowerWithMoreStatUp
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAIL_IF_NOT_USED_ALL_OTHER_MOVES, Effect_FailIfNotUsedAllOtherMoves
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SET_ABILITY_TO_INSOMNIA, Effect_SetAbilityToInsomnia
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_FIRST_IF_TARGET_ATTACKING, Effect_HitFirstIfTargetAttacking
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TOXIC_SPIKES, Effect_ToxicSpikes
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SWAP_STAT_CHANGES, Effect_SwapStatChanges
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RESTORE_HP_EVERY_TURN, Effect_RestoreHpEveryTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_GIVE_GROUND_IMMUNITY, Effect_GiveGroundImmunity
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOIL_BURN_HIT, Effect_Recoil
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DIVE, Effect_CheckPowerHerb
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_DIG, Effect_CheckPowerHerb
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_REMOVE_HAZARDS_SCREENS_EVA_DOWN, Effect_RemoveHazardsScreensEvaDown
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_TRICK_ROOM, Effect_TrickRoom
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BLIZZARD, Effect_Blizzard
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOIL_PARALYZE_HIT, Effect_Recoil
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_BOUNCE, Effect_CheckPowerHerb
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER, Effect_SpAtkDown2OppositeGender
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STEALTH_ROCK, Effect_StealthRock
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RECOIL_HALF, Effect_Recoil
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_FAINT_FULL_RESTORE_NEXT_MON, Effect_FaintAndHeal
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SHADOW_FORCE, Effect_ShadowForce
	PopOrEnd

Effect_StatusSleep:
	IfMoveEffectKnown AI_BATTLER_ATTACKER, MOVE_EFFECT_RECOVER_DAMAGE_SLEEP, _0C15
	IfMoveEffectKnown AI_BATTLER_ATTACKER, MOVE_EFFECT_STATUS_NIGHTMARE, _0C15
	GoTo _0C1A

_0C15:
	IfRandomLessThan 128, _0C1A
	AddToMoveScore 1

_0C1A:
	PopOrEnd

Effect_RecoverHalfDamageDealt:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _0C26
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _0C26
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _0C26
	GoTo _0C2B

_0C26:
	IfRandomLessThan 50, _0C2B
	AddToMoveScore -3

_0C2B:
	PopOrEnd

Effect_CheckEvasion:
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_1, _0C3D
	AddToMoveScore -1
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_4, _0C3D
	IfRandomLessThan 128, _0C3D
	AddToMoveScore -1

_0C3D:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 80, _0C49
	IfSpeedCompareEqualTo 1, _0C49
	IfRandomLessThan 50, _0C62
	GoTo ScoreMinus3

_0C49:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _0C5D
	IfRandomLessThan 128, _0C52
	AddToMoveScore 1

_0C52:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _0C62
	IfRandomLessThan 50, _0C62
	AddToMoveScore 1
	GoTo _0C62

_0C5D:
	IfRandomLessThan 50, _0C62
	AddToMoveScore -1

_0C62:
	PopOrEnd

Effect_RecoverDamageSleep:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _0C79
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _0C79
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _0C79
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _0C72
	GoTo _0C7B

_0C72:
	IfRandomLessThan 51, _0C7B
	AddToMoveScore 3
	GoTo _0C7B

_0C79:
	AddToMoveScore -1

_0C7B:
	PopOrEnd

Effect_CopyMove:
	IfSpeedCompareEqualTo 1, _0C8B
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	IfLoadedNotInTable Moves_0C96, _0C8B
	IfRandomLessThan 128, _0C95
	AddToMoveScore 2
	GoTo _0C95

_0C8B:
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	IfLoadedInTable Moves_0C96, _0C95
	IfRandomLessThan 80, _0C95
	AddToMoveScore -1

_0C95:
	PopOrEnd

Moves_0C96:
	.word MOVE_SLEEP_POWDER
	.word MOVE_LOVELY_KISS
	.word MOVE_SPORE
	.word MOVE_HYPNOSIS
	.word MOVE_SING
	.word MOVE_GRASS_WHISTLE
	.word MOVE_SHADOW_PUNCH
	.word MOVE_SAND_ATTACK
	.word MOVE_SMOKE_SCREEN
	.word MOVE_TOXIC
	.word MOVE_GUILLOTINE
	.word MOVE_HORN_DRILL
	.word MOVE_FISSURE
	.word MOVE_SHEER_COLD
	.word MOVE_CROSS_CHOP
	.word MOVE_AEROBLAST
	.word MOVE_CONFUSE_RAY
	.word MOVE_SWEET_KISS
	.word MOVE_SCREECH
	.word MOVE_COTTON_SPORE
	.word MOVE_SCARY_FACE
	.word MOVE_FAKE_TEARS
	.word MOVE_METAL_SOUND
	.word MOVE_THUNDER_WAVE
	.word MOVE_GLARE
	.word MOVE_POISON_POWDER
	.word MOVE_SHADOW_BALL
	.word MOVE_DYNAMIC_PUNCH
	.word MOVE_HYPER_BEAM
	.word MOVE_EXTREME_SPEED
	.word MOVE_THIEF
	.word MOVE_COVET
	.word MOVE_ATTRACT
	.word MOVE_SWAGGER
	.word MOVE_TORMENT
	.word MOVE_FLATTER
	.word MOVE_TRICK
	.word MOVE_SUPERPOWER
	.word MOVE_SKILL_SWAP
	.word MOVE_PSYCHO_SHIFT
	.word MOVE_POWER_SWAP
	.word MOVE_GUARD_SWAP
	.word MOVE_SUCKER_PUNCH
	.word MOVE_HEART_SWAP
	.word MOVE_SWITCHEROO
	.word MOVE_CAPTIVATE
	.word MOVE_DARK_VOID
	.word -1

Effect_AtkUp:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_3, _0CD2
	IfRandomLessThan 100, _0CDB
	AddToMoveScore -1
	GoTo _0CDB

_0CD2:
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _0CDB
	IfRandomLessThan 128, _0CDB
	AddToMoveScore 2

_0CDB:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _0CE8
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0CE6
	IfRandomLessThan 40, _0CE8

_0CE6:
	AddToMoveScore -2

_0CE8:
	PopOrEnd

Effect_DefUp:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_3, _0CF5
	IfRandomLessThan 100, _0CFE
	AddToMoveScore -1
	GoTo _0CFE

_0CF5:
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _0CFE
	IfRandomLessThan 128, _0CFE
	AddToMoveScore 2

_0CFE:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0D05
	IfRandomLessThan 200, _0D1B

_0D05:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0D19
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _0D16
	LoadDefenderLastUsedMoveCategory
	IfLoadedEqualTo CATEGORY_SPECIAL, _0D19
	IfRandomLessThan 60, _0D1B

_0D16:
	IfRandomLessThan 60, _0D1B

_0D19:
	AddToMoveScore -2

_0D1B:
	PopOrEnd

	; Word 0x0D1C is outside the Link entry paths.
	.word 0x00000000, 0x00000001, 0x00000003, 0x00000004, 0x00000002, 0x00000005
	.word 0x00000006, 0x00000007, 0x00000008, 0xFFFFFFFF

Effect_SpeedUp:
	IfSpeedCompareEqualTo 1, _0D2D
	AddToMoveScore -3
	GoTo _0D32

_0D2D:
	IfRandomLessThan 70, _0D32
	AddToMoveScore 3

_0D32:
	PopOrEnd

Effect_SpAtkUp:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_3, _0D3F
	IfRandomLessThan 100, _0D48
	AddToMoveScore -1
	GoTo _0D48

_0D3F:
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _0D48
	IfRandomLessThan 128, _0D48
	AddToMoveScore 2

_0D48:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _0D55
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0D53
	IfRandomLessThan 70, _0D55

_0D53:
	AddToMoveScore -2

_0D55:
	PopOrEnd

Effect_SpDefUp:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_3, _0D62
	IfRandomLessThan 100, _0D6B
	AddToMoveScore -1
	GoTo _0D6B

_0D62:
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _0D6B
	IfRandomLessThan 128, _0D6B
	AddToMoveScore 2

_0D6B:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0D72
	IfRandomLessThan 200, _0D88

_0D72:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0D86
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _0D83
	LoadDefenderLastUsedMoveCategory
	IfLoadedEqualTo CATEGORY_PHYSICAL, _0D86
	IfRandomLessThan 60, _0D88

_0D83:
	IfRandomLessThan 60, _0D88

_0D86:
	AddToMoveScore -2

_0D88:
	PopOrEnd

	; Word 0x0D89 is outside the Link entry paths.
	.word 0x00000000, 0x00000001, 0x00000003, 0x00000004, 0x00000002, 0x00000005
	.word 0x00000006, 0x00000007, 0x00000008, 0xFFFFFFFF

Effect_AccUp:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_UP_3, _0D9D
	IfRandomLessThan 50, _0D9D
	AddToMoveScore -2

_0D9D:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _0DA3
	AddToMoveScore -2

_0DA3:
	PopOrEnd

Effect_EvaUp:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 90, _0DAD
	IfRandomLessThan 100, _0DAD
	AddToMoveScore 3

_0DAD:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_3, _0DB7
	IfRandomLessThan 128, _0DB7
	AddToMoveScore -1

_0DB7:
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_BAD_POISON, _0DC7
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _0DC2
	IfRandomLessThan 80, _0DC7

_0DC2:
	IfRandomLessThan 50, _0DC7
	AddToMoveScore 3

_0DC7:
	IfNotMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, _0DD0
	IfRandomLessThan 70, _0DD0
	AddToMoveScore 3

_0DD0:
	IfNotMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_INGRAIN, _0DDB
	IfRandomLessThan 128, _0DE6
	AddToMoveScore 2
	GoTo _0DE6

_0DDB:
	IfNotMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_AQUA_RING, _0DE6
	IfRandomLessThan 128, _0DE6
	AddToMoveScore 2
	GoTo _0DE6

_0DE6:
	IfNotStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, _0DEF
	IfRandomLessThan 70, _0DEF
	AddToMoveScore 3

_0DEF:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _0E05
	IfStatStageEqualTo AI_BATTLER_ATTACKER, STAT_EVASION, STAT_NEUTRAL, _0E05
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0E03
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 40, _0E03
	IfRandomLessThan 70, _0E05

_0E03:
	AddToMoveScore -2

_0E05:
	PopOrEnd

Effect_BypassAccuracy:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_4, _0E1C
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_4, _0E1C
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _0E1E
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_2, _0E1E
	GoTo _0E23

_0E1C:
	AddToMoveScore 1

_0E1E:
	IfRandomLessThan 100, _0E23
	AddToMoveScore 1

_0E23:
	PopOrEnd

Effect_AtkDown:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ATK, STAT_NEUTRAL, _0E3B
	AddToMoveScore -1
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _0E31
	AddToMoveScore -1

_0E31:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_3, _0E3B
	IfRandomLessThan 50, _0E3B
	AddToMoveScore -2

_0E3B:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0E41
	AddToMoveScore -2

_0E41:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_SPECIAL, _0E4A
	IfRandomLessThan 128, _0E4A
	AddToMoveScore -2

_0E4A:
	PopOrEnd

	; Word 0x0E4B is outside the Link entry paths.
	.word 0x00000000, 0x00000001, 0x00000004, 0x00000005, 0x00000006, 0x00000008
	.word 0xFFFFFFFF

Effect_DefDown:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0E5B
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_DOWN_3, _0E60

_0E5B:
	IfRandomLessThan 50, _0E60
	AddToMoveScore -2

_0E60:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0E66
	AddToMoveScore -2

_0E66:
	PopOrEnd

Effect_LowerSpeedHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _0E7A
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _0E7A
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _0E7A
	IfMoveEqualTo MOVE_ICY_WIND, Effect_SpeedDown
	IfMoveEqualTo MOVE_ROCK_TOMB, Effect_SpeedDown
	IfMoveEqualTo MOVE_MUD_SHOT, Effect_SpeedDown
	PopOrEnd

_0E7A:
	PopOrEnd

Effect_SpeedDown:
	IfSpeedCompareEqualTo 1, _0E82
	AddToMoveScore -3
	GoTo _0E87

_0E82:
	IfRandomLessThan 70, _0E87
	AddToMoveScore 2

_0E87:
	PopOrEnd

Effect_SpAtkDown:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPATK, STAT_NEUTRAL, _0E9F
	AddToMoveScore -1
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _0E95
	AddToMoveScore -1

_0E95:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_3, _0E9F
	IfRandomLessThan 50, _0E9F
	AddToMoveScore -2

_0E9F:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0EA5
	AddToMoveScore -2

_0EA5:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_PHYSICAL, _0EAE
	IfRandomLessThan 128, _0EAE
	AddToMoveScore -2

_0EAE:
	PopOrEnd

	; Word 0x0EAF is outside the Link entry paths.
	.word 0x0000000A, 0x0000000B, 0x0000000C, 0x0000000D, 0x0000000E, 0x0000000F
	.word 0x00000010, 0x00000011, 0xFFFFFFFF

Effect_SpDefDownOrAccDown2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0EC1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_DOWN_3, _0EC6

_0EC1:
	IfRandomLessThan 50, _0EC6
	AddToMoveScore -2

_0EC6:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0ECC
	AddToMoveScore -2

_0ECC:
	PopOrEnd

Effect_AccDownOrEvaDown2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0ED5
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0EDA

_0ED5:
	IfRandomLessThan 100, _0EDA
	AddToMoveScore -1

_0EDA:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_2, _0EE4
	IfRandomLessThan 80, _0EE4
	AddToMoveScore -2

_0EE4:
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_BAD_POISON, _0EED
	IfRandomLessThan 70, _0EED
	AddToMoveScore 2

_0EED:
	IfNotMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, _0EF6
	IfRandomLessThan 70, _0EF6
	AddToMoveScore 2

_0EF6:
	IfNotMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_INGRAIN, _0F01
	IfRandomLessThan 128, _0F0A
	AddToMoveScore 1
	GoTo _0F0A

_0F01:
	IfNotMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_AQUA_RING, _0F0A
	IfRandomLessThan 128, _0F0A
	AddToMoveScore 1

_0F0A:
	IfNotStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, _0F13
	IfRandomLessThan 70, _0F13
	AddToMoveScore 2

_0F13:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _0F29
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_ACC, STAT_NEUTRAL, _0F29
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _0F27
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 40, _0F27
	IfRandomLessThan 70, _0F29

_0F27:
	AddToMoveScore -2

_0F29:
	PopOrEnd

Effect_EvaDownOrSpDefDown2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _0F33
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_DOWN_3, _0F38

_0F33:
	IfRandomLessThan 50, _0F38
	AddToMoveScore -2

_0F38:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _0F3E
	AddToMoveScore -2

_0F3E:
	PopOrEnd

Effect_ResetStatChanges:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, _0F73
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, _0F73
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, _0F73
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, _0F73
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_2, _0F73
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_2, _0F73
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_DOWN_2, _0F73
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_2, _0F73
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_DOWN_2, _0F73
	IfStatStageLessThan AI_BATTLER_DEFENDER, STAT_ACC, STAT_DOWN_2, _0F73
	GoTo _0F78

_0F73:
	IfRandomLessThan 50, _0F78
	AddToMoveScore -3

_0F78:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_UP_2, _0FB1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_UP_2, _0FB1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_UP_2, _0FB1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_UP_2, _0FB1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _0FB1
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_DOWN_2, _0FB1
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_DOWN_2, _0FB1
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_DOWN_2, _0FB1
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_DOWN_2, _0FB1
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_2, _0FB1
	IfRandomLessThan 50, _0FB6
	AddToMoveScore -1
	GoTo _0FB6

_0FB1:
	IfRandomLessThan 50, _0FB6
	AddToMoveScore 3

_0FB6:
	PopOrEnd

Effect_Bide:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _0FBD
	AddToMoveScore -2

_0FBD:
	PopOrEnd

Effect_ForceSwitch:
	LoadBattlerTurnCount AI_BATTLER_DEFENDER
	IfLoadedGreaterThan 3, _0FEC
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SPIKES, _0FF1
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_STEALTH_ROCKS, _0FF1
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_TOXIC_SPIKES, _0FF1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_UP_2, _0FF1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_UP_2, _0FF1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_UP_2, _0FF1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_UP_2, _0FF1
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _0FF1
	AddToMoveScore -3
	GoTo _0FF6

_0FEC:
	IfRandomLessThan 64, _0FF1
	AddToMoveScore 2

_0FF1:
	IfRandomLessThan 128, _0FF6
	AddToMoveScore 2

_0FF6:
	PopOrEnd

Effect_Conversion:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _0FFD
	AddToMoveScore -2

_0FFD:
	LoadTurnCount
	IfLoadedEqualTo 0, _1004
	IfRandomLessThan 200, ScoreMinus2

_1004:
	PopOrEnd

Effect_WeatherRecovery:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_HAILING, _1011
	IfLoadedEqualTo AI_WEATHER_RAINING, _1011
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, _1011
	GoTo Effect_RestoreHP

_1011:
	AddToMoveScore -2

Effect_RestoreHP:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER, 100, _1029
	IfSpeedCompareEqualTo 1, _102D
	AddToMoveScore -8
	GoTo _1044

	; Word 0x101E is outside the Link entry paths.
	.word 0x00000005, 0x00000001, 0x00000032, 0x00000016, 0x00000006, 0x00000001
	.word 0x00000050, 0x00000003, 0x00000000, 0x00000046, 0x0000000F

_1029:
	AddToMoveScore -3
	GoTo _1044

_102D:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _1038
	IfRandomLessThan 30, _1038
	AddToMoveScore -3
	GoTo _1044

_1038:
	IfMoveEffectNotKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_STEAL_STATUS_MOVE, _103F
	IfRandomLessThan 100, _1044

_103F:
	IfRandomLessThan 20, _1044
	AddToMoveScore 2

_1044:
	PopOrEnd

Effect_CheckDamagingMoves:
	IfAttackerHasNoDamagingMoves _1059
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _1050
	IfRandomLessThan 50, _1050
	AddToMoveScore -3

_1050:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _1059
	IfRandomLessThan 50, _1059
	AddToMoveScore -3

_1059:
	IfMoveEffectKnown AI_BATTLER_ATTACKER, MOVE_EFFECT_SP_DEF_UP, _1063
	IfMoveEffectKnown AI_BATTLER_ATTACKER, MOVE_EFFECT_PROTECT, _1063
	GoTo _1068

_1063:
	IfRandomLessThan 60, _1068
	AddToMoveScore 2

_1068:
	PopOrEnd

Effect_SetLightScreen:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _1081
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 90, _1076
	IfRandomLessThan 128, _1076
	AddToMoveScore 1

_1076:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_SPECIAL, _1083
	IfRandomLessThan 64, _1083
	AddToMoveScore 1
	GoTo _1083

_1081:
	AddToMoveScore -2

_1083:
	PopOrEnd

	; Word 0x1084 is outside the Link entry paths.
	.word 0x0000000A, 0x0000000B, 0x0000000C, 0x0000000D, 0x0000000E, 0x0000000F
	.word 0x00000010, 0x00000011, 0xFFFFFFFF

Effect_Rest:
	IfSpeedCompareEqualTo 1, _10A7
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _1098
	AddToMoveScore -8
	GoTo _10C2

_1098:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _10B6
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _10A3
	IfRandomLessThan 70, _10B6

_10A3:
	AddToMoveScore -3
	GoTo _10C2

_10A7:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 60, _10B6
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _10B2
	IfRandomLessThan 50, _10B6

_10B2:
	AddToMoveScore -3
	GoTo _10C2

_10B6:
	IfMoveEffectNotKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_STEAL_STATUS_MOVE, _10BD
	IfRandomLessThan 50, _10C2

_10BD:
	IfRandomLessThan 10, _10C2
	AddToMoveScore 3

_10C2:
	PopOrEnd

Effect_OneHitKo:
	IfRandomLessThan 192, _10C8
	AddToMoveScore 1

_10C8:
	PopOrEnd

Effect_HalveHp:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _10CF
	AddToMoveScore -1

_10CF:
	PopOrEnd

Effect_BindHitOrPreventEscape:
	IfStatus AI_BATTLER_DEFENDER, STATUS_BAD_POISON, _10E2
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, _10E2
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_PERISH_SONG, _10E2
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _10E2
	GoTo _10E7

_10E2:
	IfRandomLessThan 128, _10E7
	AddToMoveScore 1

_10E7:
	PopOrEnd

Effect_HighCritical:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _10FF
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _10FF
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _10FF
	IfMoveEffectivenessEquals TYPE_MULTI_DOUBLE_DAMAGE, _10FA
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, _10FA
	IfRandomLessThan 128, _10FF

_10FA:
	IfRandomLessThan 128, _10FF
	AddToMoveScore 1

_10FF:
	PopOrEnd

Effect_AtkUp2StatusConfusion:
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_PSYCH_UP, _111F

Effect_SpAtkUpCauseConfusion:
	IfRandomLessThan 128, Effect_StatusConfuse
	AddToMoveScore 1

Effect_StatusConfuse:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _111E
	IfRandomLessThan 128, _1112
	AddToMoveScore -1

_1112:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _111E
	AddToMoveScore -1
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 30, _111E
	AddToMoveScore -1

_111E:
	PopOrEnd

_111F:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_DOWN_3, _112E
	AddToMoveScore 3
	LoadTurnCount
	IfLoadedNotEqualTo 0, _1130
	AddToMoveScore 2
	GoTo _1130

_112E:
	AddToMoveScore -5

_1130:
	PopOrEnd

Effect_SetReflect:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _1149
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 90, _113E
	IfRandomLessThan 128, _113E
	AddToMoveScore 1

_113E:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_PHYSICAL, _114B
	IfRandomLessThan 64, _114B
	AddToMoveScore 1
	GoTo _114B

_1149:
	AddToMoveScore -2

_114B:
	PopOrEnd

	; Word 0x114C is outside the Link entry paths.
	.word 0x00000000, 0x00000001, 0x00000002, 0x00000003, 0x00000004, 0x00000005
	.word 0x00000006, 0x00000007, 0x00000008, 0xFFFFFFFF

Effect_StatusPoison:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _115E
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _1160

_115E:
	AddToMoveScore -1

_1160:
	PopOrEnd

Effect_StatusParalyze:
	IfSpeedCompareEqualTo 1, _116C
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _1171
	AddToMoveScore -1
	GoTo _1171

_116C:
	IfRandomLessThan 20, _1171
	AddToMoveScore 3

_1171:
	PopOrEnd

Effect_PriorityNeg1BypassAccuracy:
	IfSpeedCompareEqualTo 1, _1185
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _1185
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _1180
	IfRandomLessThan 180, _1185

_1180:
	IfRandomLessThan 50, _1185
	AddToMoveScore -1

_1185:
	PopOrEnd

Effect_SetSubstitute:
	IfMoveNotKnown AI_BATTLER_ATTACKER, MOVE_FOCUS_PUNCH, _118F
	IfRandomLessThan 96, _118F
	AddToMoveScore 1

_118F:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _11AA
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _11A5
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _11A0
	IfRandomLessThan 100, _11A0
	AddToMoveScore -1

_11A0:
	IfRandomLessThan 100, _11A5
	AddToMoveScore -1

_11A5:
	IfRandomLessThan 100, _11AA
	AddToMoveScore -1

_11AA:
	IfSpeedCompareEqualTo 1, _11DC
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadEffectOfLoadedMove
	IfLoadedEqualTo MOVE_EFFECT_STATUS_SLEEP, _11C7
	IfLoadedEqualTo MOVE_EFFECT_STATUS_BADLY_POISON, _11C7
	IfLoadedEqualTo MOVE_EFFECT_STATUS_POISON, _11C7
	IfLoadedEqualTo MOVE_EFFECT_STATUS_PARALYZE, _11C7
	IfLoadedEqualTo MOVE_EFFECT_STATUS_BURN, _11C7
	IfLoadedEqualTo MOVE_EFFECT_STATUS_CONFUSE, _11CD
	IfLoadedEqualTo MOVE_EFFECT_STATUS_LEECH_SEED, _11D3
	GoTo _11DC

_11C7:
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_ALL, _11D7
	GoTo _11DC

_11CD:
	IfNotStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _11D7
	GoTo _11DC

_11D3:
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, _11DC

_11D7:
	IfRandomLessThan 100, _11DC
	AddToMoveScore 1

_11DC:
	PopOrEnd

Effect_RechargeAfter:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _11FF
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _11FF
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _11FF
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_TRUANT, _11F4
	IfSpeedCompareEqualTo 1, _11FB
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 40, _11FF
	GoTo _1201

_11F4:
	IfRandomLessThan 80, _1201
	AddToMoveScore 1
	GoTo _1201

_11FB:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 60, _1201

_11FF:
	AddToMoveScore -1

_1201:
	PopOrEnd

Effect_Disable:
	IfSpeedCompareEqualTo 1, _1214
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _120F
	AddToMoveScore 1
	GoTo _1214

_120F:
	IfRandomLessThan 100, _1214
	AddToMoveScore -1

_1214:
	PopOrEnd

Effect_Counter:
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _1269
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _1269
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _1269
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _122A
	IfRandomLessThan 10, _122A
	AddToMoveScore -1

_122A:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _1233
	IfRandomLessThan 100, _1233
	AddToMoveScore -1

_1233:
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_MIRROR_COAT, _1263
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _124F
	IfTargetIsNotTaunted _1244
	IfRandomLessThan 100, _1244
	AddToMoveScore 1

_1244:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_PHYSICAL, _1269
	IfRandomLessThan 100, _126B
	AddToMoveScore 1
	GoTo _126B

_124F:
	IfTargetIsNotTaunted _1256
	IfRandomLessThan 100, _1256
	AddToMoveScore 1

_1256:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedInTable Types_126C, _126B
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedInTable Types_126C, _126B
	IfRandomLessThan 50, _126B

_1263:
	IfRandomLessThan 100, _1268
	AddToMoveScore 4

_1268:
	PopOrEnd

_1269:
	AddToMoveScore -1

_126B:
	PopOrEnd

Types_126C:
	.word TYPE_NORMAL
	.word TYPE_FIGHTING
	.word TYPE_FLYING
	.word TYPE_POISON
	.word TYPE_GROUND
	.word TYPE_ROCK
	.word TYPE_BUG
	.word TYPE_GHOST
	.word TYPE_STEEL
	.word -1

Effect_Encore:
	IfBattlerUnderEffect AI_BATTLER_DEFENDER, CHECK_DISABLE, _1283
	IfSpeedCompareEqualTo 1, _128A
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadEffectOfLoadedMove
	IfLoadedNotInTable MoveEffects_128D, _128A

_1283:
	IfRandomLessThan 30, _128C
	AddToMoveScore 3
	GoTo _128C

_128A:
	AddToMoveScore -2

_128C:
	PopOrEnd

MoveEffects_128D:
	.word MOVE_EFFECT_RECOVER_DAMAGE_SLEEP
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_RESET_STAT_CHANGES
	.word MOVE_EFFECT_FORCE_SWITCH
	.word MOVE_EFFECT_CONVERSION
	.word MOVE_EFFECT_STATUS_BADLY_POISON
	.word MOVE_EFFECT_SET_LIGHT_SCREEN
	.word MOVE_EFFECT_REST
	.word MOVE_EFFECT_HALVE_HP
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_STATUS_CONFUSE
	.word MOVE_EFFECT_STATUS_POISON
	.word MOVE_EFFECT_STATUS_PARALYZE
	.word MOVE_EFFECT_STATUS_LEECH_SEED
	.word MOVE_EFFECT_DO_NOTHING
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_ENCORE
	.word MOVE_EFFECT_CONVERSION2
	.word MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS
	.word MOVE_EFFECT_CURE_PARTY_STATUS
	.word MOVE_EFFECT_PREVENT_ESCAPE
	.word MOVE_EFFECT_STATUS_NIGHTMARE
	.word MOVE_EFFECT_PROTECT
	.word MOVE_EFFECT_SWITCH_ABILITIES
	.word MOVE_EFFECT_IGNORE_EVASION_REMOVE_GHOST_IMMUNE
	.word MOVE_EFFECT_ALL_FAINT_3_TURNS
	.word MOVE_EFFECT_WEATHER_SANDSTORM
	.word MOVE_EFFECT_SURVIVE_WITH_1_HP
	.word MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION
	.word MOVE_EFFECT_INFATUATE
	.word MOVE_EFFECT_PREVENT_STATUS
	.word MOVE_EFFECT_WEATHER_RAIN
	.word MOVE_EFFECT_WEATHER_SUN
	.word MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP
	.word MOVE_EFFECT_COPY_STAT_CHANGES
	.word MOVE_EFFECT_HIT_IN_3_TURNS
	.word MOVE_EFFECT_ALWAYS_FLINCH_FIRST_TURN_ONLY
	.word MOVE_EFFECT_STOCKPILE
	.word MOVE_EFFECT_SPIT_UP
	.word MOVE_EFFECT_SWALLOW
	.word MOVE_EFFECT_WEATHER_HAIL
	.word MOVE_EFFECT_TORMENT
	.word MOVE_EFFECT_STATUS_BURN
	.word MOVE_EFFECT_MAKE_GLOBAL_TARGET
	.word MOVE_EFFECT_SP_DEF_UP_DOUBLE_ELECTRIC_POWER
	.word MOVE_EFFECT_SWITCH_HELD_ITEMS
	.word MOVE_EFFECT_COPY_ABILITY
	.word MOVE_EFFECT_GROUND_TRAP_USER_CONTINUOUS_HEAL
	.word MOVE_EFFECT_RECYCLE
	.word MOVE_EFFECT_REMOVE_HELD_ITEM
	.word MOVE_EFFECT_SWITCH_ABILITIES
	.word MOVE_EFFECT_MAKE_SHARED_MOVES_UNUSEABL
	.word MOVE_EFFECT_HEAL_STATUS
	.word MOVE_EFFECT_REMOVE_ALL_PP_ON_DEFEAT
	.word MOVE_EFFECT_CONFUSE_ALL
	.word MOVE_EFFECT_HALVE_ELECTRIC_DAMAGE
	.word MOVE_EFFECT_HALVE_FIRE_DAMAGE
	.word MOVE_EFFECT_ATK_SPD_UP
	.word MOVE_EFFECT_CAMOUFLAGE
	.word MOVE_EFFECT_GRAVITY
	.word MOVE_EFFECT_IGNORE_EVATION_REMOVE_DARK_IMMUNE
	.word MOVE_EFFECT_FAINT_AND_FULL_HEAL_NEXT_MON
	.word MOVE_EFFECT_NATURAL_GIFT
	.word MOVE_EFFECT_REMOVE_PROTECT
	.word MOVE_EFFECT_DOUBLE_SPEED_3_TURNS
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_FLING
	.word MOVE_EFFECT_TRANSFER_STATUS
	.word MOVE_EFFECT_PREVENT_HEALING
	.word MOVE_EFFECT_SWAP_ATK_DEF
	.word MOVE_EFFECT_SUPRESS_ABILITY
	.word MOVE_EFFECT_PREVENT_CRITS
	.word MOVE_EFFECT_SWAP_ATK_SP_ATK_STAT_CHANGES
	.word MOVE_EFFECT_SWAP_DEF_SP_DEF_STAT_CHANGES
	.word MOVE_EFFECT_SET_ABILITY_TO_INSOMNIA
	.word MOVE_EFFECT_SWAP_STAT_CHANGES
	.word MOVE_EFFECT_RESTORE_HP_EVERY_TURN
	.word MOVE_EFFECT_GIVE_GROUND_IMMUNITY
	.word MOVE_EFFECT_TRICK_ROOM
	.word -1

Effect_AverageHp:
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 80, _12F7
	IfSpeedCompareEqualTo 1, _12EF
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 40, _12F7
	AddToMoveScore 1
	GoTo _12F9

_12EF:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _12F7
	AddToMoveScore 1
	GoTo _12F9

_12F7:
	AddToMoveScore -1

_12F9:
	PopOrEnd

Effect_DamageWhileAsleep:
	AddToMoveScore 2
	PopOrEnd

Effect_NextAttackAlwaysHits:
	IfRandomLessThan 128, _1302
	AddToMoveScore 2

_1302:
	PopOrEnd

Effect_UseRandomLearnedMoveSleep:
	IfStatus AI_BATTLER_ATTACKER, STATUS_SLEEP, ScorePlus10
	AddToMoveScore -5
	PopOrEnd

Effect_KoMonThatDefeatedUser:
	AddToMoveScore -1
	IfSpeedCompareEqualTo 1, _132A
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _132A
	IfRandomLessThan 128, _1318
	AddToMoveScore 1

_1318:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _132A
	IfRandomLessThan 128, _1321
	AddToMoveScore 1

_1321:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _132A
	IfRandomLessThan 100, _132A
	AddToMoveScore 2

_132A:
	PopOrEnd

Effect_IncreasePowerWithLessHp:
	IfSpeedCompareEqualTo 1, _133C
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 33, _134F
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 20, _1351
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 8, _1346
	GoTo _1348

_133C:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _134F
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 40, _1351
	GoTo _1348

_1346:
	AddToMoveScore 1

_1348:
	IfRandomLessThan 100, _1351
	AddToMoveScore 1
	GoTo _1351

_134F:
	AddToMoveScore -1

_1351:
	PopOrEnd

Effect_CurePartyStatus:
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _135C
	IfPartyMemberStatus AI_BATTLER_ATTACKER, STATUS_ALL, _135C
	AddToMoveScore -5

_135C:
	PopOrEnd

Effect_StealHeldItem:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedNotInTable HoldEffects_136C, _1369
	IfRandomLessThan 50, _136B
	AddToMoveScore 1
	GoTo _136B

_1369:
	AddToMoveScore -2

_136B:
	PopOrEnd

HoldEffects_136C:
	.word HOLD_EFFECT_SLP_RESTORE
	.word HOLD_EFFECT_STATUS_RESTORE
	.word HOLD_EFFECT_HP_RESTORE
	.word HOLD_EFFECT_ACC_REDUCE
	.word HOLD_EFFECT_HP_RESTORE_GRADUAL
	.word HOLD_EFFECT_PIKA_SPATK_UP
	.word HOLD_EFFECT_CUBONE_ATK_UP
	.word HOLD_EFFECT_WEAKEN_SE_FIRE
	.word HOLD_EFFECT_WEAKEN_SE_WATER
	.word HOLD_EFFECT_WEAKEN_SE_ELECTRIC
	.word HOLD_EFFECT_WEAKEN_SE_GRASS
	.word HOLD_EFFECT_WEAKEN_SE_ICE
	.word HOLD_EFFECT_WEAKEN_SE_FIGHT
	.word HOLD_EFFECT_WEAKEN_SE_POISON
	.word HOLD_EFFECT_WEAKEN_SE_GROUND
	.word HOLD_EFFECT_WEAKEN_SE_FLYING
	.word HOLD_EFFECT_WEAKEN_SE_PSYCHIC
	.word HOLD_EFFECT_WEAKEN_SE_BUG
	.word HOLD_EFFECT_WEAKEN_SE_ROCK
	.word HOLD_EFFECT_WEAKEN_SE_GHOST
	.word HOLD_EFFECT_WEAKEN_SE_DRAGON
	.word HOLD_EFFECT_WEAKEN_SE_DARK
	.word HOLD_EFFECT_WEAKEN_SE_STEEL
	.word HOLD_EFFECT_WEAKEN_NORMAL
	.word HOLD_EFFECT_HP_RESTORE_PSN_TYPE
	.word -1

Effect_Curse:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_GHOST, _13BF
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_GHOST, _13BF
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_3, _13C5
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_GYRO_BALL, _139F
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_TRICK_ROOM, _139F
	GoTo _13A4

_139F:
	IfRandomLessThan 32, _13A9
	AddToMoveScore 1

_13A4:
	IfRandomLessThan 128, _13A9
	AddToMoveScore 1

_13A9:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_1, _13C5
	IfRandomLessThan 128, _13B3
	AddToMoveScore 1

_13B3:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_NEUTRAL, _13C5
	IfRandomLessThan 128, _13C5
	AddToMoveScore 1
	GoTo _13C5

_13BF:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 80, _13C5
	AddToMoveScore -1

_13C5:
	PopOrEnd

Effect_Protect:
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_FEINT, _13D0
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_SHADOW_FORCE, _13D0
	GoTo _13D5

_13D0:
	IfRandomLessThan 128, _13D5
	AddToMoveScore -2

_13D5:
	LoadProtectSuccessChain AI_BATTLER_ATTACKER
	IfLoadedGreaterThan 1, _1438
	IfStatus AI_BATTLER_ATTACKER, STATUS_BAD_POISON, _1434
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_CURSE, _1434
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_PERISH_SONG, _1434
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_ATTRACT, _1434
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_LEECH_SEED, _1434
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_YAWN, _1434
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RESTORE_HALF_HP, _1434
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_DEF_UP_DOUBLE_ROLLOUT_POWER, _1434
	IfStatus AI_BATTLER_DEFENDER, STATUS_BAD_POISON, _141F
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, _141F
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_PERISH_SONG, _141F
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _141F
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, _141F
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_YAWN, _141F
	LoadBattleType
	IfLoadedMask BATTLE_TYPE_DOUBLES, _141F
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_LOCK_ON, _141F
	IfRandomLessThan 85, _141F
	GoTo _1421

_141F:
	AddToMoveScore 2

_1421:
	IfRandomLessThan 128, _1426
	AddToMoveScore -1

_1426:
	LoadProtectSuccessChain AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, _143A
	AddToMoveScore -1
	IfRandomLessThan 128, _143A
	AddToMoveScore -1
	GoTo _143A

_1434:
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_LOCK_ON, _143A

_1438:
	AddToMoveScore -2

_143A:
	PopOrEnd

Effect_SetSpikes:
	IfRandomLessThan 128, _144F
	AddToMoveScore 1
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_ROAR, _144A
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_WHIRLWIND, _144A
	GoTo _144F

_144A:
	IfRandomLessThan 64, _144F
	AddToMoveScore 1

_144F:
	PopOrEnd

Effect_IgnoreEvasionRemoveGhostImmune:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_GHOST, _1463
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_GHOST, _1463
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _1466
	AddToMoveScore -2
	GoTo _146B

_1463:
	IfRandomLessThan 80, _146B

_1466:
	IfRandomLessThan 80, _146B
	AddToMoveScore 2

_146B:
	PopOrEnd

Effect_SurviveWith1Hp:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 4, _1474
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 35, _1478

_1474:
	AddToMoveScore -1
	GoTo _147D

_1478:
	IfRandomLessThan 70, _147D
	AddToMoveScore 1

_147D:
	PopOrEnd

Effect_PassStatsAndStatus:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, _1499
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_2, _1499
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, _1499
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_2, _1499
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_2, _1499
	GoTo _14AD

_1499:
	IfSpeedCompareEqualTo 1, _14A2
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _14D7
	GoTo _14A6

_14A2:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, _14D7

_14A6:
	IfRandomLessThan 80, _14D7
	AddToMoveScore 2
	GoTo _14D7

_14AD:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_1, _14C8
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_1, _14C8
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_1, _14C8
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_1, _14C8
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_1, _14C8
	GoTo _14D5

_14C8:
	IfSpeedCompareEqualTo 1, _14D1
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _14D5
	GoTo _14D7

_14D1:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _14D7

_14D5:
	AddToMoveScore -2

_14D7:
	PopOrEnd

Effect_HitBeforeSwitch:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo FALSE, _14F3
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_GHOST, _14F3
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_PSYCHIC, _14F3
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_GHOST, _14F3
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_PSYCHIC, _14F3
	GoTo _14F8

_14F3:
	IfRandomLessThan 128, _14F8
	AddToMoveScore 1

_14F8:
	IfMoveNotKnown AI_BATTLER_DEFENDER, MOVE_U_TURN, _1501
	IfRandomLessThan 128, _1501
	AddToMoveScore 1

_1501:
	PopOrEnd

Effect_WeatherRain:
	IfSpeedCompareEqualTo 0, _150A
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_SWIFT_SWIM, _1526

_150A:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _152A
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_HAILING, _1526
	IfLoadedEqualTo AI_WEATHER_SUNNY, _1526
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, _1526
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_RAIN_DISH, _1526
	IfLoadedNotEqualTo ABILITY_HYDRATION, _152C
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _1526
	GoTo _152C

_1526:
	AddToMoveScore 1
	GoTo _152C

_152A:
	AddToMoveScore -1

_152C:
	PopOrEnd

Effect_WeatherSun:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _154D
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_HAILING, _1549
	IfLoadedEqualTo AI_WEATHER_RAINING, _1549
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, _1549
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_FLOWER_GIFT, _1549
	IfLoadedNotEqualTo ABILITY_LEAF_GUARD, _154F
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _1549
	GoTo _154F

_1549:
	AddToMoveScore 1
	GoTo _154F

_154D:
	AddToMoveScore -1

_154F:
	PopOrEnd

Effect_MaxAtkLoseHalfMaxHp:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 90, _1556
	GoTo _1558

_1556:
	AddToMoveScore -2

_1558:
	PopOrEnd

Effect_CopyStatChanges:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_UP_2, _1574
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_UP_2, _1574
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_UP_2, _1574
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_UP_2, _1574
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _1574
	GoTo _1597

_1574:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_1, _1594
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_1, _1594
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_1, _1594
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_1, _1594
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_1, _1592
	IfRandomLessThan 50, _1599
	GoTo _1597

_1592:
	AddToMoveScore 1

_1594:
	AddToMoveScore 1
	PopOrEnd

_1597:
	AddToMoveScore -2

_1599:
	PopOrEnd

Effect_MirrorCoat:
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _15EE
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _15EE
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _15EE
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _15AF
	IfRandomLessThan 10, _15AF
	AddToMoveScore -1

_15AF:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _15B8
	IfRandomLessThan 100, _15B8
	AddToMoveScore -1

_15B8:
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_COUNTER, _15E8
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _15D4
	IfTargetIsNotTaunted _15C9
	IfRandomLessThan 100, _15C9
	AddToMoveScore 1

_15C9:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_SPECIAL, _15EE
	IfRandomLessThan 100, _15F0
	AddToMoveScore 1
	GoTo _15F0

_15D4:
	IfTargetIsNotTaunted _15DB
	IfRandomLessThan 100, _15DB
	AddToMoveScore 1

_15DB:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedInTable Types_15F1, _15F0
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedInTable Types_15F1, _15F0
	IfRandomLessThan 50, _15F0

_15E8:
	IfRandomLessThan 100, _15ED
	AddToMoveScore 4

_15ED:
	PopOrEnd

_15EE:
	AddToMoveScore -1

_15F0:
	PopOrEnd

Types_15F1:
	.word TYPE_FIRE
	.word TYPE_WATER
	.word TYPE_GRASS
	.word TYPE_ELECTRIC
	.word TYPE_PSYCHIC
	.word TYPE_ICE
	.word TYPE_DRAGON
	.word TYPE_DARK
	.word -1

Effect_ChargeTurn:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1626
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1626
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1626
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_SKIP_CHARGE_TURN_IN_SUN, _1608
	GoTo _1610

_1608:
	LoadCurrentWeather
	IfLoadedNotEqualTo AI_WEATHER_SUNNY, _1610
	AddToMoveScore 2
	GoTo _1628

_1610:
	IfHeldItemEqualTo AI_BATTLER_ATTACKER, ITEM_POWER_HERB, _1616
	GoTo _161A

_1616:
	AddToMoveScore 2
	GoTo _1628

_161A:
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_PROTECT, _1626
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 38, _1628
	AddToMoveScore -1
	GoTo _1628

_1626:
	AddToMoveScore -2

_1628:
	PopOrEnd

Effect_SkipChargeTurnInSun:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _163D
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _163D
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _163D
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SUNNY, _163D
	IfLoadedNotEqualTo AI_WEATHER_RAINING, _1642
	AddToMoveScore 1
	GoTo _1642

_163D:
	IfRandomLessThan 50, _1642
	AddToMoveScore -3

_1642:
	PopOrEnd

Effect_CheckPowerHerb:
	IfHeldItemEqualTo AI_BATTLER_ATTACKER, ITEM_POWER_HERB, _1616
	IfMoveEffectNotKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_PROTECT, Effect_ShadowForce
	AddToMoveScore -1
	GoTo _169F

Effect_ShadowForce:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _16A0
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _16A0
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _16A0
	IfHeldItemEqualTo AI_BATTLER_ATTACKER, ITEM_POWER_HERB, _165E
	GoTo _1662

_165E:
	AddToMoveScore 1
	GoTo _169F

_1662:
	IfStatus AI_BATTLER_DEFENDER, STATUS_BAD_POISON, _169A
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CURSE, _169A
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_LEECH_SEED, _169A
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, _1677
	IfLoadedEqualTo AI_WEATHER_HAILING, _1683
	GoTo _168F

_1677:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedInTable Types_16A3, _169A
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedInTable Types_16A3, _169A
	GoTo _168F

_1683:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_ICE, _169A
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_ICE, _169A
	GoTo _168F

_168F:
	IfSpeedCompareEqualTo 1, _169F
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadEffectOfLoadedMove
	IfLoadedNotEqualTo MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS, _169A
	GoTo _169F

_169A:
	IfRandomLessThan 80, _169F
	AddToMoveScore 1

_169F:
	PopOrEnd

_16A0:
	AddToMoveScore 1
	PopOrEnd

Types_16A3:
	.word TYPE_GROUND
	.word TYPE_ROCK
	.word TYPE_STEEL
	.word -1

Effect_AlwaysFlinchFirstTurnOnly:
	AddToMoveScore 2
	PopOrEnd

Effect_SpitUp:
	LoadStockpileCount AI_BATTLER_ATTACKER
	IfLoadedLessThan 2, _16B4
	IfRandomLessThan 80, _16B4
	AddToMoveScore 2

_16B4:
	PopOrEnd

Effect_WeatherHail:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 40, _16D6
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SUNNY, _16C5
	IfLoadedEqualTo AI_WEATHER_RAINING, _16C5
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, _16C5
	GoTo _16D8

_16C5:
	AddToMoveScore 1
	IfMoveNotKnown AI_BATTLER_ATTACKER, MOVE_BLIZZARD, _16CD
	AddToMoveScore 2

_16CD:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_ICE_BODY, _16D8
	AddToMoveScore 2
	GoTo _16D8

_16D6:
	AddToMoveScore -1

_16D8:
	PopOrEnd

Effect_DoublePowerWhenStatused:
	IfNotStatus AI_BATTLER_DEFENDER, STATUS_FACADE_BOOST, _16DF
	AddToMoveScore 1

_16DF:
	PopOrEnd

Effect_HitLastWhiffIfHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1705
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1705
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1705
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_SUBSTITUTE, ScorePlus5
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _170C
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _1709
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _1709
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo FALSE, _170E
	IfRandomLessThan 200, _170E
	AddToMoveScore 1
	GoTo _170E

_1705:
	AddToMoveScore -1
	GoTo _170E

_1709:
	IfRandomLessThan 100, _170E

_170C:
	AddToMoveScore 1

_170E:
	PopOrEnd

Effect_DoublePowerAndCureParalysis:
	IfStatus AI_BATTLER_DEFENDER, STATUS_PARALYSIS, _1715
	GoTo _1717

_1715:
	AddToMoveScore 1

_1717:
	PopOrEnd

Effect_SwitchHeldItems:
	LoadHeldItemEffect AI_BATTLER_ATTACKER
	IfLoadedInTable HoldEffects_180F, _172D
	IfLoadedInTable HoldEffects_181D, _1736
	IfLoadedInTable HoldEffects_181F, _178C
	IfLoadedInTable HoldEffects_1821, _17D0
	IfLoadedInTable HoldEffects_1809, _17FE

_1729:
	AddToMoveScore -3
	GoTo _1808

_172D:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedInTable HoldEffects_1839, _1729
	AddToMoveScore 5
	GoTo _1808

_1736:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedInTable HoldEffects_1839, _1729
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, _1762
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, _1762
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_STEEL, _1762
	IfLoadedEqualTo TYPE_POISON, _1762
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_STEEL, _1762
	IfLoadedEqualTo TYPE_POISON, _1762
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_IMMUNITY, _1762
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _1762
	IfLoadedEqualTo ABILITY_POISON_HEAL, _1762
	AddToMoveScore 5
	GoTo _1808

_1762:
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _1729
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_SAFEGUARD, _1729
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_STEEL, _1729
	IfLoadedEqualTo TYPE_POISON, _1729
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_STEEL, _1729
	IfLoadedEqualTo TYPE_POISON, _1729
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_IMMUNITY, _1729
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _1729
	IfLoadedEqualTo ABILITY_POISON_HEAL, _1729
	IfLoadedEqualTo ABILITY_KLUTZ, _1729
	AddToMoveScore 5
	GoTo _1808

_178C:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedInTable HoldEffects_1839, _1729
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_WATER_VEIL, _17AF
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _17AF
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, _17AF
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SAFEGUARD, _17AF
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, _17AF
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, _17AF
	AddToMoveScore 5
	GoTo _1808

_17AF:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_WATER_VEIL, _1729
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _1729
	IfLoadedEqualTo ABILITY_KLUTZ, ScoreMinus5
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _1729
	IfSideCondition AI_BATTLER_ATTACKER, SIDE_CONDITION_SAFEGUARD, _1729
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, _1729
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, _1729
	AddToMoveScore 5
	GoTo _1808

_17D0:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedInTable HoldEffects_1839, _1729
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_POISON, _17E8
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_POISON, _17E8
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _1762
	AddToMoveScore 5
	GoTo _1808

_17E8:
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_POISON, _1729
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_POISON, _1729
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _1729
	IfLoadedEqualTo ABILITY_KLUTZ, _1729
	AddToMoveScore 5
	GoTo _1808

_17FE:
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedInTable HoldEffects_1823, _1729
	IfRandomLessThan 50, _1808
	AddToMoveScore 2

_1808:
	PopOrEnd

HoldEffects_1809:
	.word HOLD_EFFECT_HP_RESTORE_SPICY
	.word HOLD_EFFECT_HP_RESTORE_DRY
	.word HOLD_EFFECT_HP_RESTORE_SWEET
	.word HOLD_EFFECT_HP_RESTORE_BITTER
	.word HOLD_EFFECT_HP_RESTORE_SOUR
	.word -1

HoldEffects_180F:
	.word HOLD_EFFECT_CHOICE_ATK
	.word HOLD_EFFECT_CHOICE_SPATK
	.word HOLD_EFFECT_CHOICE_SPEED
	.word HOLD_EFFECT_SPEED_DOWN_GROUNDED
	.word HOLD_EFFECT_SPEED_DOWN
	.word HOLD_EFFECT_DMG_USER_CONTACT_XFR
	.word HOLD_EFFECT_LVLUP_ATK_EV_UP
	.word HOLD_EFFECT_LVLUP_DEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPATK_EV_UP
	.word HOLD_EFFECT_LVLUP_DEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPDEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPEED_EV_UP
	.word HOLD_EFFECT_LVLUP_HP_EV_UP
	.word -1

HoldEffects_181D:
	.word HOLD_EFFECT_PSN_USER
	.word -1

HoldEffects_181F:
	.word HOLD_EFFECT_BRN_USER
	.word -1

HoldEffects_1821:
	.word HOLD_EFFECT_HP_RESTORE_PSN_TYPE
	.word -1

HoldEffects_1823:
	.word HOLD_EFFECT_HP_RESTORE_SPICY
	.word HOLD_EFFECT_HP_RESTORE_DRY
	.word HOLD_EFFECT_HP_RESTORE_SWEET
	.word HOLD_EFFECT_HP_RESTORE_BITTER
	.word HOLD_EFFECT_HP_RESTORE_SOUR
	.word HOLD_EFFECT_EVS_UP_SPEED_DOWN
	.word HOLD_EFFECT_CHOICE_ATK
	.word HOLD_EFFECT_CHOICE_SPATK
	.word HOLD_EFFECT_CHOICE_SPEED
	.word HOLD_EFFECT_SPEED_DOWN_GROUNDED
	.word HOLD_EFFECT_SPEED_DOWN
	.word HOLD_EFFECT_DMG_USER_CONTACT_XFR
	.word HOLD_EFFECT_LVLUP_ATK_EV_UP
	.word HOLD_EFFECT_LVLUP_DEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPATK_EV_UP
	.word HOLD_EFFECT_LVLUP_SPDEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPEED_EV_UP
	.word HOLD_EFFECT_LVLUP_HP_EV_UP
	.word HOLD_EFFECT_PSN_USER
	.word HOLD_EFFECT_BRN_USER
	.word HOLD_EFFECT_HP_RESTORE_PSN_TYPE
	.word -1

HoldEffects_1839:
	.word HOLD_EFFECT_EVS_UP_SPEED_DOWN
	.word HOLD_EFFECT_CHOICE_ATK
	.word HOLD_EFFECT_CHOICE_SPATK
	.word HOLD_EFFECT_CHOICE_SPEED
	.word HOLD_EFFECT_SPEED_DOWN_GROUNDED
	.word HOLD_EFFECT_SPEED_DOWN
	.word HOLD_EFFECT_DMG_USER_CONTACT_XFR
	.word HOLD_EFFECT_LVLUP_ATK_EV_UP
	.word HOLD_EFFECT_LVLUP_DEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPATK_EV_UP
	.word HOLD_EFFECT_LVLUP_SPDEF_EV_UP
	.word HOLD_EFFECT_LVLUP_SPEED_EV_UP
	.word HOLD_EFFECT_LVLUP_HP_EV_UP
	.word HOLD_EFFECT_PSN_USER
	.word HOLD_EFFECT_BRN_USER
	.word HOLD_EFFECT_HP_RESTORE_PSN_TYPE
	.word -1

Effect_CopyAbilityOrSwitchAbilities:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedInTable Abilities_185E, _1854
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedInTable Abilities_185E, _1858

_1854:
	AddToMoveScore -1
	GoTo _185D

_1858:
	IfRandomLessThan 50, _185D
	AddToMoveScore 2

_185D:
	PopOrEnd

Abilities_185E:
	.word ABILITY_SPEED_BOOST
	.word ABILITY_BATTLE_ARMOR
	.word ABILITY_SAND_VEIL
	.word ABILITY_STATIC
	.word ABILITY_FLASH_FIRE
	.word ABILITY_WONDER_GUARD
	.word ABILITY_EFFECT_SPORE
	.word ABILITY_SWIFT_SWIM
	.word ABILITY_HUGE_POWER
	.word ABILITY_RAIN_DISH
	.word ABILITY_CUTE_CHARM
	.word ABILITY_SHED_SKIN
	.word ABILITY_MARVEL_SCALE
	.word ABILITY_PURE_POWER
	.word ABILITY_CHLOROPHYLL
	.word ABILITY_SHIELD_DUST
	.word ABILITY_ADAPTABILITY
	.word ABILITY_MAGIC_GUARD
	.word ABILITY_MOLD_BREAKER
	.word ABILITY_SUPER_LUCK
	.word ABILITY_UNAWARE
	.word ABILITY_TINTED_LENS
	.word ABILITY_FILTER
	.word ABILITY_SOLID_ROCK
	.word ABILITY_RECKLESS
	.word -1

_1878:
	PopOrEnd

Effect_LowerOwnAtkAndDef:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1894
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1894
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1894
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_NEUTRAL, _1894
	IfSpeedCompareEqualTo 1, _1890
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 40, _1894
	GoTo _1896

_1890:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 60, _1896

_1894:
	AddToMoveScore -1

_1896:
	PopOrEnd

Effect_ApplyMagicCoat:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 30, _18A0
	IfRandomLessThan 100, _18A0
	AddToMoveScore -1

_18A0:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedEqualTo FALSE, _18AF
	IfRandomLessThan 150, _18B4
	AddToMoveScore 1
	GoTo _18B4

	; Word 0x18AC is outside the Link entry paths.
	.word 0x00000000, 0x00000032, 0x00000005

_18AF:
	IfRandomLessThan 30, _18B4
	AddToMoveScore -1

_18B4:
	PopOrEnd

Effect_Recycle:
	LoadRecycleItem AI_BATTLER_ATTACKER
	IfLoadedNotInTable RecycleItems_18C4, _18C1
	IfRandomLessThan 50, _18C3
	AddToMoveScore 1
	GoTo _18C3

_18C1:
	AddToMoveScore -2

_18C3:
	PopOrEnd

RecycleItems_18C4:
	.word ITEM_CHESTO_BERRY
	.word ITEM_LUM_BERRY
	.word ITEM_STARF_BERRY
	.word -1

Effect_DoublePowerIfHit:
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _18DB
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _18DB
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _18DB
	IfRandomLessThan 180, _18DB
	AddToMoveScore 2
	GoTo _18DD

_18DB:
	AddToMoveScore -2

_18DD:
	PopOrEnd

Effect_RemoveScreens:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_REFLECT, _18E8
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_LIGHT_SCREEN, _18E8
	GoTo _18EA

_18E8:
	AddToMoveScore 1

_18EA:
	PopOrEnd

Effect_RemoveHeldItem:
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 30, _18F9
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedGreaterThan FALSE, _18F9
	IfRandomLessThan 180, _18F9
	AddToMoveScore 1

_18F9:
	PopOrEnd

Effect_SetHpEqualToUser:
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 70, _1911
	IfSpeedCompareEqualTo 1, _1909
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 40, _1911
	AddToMoveScore 1
	GoTo _1913

_1909:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _1911
	AddToMoveScore 1
	GoTo _1913

_1911:
	AddToMoveScore -1

_1913:
	PopOrEnd

Effect_DecreasePowerWithLessUserHp:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _192A
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _192A
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _192A
	IfSpeedCompareEqualTo 1, _1926
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _192C
	GoTo _192A

_1926:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _192C

_192A:
	AddToMoveScore -1

_192C:
	PopOrEnd

Effect_MakeSharedMovesUnusable:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedGreaterThan FALSE, _1937
	IfRandomLessThan 100, _1937
	AddToMoveScore 2

_1937:
	PopOrEnd

Effect_HealStatus:
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 50, _193E
	GoTo _1940

_193E:
	AddToMoveScore -1

_1940:
	PopOrEnd

Effect_StealStatusMove:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedEqualTo TRUE, _1967
	IfRandomLessThan 30, _197A
	IfSpeedCompareEqualTo 1, _1959
	IfHPPercentNotEqualTo AI_BATTLER_ATTACKER, 100, _1975
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 70, _1975
	IfRandomLessThan 60, _197A
	GoTo _1975

_1959:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 25, _1975
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RESTORE_HALF_HP, _1967
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_DEF_UP_DOUBLE_ROLLOUT_POWER, _1967
	GoTo _196E

_1967:
	IfRandomLessThan 150, _197A
	AddToMoveScore 2
	GoTo _197A

_196E:
	IfRandomLessThan 230, _1975
	AddToMoveScore 1
	GoTo _197A

_1975:
	IfRandomLessThan 30, _197A
	AddToMoveScore -2

_197A:
	PopOrEnd

Effect_HalveElectricDamage:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _198F
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_ELECTRIC, _198B
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_ELECTRIC, _198B
	GoTo _198F

_198B:
	AddToMoveScore 1
	GoTo _1991

_198F:
	AddToMoveScore -1

_1991:
	PopOrEnd

Effect_UserSpAtkDown2:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _19A8
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _19A8
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _19A8
	IfSpeedCompareEqualTo 1, _19A4
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _19AA
	GoTo _19A8

_19A4:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 80, _19AA

_19A8:
	AddToMoveScore -1

_19AA:
	PopOrEnd

Effect_HalveFireDamage:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _19BF
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, _19BB
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, _19BB
	GoTo _19BF

_19BB:
	AddToMoveScore 1
	GoTo _19C1

_19BF:
	AddToMoveScore -1

_19C1:
	PopOrEnd

Effect_AtkSpdUp:
	IfSpeedCompareEqualTo 1, _19D0
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _19D5
	IfRandomLessThan 70, _19D5
	AddToMoveScore -1
	GoTo _19D5

_19D0:
	IfRandomLessThan 128, _19D5
	AddToMoveScore 1

_19D5:
	PopOrEnd

Effect_Gravity:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LEVITATE, _19F2
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_MAGNET_RISE, _19F2
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FLYING, _19F2
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FLYING, _19F2
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 60, _19F7
	IfRandomLessThan 128, _19F2
	GoTo _19F7

_19F2:
	IfRandomLessThan 64, _19F7
	AddToMoveScore 1

_19F7:
	PopOrEnd

Effect_IgnoreEvasionRemoveDarkImmune:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_DARK, _1A0A
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_DARK, _1A0A
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _1A0D
	AddToMoveScore -2
	PopOrEnd

_1A0A:
	IfRandomLessThan 80, _1A12

_1A0D:
	IfRandomLessThan 80, _1A12
	AddToMoveScore 2

_1A12:
	PopOrEnd

Effect_DoublePowerHealSleep:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1A22
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1A22
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1A22
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _1A26
	GoTo _1A28

_1A22:
	AddToMoveScore -1
	GoTo _1A28

_1A26:
	AddToMoveScore 1

_1A28:
	PopOrEnd

Effect_SpeedDownHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1A37
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1A37
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1A37
	IfSpeedCompareEqualTo 1, _1A3A
	GoTo _1A3C

_1A37:
	AddToMoveScore -1
	PopOrEnd

_1A3A:
	AddToMoveScore 1

_1A3C:
	PopOrEnd

_1A3D:
	PopOrEnd

Effect_DoublePowerWhenBelowHalf:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1A54
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1A54
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1A54
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _1A56
	AddToMoveScore 1
	IfRandomLessThan 128, _1A56
	AddToMoveScore 1
	GoTo _1A56

_1A54:
	AddToMoveScore -1

_1A56:
	PopOrEnd

Effect_RemoveProtect:
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_PROTECT, _1A60
	IfRandomLessThan 64, _1A60
	GoTo _1AA1

_1A60:
	IfStatus AI_BATTLER_ATTACKER, STATUS_BAD_POISON, _1A81
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_CURSE, _1A81
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_PERISH_SONG, _1A81
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_ATTRACT, _1A81
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_LEECH_SEED, _1A81
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_YAWN, _1A81
	IfHPPercentEqualTo AI_BATTLER_DEFENDER, 100, _1A86
	LoadHeldItemEffect AI_BATTLER_DEFENDER
	IfLoadedNotInTable HoldEffects_1AA2, _1A86

_1A81:
	IfRandomLessThan 128, _1A86
	AddToMoveScore 1

_1A86:
	LoadProtectSuccessChain AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, _1A91
	IfLoadedEqualTo 1, _1A98
	IfLoadedGreaterThan 2, _1A9F

_1A91:
	IfRandomLessThan 128, _1AA1
	AddToMoveScore 1
	GoTo _1AA1

_1A98:
	IfRandomLessThan 192, _1AA1
	AddToMoveScore 1
	GoTo _1AA1

_1A9F:
	AddToMoveScore -2

_1AA1:
	PopOrEnd

HoldEffects_1AA2:
	.word HOLD_EFFECT_HP_RESTORE_GRADUAL
	.word HOLD_EFFECT_HP_RESTORE_PSN_TYPE
	.word -1

Effect_EatBerry:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1ABF
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1ABF
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1ABF
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedEqualTo FALSE, _1AB8
	IfRandomLessThan 64, _1AB8
	AddToMoveScore 1

_1AB8:
	IfRandomLessThan 128, _1AC1
	AddToMoveScore 1
	GoTo _1AC1

_1ABF:
	AddToMoveScore -1

_1AC1:
	PopOrEnd

Effect_DoubleSpeed3Turns:
	IfRandomLessThan 64, _1AD9
	IfSpeedCompareEqualTo 0, _1AD7
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 31, _1AD7
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 75, _1AD3
	IfRandomLessThan 64, _1AD9

_1AD3:
	AddToMoveScore 1
	GoTo _1AD9

_1AD7:
	AddToMoveScore -1

_1AD9:
	PopOrEnd

Effect_RandomStatUp2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 51, _1AEC
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _1AE5
	IfRandomLessThan 128, _1AEE

_1AE5:
	IfRandomLessThan 64, _1AEE
	AddToMoveScore 1
	GoTo _1AEE

_1AEC:
	AddToMoveScore -1

_1AEE:
	PopOrEnd

Effect_MetalBurst:
	IfStatus AI_BATTLER_DEFENDER, STATUS_SLEEP, _1B34
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_ATTRACT, _1B34
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_CONFUSION, _1B34
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_DOUBLE_POWER_IF_HIT, _1B34
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT, _1B34
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_PRIORITY_NEG_1_BYPASS_ACCURACY, _1B34
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _1B10
	IfRandomLessThan 10, _1B10
	AddToMoveScore -1

_1B10:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _1B19
	IfRandomLessThan 100, _1B19
	AddToMoveScore -1

_1B19:
	IfRandomLessThan 192, _1B1E
	AddToMoveScore 1

_1B1E:
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	LoadPowerOfLoadedMove
	IfLoadedEqualTo 0, _1B2B
	IfTargetIsNotTaunted _1B2B
	IfRandomLessThan 100, _1B2B
	AddToMoveScore 1

_1B2B:
	IfTargetIsNotTaunted _1B36
	IfRandomLessThan 100, _1B36
	AddToMoveScore 1
	GoTo _1B36

_1B34:
	AddToMoveScore -1

_1B36:
	PopOrEnd

Effect_SwitchHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1B49
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1B49
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1B49
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, _1B7B
	IfHasSuperEffectiveMove _1B4D
	GoTo _1B52

_1B49:
	AddToMoveScore -1
	GoTo _1B7B

_1B4D:
	IfRandomLessThan 64, _1B52
	AddToMoveScore -2

_1B52:
	IfPartyMemberDealsMoreDamage USE_MAX_DAMAGE, _1B5C
	IfRandomLessThan 64, _1B5C
	AddToMoveScore -2
	GoTo _1B7B

_1B5C:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _1B69
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 30, _1B6E
	IfRandomLessThan 128, _1B73
	GoTo _1B6E

_1B69:
	IfRandomLessThan 64, _1B6E
	AddToMoveScore 1

_1B6E:
	IfRandomLessThan 128, _1B73
	AddToMoveScore 1

_1B73:
	IfSpeedCompareEqualTo 0, _1B79
	IfRandomLessThan 128, _1B7B

_1B79:
	AddToMoveScore 1

_1B7B:
	PopOrEnd

Effect_DefSpdDownHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1B92
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1B92
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1B92
	IfSpeedCompareEqualTo 1, _1B8E
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _1B94
	GoTo _1B92

_1B8E:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 80, _1B94

_1B92:
	AddToMoveScore -1

_1B94:
	PopOrEnd

Effect_DoublePowerIfMovingSecond:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1BAB
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1BAB
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1BAB
	IfSpeedCompareEqualTo 0, _1BAD
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 30, _1BAD
	IfRandomLessThan 64, _1BAD
	AddToMoveScore 1
	PopOrEnd

_1BAB:
	AddToMoveScore -1

_1BAD:
	PopOrEnd

Effect_DoublePowerIfTargetHit:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1BC9
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1BC9
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1BC9
	IfSpeedCompareEqualTo 0, _1BD2
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_ROUGH_SKIN, _1BCD
	LoadHeldItemEffect AI_BATTLER_ATTACKER
	IfLoadedInTable HoldEffects_1BD3, _1BCD
	IfRandomLessThan 128, _1BCD
	GoTo _1BD2

_1BC9:
	AddToMoveScore -1
	GoTo _1BD2

_1BCD:
	IfRandomLessThan 128, _1BD2
	AddToMoveScore 1

_1BD2:
	PopOrEnd

HoldEffects_1BD3:
	; No hold effect constants are defined for these two values.
	.word 211
	.word 212
	.word -1

Effect_PreventItemUse:
	IfRandomLessThan 128, _1BDB
	AddToMoveScore 1

_1BDB:
	PopOrEnd

Effect_Fling:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1C11
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1C11
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1C11
	LoadFlingPower AI_BATTLER_ATTACKER
	IfLoadedLessThan 30, _1BF7
	IfLoadedGreaterThan 90, _1BFB
	IfLoadedGreaterThan 60, _1C0A
	IfRandomLessThan 128, _1C18
	AddToMoveScore -1
	GoTo _1C18

_1BF7:
	AddToMoveScore -2
	GoTo _1C18

_1BFB:
	IfMoveEffectivenessEquals TYPE_MULTI_DOUBLE_DAMAGE, _1C08
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, _1C08
	IfRandomLessThan 128, _1C0A
	AddToMoveScore 1
	GoTo _1C0A

_1C08:
	AddToMoveScore 4

_1C0A:
	IfRandomLessThan 64, _1C18
	AddToMoveScore 1
	GoTo _1C18

_1C11:
	LoadHeldItemEffect AI_BATTLER_ATTACKER
	IfLoadedInTable HoldEffects_1C19, _1C18
	AddToMoveScore -1

_1C18:
	PopOrEnd

HoldEffects_1C19:
	.word HOLD_EFFECT_FLINCH_CHANCE
	.word HOLD_EFFECT_STRENGTHEN_POISON
	.word HOLD_EFFECT_PSN_USER
	.word HOLD_EFFECT_BRN_USER
	.word HOLD_EFFECT_PIKA_SPATK_UP
	.word -1

Effect_TransferStatus:
	IfNotStatus AI_BATTLER_ATTACKER, STATUS_ALL, ScoreMinus10
	IfRandomLessThan 128, _1C2C
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 30, _1C2C
	AddToMoveScore 1

_1C2C:
	PopOrEnd

Effect_HigherPowerWhenLowPp:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1C6D
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1C6D
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1C6D
	LoadCurrentMovePP
	IfLoadedEqualTo 1, _1C69
	IfLoadedEqualTo 2, _1C60
	IfLoadedEqualTo 3, _1C62
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedNotEqualTo ABILITY_PRESSURE, _1C4A
	IfRandomLessThan 30, _1C4A
	AddToMoveScore 1

_1C4A:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_4, _1C60
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_4, _1C60
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_2, _1C62
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ACC, STAT_DOWN_2, _1C62
	GoTo _1C6F

_1C60:
	AddToMoveScore 1

_1C62:
	IfRandomLessThan 100, _1C6F
	AddToMoveScore 1
	GoTo _1C6F

_1C69:
	AddToMoveScore 3
	GoTo _1C6F

_1C6D:
	AddToMoveScore -1

_1C6F:
	PopOrEnd

Effect_PreventHealing:
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RECOVER_DAMAGE_SLEEP, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RESTORE_HALF_HP, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HEAL_HALF_REMOVE_FLYING_TYPE, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_UNUSED_157, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HEAL_HALF_MORE_IN_SUN, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_REST, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_SWALLOW, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RECOVER_HALF_DAMAGE_DELT, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_GROUND_TRAP_USER_CONTINUOUS_HEAL, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_RESTORE_HP_EVERY_TURN, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_STATUS_LEECH_SEED, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_FAINT_AND_FULL_HEAL_NEXT_MON, _1CB5
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_FAINT_FULL_RESTORE_NEXT_MON, _1CB5
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_LEECH_SEED, _1CB5
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_AQUA_RING, _1CB5
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_INGRAIN, _1CB5
	IfRandomLessThan 96, _1CB5
	GoTo _1CBA

_1CB5:
	IfRandomLessThan 25, _1CBA
	AddToMoveScore 1

_1CBA:
	PopOrEnd

Effect_IncreasePowerWithMoreHp:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1CE0
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1CE0
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1CE0
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 50, _1CE0
	IfHPPercentEqualTo AI_BATTLER_DEFENDER, 100, _1CD2
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 85, _1CD9
	GoTo _1CE2

_1CD2:
	IfSpeedCompareEqualTo 1, _1CD7
	AddToMoveScore 1

_1CD7:
	AddToMoveScore 1

_1CD9:
	IfRandomLessThan 25, _1CE2
	AddToMoveScore 1
	GoTo _1CE2

_1CE0:
	AddToMoveScore -1

_1CE2:
	PopOrEnd

Effect_SwapAtkDef:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _1CF1
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 60, _1CF8
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _1CFF
	GoTo ScoreMinus2

_1CF1:
	IfRandomLessThan 96, _1D06
	AddToMoveScore 1
	GoTo _1D06

_1CF8:
	IfRandomLessThan 128, _1D06
	AddToMoveScore 1
	GoTo _1D06

_1CFF:
	IfRandomLessThan 164, _1D06
	AddToMoveScore 1
	GoTo _1D06

_1D06:
	PopOrEnd

Effect_SuppressAbility:
	IfRandomLessThan 64, _1D21
	AddToMoveScore 1
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _1D21
	IfRandomLessThan 128, _1D15
	AddToMoveScore -1

_1D15:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 50, _1D21
	AddToMoveScore -1
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 30, _1D21
	AddToMoveScore -1

_1D21:
	PopOrEnd

Effect_PreventCrits:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _1D3B
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HIGH_CRITICAL, _1D37
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HIGH_CRITICAL_BURN_HIT, _1D37
	IfMoveEffectKnown AI_BATTLER_DEFENDER, MOVE_EFFECT_HIGH_CRITICAL_POISON_HIT, _1D37
	IfRandomLessThan 64, _1D37
	GoTo _1D3D

_1D37:
	AddToMoveScore 1
	GoTo _1D3D

_1D3B:
	AddToMoveScore -1

_1D3D:
	PopOrEnd

Effect_UseMoveFirst:
	IfSpeedCompareEqualTo 1, _1D5C
	IfBattlerDealsMoreDamage AI_BATTLER_DEFENDER, USE_MAX_DAMAGE, _1D47
	GoTo _1D4C

_1D47:
	IfRandomLessThan 32, _1D4C
	AddToMoveScore 1

_1D4C:
	LoadDefenderLastUsedMoveCategory
	IfLoadedEqualTo CATEGORY_STATUS, _1D55
	IfRandomLessThan 128, _1D5E
	AddToMoveScore 1

_1D55:
	IfRandomLessThan 64, _1D5E
	AddToMoveScore 1
	GoTo _1D5E

_1D5C:
	AddToMoveScore -2

_1D5E:
	PopOrEnd

Effect_UseLastUsedMove:
	IfSpeedCompareEqualTo 1, _1D79
	IfBattlerDealsMoreDamage AI_BATTLER_DEFENDER, USE_MAX_DAMAGE, _1D72
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	IfLoadedNotInTable Moves_1D88, _1D79
	IfRandomLessThan 128, _1D87
	AddToMoveScore 2
	GoTo _1D87

_1D72:
	IfRandomLessThan 32, _1D87
	AddToMoveScore 2
	GoTo _1D87

_1D79:
	IfBattlerDealsMoreDamage AI_BATTLER_DEFENDER, USE_MAX_DAMAGE, _1D87
	LoadBattlerPreviousMove AI_BATTLER_DEFENDER
	IfLoadedInTable Moves_1D88, _1D87
	IfRandomLessThan 80, _1D87
	AddToMoveScore -1

_1D87:
	PopOrEnd

Moves_1D88:
	.word MOVE_SLEEP_POWDER
	.word MOVE_LOVELY_KISS
	.word MOVE_SPORE
	.word MOVE_HYPNOSIS
	.word MOVE_SING
	.word MOVE_GRASS_WHISTLE
	.word MOVE_SHADOW_PUNCH
	.word MOVE_SAND_ATTACK
	.word MOVE_SMOKE_SCREEN
	.word MOVE_TOXIC
	.word MOVE_GUILLOTINE
	.word MOVE_HORN_DRILL
	.word MOVE_FISSURE
	.word MOVE_SHEER_COLD
	.word MOVE_CROSS_CHOP
	.word MOVE_AEROBLAST
	.word MOVE_CONFUSE_RAY
	.word MOVE_SWEET_KISS
	.word MOVE_SCREECH
	.word MOVE_COTTON_SPORE
	.word MOVE_SCARY_FACE
	.word MOVE_FAKE_TEARS
	.word MOVE_METAL_SOUND
	.word MOVE_THUNDER_WAVE
	.word MOVE_GLARE
	.word MOVE_POISON_POWDER
	.word MOVE_SHADOW_BALL
	.word MOVE_DYNAMIC_PUNCH
	.word MOVE_HYPER_BEAM
	.word MOVE_EXTREME_SPEED
	.word MOVE_THIEF
	.word MOVE_COVET
	.word MOVE_ATTRACT
	.word MOVE_SWAGGER
	.word MOVE_TORMENT
	.word MOVE_FLATTER
	.word MOVE_TRICK
	.word MOVE_SUPERPOWER
	.word MOVE_SKILL_SWAP
	.word MOVE_PSYCHO_SHIFT
	.word MOVE_POWER_SWAP
	.word MOVE_GUARD_SWAP
	.word MOVE_SUCKER_PUNCH
	.word MOVE_HEART_SWAP
	.word MOVE_SWITCHEROO
	.word MOVE_CAPTIVATE
	.word MOVE_DARK_VOID
	.word -1

Effect_SwapAtkSpAtkStatChanges:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_ATK
	IfLoadedGreaterThan 3, _1DC9
	IfLoadedGreaterThan 1, _1DD7
	IfLoadedGreaterThan 0, _1DE5
	IfLoadedEqualTo 0, _1DF3
	GoTo _1E24

_1DC9:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPATK
	IfLoadedGreaterThan 3, _1E01
	IfLoadedGreaterThan 1, _1E08
	IfLoadedEqualTo 0, _1E0F
	GoTo _1E24

_1DD7:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPATK
	IfLoadedGreaterThan 3, _1E08
	IfLoadedGreaterThan 1, _1E0F
	IfLoadedEqualTo 0, _1E16
	GoTo _1E24

_1DE5:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPATK
	IfLoadedGreaterThan 3, _1E0F
	IfLoadedGreaterThan 1, _1E16
	IfLoadedEqualTo 0, _1E1D
	GoTo _1E24

_1DF3:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPATK
	IfLoadedGreaterThan 3, _1E0F
	IfLoadedGreaterThan 1, _1E16
	IfLoadedGreaterThan 0, _1E1D
	GoTo _1E24

_1E01:
	IfRandomLessThan 128, _1E08
	AddToMoveScore 5
	GoTo _1E24

_1E08:
	IfRandomLessThan 128, _1E0F
	AddToMoveScore 4
	GoTo _1E24

_1E0F:
	IfRandomLessThan 128, _1E16
	AddToMoveScore 3
	GoTo _1E24

_1E16:
	IfRandomLessThan 128, _1E1D
	AddToMoveScore 2
	GoTo _1E24

_1E1D:
	IfRandomLessThan 128, _1E24
	AddToMoveScore 1
	GoTo _1E24

_1E24:
	PopOrEnd

Effect_SwapDefSpDefStatChanges:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_DEF
	IfLoadedGreaterThan 3, _1E36
	IfLoadedGreaterThan 1, _1E44
	IfLoadedGreaterThan 0, _1E52
	IfLoadedEqualTo 0, _1E60
	GoTo _1E91

_1E36:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPDEF
	IfLoadedGreaterThan 3, _1E6E
	IfLoadedGreaterThan 1, _1E75
	IfLoadedEqualTo 0, _1E7C
	GoTo _1E91

_1E44:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPDEF
	IfLoadedGreaterThan 3, _1E75
	IfLoadedGreaterThan 1, _1E7C
	IfLoadedEqualTo 0, _1E83
	GoTo _1E91

_1E52:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPDEF
	IfLoadedGreaterThan 3, _1E7C
	IfLoadedGreaterThan 1, _1E83
	IfLoadedEqualTo 0, _1E8A
	GoTo _1E91

_1E60:
	DiffStatStages AI_BATTLER_DEFENDER, STAT_SPDEF
	IfLoadedGreaterThan 3, _1E7C
	IfLoadedGreaterThan 1, _1E83
	IfLoadedGreaterThan 0, _1E8A
	GoTo _1E91

_1E6E:
	IfRandomLessThan 128, _1E75
	AddToMoveScore 5
	GoTo _1E91

_1E75:
	IfRandomLessThan 128, _1E7C
	AddToMoveScore 4
	GoTo _1E91

_1E7C:
	IfRandomLessThan 128, _1E83
	AddToMoveScore 3
	GoTo _1E91

_1E83:
	IfRandomLessThan 128, _1E8A
	AddToMoveScore 2
	GoTo _1E91

_1E8A:
	IfRandomLessThan 128, _1E91
	AddToMoveScore 1
	GoTo _1E91

_1E91:
	PopOrEnd

Effect_IncreasePowerWithMoreStatUp:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1EC2
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1EC2
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1EC2
	SumPositiveStatStages AI_BATTLER_DEFENDER
	IfLoadedGreaterThan 6, _1EAE
	IfLoadedGreaterThan 5, _1EB3
	IfLoadedGreaterThan 4, _1EB8
	IfLoadedGreaterThan 3, _1EBD
	IfLoadedGreaterThan 2, _1EBD
	GoTo _1EC2

_1EAE:
	IfRandomLessThan 128, _1EB3
	AddToMoveScore 4

_1EB3:
	IfRandomLessThan 128, _1EB8
	AddToMoveScore 3

_1EB8:
	IfRandomLessThan 128, _1EBD
	AddToMoveScore 2

_1EBD:
	IfRandomLessThan 128, _1EC2
	AddToMoveScore 1

_1EC2:
	PopOrEnd

Effect_FailIfNotUsedAllOtherMoves:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1ED1
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1ED1
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1ED1
	IfCanUseLastResort AI_BATTLER_ATTACKER, _1ED5
	GoTo _1ED7

_1ED1:
	AddToMoveScore -1
	GoTo _1ED7

_1ED5:
	AddToMoveScore 1

_1ED7:
	PopOrEnd

Effect_SetAbilityToInsomnia:
	IfMoveNotKnown AI_BATTLER_DEFENDER, MOVE_REST, _1EDE
	AddToMoveScore 1

_1EDE:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _1EE7
	IfRandomLessThan 128, _1EE7
	AddToMoveScore 1

_1EE7:
	IfRandomLessThan 64, _1EEE
	AddToMoveScore 1
	GoTo _1EEE

_1EEE:
	PopOrEnd

Effect_HitFirstIfTargetAttacking:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _1EFF
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _1EFF
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _1EFF
	IfRandomLessThan 64, _1F01
	AddToMoveScore 1
	GoTo _1F01

_1EFF:
	AddToMoveScore -1

_1F01:
	PopOrEnd

Effect_ToxicSpikes:
	IfRandomLessThan 128, _1F16
	AddToMoveScore 1
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_ROAR, _1F11
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_WHIRLWIND, _1F11
	GoTo _1F16

_1F11:
	IfRandomLessThan 64, _1F16
	AddToMoveScore 1

_1F16:
	PopOrEnd

Effect_SwapStatChanges:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_UP_1, _1F36
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_DEF, STAT_UP_1, _1F36
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_UP_1, _1F36
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPDEF, STAT_UP_1, _1F36
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_UP_1, _1F36
	IfStatus2 AI_BATTLER_DEFENDER, STATUS2_FOCUS_ENERGY, _1F36
	GoTo _1F5D

_1F36:
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_1, _1F5A
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_DEF, STAT_UP_1, _1F5A
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_1, _1F5A
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_SPDEF, STAT_UP_1, _1F5A
	IfStatStageLessThan AI_BATTLER_ATTACKER, STAT_EVASION, STAT_UP_1, _1F58
	IfNotStatus2 AI_BATTLER_ATTACKER, STATUS2_FOCUS_ENERGY, _1F5A
	IfRandomLessThan 50, _1F5F
	GoTo _1F5D

_1F58:
	AddToMoveScore 1

_1F5A:
	AddToMoveScore 1
	PopOrEnd

_1F5D:
	AddToMoveScore -2

_1F5F:
	PopOrEnd

Effect_RestoreHpEveryTurn:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 30, _1F69
	IfRandomLessThan 128, _1F69
	AddToMoveScore 1

_1F69:
	PopOrEnd

Effect_GiveGroundImmunity:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _1F8D
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_EARTHQUAKE, _1F7C
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_EARTH_POWER, _1F7C
	IfMoveKnown AI_BATTLER_DEFENDER, MOVE_FISSURE, _1F7C
	GoTo _1F7E

_1F7C:
	AddToMoveScore 1

_1F7E:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_GROUND, _1F8B
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_GROUND, _1F8B
	IfRandomLessThan 128, _1F8D

_1F8B:
	AddToMoveScore 1

_1F8D:
	PopOrEnd

	; Word 0x1F8E is outside the Link entry paths.
	.word 0x0000004D, 0x0000004D, 0x0000004D, 0x0000004D

Effect_RemoveHazardsScreensEvaDown:
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_LIGHT_SCREEN, _1FA8
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_REFLECT, _1FA8
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SPIKES, _1FC6
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_STEALTH_ROCKS, _1FC6
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_TOXIC_SPIKES, _1FC6
	GoTo _1FD1

_1FA8:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _1FB1
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, _1FDA

_1FB1:
	AddToMoveScore 1
	CountAlivePartyBattlers AI_BATTLER_DEFENDER
	IfLoadedEqualTo 0, _1FE5
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_SPIKES, _1FCA
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_STEALTH_ROCKS, _1FCA
	IfSideCondition AI_BATTLER_DEFENDER, SIDE_CONDITION_TOXIC_SPIKES, _1FCA
	GoTo _1FD1

_1FC6:
	AddToMoveScore -2
	GoTo _1FD1

_1FCA:
	IfRandomLessThan 128, _1FD1
	AddToMoveScore -1
	GoTo _1FD1

_1FD1:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 70, _1FDA
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_EVASION, STAT_DOWN_3, _1FDF

_1FDA:
	IfRandomLessThan 50, _1FDF
	AddToMoveScore -2

_1FDF:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _1FE5
	AddToMoveScore -2

_1FE5:
	PopOrEnd

Effect_TrickRoom:
	LoadBattleType
	IfLoadedMask BATTLE_TYPE_DOUBLES, _1FFF
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _1FF3
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, _1FFF

_1FF3:
	IfSpeedCompareEqualTo 1, _1FFA
	AddToMoveScore -1
	GoTo _1FFF

_1FFA:
	IfRandomLessThan 64, _1FFF
	AddToMoveScore 3

_1FFF:
	PopOrEnd

Effect_Blizzard:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _2011
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _2011
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _2011
	LoadCurrentWeather
	IfLoadedNotEqualTo AI_WEATHER_HAILING, _2016
	AddToMoveScore 1
	GoTo _2016

_2011:
	IfRandomLessThan 50, _2016
	AddToMoveScore -3

_2016:
	PopOrEnd

	; Word 0x2017 is outside the Link entry paths.
	.word 0x0000004D

Effect_SpAtkDown2OppositeGender:
	IfStatStageEqualTo AI_BATTLER_DEFENDER, STAT_SPATK, STAT_NEUTRAL, _202F
	AddToMoveScore -1
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _2025
	AddToMoveScore -1

_2025:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_SPATK, STAT_DOWN_3, _202F
	IfRandomLessThan 50, _202F
	AddToMoveScore -2

_202F:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, _2035
	AddToMoveScore -2

_2035:
	LoadDefenderLastUsedMoveCategory
	IfLoadedNotEqualTo CATEGORY_PHYSICAL, _203E
	IfRandomLessThan 64, _203E
	AddToMoveScore -1

_203E:
	PopOrEnd

Effect_StealthRock:
	IfRandomLessThan 128, _2053
	AddToMoveScore 1
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_ROAR, _204E
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_WHIRLWIND, _204E
	GoTo _2053

_204E:
	IfRandomLessThan 64, _2053
	AddToMoveScore 1

_2053:
	PopOrEnd

	; Word 0x2054 is outside the Link entry paths.
	.word 0x0000004D, 0x0000004D

Effect_Recoil:
	IfMoveEffectivenessEquals TYPE_MULTI_IMMUNE, _206B
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _206B
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _206B
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_ROCK_HEAD, _2069
	IfLoadedEqualTo ABILITY_MAGIC_GUARD, _2069
	GoTo _206B

_2069:
	AddToMoveScore 1

_206B:
	PopOrEnd

Effect_FaintAndHeal:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 80, _2078
	IfSpeedCompareEqualTo 1, _2078
	IfRandomLessThan 192, _20A2
	GoTo ScoreMinus5

_2078:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _209D
	IfRandomLessThan 192, _2092
	AddToMoveScore 1
	IfHasSuperEffectiveMove _2088
	IfRandomLessThan 192, _2088
	AddToMoveScore 1

_2088:
	IfPartyMemberDealsMoreDamage USE_MAX_DAMAGE, _208D
	GoTo _2092

_208D:
	IfRandomLessThan 128, _2092
	AddToMoveScore 1

_2092:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _20A2
	IfRandomLessThan 128, _20A2
	AddToMoveScore 1
	GoTo _20A2

_209D:
	IfRandomLessThan 50, _20A2
	AddToMoveScore -1

_20A2:
	PopOrEnd

AI_Damage:
	IfTargetIsPartner AI_End
	IfCurrentMoveKOs USE_MAX_DAMAGE, Damage_CheckKO
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedEqualTo AI_NOT_HIGHEST_DAMAGE, ScoreMinus1
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_DEFENSE, _20B8
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT, _20B8
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_FIRST_IF_TARGET_ATTACKING, _20B8
	GoTo Damage_CheckEffectiveness

_20B8:
	IfRandomLessThan 51, Damage_CheckEffectiveness
	AddToMoveScore -2

Damage_CheckEffectiveness:
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, _20C1
	PopOrEnd

_20C1:
	IfRandomLessThan 80, Damage_End
	AddToMoveScore 2
	PopOrEnd

Damage_CheckKO:
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_DEFENSE, Damage_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT, _20D8
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_FIRST_IF_TARGET_ATTACKING, _20D8
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HIT_IN_3_TURNS, _20D8
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PRIORITY_1, _20DD
	GoTo Damage_Add4

_20D8:
	IfRandomLessThan 170, Damage_End
	GoTo Damage_Add4

_20DD:
	AddToMoveScore 2

Damage_Add4:
	AddToMoveScore 4

Damage_End:
	PopOrEnd

AI_FirstTurn:
	IfTargetIsPartner AI_End
	LoadTurnCount
	IfLoadedNotEqualTo 0, FirstTurn_End
	LoadCurrentMoveEffect
	IfLoadedNotInTable MoveEffects_20F2, FirstTurn_End
	IfRandomLessThan 80, FirstTurn_End
	AddToMoveScore 2

FirstTurn_End:
	PopOrEnd

MoveEffects_20F2:
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_SP_DEF_UP
	.word MOVE_EFFECT_ACC_UP
	.word MOVE_EFFECT_EVA_UP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_SPEED_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN
	.word MOVE_EFFECT_SP_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_CONVERSION
	.word MOVE_EFFECT_SET_LIGHT_SCREEN
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_CRIT_UP_2
	.word MOVE_EFFECT_STATUS_CONFUSE
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_DEF_UP_2
	.word MOVE_EFFECT_SPEED_UP_2
	.word MOVE_EFFECT_SP_ATK_UP_2
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_ACC_UP_2
	.word MOVE_EFFECT_EVA_UP_2
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_SP_ATK_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_EVA_DOWN_2
	.word MOVE_EFFECT_SP_DEF_DOWN_2
	.word MOVE_EFFECT_SET_REFLECT
	.word MOVE_EFFECT_STATUS_POISON
	.word MOVE_EFFECT_STATUS_PARALYZE
	.word MOVE_EFFECT_SET_SUBSTITUTE
	.word MOVE_EFFECT_STATUS_LEECH_SEED
	.word MOVE_EFFECT_EVA_UP_2_MINIMIZE
	.word MOVE_EFFECT_CURSE
	.word MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION
	.word MOVE_EFFECT_CAMOUFLAGE
	.word MOVE_EFFECT_STATUS_SLEEP_NEXT_TURN
	.word MOVE_EFFECT_DEF_UP_DOUBLE_ROLLOUT_POWER
	.word MOVE_EFFECT_TORMENT
	.word MOVE_EFFECT_SP_ATK_UP_CAUSE_CONFUSION
	.word MOVE_EFFECT_STATUS_BURN
	.word MOVE_EFFECT_GROUND_TRAP_USER_CONTINUOUS_HEAL
	.word MOVE_EFFECT_MAKE_SHARED_MOVES_UNUSEABL
	.word MOVE_EFFECT_CONFUSE_ALL
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_DEF_SPD_UP
	.word MOVE_EFFECT_ATK_DEF_UP
	.word MOVE_EFFECT_SP_ATK_SP_DEF_UP
	.word MOVE_EFFECT_CAMOUFLAGE
	.word MOVE_EFFECT_DOUBLE_SPEED_3_TURNS
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_PREVENT_CRITS
	.word MOVE_EFFECT_GIVE_GROUND_IMMUNITY
	.word MOVE_EFFECT_REMOVE_HAZARDS_SCREENS_EVA_DOWN
	.word MOVE_EFFECT_WHIRLPOOL
	.word -1

AI_NoDamageComparison:
	IfTargetIsPartner AI_End
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedNotEqualTo AI_NO_COMPARISON_MADE, NoDamageComparison_End
	IfRandomLessThan 100, NoDamageComparison_End
	AddToMoveScore 2

NoDamageComparison_End:
	PopOrEnd

AI_Bit4:
	IfTargetIsPartner AI_End
	LoadCurrentMoveEffect
	IfLoadedNotInTable MoveEffects_2149, Bit4_End
	IfRandomLessThan 128, Bit4_End
	AddToMoveScore 2

Bit4_End:
	PopOrEnd

MoveEffects_2149:
	.word MOVE_EFFECT_STATUS_SLEEP
	.word MOVE_EFFECT_HALVE_DEFENSE
	.word MOVE_EFFECT_COPY_MOVE
	.word MOVE_EFFECT_ONE_HIT_KO
	.word MOVE_EFFECT_HIGH_CRITICAL
	.word MOVE_EFFECT_STATUS_CONFUSE
	.word MOVE_EFFECT_CALL_RANDOM_MOVE
	.word MOVE_EFFECT_RANDOM_DAMAGE_1_TO_150_LEVEL
	.word MOVE_EFFECT_COUNTER
	.word MOVE_EFFECT_KO_MON_THAT_DEFEATED_USER
	.word MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION
	.word MOVE_EFFECT_INFATUATE
	.word MOVE_EFFECT_RANDOM_POWER_MAYBE_HEAL
	.word MOVE_EFFECT_RAISE_ALL_STATS_HIT
	.word MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP
	.word MOVE_EFFECT_MIRROR_COAT
	.word MOVE_EFFECT_HIT_LAST_WHIFF_IF_HIT
	.word MOVE_EFFECT_DOUBLE_POWER_IF_HIT
	.word MOVE_EFFECT_CONFUSE_ALL
	.word MOVE_EFFECT_POWER_BASED_ON_LOW_SPEED
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_METAL_BURST
	.word MOVE_EFFECT_DOUBLE_POWER_IF_MOVING_SECOND
	.word MOVE_EFFECT_USE_MOVE_FIRST
	.word MOVE_EFFECT_HIT_FIRST_IF_TARGET_ATTACKING
	.word -1

AI_BatonPass:
	IfTargetIsPartner AI_End
	CountAlivePartyBattlers AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, BatonPass_End
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedNotEqualTo AI_NO_COMPARISON_MADE, BatonPass_End
	IfMoveEffectKnown AI_BATTLER_ATTACKER, MOVE_EFFECT_PASS_STATS_AND_STATUS, BatonPass_CheckMove
	IfRandomLessThan 80, Bit4_End

BatonPass_CheckMove:
	IfMoveEqualTo MOVE_SWORDS_DANCE, BatonPass_CheckTurn
	IfMoveEqualTo MOVE_DRAGON_DANCE, BatonPass_CheckTurn
	IfMoveEqualTo MOVE_CALM_MIND, BatonPass_CheckTurn
	IfMoveEqualTo MOVE_NASTY_PLOT, BatonPass_CheckTurn
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PROTECT, BatonPass_CheckProtect
	IfMoveEqualTo MOVE_BATON_PASS, BatonPass_CheckStats
	IfRandomLessThan 20, Bit4_End
	AddToMoveScore 3

BatonPass_CheckTurn:
	LoadTurnCount
	IfLoadedEqualTo 0, ScorePlus5
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 60, ScoreMinus10
	GoTo ScorePlus1

BatonPass_CheckProtect:
	LoadBattlerPreviousMove AI_BATTLER_ATTACKER
	IfLoadedInTable Moves_219F, ScoreMinus2
	AddToMoveScore 2
	PopOrEnd

Moves_219F:
	.word MOVE_PROTECT
	.word MOVE_DETECT
	.word -1

BatonPass_CheckStats:
	LoadTurnCount
	IfLoadedEqualTo 0, ScoreMinus2
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_2, ScorePlus3
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_UP_1, ScorePlus2
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_ATK, STAT_NEUTRAL, ScorePlus1
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_2, ScorePlus3
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_UP_1, ScorePlus2
	IfStatStageGreaterThan AI_BATTLER_ATTACKER, STAT_SPATK, STAT_NEUTRAL, ScorePlus1
	PopOrEnd

BatonPass_End:
	PopOrEnd

AI_Doubles:
	IfTargetIsPartner Doubles_TargetPartner
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedEqualTo AI_NO_COMPARISON_MADE, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ONE_HIT_KO, Doubles_ComparePartnerDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_40_DAMAGE_FLAT, Doubles_ComparePartnerDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LEVEL_DAMAGE_FLAT, Doubles_ComparePartnerDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_DAMAGE_1_TO_150_LEVEL, Doubles_ComparePartnerDamage
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_20_DAMAGE_FLAT, Doubles_ComparePartnerDamage
	IfMoveEffectivenessEquals TYPE_MULTI_HALF_DAMAGE, _21E4
	IfMoveEffectivenessEquals TYPE_MULTI_QUARTER_DAMAGE, _21F2
	GoTo Doubles_ComparePartnerDamage

_21E4:
	IfCurrentMoveKOs USE_MAX_DAMAGE, Doubles_ComparePartnerDamage
	IfHPPercentEqualTo AI_BATTLER_DEFENDER_PARTNER, 0, Doubles_ComparePartnerDamage
	IfRandomLessThan 64, Doubles_ComparePartnerDamage
	AddToMoveScore -1
	GoTo Doubles_ComparePartnerDamage

_21F2:
	IfCurrentMoveKOs USE_MAX_DAMAGE, Doubles_ComparePartnerDamage
	IfHPPercentEqualTo AI_BATTLER_DEFENDER_PARTNER, 0, Doubles_ComparePartnerDamage
	IfRandomLessThan 64, Doubles_ComparePartnerDamage
	AddToMoveScore -2
	GoTo Doubles_ComparePartnerDamage

Doubles_ComparePartnerDamage:
	CheckIfHighestDamageWithPartner USE_MAX_DAMAGE
	IfLoadedNotEqualTo AI_MOVE_IS_HIGHEST_DAMAGE, Doubles_CheckEffectiveness
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_HALVE_DEFENSE, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_PRIORITY_1, _2212
	IfRandomLessThan 128, Doubles_CheckEffectiveness
	AddToMoveScore 1
	GoTo Doubles_CheckMove

_2212:
	IfRandomLessThan 50, Doubles_CheckEffectiveness
	AddToMoveScore 1
	GoTo Doubles_CheckMove

Doubles_CheckEffectiveness:
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ONE_HIT_KO, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_40_DAMAGE_FLAT, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LEVEL_DAMAGE_FLAT, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_DAMAGE_1_TO_150_LEVEL, Doubles_CheckMove
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_20_DAMAGE_FLAT, Doubles_CheckMove
	IfMoveEffectivenessEquals TYPE_MULTI_DOUBLE_DAMAGE, _2230
	IfMoveEffectivenessEquals TYPE_MULTI_QUADRUPLE_DAMAGE, _2237
	GoTo Doubles_CheckMove

_2230:
	IfRandomLessThan 100, Doubles_CheckMove
	AddToMoveScore 1
	GoTo Doubles_CheckMove

_2237:
	IfRandomLessThan 64, Doubles_CheckMove
	AddToMoveScore 1
	GoTo Doubles_CheckMove

Doubles_CheckMove:
	IfMoveEqualTo MOVE_SKILL_SWAP, Doubles_SkillSwap
	LoadTypeFrom LOAD_MOVE_TYPE
	IfMoveEqualTo MOVE_EARTHQUAKE, Doubles_EarthquakeOrMagnitude
	IfMoveEqualTo MOVE_MAGNITUDE, Doubles_EarthquakeOrMagnitude
	IfMoveEqualTo MOVE_FUTURE_SIGHT, Doubles_FutureSightOrDoomDesire
	IfMoveEqualTo MOVE_DOOM_DESIRE, Doubles_FutureSightOrDoomDesire
	IfMoveEqualTo MOVE_RAIN_DANCE, Doubles_RainDance
	IfMoveEqualTo MOVE_SUNNY_DAY, Doubles_SunnyDay
	IfMoveEqualTo MOVE_HAIL, Doubles_Hail
	IfMoveEqualTo MOVE_SANDSTORM, Doubles_Sandstorm
	IfMoveEqualTo MOVE_GRAVITY, Doubles_Gravity
	IfMoveEqualTo MOVE_TRICK_ROOM, Doubles_TrickRoom
	IfMoveEqualTo MOVE_FOLLOW_ME, Doubles_FollowMe
	LoadTypeFrom LOAD_MOVE_TYPE
	IfLoadedEqualTo TYPE_ELECTRIC, Doubles_Electric
	IfLoadedEqualTo TYPE_FIRE, Doubles_Fire
	IfLoadedEqualTo TYPE_WATER, Doubles_Water
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_HELPING_HAND, _2456
	PopOrEnd

Doubles_RainDance:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_HYDRATION, _227E
	IfLoadedEqualTo ABILITY_DRY_SKIN, _2282
	GoTo _2286

_227E:
	IfNotStatus AI_BATTLER_ATTACKER, STATUS_ALL, _2286

_2282:
	AddToMoveScore 2
	GoTo _2286

_2286:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_HYDRATION
	IfLoadedEqualTo AI_HAVE, _2294
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_DRY_SKIN
	IfLoadedEqualTo AI_HAVE, _2298
	GoTo _229C

_2294:
	IfNotStatus AI_BATTLER_ATTACKER_PARTNER, STATUS_ALL, _229C

_2298:
	AddToMoveScore 2
	GoTo _229C

_229C:
	PopOrEnd

Doubles_SunnyDay:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_LEAF_GUARD, _22AD
	IfLoadedEqualTo ABILITY_FLOWER_GIFT, _22B5
	IfLoadedEqualTo ABILITY_DRY_SKIN, _22B9
	IfLoadedEqualTo ABILITY_SOLAR_POWER, _22BD
	GoTo _22C8

_22AD:
	IfStatus AI_BATTLER_ATTACKER, STATUS_ALL, _22C8
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 30, _22C8

_22B5:
	AddToMoveScore 2
	GoTo _22C8

_22B9:
	AddToMoveScore -2
	GoTo _22C8

_22BD:
	IfHPPercentLessThan AI_BATTLER_ATTACKER, 50, _22C3
	AddToMoveScore 1

_22C3:
	IfRandomLessThan 128, _22C8
	AddToMoveScore -2

_22C8:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_LEAF_GUARD
	IfLoadedEqualTo AI_HAVE, _22E2
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_FLOWER_GIFT
	IfLoadedEqualTo AI_HAVE, _22EA
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_DRY_SKIN
	IfLoadedEqualTo AI_HAVE, _22EE
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_SOLAR_POWER
	IfLoadedEqualTo AI_HAVE, _22F2
	GoTo _22FD

_22E2:
	IfStatus AI_BATTLER_ATTACKER_PARTNER, STATUS_ALL, _22FD
	IfHPPercentLessThan AI_BATTLER_ATTACKER_PARTNER, 30, _22FD

_22EA:
	AddToMoveScore 2
	GoTo _22FD

_22EE:
	AddToMoveScore -2
	GoTo _22FD

_22F2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER_PARTNER, 50, _22F8
	AddToMoveScore 1

_22F8:
	IfRandomLessThan 128, _22FD
	AddToMoveScore -2

_22FD:
	PopOrEnd

Doubles_Hail:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_ICE_BODY, _230C
	IfLoadedEqualTo ABILITY_SNOW_CLOAK, _230C
	IfMoveKnown AI_BATTLER_ATTACKER, MOVE_BLIZZARD, _230C
	GoTo _230E

_230C:
	AddToMoveScore 2

_230E:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_ICE_BODY
	IfLoadedEqualTo AI_HAVE, _2320
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_SNOW_CLOAK
	IfLoadedEqualTo AI_HAVE, _2320
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_BLIZZARD, _2320
	GoTo _2322

_2320:
	AddToMoveScore 2

_2322:
	PopOrEnd

Doubles_Sandstorm:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_SAND_VEIL, _2334
	LoadTypeFrom LOAD_ATTACKER_TYPE_1
	IfLoadedEqualTo TYPE_ROCK, _2334
	LoadTypeFrom LOAD_ATTACKER_TYPE_2
	IfLoadedEqualTo TYPE_ROCK, _2334
	GoTo _2338

_2334:
	AddToMoveScore 2
	GoTo _2338

_2338:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_SAND_VEIL
	IfLoadedEqualTo AI_HAVE, _234A
	LoadTypeFrom LOAD_ATTACKER_PARTNER_TYPE_1
	IfLoadedEqualTo TYPE_ROCK, _234A
	LoadTypeFrom LOAD_ATTACKER_PARTNER_TYPE_2
	IfLoadedEqualTo TYPE_ROCK, _234A
	GoTo _234C

_234A:
	AddToMoveScore 2

_234C:
	PopOrEnd

Doubles_Gravity:
	IfFieldConditionActive FIELD_CONDITION_GRAVITY, Partner_ScoreMinus30
	CheckBattlerAbility AI_BATTLER_ATTACKER, ABILITY_LEVITATE
	IfLoadedEqualTo AI_HAVE, _2362
	FlagBattlerIsType AI_BATTLER_ATTACKER, TYPE_FLYING
	IfLoadedEqualTo TRUE, _2362
	IfMoveEffect AI_BATTLER_ATTACKER, MOVE_EFFECT_FLAG_MAGNET_RISE, _2362
	GoTo _2366

_2362:
	AddToMoveScore -5
	GoTo _2366

_2366:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_LEVITATE
	IfLoadedEqualTo AI_HAVE, _2378
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_FLYING
	IfLoadedEqualTo TRUE, _2378
	IfMoveEffect AI_BATTLER_ATTACKER_PARTNER, MOVE_EFFECT_FLAG_MAGNET_RISE, _2378
	GoTo _237C

_2378:
	AddToMoveScore -5
	GoTo _237C

_237C:
	CheckBattlerAbility AI_BATTLER_DEFENDER, ABILITY_LEVITATE
	IfLoadedEqualTo AI_HAVE, _238E
	FlagBattlerIsType AI_BATTLER_DEFENDER, TYPE_FLYING
	IfLoadedEqualTo TRUE, _238E
	IfMoveEffect AI_BATTLER_DEFENDER, MOVE_EFFECT_FLAG_MAGNET_RISE, _238E
	GoTo _2395

_238E:
	IfRandomLessThan 64, _2395
	AddToMoveScore 3
	GoTo _2395

_2395:
	CheckBattlerAbility AI_BATTLER_DEFENDER_PARTNER, ABILITY_LEVITATE
	IfLoadedEqualTo AI_HAVE, _23A7
	FlagBattlerIsType AI_BATTLER_DEFENDER_PARTNER, TYPE_FLYING
	IfLoadedEqualTo TRUE, _23A7
	IfMoveEffect AI_BATTLER_DEFENDER_PARTNER, MOVE_EFFECT_FLAG_MAGNET_RISE, _23A7
	GoTo _23AE

_23A7:
	IfRandomLessThan 64, _23AE
	AddToMoveScore 3
	GoTo _23AE

_23AE:
	PopOrEnd

Doubles_TrickRoom:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER_PARTNER, 0, ScoreMinus30
	IfHPPercentEqualTo AI_BATTLER_DEFENDER_PARTNER, 0, ScoreMinus30
	IfHPPercentEqualTo AI_BATTLER_DEFENDER, 0, ScoreMinus30
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER
	IfLoadedEqualTo 0, _23CB
	IfLoadedEqualTo 1, _23D5
	IfLoadedEqualTo 2, _23DC
	IfLoadedEqualTo 3, _23E8
	GoTo _23F6

_23CB:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 1, ScoreMinus30
	IfLoadedEqualTo 0, ScoreMinus30
	GoTo _23F4

_23D5:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 0, ScoreMinus30
	GoTo _23F4

_23DC:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedNotEqualTo 3, _23F4
	IfRandomLessThan 64, _23F4
	AddToMoveScore 5
	GoTo _23F6

_23E8:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedNotEqualTo 2, _23F4
	IfRandomLessThan 64, _23F4
	AddToMoveScore 5
	GoTo _23F6

_23F4:
	AddToMoveScore -5

_23F6:
	PopOrEnd

Doubles_FollowMe:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 90, _2408
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 50, _2416
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, _2424
	IfRandomLessThan 64, _2455
	GoTo ScoreMinus5

_2408:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _2432
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _2440
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 30, _2447
	GoTo _244E

_2416:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _2439
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _2432
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 30, _2440
	GoTo _2447

_2424:
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _2439
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _2439
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 30, _2440
	GoTo _2447

_2432:
	IfRandomLessThan 64, _2455
	AddToMoveScore -1
	GoTo _2455

_2439:
	IfRandomLessThan 64, _2455
	AddToMoveScore -2
	GoTo _2455

_2440:
	IfRandomLessThan 64, _2455
	AddToMoveScore 1
	GoTo _2455

_2447:
	IfRandomLessThan 64, _2455
	AddToMoveScore 2
	GoTo _2455

_244E:
	IfRandomLessThan 64, _2455
	AddToMoveScore 3
	GoTo _2455

_2455:
	PopOrEnd

_2456:
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_ONE_HIT_KO, Doubles_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_40_DAMAGE_FLAT, Doubles_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_LEVEL_DAMAGE_FLAT, Doubles_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_RANDOM_DAMAGE_1_TO_150_LEVEL, Doubles_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_20_DAMAGE_FLAT, Doubles_End
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedNotEqualTo AI_NO_COMPARISON_MADE, ScorePlus1

Doubles_End:
	PopOrEnd

	; Word 0x246B is outside the Link entry paths.
	.word 0x00000009, 0x00000001, 0x000000FF, 0x00000001, 0x0000004D, 0x00000020
	.word 0x00000000, 0x00000013, 0x00000000, 0xFFFFE55C, 0x00000004, 0x00000001
	.word 0x00000013, 0x00000002, 0xFFFFE56C, 0x0000004D

Doubles_EarthquakeOrMagnitude:
	IfMoveEffect AI_BATTLER_ATTACKER_PARTNER, MOVE_EFFECT_FLAG_MAGNET_RISE, ScorePlus2
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_LEVITATE
	IfLoadedEqualTo AI_HAVE, ScorePlus2
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_FLYING
	IfLoadedEqualTo TRUE, ScorePlus2
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_FIRE
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_ELECTRIC
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_POISON
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_ROCK
	IfLoadedEqualTo TRUE, ScoreMinus10
	GoTo ScoreMinus3

Doubles_FutureSightOrDoomDesire:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER_PARTNER, 0, _24EE
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_FUTURE_SIGHT, _24B3
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_DOOM_DESIRE, _24B3
	GoTo _24EE

_24B3:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER
	IfLoadedEqualTo 3, ScoreMinus3
	IfLoadedEqualTo 2, _24C3
	IfLoadedEqualTo 1, _24D5
	IfLoadedEqualTo 0, _24E4
	GoTo _24EE

_24C3:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 0, ScoreMinus3
	IfLoadedEqualTo 1, ScoreMinus3
	IfRandomLessThan 128, _24EE
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 2, ScoreMinus3
	GoTo _24EE

_24D5:
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 0, ScoreMinus3
	IfRandomLessThan 128, _24EE
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 1, ScoreMinus3
	GoTo _24EE

_24E4:
	IfRandomLessThan 128, _24EE
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedEqualTo 0, ScoreMinus3
	GoTo _24EE

_24EE:
	PopOrEnd

Doubles_SkillSwap:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_TRUANT, ScorePlus5
	IfLoadedEqualTo ABILITY_SLOW_START, ScorePlus5
	IfLoadedEqualTo ABILITY_STALL, ScorePlus5
	IfLoadedEqualTo ABILITY_KLUTZ, ScorePlus5
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_SHADOW_TAG, ScorePlus2
	IfLoadedEqualTo ABILITY_PURE_POWER, ScorePlus2
	IfLoadedEqualTo ABILITY_HUGE_POWER, ScorePlus2
	IfLoadedEqualTo ABILITY_MOLD_BREAKER, ScorePlus2
	IfLoadedEqualTo ABILITY_SOLID_ROCK, ScorePlus2
	IfLoadedEqualTo ABILITY_FILTER, ScorePlus2
	IfLoadedEqualTo ABILITY_FLOWER_GIFT, ScorePlus2
	PopOrEnd

Doubles_Electric:
	IfMoveEqualTo MOVE_DISCHARGE, _2535
	CheckBattlerAbility AI_BATTLER_DEFENDER_PARTNER, ABILITY_LIGHTNINGROD
	IfLoadedEqualTo AI_HAVE, _2520
	GoTo _252A

_2520:
	AddToMoveScore -1
	FlagBattlerIsType AI_BATTLER_DEFENDER_PARTNER, TYPE_GROUND
	IfLoadedEqualTo FALSE, _252A
	AddToMoveScore -8

_252A:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_LIGHTNINGROD
	IfLoadedEqualTo AI_HAVE, ScoreMinus10
	IfMoveEqualTo MOVE_DISCHARGE, _2535
	GoTo _2555

_2535:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_MOTOR_DRIVE
	IfLoadedEqualTo AI_HAVE, ScorePlus3
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_VOLT_ABSORB
	IfLoadedEqualTo AI_HAVE, ScorePlus3
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_WATER
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_FLYING
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_GROUND
	IfLoadedEqualTo TRUE, ScorePlus3
	AddToMoveScore -3

_2555:
	PopOrEnd

Doubles_Water:
	IfMoveEqualTo MOVE_SURF, _256C
	CheckBattlerAbility AI_BATTLER_DEFENDER_PARTNER, ABILITY_STORM_DRAIN
	IfLoadedEqualTo AI_NOT_HAVE, _2561
	AddToMoveScore -1

_2561:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_STORM_DRAIN
	IfLoadedEqualTo AI_HAVE, ScoreMinus10
	IfMoveEqualTo MOVE_SURF, _256C
	GoTo _2586

_256C:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_DRY_SKIN
	IfLoadedEqualTo AI_HAVE, ScorePlus3
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_WATER_ABSORB
	IfLoadedEqualTo AI_HAVE, ScorePlus3
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_GROUND
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_FIRE
	IfLoadedEqualTo TRUE, ScoreMinus10
	AddToMoveScore -3

_2586:
	PopOrEnd

Doubles_Fire:
	IfActivatedFlashFire AI_BATTLER_ATTACKER, _258C
	GoTo _258E

_258C:
	AddToMoveScore 1

_258E:
	IfMoveEqualTo MOVE_LAVA_PLUME, _2593
	GoTo _25B9

_2593:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_DRY_SKIN
	IfLoadedEqualTo AI_HAVE, ScoreMinus3
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_FLASH_FIRE
	IfLoadedEqualTo AI_HAVE, ScorePlus3
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_GRASS
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_STEEL
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_ICE
	IfLoadedEqualTo TRUE, ScoreMinus10
	FlagBattlerIsType AI_BATTLER_ATTACKER_PARTNER, TYPE_BUG
	IfLoadedEqualTo TRUE, ScoreMinus10
	AddToMoveScore -3

_25B9:
	PopOrEnd

Doubles_TargetPartner:
	IfBattlerFainted AI_BATTLER_ATTACKER_PARTNER, Partner_ScoreMinus30
	FlagMoveDamageScore USE_MAX_DAMAGE
	IfLoadedEqualTo AI_NO_COMPARISON_MADE, Partner_CheckMove
	LoadTypeFrom LOAD_MOVE_TYPE
	IfLoadedEqualTo TYPE_FIRE, Partner_Fire
	IfLoadedEqualTo TYPE_ELECTRIC, Partner_Electric
	IfLoadedEqualTo TYPE_WATER, Partner_Water
	IfMoveEqualTo MOVE_FLING, Partner_Fling

_25D0:
	GoTo ScoreMinus30

Partner_Fire:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_FLASH_FIRE
	IfLoadedEqualTo AI_HAVE, _25DA
	GoTo _25D0

_25DA:
	IfActivatedFlashFire AI_BATTLER_ATTACKER_PARTNER, _25D0
	GoTo ScorePlus3

Partner_Electric:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_MOTOR_DRIVE
	IfLoadedEqualTo AI_HAVE, _25ED
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_VOLT_ABSORB
	IfLoadedEqualTo AI_HAVE, _25F7
	GoTo _25D0

_25ED:
	IfRandomLessThan 160, _2618
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_SPEED, STAT_UP_6, _25D0
	GoTo ScorePlus3

_25F7:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER_PARTNER, 100, ScoreMinus10
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _2618
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 75, _2609
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _260E
	GoTo _2613

_2609:
	IfRandomLessThan 64, ScorePlus3
	GoTo _2618

_260E:
	IfRandomLessThan 128, ScorePlus3
	GoTo _2618

_2613:
	IfRandomLessThan 192, ScorePlus3
	GoTo _2618

_2618:
	PopOrEnd

Partner_Water:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_WATER_ABSORB
	IfLoadedEqualTo AI_HAVE, _2627
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_DRY_SKIN
	IfLoadedEqualTo AI_HAVE, _2627
	GoTo _25D0

_2627:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER_PARTNER, 100, ScoreMinus10
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _2648
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 75, _2639
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _263E
	GoTo _2643

_2639:
	IfRandomLessThan 64, ScorePlus3
	GoTo _2648

_263E:
	IfRandomLessThan 128, ScorePlus3
	GoTo _2648

_2643:
	IfRandomLessThan 192, ScorePlus3
	GoTo _2648

_2648:
	PopOrEnd

Partner_CheckMove:
	IfMoveEqualTo MOVE_SKILL_SWAP, Partner_SkillSwap
	IfMoveEqualTo MOVE_WILL_O_WISP, Partner_WillOWisp
	IfMoveEqualTo MOVE_THUNDER_WAVE, Partner_ThunderWave
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_BADLY_POISON, Partner_Poison
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_STATUS_POISON, Partner_Poison
	IfMoveEqualTo MOVE_HELPING_HAND, Partner_HelpingHand
	IfMoveEqualTo MOVE_SWAGGER, Partner_Swagger
	IfMoveEqualTo MOVE_TRICK, Partner_Fling
	IfMoveEqualTo MOVE_SWITCHEROO, Partner_Fling
	IfMoveEqualTo MOVE_GASTRO_ACID, Partner_GastroAcid
	IfMoveEqualTo MOVE_ACUPRESSURE, Partner_Acupressure
	GoTo Partner_ScoreMinus30

Partner_SkillSwap:
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_TRUANT, ScorePlus10
	IfLoadedEqualTo ABILITY_SLOW_START, ScorePlus10
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedNotEqualTo ABILITY_LEVITATE, _268D
	LoadBattlerAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_LEVITATE, Partner_ScoreMinus30
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedNotEqualTo TYPE_ELECTRIC, _268D
	AddToMoveScore 1
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedNotEqualTo TYPE_ELECTRIC, _268D
	AddToMoveScore 1
	PopOrEnd

_268D:
	LoadBattlerAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_COMPOUNDEYES, _2697
	IfLoadedEqualTo ABILITY_NO_GUARD, _2697
	GoTo Partner_ScoreMinus30

_2697:
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_FIRE_BLAST, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_THUNDER, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_CROSS_CHOP, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_HYDRO_PUMP, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_DYNAMIC_PUNCH, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_BLIZZARD, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_ZAP_CANNON, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_MEGAHORN, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_FOCUS_BLAST, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_GUNK_SHOT, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_MAGMA_STORM, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_POWER_WHIP, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_SEED_FLARE, _26D1
	IfMoveKnown AI_BATTLER_ATTACKER_PARTNER, MOVE_HEAD_SMASH, _26D1
	GoTo Partner_ScoreMinus30

_26D1:
	GoTo ScorePlus3

Partner_WillOWisp:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_FLASH_FIRE
	IfLoadedEqualTo AI_HAVE, Partner_Fire
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_GUTS
	IfLoadedNotEqualTo AI_HAVE, Partner_ScoreMinus30
	IfStatus AI_BATTLER_ATTACKER_PARTNER, STATUS_ALL, Partner_ScoreMinus30
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_FIRE, Partner_ScoreMinus30
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_FIRE, Partner_ScoreMinus30
	IfHeldItemEqualTo AI_BATTLER_ATTACKER_PARTNER, ITEM_FLAME_ORB, Partner_ScoreMinus30
	IfHeldItemEqualTo AI_BATTLER_ATTACKER_PARTNER, ITEM_TOXIC_ORB, Partner_ScoreMinus30
	IfHPPercentLessThan AI_BATTLER_ATTACKER_PARTNER, 81, Partner_ScoreMinus30
	GoTo ScorePlus5

Partner_ThunderWave:
	LoadTypeFrom LOAD_DEFENDER_TYPE_1
	IfLoadedEqualTo TYPE_GROUND, Partner_ScoreMinus30
	LoadTypeFrom LOAD_DEFENDER_TYPE_2
	IfLoadedEqualTo TYPE_GROUND, Partner_ScoreMinus30
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_MOTOR_DRIVE
	IfLoadedEqualTo AI_HAVE, Partner_Electric
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_VOLT_ABSORB
	IfLoadedEqualTo AI_HAVE, Partner_Electric
	GoTo Partner_ScoreMinus30

Partner_Poison:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_POISON_HEAL
	IfLoadedNotEqualTo AI_HAVE, Partner_ScoreMinus30
	IfStatus AI_BATTLER_DEFENDER, STATUS_ALL, Partner_ScoreMinus30
	IfHeldItemEqualTo AI_BATTLER_ATTACKER_PARTNER, ITEM_TOXIC_ORB, Partner_ScoreMinus30
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 91, Partner_ScoreMinus30
	GoTo ScorePlus5

Partner_HelpingHand:
	IfHPPercentEqualTo AI_BATTLER_ATTACKER_PARTNER, 0, ScoreMinus30
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 50, _2736
	LoadBattlerSpeedOrderPosition AI_BATTLER_ATTACKER_PARTNER
	IfLoadedLessThan 1, _2736
	GoTo _273B

_2736:
	IfRandomLessThan 64, ScoreMinus1
	AddToMoveScore 2

_273B:
	PopOrEnd

Partner_Swagger:
	IfHeldItemEqualTo AI_BATTLER_DEFENDER, ITEM_PERSIM_BERRY, _2746
	IfHeldItemEqualTo AI_BATTLER_DEFENDER, ITEM_LUM_BERRY, _2746
	GoTo Partner_ScoreMinus30

_2746:
	IfStatStageGreaterThan AI_BATTLER_DEFENDER, STAT_ATK, STAT_UP_1, _274D
	AddToMoveScore 3

_274D:
	PopOrEnd

Partner_Fling:
	PopOrEnd

Partner_GastroAcid:
	IfMoveEffect AI_BATTLER_ATTACKER_PARTNER, MOVE_EFFECT_FLAG_ABILITY_SUPPRESSED, Partner_ScoreMinus30
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_TRUANT
	IfLoadedEqualTo AI_HAVE, _2761
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_SLOW_START
	IfLoadedEqualTo AI_HAVE, _2761
	GoTo _2763

_2761:
	AddToMoveScore 5

_2763:
	PopOrEnd

Partner_Acupressure:
	CheckBattlerAbility AI_BATTLER_ATTACKER_PARTNER, ABILITY_SIMPLE
	IfLoadedEqualTo AI_HAVE, _278F
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_ATK, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_DEF, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_SPEED, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_SPATK, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_SPDEF, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_EVASION, STAT_UP_6, Partner_ScoreMinus30
	IfStatStageEqualTo AI_BATTLER_ATTACKER_PARTNER, STAT_ACC, STAT_UP_6, Partner_ScoreMinus30
	GoTo _27B2

_278F:
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_ATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_DEF, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_SPEED, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_SPATK, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_SPDEF, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_EVASION, STAT_UP_2, ScoreMinus10
	IfStatStageGreaterThan AI_BATTLER_ATTACKER_PARTNER, STAT_ACC, STAT_UP_2, ScoreMinus10

_27B2:
	IfHPPercentLessThan AI_BATTLER_ATTACKER_PARTNER, 51, _27C4
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER_PARTNER, 90, _27BD
	IfRandomLessThan 128, _27C6

_27BD:
	IfRandomLessThan 80, _27C6
	AddToMoveScore 2
	GoTo _27C6

_27C4:
	AddToMoveScore -1

_27C6:
	PopOrEnd

Partner_ScoreMinus30:
	AddToMoveScore -30
	PopOrEnd

AI_HP:
	IfTargetIsPartner Doubles_TargetPartner
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 70, HP_HighAttacker
	IfHPPercentGreaterThan AI_BATTLER_ATTACKER, 30, HP_MidAttacker
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_2847, HP_AttackerRoll
	GoTo HP_CheckDefender

HP_HighAttacker:
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_280B, HP_AttackerRoll
	GoTo HP_CheckDefender

HP_MidAttacker:
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_2818, HP_AttackerRoll
	GoTo HP_CheckDefender

HP_AttackerRoll:
	IfRandomLessThan 50, HP_CheckDefender
	AddToMoveScore -2

HP_CheckDefender:
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 70, HP_HighDefender
	IfHPPercentGreaterThan AI_BATTLER_DEFENDER, 30, HP_MidDefender
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_28A7, HP_DefenderRoll
	GoTo HP_End

HP_HighDefender:
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_287B, HP_DefenderRoll
	GoTo HP_End

HP_MidDefender:
	LoadCurrentMoveEffect
	IfLoadedInTable MoveEffects_287C, HP_DefenderRoll
	GoTo HP_End

HP_DefenderRoll:
	IfRandomLessThan 50, HP_End
	AddToMoveScore -2

HP_End:
	PopOrEnd

MoveEffects_280B:
	.word MOVE_EFFECT_HALVE_DEFENSE
	.word MOVE_EFFECT_RESTORE_HALF_HP
	.word MOVE_EFFECT_REST
	.word MOVE_EFFECT_KO_MON_THAT_DEFEATED_USER
	.word MOVE_EFFECT_INCREASE_POWER_WITH_LESS_HP
	.word MOVE_EFFECT_SURVIVE_WITH_1_HP
	.word MOVE_EFFECT_HEAL_HALF_MORE_IN_SUN
	.word MOVE_EFFECT_FAINT_AND_ATK_SP_ATK_DOWN_2
	.word MOVE_EFFECT_REMOVE_ALL_PP_ON_DEFEAT
	.word MOVE_EFFECT_HEAL_HALF_REMOVE_FLYING_TYPE
	.word MOVE_EFFECT_FAINT_AND_FULL_HEAL_NEXT_MON
	.word MOVE_EFFECT_FAINT_FULL_RESTORE_NEXT_MON
	.word -1

MoveEffects_2818:
	.word MOVE_EFFECT_HALVE_DEFENSE
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_SP_DEF_UP
	.word MOVE_EFFECT_ACC_UP
	.word MOVE_EFFECT_EVA_UP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_SPEED_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN
	.word MOVE_EFFECT_SP_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_BIDE
	.word MOVE_EFFECT_CONVERSION
	.word MOVE_EFFECT_SET_LIGHT_SCREEN
	.word MOVE_EFFECT_PREVENT_STAT_REDUCTION
	.word MOVE_EFFECT_CRIT_UP_2
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_DEF_UP_2
	.word MOVE_EFFECT_SPEED_UP_2
	.word MOVE_EFFECT_SP_ATK_UP_2
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_ACC_UP_2
	.word MOVE_EFFECT_EVA_UP_2
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_SP_ATK_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_EVA_DOWN_2
	.word MOVE_EFFECT_SP_DEF_DOWN_2
	.word MOVE_EFFECT_CONVERSION2
	.word MOVE_EFFECT_PREVENT_STATUS
	.word MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_DEF_SPD_UP
	.word MOVE_EFFECT_ATK_DEF_UP
	.word MOVE_EFFECT_SP_ATK_SP_DEF_UP
	.word MOVE_EFFECT_ATK_SPD_UP
	.word MOVE_EFFECT_PREVENT_CRITS
	.word MOVE_EFFECT_SWAP_ATK_SP_ATK_STAT_CHANGES
	.word MOVE_EFFECT_SWAP_DEF_SP_DEF_STAT_CHANGES
	.word MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER
	.word -1

MoveEffects_2847:
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_SP_DEF_UP
	.word MOVE_EFFECT_ACC_UP
	.word MOVE_EFFECT_EVA_UP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_SPEED_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN
	.word MOVE_EFFECT_SP_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_BIDE
	.word MOVE_EFFECT_CONVERSION
	.word MOVE_EFFECT_SET_LIGHT_SCREEN
	.word MOVE_EFFECT_PREVENT_STAT_REDUCTION
	.word MOVE_EFFECT_CRIT_UP_2
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_DEF_UP_2
	.word MOVE_EFFECT_SPEED_UP_2
	.word MOVE_EFFECT_SP_ATK_UP_2
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_ACC_UP_2
	.word MOVE_EFFECT_EVA_UP_2
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_SP_ATK_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_EVA_DOWN_2
	.word MOVE_EFFECT_SP_DEF_DOWN_2
	.word MOVE_EFFECT_RAISE_ATK_WHEN_HIT
	.word MOVE_EFFECT_CONVERSION2
	.word MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS
	.word MOVE_EFFECT_PREVENT_STATUS
	.word MOVE_EFFECT_MAX_ATK_LOSE_HALF_MAX_HP
	.word MOVE_EFFECT_COPY_STAT_CHANGES
	.word MOVE_EFFECT_MIRROR_COAT
	.word MOVE_EFFECT_DECREASE_POWER_WITH_LESS_USER_HP
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_DEF_SPD_UP
	.word MOVE_EFFECT_ATK_DEF_UP
	.word MOVE_EFFECT_SP_ATK_SP_DEF_UP
	.word MOVE_EFFECT_ATK_SPD_UP
	.word MOVE_EFFECT_HALVE_ELECTRIC_DAMAGE
	.word MOVE_EFFECT_HALVE_FIRE_DAMAGE
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_METAL_BURST
	.word MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER
	.word -1

MoveEffects_287B:
	.word -1

MoveEffects_287C:
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_SP_DEF_UP
	.word MOVE_EFFECT_ACC_UP
	.word MOVE_EFFECT_EVA_UP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_SPEED_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN
	.word MOVE_EFFECT_SP_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_PREVENT_STAT_REDUCTION
	.word MOVE_EFFECT_CRIT_UP_2
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_DEF_UP_2
	.word MOVE_EFFECT_SPEED_UP_2
	.word MOVE_EFFECT_SP_ATK_UP_2
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_ACC_UP_2
	.word MOVE_EFFECT_EVA_UP_2
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_SP_ATK_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_EVA_DOWN_2
	.word MOVE_EFFECT_SP_DEF_DOWN_2
	.word MOVE_EFFECT_STATUS_POISON
	.word MOVE_EFFECT_AVERAGE_HP
	.word MOVE_EFFECT_ALL_FAINT_3_TURNS
	.word MOVE_EFFECT_PREVENT_STATUS
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_DEF_SPD_UP
	.word MOVE_EFFECT_ATK_DEF_UP
	.word MOVE_EFFECT_SP_ATK_SP_DEF_UP
	.word MOVE_EFFECT_ATK_SPD_UP
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_INCREASE_POWER_WITH_MORE_HP
	.word MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER
	.word -1

MoveEffects_28A7:
	.word MOVE_EFFECT_STATUS_SLEEP
	.word MOVE_EFFECT_HALVE_DEFENSE
	.word MOVE_EFFECT_ATK_UP
	.word MOVE_EFFECT_DEF_UP
	.word MOVE_EFFECT_SPEED_UP
	.word MOVE_EFFECT_SP_ATK_UP
	.word MOVE_EFFECT_SP_DEF_UP
	.word MOVE_EFFECT_ACC_UP
	.word MOVE_EFFECT_EVA_UP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_SPEED_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN
	.word MOVE_EFFECT_SP_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_BIDE
	.word MOVE_EFFECT_CONVERSION
	.word MOVE_EFFECT_STATUS_BADLY_POISON
	.word MOVE_EFFECT_SET_LIGHT_SCREEN
	.word MOVE_EFFECT_ONE_HIT_KO
	.word MOVE_EFFECT_HALVE_HP
	.word MOVE_EFFECT_HALVE_HP
	.word MOVE_EFFECT_PREVENT_STAT_REDUCTION
	.word MOVE_EFFECT_CRIT_UP_2
	.word MOVE_EFFECT_STATUS_CONFUSE
	.word MOVE_EFFECT_ATK_UP_2
	.word MOVE_EFFECT_DEF_UP_2
	.word MOVE_EFFECT_SPEED_UP_2
	.word MOVE_EFFECT_SP_ATK_UP_2
	.word MOVE_EFFECT_SP_DEF_UP_2
	.word MOVE_EFFECT_ACC_UP_2
	.word MOVE_EFFECT_EVA_UP_2
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_SP_ATK_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_EVA_DOWN_2
	.word MOVE_EFFECT_SP_DEF_DOWN_2
	.word MOVE_EFFECT_STATUS_POISON
	.word MOVE_EFFECT_STATUS_PARALYZE
	.word MOVE_EFFECT_AVERAGE_HP
	.word MOVE_EFFECT_CONVERSION2
	.word MOVE_EFFECT_NEXT_ATTACK_ALWAYS_HITS
	.word MOVE_EFFECT_DECREASE_LAST_MOVE_PP
	.word MOVE_EFFECT_ALL_FAINT_3_TURNS
	.word MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION
	.word MOVE_EFFECT_DOUBLE_POWER_EACH_TURN
	.word MOVE_EFFECT_INFATUATE
	.word MOVE_EFFECT_PREVENT_STATUS
	.word MOVE_EFFECT_COPY_STAT_CHANGES
	.word MOVE_EFFECT_MIRROR_COAT
	.word MOVE_EFFECT_STATUS_BURN
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_DEF_SPD_UP
	.word MOVE_EFFECT_ATK_DEF_UP
	.word MOVE_EFFECT_SP_ATK_SP_DEF_UP
	.word MOVE_EFFECT_ATK_SPD_UP
	.word MOVE_EFFECT_RANDOM_STAT_UP_2
	.word MOVE_EFFECT_INCREASE_POWER_WITH_MORE_HP
	.word MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER
	.word -1

AI_Weather:
	IfTargetIsPartner AI_End
	LoadTurnCount
	IfLoadedNotEqualTo 0, Weather_End
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_SUN, Weather_CheckSun
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_RAIN, Weather_CheckRain
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_SANDSTORM, Weather_CheckSandstorm
	IfCurrentMoveEffectEqualTo MOVE_EFFECT_WEATHER_HAIL, Weather_CheckHail
	; Other effects also fall through to the sun check.

Weather_CheckSun:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SUNNY, Weather_End
	GoTo Weather_CheckFirstTurn

Weather_CheckRain:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_RAINING, Weather_End
	GoTo Weather_CheckFirstTurn

Weather_CheckSandstorm:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_SANDSTORM, Weather_End
	GoTo Weather_CheckFirstTurn

Weather_CheckHail:
	LoadCurrentWeather
	IfLoadedEqualTo AI_WEATHER_HAILING, Weather_End
	GoTo Weather_CheckFirstTurn

Weather_CheckFirstTurn:
	LoadIsFirstTurnInBattle AI_BATTLER_ATTACKER
	IfLoadedEqualTo FALSE, Weather_End
	AddToMoveScore 5

Weather_End:
	PopOrEnd

AI_Bit10:
	IfTargetIsPartner AI_End
	LoadCurrentMoveEffect
	IfLoadedNotInTable MoveEffects_2924, Bit10_End
	IfRandomLessThan 128, Bit10_End
	AddToMoveScore 2

Bit10_End:
	PopOrEnd

MoveEffects_2924:
	.word MOVE_EFFECT_STATUS_SLEEP
	.word MOVE_EFFECT_ATK_DOWN
	.word MOVE_EFFECT_DEF_DOWN
	.word MOVE_EFFECT_ACC_DOWN
	.word MOVE_EFFECT_EVA_DOWN
	.word MOVE_EFFECT_STATUS_CONFUSE
	.word MOVE_EFFECT_ATK_DOWN_2
	.word MOVE_EFFECT_DEF_DOWN_2
	.word MOVE_EFFECT_SPEED_DOWN_2
	.word MOVE_EFFECT_ACC_DOWN_2
	.word MOVE_EFFECT_STATUS_POISON
	.word MOVE_EFFECT_STATUS_PARALYZE
	.word MOVE_EFFECT_STATUS_LEECH_SEED
	.word MOVE_EFFECT_ENCORE
	.word MOVE_EFFECT_DECREASE_LAST_MOVE_PP
	.word MOVE_EFFECT_SET_SPIKES
	.word MOVE_EFFECT_ATK_UP_2_STATUS_CONFUSION
	.word MOVE_EFFECT_INFATUATE
	.word MOVE_EFFECT_TORMENT
	.word MOVE_EFFECT_SP_ATK_UP_CAUSE_CONFUSION
	.word MOVE_EFFECT_STATUS_BURN
	.word MOVE_EFFECT_NATURE_POWER
	.word MOVE_EFFECT_STATUS_SLEEP_NEXT_TURN
	.word MOVE_EFFECT_REMOVE_HELD_ITEM
	.word MOVE_EFFECT_MAKE_SHARED_MOVES_UNUSEABL
	.word MOVE_EFFECT_SECRET_POWER
	.word MOVE_EFFECT_CONFUSE_ALL
	.word MOVE_EFFECT_ATK_DEF_DOWN
	.word MOVE_EFFECT_CAMOUFLAGE
	.word MOVE_EFFECT_PREVENT_ITEM_USE
	.word MOVE_EFFECT_TRANSFER_STATUS
	.word MOVE_EFFECT_TOXIC_SPIKES
	.word MOVE_EFFECT_REMOVE_HAZARDS_SCREENS_EVA_DOWN
	.word MOVE_EFFECT_SP_ATK_DOWN_2_OPPOSITE_GENDER
	.word -1

AI_RoamingPokemon:
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_BIND, RoamingPokemon_End
	IfStatus2 AI_BATTLER_ATTACKER, STATUS2_MEAN_LOOK, RoamingPokemon_End
	LoadAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_SHADOW_TAG, RoamingPokemon_End
	LoadAbility AI_BATTLER_ATTACKER
	IfLoadedEqualTo ABILITY_LEVITATE, RoamingPokemon_Escape
	LoadAbility AI_BATTLER_DEFENDER
	IfLoadedEqualTo ABILITY_ARENA_TRAP, RoamingPokemon_End

RoamingPokemon_Escape:
	Escape

RoamingPokemon_End:
	PopOrEnd

AI_Bit30:
	Dummy3E
	; Dummy3E leaves the script cursor unchanged.
	.word 0x00000001, 0x0000003F, 0x0000003D

AI_Bit31:
	IfHPPercentEqualTo AI_BATTLER_DEFENDER, 20, Bit31_Escape
	IfHPPercentLessThan AI_BATTLER_DEFENDER, 20, Bit31_Escape
	PopOrEnd

Bit31_Escape:
	Escape

AI_End:
	PopOrEnd
	.size gTrainerAITable, .-gTrainerAITable
