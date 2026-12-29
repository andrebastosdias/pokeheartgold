#include "battle/battle_controller.h"
#include "battle/battle_display.h"
#include "battle/battle_hp_bar.h"

void ov12_0225ACB0(BattleSystem *battleSystem, OpponentData *opponentData, SetStatusIconMessage *message) {
    GF_ASSERT(opponentData->hpBar.boxObj != NULL);
    opponentData->hpBar.status = message->status;
    ov12_0226498C(&opponentData->hpBar, opponentData->hpBar.hp, 0x100);
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
}
