#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_hp_bar.h"

void ov12_0225DA18(SysTask *task, void *taskData) {
    BattleHpBar *hpBar = taskData;

    switch (hpBar->script) {
    case 0:
        if (hpBar->delay) {
            hpBar->delay--;
            break;
        }
        ov12_02264FB0(hpBar, FALSE);
        BattleHpBar_SetEnabled(hpBar, TRUE);
        hpBar->script++;
        break;
    case 1:
        if (hpBar->slideFinished == TRUE) {
            hpBar->script++;
        }
        break;
    default:
        BattleController_EmitClearCommand(hpBar->battleSystem, hpBar->battlerId, hpBar->command);
        hpBar->commandTask = NULL;
        SysTask_Destroy(task);
        break;
    }
}

void ov12_0225DA8C(SysTask *task, void *taskData) {
    BattleHpBar *hpBar = taskData;

    switch (hpBar->script) {
    case 0:
        if (hpBar->slideFinished == TRUE) {
            hpBar->script++;
        }
        break;
    default:
        BattleController_EmitClearCommand(hpBar->battleSystem, hpBar->battlerId, hpBar->command);
        hpBar->commandTask = NULL;
        SysTask_Destroy(task);
        BattleHpBar_SetEnabled(hpBar, FALSE);
        break;
    }
}
