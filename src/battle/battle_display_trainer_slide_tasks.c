#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

void ov12_0225D890(SysTask *task, void *taskData) {
    BattleTrainerSlideOutTask *data = taskData;
    s16 x, y;

    switch (data->state) {
    case 0:
        if (data->facing == MON_PIC_FACING_FRONT) {
            ManagedSprite_OffsetPositionXY(data->opponentData->managedSprite, 5, 0);
            ManagedSprite_GetPositionXY(data->opponentData->managedSprite, &x, &y);
            if (x >= 296) {
                data->state++;
            }
        } else {
            ManagedSprite_OffsetPositionXY(data->opponentData->managedSprite, -5, 0);
            ManagedSprite_GetPositionXY(data->opponentData->managedSprite, &x, &y);
            if (x <= -40) {
                data->state++;
            }
        }
        break;
    case 1: {
        SpriteManager *manager = BattleSystem_GetSpriteManager(data->battleSystem);
        Sprite_DeleteAndFreeResources(data->opponentData->managedSprite);
        data->opponentData->managedSprite = NULL;
        SpriteManager_UnloadCharObjById(manager, 20015 + data->opponentData->battlerType);
        SpriteManager_UnloadPlttObjById(manager, 20010 + data->opponentData->battlerType);
        SpriteManager_UnloadCellObjById(manager, 20007 + data->opponentData->battlerType);
        SpriteManager_UnloadAnimObjById(manager, 20007 + data->opponentData->battlerType);
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
    }
}

void ov12_0225D990(SysTask *task, void *taskData) {
    BattleTrainerSlideInTask *data = taskData;
    s16 x, y;

    switch (data->state) {
    case 0:
        ManagedSprite_GetPositionXY(data->sprite, &x, &y);
        if (data->facing == MON_PIC_FACING_BACK) {
            x += 5;
            if (x >= data->targetX) {
                x = data->targetX;
                data->state++;
            }
        } else {
            x -= 5;
            if (x <= data->targetX) {
                x = data->targetX;
                data->state++;
            }
        }
        ManagedSprite_SetPositionXY(data->sprite, x, y);
        break;
    case 1:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
