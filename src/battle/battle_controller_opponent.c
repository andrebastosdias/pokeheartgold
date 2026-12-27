#include "battle/battle_controller_opponent.h"

#include "constants/message_tags.h"

#include "battle/battle_system.h"
#include "msgdata/msg/msg_0197.h"

// Ordinary Link battles count all runners by side, including simultaneous escapes.
void ov12_022619E4(BattleSystem *battleSystem, OpponentData *opponentData, EscapeMsgMessage *escape, BattleMessage *msg) {
    int i;
    int player = 0;
    int enemy = 0;

    for (i = 0; i < BattleSystem_GetMaxBattlers(battleSystem); i++) {
        if (escape->escaperBitmask & MaskOfFlagNo(i)) {
            if (BattleSystem_GetBattlerSide(battleSystem, i)) {
                enemy++;
            } else {
                player++;
            }
        }
    }

    if (player && enemy) {
        msg->id = msg_0197_00781;
        msg->tag = TAG_NONE;
        BattleSystem_SetBattleOutcomeFlags(battleSystem, BATTLE_RESULT_TRY_FLEE | BATTLE_RESULT_TRY_FLEE_WAIT | BATTLE_RESULT_DRAW);
    } else if (player) {
        msg->id = msg_0197_00781;
        msg->tag = TAG_NONE;
        BattleSystem_SetBattleOutcomeFlags(battleSystem, BATTLE_RESULT_TRY_FLEE | BATTLE_RESULT_TRY_FLEE_WAIT | BATTLE_RESULT_LOSE);
    } else {
        if (BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_MULTI) {
            msg->id = msg_0197_00792;
            msg->tag = TAG_TRNAME_TRNAME;
            msg->param[0] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_ENEMY_SIDE_SLOT_1);
            msg->param[1] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_ENEMY_SIDE_SLOT_2);
        } else if (BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_DOUBLES) {
            msg->id = msg_0197_00791;
            msg->tag = TAG_TRNAME;
            msg->param[0] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_ENEMY_SIDE_SLOT_1);
        } else {
            msg->id = msg_0197_00791;
            msg->tag = TAG_TRNAME;
            msg->param[0] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_SOLO_ENEMY);
        }
        BattleSystem_SetBattleOutcomeFlags(battleSystem, BATTLE_RESULT_TRY_FLEE | BATTLE_RESULT_TRY_FLEE_WAIT | BATTLE_RESULT_WIN);
    }
}

// Frontier battles, including Link Frontier, use the separate forfeit command.
void ov12_02261AD4(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg) {
    msg->id = msg_0197_00956;
    msg->tag = TAG_TRNAME;

    if (BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_LINK) {
        if (ov12_0223BFCC(battleSystem, ov12_0223BFC0(battleSystem))) {
            msg->param[0] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_PLAYER_SIDE_SLOT_2);
        } else {
            msg->param[0] = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_PLAYER_SIDE_SLOT_1);
        }
    } else {
        msg->param[0] = opponentData->battlerId;
    }

    BattleSystem_SetBattleOutcomeFlags(battleSystem, BATTLE_RESULT_TRY_FLEE | BATTLE_RESULT_TRY_FLEE_WAIT | BATTLE_RESULT_LOSE);
}
