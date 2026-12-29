#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_hp_bar.h"

void ov12_0225A9E0(BattleSystem *battleSystem, OpponentData *opponentData, HPGaugeUpdateMessage *message) {
    GF_ASSERT(opponentData->hpBar.boxObj != NULL);

    BattleHpBar *hpBar = &opponentData->hpBar;
    MI_CpuClear8(&hpBar->script, sizeof(hpBar->script));
    hpBar->battleSystem = battleSystem;
    hpBar->command = message->command;
    hpBar->battlerId = opponentData->battlerId;
    hpBar->type = BattleHpBar_Util_GetBarTypeFromBattlerSide(opponentData->battlerType, BattleSystem_GetBattleType(battleSystem));
    hpBar->hp = message->curHP;
    hpBar->maxHp = message->maxHP;
    hpBar->gainedHp = message->hpCalcTemp;
    hpBar->level = message->level;
    if (message->hpCalcTemp == 0x7FFF) {
        hpBar->hp = 0;
        hpBar->gainedHp = 0;
    }
    hpBar->commandTask = SysTask_CreateOnMainQueue(ov12_0225FFDC, hpBar, 1000);
}
