#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_hp_bar.h"

void ov12_0225FFDC(SysTask *task, void *taskData) {
    BattleHpBar *hpBar = taskData;

    switch (hpBar->script) {
    case 0:
        ov12_02264DCC(hpBar, hpBar->gainedHp);
        hpBar->script++;
        // fallthrough
    case 1:
        if (ov12_02264E00(hpBar) == -1) {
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
