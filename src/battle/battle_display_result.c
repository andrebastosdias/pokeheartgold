#include "battle/battle_controller_opponent.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

static inline void PrintResultMessage(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg, int command) {
    MsgData *messages = BattleSystem_GetMessageLoader(battleSystem);
    BattleMessageTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageTask));
    data->battleSystem = battleSystem;
    data->command = command;
    data->battler = opponentData->battlerId;
    data->printer = BattleSystem_PrintBattleMessage(battleSystem, messages, msg, BattleSystem_GetTextFrameDelay(battleSystem));
    SysTask_CreateOnMainQueue(ov12_022605D0, data, 0);
}

void ov12_0225B2A4(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleMessage msg;
    ov12_02261928(battleSystem, opponentData, &msg);
    PrintResultMessage(battleSystem, opponentData, &msg, BATTLE_COMMAND_PRINT_RESULT_MESSAGE);
}

void ov12_0225B2F8(BattleSystem *battleSystem, OpponentData *opponentData, EscapeMsgMessage *escape) {
    BattleMessage msg;
    ov12_022619E4(battleSystem, opponentData, escape, &msg);
    PrintResultMessage(battleSystem, opponentData, &msg, BATTLE_COMMAND_PRINT_ESCAPE_MESSAGE);
}

void ov12_0225B34C(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleMessage msg;
    ov12_02261AD4(battleSystem, opponentData, &msg);
    PrintResultMessage(battleSystem, opponentData, &msg, BATTLE_COMMAND_PRINT_FORFEIT_MESSAGE);
}
