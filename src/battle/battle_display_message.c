#include "constants/message_tags.h"

#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225A85C(BattleSystem *battleSystem, OpponentData *opponentData, AttackMsgMessage *message) {
    BattleMessage msg;
    MsgData *messages = ov12_0223A934(battleSystem);
    BattleMessageTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageTask));
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    msg.id = message->move * 3;
    msg.tag = TAG_NICKNAME;
    msg.param[0] = opponentData->battlerId | (message->partySlot << 8);
    data->printer = BattleSystem_PrintBattleMessage(battleSystem, messages, &msg, BattleSystem_GetTextFrameDelay(battleSystem));
    SysTask_CreateOnMainQueue(ov12_022605D0, data, 0);
}

void ov12_0225A8C4(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg) {
    MsgData *messages = BattleSystem_GetMessageLoader(battleSystem);
    BattleMessageTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageTask));
    data->battleSystem = battleSystem;
    data->command = opponentData->unk94[0];
    data->battler = opponentData->battlerId;
    data->printer = BattleSystem_PrintBattleMessage(battleSystem, messages, msg, BattleSystem_GetTextFrameDelay(battleSystem));
    SysTask_CreateOnMainQueue(ov12_022605D0, data, 0);
}
