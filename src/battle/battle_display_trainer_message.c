#include "battle/battle_controller_opponent.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225ACE8(BattleSystem *battleSystem, OpponentData *opponentData, TrainerMsgMessage *message) {
    int trainer = BattleSystem_GetTrainerIndex(battleSystem, opponentData->battlerId);
    BattleMessageTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageTask));
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->printer = BattleSystem_PrintTrainerMessage(battleSystem, trainer, opponentData->battlerId, message->msg, BattleSystem_GetTextFrameDelay(battleSystem));
    SysTask_CreateOnMainQueue(ov12_022605D0, data, 0);
}

static inline void PrintMonMessage(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg, const u8 *command) {
    MsgData *messages = BattleSystem_GetMessageLoader(battleSystem);
    BattleMessageTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageTask));
    data->battleSystem = battleSystem;
    data->command = *command;
    data->battler = opponentData->battlerId;
    data->printer = BattleSystem_PrintBattleMessage(battleSystem, messages, msg, BattleSystem_GetTextFrameDelay(battleSystem));
    SysTask_CreateOnMainQueue(ov12_022605D0, data, 0);
}

void ov12_0225AD44(BattleSystem *battleSystem, OpponentData *opponentData, ReturnMsgMessage *message) {
    BattleMessage msg;
    ov12_02261390(battleSystem, opponentData, message, &msg);
    PrintMonMessage(battleSystem, opponentData, &msg, &message->command);
}

void ov12_0225AD9C(BattleSystem *battleSystem, OpponentData *opponentData, SendOutMsgMessage *message) {
    BattleMessage msg;
    ov12_02261464(battleSystem, opponentData, message, &msg);
    PrintMonMessage(battleSystem, opponentData, &msg, &message->command);
}

void ov12_0225ADF4(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleMessage msg;
    ov12_02261544(battleSystem, opponentData, &msg);
    const u8 command = BATTLE_COMMAND_PRINT_ENCOUNTER_MESSAGE;
    PrintMonMessage(battleSystem, opponentData, &msg, &command);
}

void ov12_0225AE48(BattleSystem *battleSystem, OpponentData *opponentData, LeadMonMsgMessage *message) {
    BattleMessage msg;
    ov12_022615F0(battleSystem, opponentData, message, &msg);
    PrintMonMessage(battleSystem, opponentData, &msg, &message->command);
}
