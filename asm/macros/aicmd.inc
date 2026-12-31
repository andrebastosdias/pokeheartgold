#pragma once

#include "constants/abilities.h"
#include "constants/battle.h"
#include "constants/battle/trainer_ai.h"
#include "constants/items.h"
#include "constants/move_effects.h"
#include "constants/moves.h"
#include "constants/pokemon.h"

	.equ FALSE, 0
	.equ TRUE, 1

; Entry offsets count words from the start of the script.
	.macro AIEntry target
	.word (\target - gTrainerAITable) / 4
	.endm

; Branch and table offsets count words from the end of the command.
	.macro IfRandomLessThan value, target
	.word 0
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro AddToMoveScore value
	.word 4
	.word \value
	.endm

	.macro IfHPPercentLessThan battler, targetPercent, target
	.word 5
	.word \battler
	.word \targetPercent
	.word (\target - . - 4) / 4
	.endm

	.macro IfHPPercentGreaterThan battler, targetPercent, target
	.word 6
	.word \battler
	.word \targetPercent
	.word (\target - . - 4) / 4
	.endm

	.macro IfHPPercentEqualTo battler, targetPercent, target
	.word 7
	.word \battler
	.word \targetPercent
	.word (\target - . - 4) / 4
	.endm

	.macro IfHPPercentNotEqualTo battler, targetPercent, target
	.word 8
	.word \battler
	.word \targetPercent
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatus battler, mask, target
	.word 9
	.word \battler
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfNotStatus battler, mask, target
	.word 10
	.word \battler
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatus2 battler, mask, target
	.word 11
	.word \battler
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfNotStatus2 battler, mask, target
	.word 12
	.word \battler
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveEffect battler, flag, target
	.word 13
	.word \battler
	.word \flag
	.word (\target - . - 4) / 4
	.endm

	.macro IfNotMoveEffect battler, flag, target
	.word 14
	.word \battler
	.word \flag
	.word (\target - . - 4) / 4
	.endm

	.macro IfSideCondition battler, flag, target
	.word 15
	.word \battler
	.word \flag
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedLessThan value, target
	.word 17
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedGreaterThan value, target
	.word 18
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedEqualTo value, target
	.word 19
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedNotEqualTo value, target
	.word 20
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedMask mask, target
	.word 21
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedNotMask mask, target
	.word 22
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveEqualTo value, target
	.word 23
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedInTable table, target
	.word 25
	.word (\table - . - 8) / 4
	.word (\target - . - 4) / 4
	.endm

	.macro IfLoadedNotInTable table, target
	.word 26
	.word (\table - . - 8) / 4
	.word (\target - . - 4) / 4
	.endm

	.macro IfAttackerHasNoDamagingMoves target
	.word 28
	.word (\target - . - 4) / 4
	.endm

	.macro LoadTurnCount
	.word 29
	.endm

	.macro LoadTypeFrom source
	.word 30
	.word \source
	.endm

	.macro FlagMoveDamageScore varyDamage
	.word 32
	.word \varyDamage
	.endm

	.macro LoadBattlerPreviousMove battler
	.word 33
	.word \battler
	.endm

	.macro IfTempEqualTo value, target
	.word 34
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfSpeedCompareEqualTo value, target
	.word 36
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro CountAlivePartyBattlers battler
	.word 38
	.word \battler
	.endm

	.macro LoadCurrentMoveEffect
	.word 40
	.endm

	.macro LoadBattlerAbility battler
	.word 41
	.word \battler
	.endm

	.macro IfMoveEffectivenessEquals expected, target
	.word 43
	.word \expected
	.word (\target - . - 4) / 4
	.endm

	.macro IfPartyMemberStatus battler, statusMask, target
	.word 44
	.word \battler
	.word \statusMask
	.word (\target - . - 4) / 4
	.endm

	.macro LoadCurrentWeather
	.word 46
	.endm

	.macro IfCurrentMoveEffectEqualTo expected, target
	.word 47
	.word \expected
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatStageLessThan battler, stat, value, target
	.word 49
	.word \battler
	.word \stat
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatStageGreaterThan battler, stat, value, target
	.word 50
	.word \battler
	.word \stat
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatStageEqualTo battler, stat, value, target
	.word 51
	.word \battler
	.word \stat
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfStatStageNotEqualTo battler, stat, value, target
	.word 52
	.word \battler
	.word \stat
	.word \value
	.word (\target - . - 4) / 4
	.endm

	.macro IfCurrentMoveKOs useDamageRoll, target
	.word 53
	.word \useDamageRoll
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveKnown battler, move, target
	.word 55
	.word \battler
	.word \move
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveNotKnown battler, move, target
	.word 56
	.word \battler
	.word \move
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveEffectKnown battler, effect, target
	.word 57
	.word \battler
	.word \effect
	.word (\target - . - 4) / 4
	.endm

	.macro IfMoveEffectNotKnown battler, effect, target
	.word 58
	.word \battler
	.word \effect
	.word (\target - . - 4) / 4
	.endm

	.macro IfBattlerUnderEffect battler, check, target
	.word 59
	.word \battler
	.word \check
	.word (\target - . - 4) / 4
	.endm

	.macro Escape
	.word 61
	.endm

	.macro Dummy3E
	.word 62
	.endm

	.macro LoadHeldItem battler
	.word 64
	.word \battler
	.endm

	.macro LoadHeldItemEffect battler
	.word 65
	.word \battler
	.endm

	.macro LoadGender battler
	.word 66
	.word \battler
	.endm

	.macro LoadIsFirstTurnInBattle battler
	.word 67
	.word \battler
	.endm

	.macro LoadStockpileCount battler
	.word 68
	.word \battler
	.endm

	.macro LoadBattleType
	.word 69
	.endm

	.macro LoadRecycleItem battler
	.word 70
	.word \battler
	.endm

	.macro LoadPowerOfLoadedMove
	.word 72
	.endm

	.macro LoadEffectOfLoadedMove
	.word 73
	.endm

	.macro LoadProtectSuccessChain battler
	.word 74
	.word \battler
	.endm

	.macro GoTo target
	.word 76
	.word (\target - . - 4) / 4
	.endm

	.macro PopOrEnd
	.word 77
	.endm

	.macro IfLevel comparison, target
	.word 78
	.word \comparison
	.word (\target - . - 4) / 4
	.endm

	.macro IfTargetIsNotTaunted target
	.word 80
	.word (\target - . - 4) / 4
	.endm

	.macro IfTargetIsPartner target
	.word 81
	.word (\target - . - 4) / 4
	.endm

	.macro FlagBattlerIsType battler, type
	.word 82
	.word \battler
	.word \type
	.endm

	.macro CheckBattlerAbility battler, expected
	.word 83
	.word \battler
	.word \expected
	.endm

	.macro IfActivatedFlashFire battler, target
	.word 84
	.word \battler
	.word (\target - . - 4) / 4
	.endm

	.macro IfHeldItemEqualTo battler, expected, target
	.word 85
	.word \battler
	.word \expected
	.word (\target - . - 4) / 4
	.endm

	.macro IfFieldConditionActive mask, target
	.word 86
	.word \mask
	.word (\target - . - 4) / 4
	.endm

	.macro LoadSpikesLayers battler, sideCondition
	.word 87
	.word \battler
	.word \sideCondition
	.endm

	.macro IfAnyPartyMemberMissingHP battler, target
	.word 88
	.word \battler
	.word (\target - . - 4) / 4
	.endm

	.macro IfAnyPartyMemberMissingPP battler, target
	.word 89
	.word \battler
	.word (\target - . - 4) / 4
	.endm

	.macro LoadFlingPower battler
	.word 90
	.word \battler
	.endm

	.macro LoadCurrentMovePP
	.word 91
	.endm

	.macro IfCanUseLastResort battler, target
	.word 92
	.word \battler
	.word (\target - . - 4) / 4
	.endm

	.macro LoadDefenderLastUsedMoveCategory
	.word 94
	.endm

	.macro LoadBattlerSpeedOrderPosition battler
	.word 95
	.word \battler
	.endm

	.macro LoadBattlerTurnCount battler
	.word 96
	.word \battler
	.endm

	.macro IfPartyMemberDealsMoreDamage varyDamage, target
	.word 97
	.word \varyDamage
	.word (\target - . - 4) / 4
	.endm

	.macro IfHasSuperEffectiveMove target
	.word 98
	.word (\target - . - 4) / 4
	.endm

	.macro IfBattlerDealsMoreDamage battler, varyDamage, target
	.word 99
	.word \battler
	.word \varyDamage
	.word (\target - . - 4) / 4
	.endm

	.macro SumPositiveStatStages battler
	.word 100
	.word \battler
	.endm

	.macro DiffStatStages battler, stat
	.word 101
	.word \battler
	.word \stat
	.endm

	.macro CheckIfHighestDamageWithPartner varyDamage
	.word 105
	.word \varyDamage
	.endm

	.macro IfBattlerFainted battler, target
	.word 106
	.word \battler
	.word (\target - . - 4) / 4
	.endm

	.macro LoadAbility battler
	.word 108
	.word \battler
	.endm
