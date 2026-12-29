#include "battle/battle_controller.h"
#include "battle/battle_display.h"

#include "unk_02005D10.h"

void ov12_0225ABB8(BattleSystem *battleSystem, OpponentData *opponentData, PlaySoundMessage *message) {
    int pan = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY ? 117 : -117;
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
    sub_0200602C(message->sdatID, pan);
}
