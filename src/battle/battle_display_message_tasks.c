#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "render_window.h"

void ov12_022605D0(SysTask *task, void *taskData) {
    BattleMessageTask *data = taskData;

    if (ov12_0223BB78(data->battleSystem) != NULL) {
        WaitingIcon_Destroy(ov12_0223BB78(data->battleSystem));
        ov12_0223BB80(data->battleSystem, NULL);
    }

    if (!TextPrinterCheckActive(data->printer)) {
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
    }
}

void ov12_02260614(SysTask *task, void *taskData) {
    BattleAlertTask *data = taskData;

    switch (data->state) {
    case 0:
        if (!TextPrinterCheckActive(data->printer)) {
            data->state++;
            data->delay = 0;
        }
        break;
    case 1:
        if (++data->delay == 40) {
            BattleController_EmitAlertMessageAck(data->battleSystem, data->battler);
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}
