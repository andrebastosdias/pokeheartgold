#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

void ov12_0225AAE0(BattleSystem *battleSystem, OpponentData *opponentData, FaintingSequenceMessage *message) {
    BattleFaintTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleFaintTask));
    data->facing = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY ? MON_PIC_FACING_FRONT : MON_PIC_FACING_BACK;
    data->state = 0;
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->pokepic = opponentData->pokepic;
    data->species = message->species;
    data->gender = message->gender;
    data->form = message->form;
    data->personality = message->personality;
    data->isSubstitute = message->isSubstitute;
    data->isTransformed = message->isTransformed;

    for (int i = 0; i < BATTLER_MAX; i++) {
        data->animation.species[i] = message->monSpecies[i];
        data->animation.genders[i] = message->monGenders[i];
        data->animation.isShiny[i] = message->monShiny[i];
        data->animation.formNums[i] = message->monFormNums[i];
        data->animation.personalities[i] = message->monPersonalities[i];
    }

    SysTask_CreateOnMainQueue(ov12_022600F0, data, 0);
}
