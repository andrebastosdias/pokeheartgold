#include "battle/battle_selection.h"

#include "battle/battle_display.h"

void ov12_0225A524(BattleSystem *battleSystem, OpponentData *opponent, CommandSetMessage *message) {
    BattleCommandTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleCommandTask));
    MI_CpuClearFast(data, sizeof(BattleCommandTask));
    data->state = 0;
    data->substate = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponent->battlerId;
    data->battlerType = opponent->battlerType;
    data->hpBar = &opponent->hpBar;
    data->partySlot = message->partySlot;
    data->curHP = message->curHP;
    data->maxHP = message->maxHP;
    data->ballStatusBattler = message->ballStatusBattler;
    data->switchingOrCanPickCommandMask = message->switchingOrCanPickCommandMask;

    for (int i = 0; i < (int)NELEMS(data->ballStatus); i++) {
        for (int j = 0; j < PARTY_SIZE; j++) {
            data->ballStatus[i][j] = message->ballStatus[i][j];
        }
    }
    for (int i = 0; i < PARTY_SIZE; i++) {
        if (message->ballStatus[0][i] == 2) {
            data->expPercents[i] = 0;
        } else {
            data->expPercents[i] = message->expPercents[i];
        }
    }
    for (int i = 0; i < MAX_MON_MOVES; i++) {
        data->moves[i] = message->moves[i];
        data->curPP[i] = message->curPP[i];
        data->maxPP[i] = message->maxPP[i];
    }
    SysTask_CreateOnMainQueue(opponent->selectCommand, data, 0);
}

void ov12_0225A604(BattleSystem *battleSystem, OpponentData *opponent, MoveSelectMenuMessage *message) {
    BattleMoveTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMoveTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = opponent->unk94[0];
    data->battler = opponent->battlerId;
    data->battlerType = opponent->battlerType;
    data->hpBar = &opponent->hpBar;
    data->partySlot = message->partySlot;
    for (int i = 0; i < MAX_MON_MOVES; i++) {
        data->moves[i] = message->moves[i];
        data->ppCur[i] = message->ppCur[i];
        data->ppMax[i] = message->ppMax[i];
    }
    data->invalidMoves = message->invalidMoves;
    SysTask_CreateOnMainQueue(opponent->selectMove, data, 0);
}

void ov12_0225A674(BattleSystem *battleSystem, OpponentData *opponent, TargetSelectMenuMessage *message) {
    u8 battlerTypes[BATTLER_TYPE_ENEMY_SIDE_SLOT_2 + 1];
    BattleTargetTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTargetTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = opponent->unk94[0];
    data->battler = opponent->battlerId;
    data->battlerType = opponent->battlerType;
    data->range = message->range;
    data->hpBar = &opponent->hpBar;
    data->shouldHidePanel = message->shouldHidePanel;

    ov12_0223C1C4(battleSystem, battlerTypes);
    int count = BattleSystem_GetMaxBattlers(battleSystem);
    BattleSystem_GetBattleType(battleSystem);
    for (int i = 0; i < count; i++) {
        data->targetMon[i] = message->targetMon[i];
    }
    SysTask_CreateOnMainQueue(opponent->selectTarget, data, 0);
}

void ov12_0225A700(BattleSystem *battleSystem, OpponentData *opponent, BagMenuMessage *message) {
    BattleBagTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleBagTask));
    data->menu = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleBagMenu));
    data->menu->partyMenu = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattlePartyMenu));
    data->menu->partyMenu->party = SaveArray_Party_Alloc(HEAP_ID_BATTLE);
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponent->battlerId;
    data->battlerType = opponent->battlerType;
    data->hasTwoOpponents = message->hasTwoOpponents;
    data->semiInvulnerable = message->semiInvulnerable;
    data->substitute = message->substitute;
    for (int i = 0; i < BATTLER_MAX; i++) {
        data->menu->partySlots[i] = message->partySlots[i];
        for (int j = 0; j < PARTY_SIZE; j++) {
            data->partyOrder[i][j] = message->partyOrder[i][j];
        }
        data->embargoTurns[i] = message->embargoTurns[i];
    }
    SysTask_CreateOnMainQueue(opponent->selectItem, data, 0);
}

void ov12_0225A7AC(BattleSystem *battleSystem, OpponentData *opponent, PartyMenuMessage *message) {
    BattlePartyTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattlePartyTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = message->battler;
    data->listMode = message->listMode;
    data->switchBlocked = message->switchBlocked;
    data->doublesSelection = message->doublesSelection;
    data->unk14 = 0;
    data->battlersSwitchingMask = message->battlersSwitchingMask;
    for (int i = 0; i < BATTLER_MAX; i++) {
        data->selectedPartySlot[i] = message->selectedPartySlot[i];
        for (int j = 0; j < PARTY_SIZE; j++) {
            data->partyOrder[i][j] = message->partyOrder[i][j];
        }
    }
    SysTask_CreateOnMainQueue(opponent->selectPartyMon, data, 0);
}

void ov12_0225A818(BattleSystem *battleSystem, OpponentData *opponent, YesNoMenuMessage *message) {
    BattleYesNoTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleYesNoTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponent->battlerId;
    data->hpBar = &opponent->hpBar;
    data->promptMsg = message->promptMsg;
    data->yesNoType = message->yesNoType;
    data->move = message->move;
    data->nickname = message->nickname;
    SysTask_CreateOnMainQueue(opponent->selectYesNo, data, 0);
}
