#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225ABE8(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleFadeTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleFadeTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = opponentData->unk94[0];
    data->battler = opponentData->battlerId;
    SysTask_CreateOnMainQueue(ov12_0226037C, data, 0);
}

void ov12_0225AC1C(BattleSystem *battleSystem, OpponentData *opponentData, ToggleVanishMessage *message) {
    BattleVanishTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleVanishTask));
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->state = 0;
    data->toggle = message->toggle;
    data->isSubstitute = message->isSubstitute;
    for (int i = 0; i < BATTLER_MAX; i++) {
        data->move.species[i] = message->species[i];
        data->move.genders[i] = message->gender[i];
        data->move.isShiny[i] = message->isShiny[i];
        data->move.formNums[i] = message->formNum[i];
        data->move.personalities[i] = message->personality[i];
    }
    SysTask_CreateOnMainQueue(ov12_02260418, data, 0);
}
