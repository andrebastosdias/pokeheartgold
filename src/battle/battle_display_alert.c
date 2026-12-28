#include "battle/battle_controller.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225AED8(BattleSystem *battleSystem, OpponentData *opponentData, AlertMsgMessage *message) {
    if (opponentData->controllerType == BATTLER_CONTROLLER_LOCAL) {
        MsgData *messages = BattleSystem_GetMessageLoader(battleSystem);
        BattleAlertTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleAlertTask));
        data->battleSystem = battleSystem;
        data->command = message->command;
        data->battler = opponentData->battlerId;
        data->state = 0;
        data->printer = BattleSystem_PrintBattleMessage(battleSystem, messages, &message->msg, BattleSystem_GetTextFrameDelay(battleSystem));
        SysTask_CreateOnMainQueue(ov12_02260614, data, 0);
    } else if (opponentData->controllerType == BATTLER_CONTROLLER_AI) {
        BattleController_EmitAlertMessageAck(battleSystem, opponentData->battlerId);
        BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
    } else {
        if (!(BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_LINK)) {
            BattleController_EmitAlertMessageAck(battleSystem, opponentData->battlerId);
        }
        BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
    }
}
