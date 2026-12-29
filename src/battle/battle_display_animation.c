#include "constants/battle_subscript.h"

#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225A914(BattleSystem *battleSystem, OpponentData *opponentData, MoveAnimation *move) {
    BattleMoveAnimationTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMoveAnimationTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    data->command = opponentData->unk94[0];
    data->battler = opponentData->battlerId;
    data->animation = ov12_0223A8DC(battleSystem);
    data->move = *move;
    data->pokepic = opponentData->pokepic;
    if (move->animMode == 1 && move->secondaryAnimID == BATTLE_ANIMATION_SUBSTITUTE_IN) {
        opponentData->substituteShown = TRUE;
    }
    if (move->animMode == 1 && move->secondaryAnimID == BATTLE_ANIMATION_SUBSTITUTE_OUT) {
        opponentData->substituteShown = FALSE;
    }
    ov12_02261D30(&data->disableHpBars, &data->maskG3Updates, move->animMode, move->secondaryAnimID, move->move);
    SysTask_CreateOnMainQueue(ov12_0225FD14, data, 0);
}

void ov12_0225A9B0(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleFlickerTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleFlickerTask));
    data->count = 0;
    data->battleSystem = battleSystem;
    data->pokepic = opponentData->pokepic;
    data->battler = opponentData->battlerId;
    data->delay = 0;
    SysTask_CreateOnMainQueue(ov12_0225FF80, data, 0);
}
