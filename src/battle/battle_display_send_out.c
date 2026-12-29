#include "battle/battle_controller_opponent.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

#include "sound_02004A44.h"

static inline void InitSendOutSprite(BattleSendOutTask *data, OpponentData *opponentData, MonShowMessage *message) {
    GetMonSpriteCharAndPlttNarcIdsEx(&data->template, message->species, message->gender, data->facing, message->isShiny ? TRUE : FALSE, message->formNum, message->personality);
    data->yOffset = GetMonPicHeightBySpeciesGenderForm(message->species, message->gender, data->facing, message->formNum, message->personality);
    sub_020729D8(opponentData->narc, &data->shadowHeight, message->species);
    sub_020729FC(opponentData->narc, &data->shadowXOffset, message->species);
    sub_02072A20(opponentData->narc, &data->shadowSize, message->species);
    OpponentData_ResetCursorPosition(opponentData);
}

static inline void CopySendOutMessage(BattleSendOutTask *data, OpponentData *opponentData, MonShowMessage *message) {
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->species = message->species;
    data->form = message->formNum;
    data->battlerType = opponentData->battlerType;
    data->cryModulation = message->cryModulation;
    data->selectedPartySlot = message->selectedPartySlot;
    data->nature = GetNatureFromPersonality(message->personality);
    data->capturedBall = message->capturedBall;
    data->isShiny = message->isShiny;
}

void ov12_02259BA8(BattleSystem *battleSystem, OpponentData *opponentData, MonShowMessage *message) {
    BattleSystem_GetBattleType(battleSystem);
    BattleSendOutTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleSendOutTask));
    data->facing = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY ? MON_PIC_FACING_FRONT : MON_PIC_FACING_BACK;
    InitSendOutSprite(data, opponentData, message);
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    data->state = 0;
    data->delay = 0;
    CopySendOutMessage(data, opponentData, message);
    data->isQuickSendOut = FALSE;
    sub_02005B58(1);

    u32 battleType = BattleSystem_GetBattleType(battleSystem);
    if (ov12_0223C140(battleSystem, opponentData->battlerId) != 0xFF) {
        if ((battleType & BATTLE_TYPE_DOUBLES) && !(battleType & BATTLE_TYPE_MULTI) && opponentData->battlerType > BATTLER_TYPE_ENEMY_SIDE_SLOT_1) {
            SysTask_CreateOnMainQueue(ov12_0225B960, data, 0);
        } else {
            SysTask_CreateOnMainQueue(ov12_0225BE38, data, 0);
        }
    } else {
        SysTask_CreateOnMainQueue(ov12_0225B960, data, 0);
    }
}

void ov12_02259D48(BattleSystem *battleSystem, OpponentData *opponentData, MonShowMessage *message) {
    BattleSystem_GetBattleType(battleSystem);
    BattleSendOutTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleSendOutTask));
    data->state = 0;
    if (opponentData->battlerType & BATTLER_TYPE_IS_ENEMY) {
        data->facing = MON_PIC_FACING_FRONT;
    } else {
        data->facing = MON_PIC_FACING_BACK;
    }
    InitSendOutSprite(data, opponentData, message);
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    CopySendOutMessage(data, opponentData, message);
    data->isQuickSendOut = message->isQuickSendOut;
    data->delay = 0;
    data->isSubstitute = message->isSubstitute;
    for (int i = 0; i < BATTLER_MAX; i++) {
        data->move.species[i] = message->battleMonSpecies[i];
        data->move.genders[i] = message->battleMonGenders[i];
        data->move.isShiny[i] = message->battleMonIsShiny[i];
        data->move.formNums[i] = message->battleMonFormNums[i];
        data->move.personalities[i] = message->battleMonPersonalities[i];
    }

    u8 slot = ov12_0223C140(battleSystem, opponentData->battlerId);
    if (slot == 0xFF || slot != data->selectedPartySlot) {
        SysTask_CreateOnMainQueue(ov12_0225C18C, data, 0);
    } else {
        SysTask_CreateOnMainQueue(ov12_0225C6C8, data, 0);
    }
}

void ov12_02259F30(BattleSystem *battleSystem, OpponentData *opponentData, MonReturnMessage *message) {
    BattleRecallTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleRecallTask));
    data->battleSystem = battleSystem;
    data->opponentData = opponentData;
    data->pokepic = opponentData->pokepic;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->battlerType = opponentData->battlerType;
    data->state = 0;
    data->yOffset = message->yOffset;
    data->capturedBall = message->capturedBall;
    data->isSubstitute = message->isSubstitute;
    data->selectedPartySlot = message->selectedPartySlot;
    for (int i = 0; i < BATTLER_MAX; i++) {
        data->move.species[i] = message->battleMonSpecies[i];
        data->move.genders[i] = message->battleMonGenders[i];
        data->move.isShiny[i] = message->battleMonIsShiny[i];
        data->move.formNums[i] = message->battleMonFormNums[i];
        data->move.personalities[i] = message->battleMonPersonalities[i];
    }

    u8 slot = ov12_0223C140(battleSystem, opponentData->battlerId);
    if (slot == 0xFF || slot != data->selectedPartySlot) {
        SysTask_CreateOnMainQueue(ov12_0225C9BC, data, 0);
    } else {
        SysTask_CreateOnMainQueue(ov12_0225CC58, data, 0);
    }
}
