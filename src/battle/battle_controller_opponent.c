#include "battle/battle_controller_opponent.h"

#include "constants/message_tags.h"

#include "battle/battle_system.h"
#include "msgdata/msg/msg_0197.h"

void ov12_02261928(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg) {
    u32 battleType = BattleSystem_GetBattleType(battleSystem);
    int result = BattleSystem_GetBattleOutcomeFlags(battleSystem);
    int enemy1, enemy2;

    if (battleType & BATTLE_TYPE_DOUBLES) {
        enemy1 = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_ENEMY_SIDE_SLOT_1);
        enemy2 = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_ENEMY_SIDE_SLOT_2);
    } else {
        enemy1 = enemy2 = BattleSystem_GetBattlerFromBattlerType(battleSystem, BATTLER_TYPE_SOLO_ENEMY);
    }

    switch (result) {
    case BATTLE_RESULT_WIN:
        if (battleType & BATTLE_TYPE_MULTI) {
            msg->id = msg_0197_00786;
            msg->tag = TAG_TRNAME_TRNAME;
            msg->param[0] = enemy1;
            msg->param[1] = enemy2;
        } else {
            msg->id = msg_0197_00785;
            msg->tag = TAG_TRNAME;
            msg->param[0] = enemy1;
        }
        break;
    case BATTLE_RESULT_LOSE:
        if (battleType & BATTLE_TYPE_MULTI) {
            msg->id = msg_0197_00788;
            msg->tag = TAG_TRNAME_TRNAME;
            msg->param[0] = enemy1;
            msg->param[1] = enemy2;
        } else {
            msg->id = msg_0197_00787;
            msg->tag = TAG_TRNAME;
            msg->param[0] = enemy1;
        }
        break;
    case BATTLE_RESULT_DRAW:
        if (battleType & BATTLE_TYPE_MULTI) {
            msg->id = msg_0197_00790;
            msg->tag = TAG_TRNAME_TRNAME;
            msg->param[0] = enemy1;
            msg->param[1] = enemy2;
        } else {
            msg->id = msg_0197_00789;
            msg->tag = TAG_TRNAME;
            msg->param[0] = enemy1;
        }
        break;
    }
}

// If both sides flee on the same turn, the battle ends in a draw
void ov12_022619E4(BattleSystem *battleSystem, OpponentData *opponentData, EscapeMsgMessage *escape, BattleMessage *msg) {
    int player = 0;
    int enemy = 0;

    for (int i = 0; i < BattleSystem_GetMaxBattlers(battleSystem); i++) {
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

// Link Frontier uses the Frontier forfeit message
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
