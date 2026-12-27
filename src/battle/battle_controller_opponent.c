#include "battle/battle_controller_opponent.h"

#include "constants/message_tags.h"

#include "battle/battle_system.h"
#include "msgdata/msg/msg_0197.h"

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
