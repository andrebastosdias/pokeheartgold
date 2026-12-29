#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"
#include "battle/party_gauge.h"

void ov12_02260BA0(SysTask *task, void *taskData) {
    BattlePartyGaugeTask *data = taskData;
    int showType, position, side;
    PartyGauge *gauge;

    switch (BattleSystem_GetBattlerSide(data->battleSystem, data->battler)) {
    case BATTLER_SIDE_PLAYER:
        side = 0;
        break;
    default:
        side = 1;
        break;
    }

    switch (data->state) {
    case 0:
        if (!data->switching) {
            showType = 0;
            position = 1;
        } else {
            showType = 1;
            switch (data->battlerType) {
            case BATTLER_TYPE_ENEMY_SIDE_SLOT_1:
                position = 0;
                break;
            case BATTLER_TYPE_ENEMY_SIDE_SLOT_2:
                position = 2;
                break;
            default:
                position = 1;
                break;
            }
        }
        gauge = PartyGauge_NewAndShow(data->status, side, showType, position, BattleSystem_GetSpriteSystem(data->battleSystem), BattleSystem_GetSpriteManager(data->battleSystem));
        ov12_0223A914(data->battleSystem, side, gauge);
        data->state++;
        break;
    case 1:
        if (PartyGauge_IsArrowTaskFinished(ov12_0223A908(data->battleSystem, side)) == TRUE) {
            data->state++;
        }
        break;
    default:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}

void ov12_02260C58(SysTask *task, void *taskData) {
    BattlePartyGaugeTask *data = taskData;
    int side;
    switch (BattleSystem_GetBattlerSide(data->battleSystem, data->battler)) {
    case BATTLER_SIDE_PLAYER:
        side = 0;
        break;
    default:
        side = 1;
        break;
    }
    PartyGauge *gauge = ov12_0223A908(data->battleSystem, side);
    int hideType;

    switch (data->state) {
    case 0:
        switch (data->switching) {
        case 0:
            hideType = 0;
            break;
        default:
            hideType = 1;
            break;
        }
        PartyGauge_StartHideTask(gauge, hideType, hideType);
        data->state++;
        break;
    case 1:
        if (PartyGauge_IsHideTaskFinished(gauge) == TRUE) {
            PartyGauge_DeleteAndFreeResources(gauge);
            ov12_0223A914(data->battleSystem, side, NULL);
            data->state++;
        }
        break;
    default:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
