#include "battle/battle_controller_opponent.h"

#include "battle/battle_system.h"

// Each group lists handlers for command, move, target, item, party and yes/no input.
void ov12_0225DAD4(SysTask *task, void *data);
void ov12_0225E250(SysTask *task, void *data);
void ov12_0225E568(SysTask *task, void *data);
void ov12_0225E830(SysTask *task, void *data);
void ov12_0225F4E0(SysTask *task, void *data);
void ov12_0225FA44(SysTask *task, void *data);

void ov12_0225E104(SysTask *task, void *data);
void ov12_0225E404(SysTask *task, void *data);
void ov12_0225E6FC(SysTask *task, void *data);
void ov12_0225F3A4(SysTask *task, void *data);
void ov12_0225F8AC(SysTask *task, void *data);
void ov12_0225FC80(SysTask *task, void *data);

void ov12_0225E134(SysTask *task, void *data);
void ov12_0225E4CC(SysTask *task, void *data);
void ov12_0225E740(SysTask *task, void *data);
void ov12_0225F3FC(SysTask *task, void *data);
void ov12_0225F960(SysTask *task, void *data);
void ov12_0225FCA0(SysTask *task, void *data);

void ov12_0225E1FC(SysTask *task, void *data);
void ov12_0225E4EC(SysTask *task, void *data);
void ov12_0225E760(SysTask *task, void *data);
void ov12_0225F434(SysTask *task, void *data);
void ov12_0225F980(SysTask *task, void *data);
void ov12_0225FCC0(SysTask *task, void *data);

void ov12_0225E1D4(SysTask *task, void *data);
void ov12_0225E154(SysTask *task, void *data);

static inline void SetLocalController(OpponentData *opponentData) {
    opponentData->selectCommand = ov12_0225DAD4;
    opponentData->selectMove = ov12_0225E250;
    opponentData->selectTarget = ov12_0225E568;
    opponentData->selectItem = ov12_0225E830;
    opponentData->selectPartyMon = ov12_0225F4E0;
    opponentData->selectYesNo = ov12_0225FA44;
    opponentData->controllerType = BATTLER_CONTROLLER_LOCAL;
}

static inline void SetAIController(OpponentData *opponentData) {
    opponentData->selectCommand = ov12_0225E104;
    opponentData->selectMove = ov12_0225E404;
    opponentData->selectTarget = ov12_0225E6FC;
    opponentData->selectItem = ov12_0225F3A4;
    opponentData->selectPartyMon = ov12_0225F8AC;
    opponentData->selectYesNo = ov12_0225FC80;
    opponentData->controllerType = BATTLER_CONTROLLER_AI;
}

static inline void SetRemoteController(OpponentData *opponentData) {
    opponentData->selectCommand = ov12_0225E134;
    opponentData->selectMove = ov12_0225E4CC;
    opponentData->selectTarget = ov12_0225E740;
    opponentData->selectItem = ov12_0225F3FC;
    opponentData->selectPartyMon = ov12_0225F960;
    opponentData->selectYesNo = ov12_0225FCA0;
    opponentData->controllerType = BATTLER_CONTROLLER_REMOTE;
}

// Playback supplies recorded choices through the local controller.
static inline void SetPlaybackController(OpponentData *opponentData) {
    opponentData->selectCommand = ov12_0225E1FC;
    opponentData->selectMove = ov12_0225E4EC;
    opponentData->selectTarget = ov12_0225E760;
    opponentData->selectItem = ov12_0225F434;
    opponentData->selectPartyMon = ov12_0225F980;
    opponentData->selectYesNo = ov12_0225FCC0;
    opponentData->controllerType = BATTLER_CONTROLLER_LOCAL;
}

static inline void SetSpecialController(OpponentData *opponentData, SysTaskFunc command, SysTaskFunc yesNo, int type) {
    opponentData->selectCommand = command;
    opponentData->selectMove = NULL;
    opponentData->selectTarget = NULL;
    opponentData->selectItem = NULL;
    opponentData->selectPartyMon = NULL;
    opponentData->selectYesNo = yesNo;
    opponentData->controllerType = type;
}

void ov12_02260EA4(BattleSystem *battleSystem, OpponentData *opponentData) {
    u32 battleType = BattleSystem_GetBattleType(battleSystem);
    u32 battleSpecial = BattleSystem_GetBattleSpecial(battleSystem);

    if (battleType & BATTLE_TYPE_AI) {
        if (opponentData->battlerId != BATTLER_PLAYER) {
            SetAIController(opponentData);
        } else if (battleSpecial & BATTLE_SPECIAL_RECORDING) {
            SetPlaybackController(opponentData);
        } else {
            SetLocalController(opponentData);
        }
    } else if ((battleType & (BATTLE_TYPE_FRONTIER | BATTLE_TYPE_MULTI)) == (BATTLE_TYPE_FRONTIER | BATTLE_TYPE_MULTI)) {
        // In Link Frontier the controller runs both opponents. The players occupy IDs 0 and 2.
        if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
            if (BattleSystem_IsInitialized(battleSystem)) {
                SetAIController(opponentData);
            } else {
                SetRemoteController(opponentData);
            }
        } else if (battleSpecial & BATTLE_SPECIAL_RECORDING) {
            SetPlaybackController(opponentData);
        } else if (opponentData->battlerType != BattleSystem_GetBattlerType(battleSystem, ov12_0223BFC0(battleSystem) * 2)) {
            SetRemoteController(opponentData);
        } else {
            SetLocalController(opponentData);
        }
    } else if (battleType & BATTLE_TYPE_MULTI) {
        // Each peer controls only its own battler, even on the same side.
        if (battleSpecial & BATTLE_SPECIAL_RECORDING) {
            SetPlaybackController(opponentData);
        } else if (opponentData->battlerType != BattleSystem_GetBattlerType(battleSystem, ov12_0223BFC0(battleSystem))) {
            SetRemoteController(opponentData);
        } else {
            SetLocalController(opponentData);
        }
    } else if (battleType & BATTLE_TYPE_LINK) {
        if (battleSpecial & BATTLE_SPECIAL_RECORDING) {
            SetPlaybackController(opponentData);
        } else if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
            SetRemoteController(opponentData);
        } else {
            SetLocalController(opponentData);
        }
    } else if (battleType & BATTLE_TYPE_PAL_PARK) {
        if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
            SetSpecialController(opponentData, ov12_0225E1D4, NULL, BATTLER_CONTROLLER_AI);
        } else {
            SetSpecialController(opponentData, ov12_0225DAD4, NULL, BATTLER_CONTROLLER_LOCAL);
        }
    } else if (battleType & BATTLE_TYPE_SAFARI) {
        if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
            SetSpecialController(opponentData, ov12_0225E154, NULL, BATTLER_CONTROLLER_AI);
        } else {
            SetSpecialController(opponentData, ov12_0225DAD4, ov12_0225FA44, BATTLER_CONTROLLER_LOCAL);
        }
    } else {
        if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
            SetAIController(opponentData);
        } else if (battleSpecial & BATTLE_SPECIAL_RECORDING) {
            SetPlaybackController(opponentData);
        } else {
            SetLocalController(opponentData);
        }
    }
}

u8 ov12_02261258(OpponentData *opponentData) {
    return opponentData->battlerType;
}

u32 ov12_02261264(OpponentData *opponentData) {
    return opponentData->controllerType;
}
