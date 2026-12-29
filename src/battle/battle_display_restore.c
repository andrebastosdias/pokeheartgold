#include "battle/battle_controller.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225B200(BattleSystem *battleSystem, OpponentData *opponentData, MoveAnimation *move) {
    BattleSpriteData data;
    ov12_02261CA8(battleSystem, move, &data, opponentData->battlerId);
    ov07_0223494C(&data, HEAP_ID_BATTLE);
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, move->command);
}
