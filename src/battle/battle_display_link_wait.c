#include "constants/message_tags.h"

#include "battle/battle_controller.h"
#include "battle/battle_display.h"
#include "msgdata/msg/msg_0197.h"

#include "render_window.h"

void ov12_0225B1A8(BattleSystem *battleSystem, OpponentData *opponentData) {
    if (opponentData->controllerType == BATTLER_CONTROLLER_LOCAL) {
        MsgData *messages = BattleSystem_GetMessageLoader(battleSystem);
        BattleMessage msg;
        msg.id = msg_0197_00923;
        msg.tag = TAG_NONE;
        BattleSystem_PrintBattleMessage(battleSystem, messages, &msg, TEXT_SPEED_INSTANT);
        ov12_0223BB80(battleSystem, WaitingIcon_New(BattleSystem_GetWindow(battleSystem, 0), 1));
    }

    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, BATTLE_COMMAND_PRINT_LINK_WAIT_MESSAGE);
}
