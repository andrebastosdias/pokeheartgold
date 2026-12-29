#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225B060(BattleSystem *battleSystem, OpponentData *opponentData, MosaicSetMessage *message) {
    BattleMosaicTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMosaicTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->pokepic = opponentData->pokepic;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->intensity = message->intensity;
    data->timer = 0;
    data->wait = message->wait;
    SysTask_CreateOnMainQueue(ov12_02260B30, data, 0);
}
