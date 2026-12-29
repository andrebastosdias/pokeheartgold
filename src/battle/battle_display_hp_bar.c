#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_hp_bar.h"

void ov12_0225A414(BattleSystem *battleSystem, OpponentData *opponentData, HealthBoxData *message) {
    BattleHpBar *hpBar = &opponentData->hpBar;
    MI_CpuClearFast(&hpBar->script, sizeof(hpBar->script));
    hpBar->battleSystem = battleSystem;
    hpBar->battlerId = opponentData->battlerId;
    hpBar->type = BattleHpBar_Util_GetBarTypeFromBattlerSide(opponentData->battlerType, BattleSystem_GetBattleType(battleSystem));
    hpBar->command = message->command;
    hpBar->hp = message->curHP;
    hpBar->maxHp = message->maxHP;
    hpBar->level = message->level;
    hpBar->gender = message->gender;
    hpBar->gainedHp = 0;
    hpBar->exp = message->expFromLastLevel;
    hpBar->maxExp = message->expToNextLevel;
    hpBar->monId = message->selectedPartySlot;
    hpBar->status = message->status;
    hpBar->speciesCaught = message->speciesCaught;
    hpBar->delay = message->delay;
    hpBar->numSafariBalls = message->numSafariBalls;
    BattleHpBar_SetEnabled(hpBar, FALSE);
    ov12_0226498C(hpBar, hpBar->hp, ~0);
    hpBar->commandTask = SysTask_CreateOnMainQueue(ov12_0225DA18, hpBar, 1000);
}

void ov12_0225A4DC(BattleSystem *battleSystem, OpponentData *opponentData) {
    BattleHpBar *hpBar = &opponentData->hpBar;
    MI_CpuClearFast(&hpBar->script, sizeof(hpBar->script));
    hpBar->battleSystem = battleSystem;
    hpBar->battlerId = opponentData->battlerId;
    hpBar->command = opponentData->unk94[0];
    ov12_02264FB0(hpBar, TRUE);
    hpBar->commandTask = SysTask_CreateOnMainQueue(ov12_0225DA8C, hpBar, 1000);
}
