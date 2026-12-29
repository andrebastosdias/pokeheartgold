#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

extern const s16 ov07_022377DC[][2];
extern const s16 ov07_022377F4[][3];

void ov12_0225A2A0(BattleSystem *battleSystem, OpponentData *opponentData, TrainerThrowBallMessage *message) {
    BattleTrainerThrowTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTrainerThrowTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->ballType = message->ballTypeIn;
    data->battler = opponentData->battlerId;
    data->opponentData = opponentData;
    if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
        data->facing = MON_PIC_FACING_FRONT;
        data->backpic = 0;
    } else {
        Trainer *trainer = BattleSystem_GetTrainer(battleSystem, opponentData->battlerId);
        data->facing = MON_PIC_FACING_BACK;
        data->backpic = TrainerClassToBackpicID(ov12_02261EF0(battleSystem, opponentData->battlerId, trainer->data.trainerClass), FALSE);
    }
    BattleSystem_GetBattleType(battleSystem);
    if (ov12_0223C140(battleSystem, opponentData->battlerId) != 0xFF) {
        SysTask_CreateOnMainQueue(ov12_0225D644, data, 0);
    } else {
        SysTask_CreateOnMainQueue(ov12_0225D138, data, 0);
    }
}

void ov12_0225A334(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleTrainerSlideOutTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTrainerSlideOutTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = opponentData->unk94[0];
    data->battler = opponentData->battlerId;
    data->opponentData = opponentData;
    if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
        data->facing = MON_PIC_FACING_FRONT;
    } else {
        data->facing = MON_PIC_FACING_BACK;
    }
    SysTask_CreateOnMainQueue(ov12_0225D890, data, 0);
}

void ov12_0225A37C(BattleSystem *battleSystem, OpponentData *opponentData, TrainerSlideInMessage *message) {
    BattleSystem_GetPokepicManager(battleSystem);
    BattleTrainerSlideInTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTrainerSlideInTask));
    data->state = 0;
    if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
        data->facing = MON_PIC_FACING_FRONT;
    } else {
        data->facing = MON_PIC_FACING_BACK;
    }
    int side = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY;
    opponentData->managedSprite = ov12_02261B2C(battleSystem, side, message->trainerType, opponentData->battlerType, FALSE, (ov07_022377F4 + 6)[side][0], (ov07_022377F4 + 6)[side][1]);
    data->sprite = opponentData->managedSprite;
    data->targetX = ov07_022377DC[opponentData->battlerType & BATTLER_TYPE_IS_ENEMY][message->posIn];
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    SysTask_CreateOnMainQueue(ov12_0225D990, data, 0);
}
