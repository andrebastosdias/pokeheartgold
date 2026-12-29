#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"

void ov12_02260B30(SysTask *task, void *taskData) {
    BattleMosaicTask *data = taskData;

    switch (data->state) {
    case 0:
        if (data->timer == data->wait) {
            data->timer = 0;
            int intensity = Pokepic_GetAttr(data->pokepic, POKEPIC_MOSAIC);
            if (intensity > data->intensity) {
                intensity--;
            } else if (intensity < data->intensity) {
                intensity++;
            }
            Pokepic_SetAttr(data->pokepic, POKEPIC_MOSAIC, intensity);
            if (intensity == data->intensity) {
                data->state++;
            }
        } else {
            data->timer++;
        }
        break;
    case 1:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
