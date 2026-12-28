#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

extern const s16 ov07_022377DC[][2];
extern const s16 ov07_022377F4[][3];

void ov12_0225A07C(BattleSystem *battleSystem, OpponentData *opponentData, TrainerEncounterMessage *message) {
    BattleTrainerEncounterTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTrainerEncounterTask));
    int position;
    BOOL useAlternate;
    s16 y, x;
    u32 battleType;

    data->state = 0;
    if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
        data->facing = MON_PIC_FACING_FRONT;
        data->background = ov12_0223A8F4(battleSystem, 1);
        ManagedSprite_SetPositionXY(data->background->unk0, ov07_022377F4[opponentData->battlerType & BATTLER_TYPE_IS_ENEMY][0], 88);
    } else {
        data->facing = MON_PIC_FACING_BACK;
        data->background = ov12_0223A8F4(battleSystem, 0);
        ManagedSprite_SetPositionXY(data->background->unk0, ov07_022377F4[opponentData->battlerType & BATTLER_TYPE_IS_ENEMY][0], 136);
    }

    if ((BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_MULTI)
        || ((BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_TAG) && (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY))) {
        position = opponentData->battlerType;
    } else {
        position = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY;
    }

    message->trainerType = ov12_02261EF0(battleSystem, opponentData->battlerId, message->trainerType);
    battleType = BattleSystem_GetBattleType(battleSystem);
    useAlternate = FALSE;
    if (ov12_0223C140(battleSystem, opponentData->battlerId) != 0xFF) {
        if ((battleType & BATTLE_TYPE_DOUBLES) && !(battleType & BATTLE_TYPE_MULTI)) {
            useAlternate = FALSE;
        } else {
            useAlternate = TRUE;
        }
    }

    x = ov07_022377F4[position][0];
    y = ov07_022377F4[position][1];
    opponentData->managedSprite = ov12_02261B2C(battleSystem, position, message->trainerType, opponentData->battlerType, useAlternate, x, y);
    data->sprite = opponentData->managedSprite;

    if (data->facing == MON_PIC_FACING_BACK
        && (BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_NONE
            || BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_SAFARI
            || BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_ROAMER
            || BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_PAL_PARK
            || BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_TUTORIAL
            || BattleSystem_GetBattleType(battleSystem) == BATTLE_TYPE_BUG_CONTEST)) {
        PokepicManager *manager = BattleSystem_GetPokepicManager(battleSystem);
        PokepicTemplate template;
        UnkStruct_02070D3C files;

        sub_02070D84(message->trainerType, data->facing, &files);
        template.narcID = files.narcId;
        template.charDataID = files.ncbr_id;
        template.palDataID = files.nclr_id;
        template.species = 0;
        template.isAnimated = FALSE;
        template.personality = 0;
        data->pokepic = PokepicManager_CreatePokepic(manager, &template, x, y, ov07_022377F4[(u32)position][2], opponentData->battlerId, NULL, NULL);
    } else {
        data->pokepic = NULL;
    }

    data->targetX = ov07_022377DC[position][0];
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->battlerType = opponentData->battlerType;
    data->scrollSteps = 0;
    if (data->battlerType == BATTLER_TYPE_SOLO_PLAYER || data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
        BgSetPosTextAndCommit(BattleSystem_GetBgConfig(battleSystem), GF_BG_LYR_MAIN_3, BG_POS_OP_SUB_X, 132);
    }

    SysTask_CreateOnMainQueue(ov12_0225CE28, data, 0);
}
