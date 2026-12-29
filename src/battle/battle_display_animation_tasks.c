#include "constants/battle_subscript.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

void ov12_0225FD14(SysTask *task, void *taskData) {
    BattleMoveAnimationTask *data = taskData;

    switch (data->state) {
    case 0:
        if (data->move.isSubstitute && data->move.animMode == 0 && !Pokepic_GetAttr(data->pokepic, POKEPIC_VANISHED)) {
            MoveAnimation move;
            BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_OUT, data->battler, data->battler, MOVE_NONE);
            ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &move);
            data->state = 1;
        } else {
            data->state = 4;
        }
        break;
    case 2: {
        BattleSpriteData sprites;
        MoveAnimation move;
        ov12_02261CA8(data->battleSystem, &data->move, &sprites, data->battler);
        ov07_0223494C(&sprites, HEAP_ID_BATTLE);
        BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_IN, data->battler, data->battler, MOVE_NONE);
        ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &move);
        data->opponentData->substituteShown = FALSE;
        data->state++;
        break;
    }
    case 4:
        BattleSystem_SetCriticalHpMusicFlag(data->battleSystem, 2);
        if (data->disableHpBars) {
            BattleSystem_SetHpBarDisabled(data->battleSystem);
        }
        if (data->maskG3Updates) {
            PokepicManager_SetG3UpdateFlagsMask(BattleSystem_GetPokepicManager(data->battleSystem), 1);
        }
        ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &data->move);
        data->state++;
        break;
    case 6:
        BattleSystem_SetCriticalHpMusicFlag(data->battleSystem, 0);
        if (data->disableHpBars) {
            BattleSystem_SetHpBarEnabled(data->battleSystem);
        }
        if (data->maskG3Updates) {
            PokepicManager_ResetG3UpdateFlagsMask(BattleSystem_GetPokepicManager(data->battleSystem), 1);
        }
        if (data->move.isSubstitute && data->move.animMode == 0 && !Pokepic_GetAttr(data->pokepic, POKEPIC_VANISHED)) {
            MoveAnimation move;
            BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_OUT, data->battler, data->battler, MOVE_NONE);
            ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &move);
            data->state = 7;
        } else {
            data->state = 10;
        }
        break;
    case 8: {
        BattleSpriteData sprites;
        MoveAnimation move;
        ov12_02261CA8(data->battleSystem, &data->move, &sprites, data->battler);
        ov07_02234A20(&sprites, HEAP_ID_BATTLE);
        BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_IN, data->battler, data->battler, MOVE_NONE);
        ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &move);
        data->opponentData->substituteShown = TRUE;
        data->state++;
        break;
    }
    case 10:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    case 1:
    case 3:
    case 5:
    case 7:
    case 9:
        ov07_0221C394(data->animation);
        if (!ov07_0221C3B0(data->animation)) {
            ov07_0221C3C0(data->animation);
            data->state++;
        }
        break;
    }
}

void ov12_0225FF80(SysTask *task, void *taskData) {
    BattleFlickerTask *data = taskData;

    if (data->count < 6) {
        if (data->delay == 0) {
            data->delay = 2;
            data->count++;
            Pokepic_SetAttr(data->pokepic, POKEPIC_VANISHED, Pokepic_GetAttr(data->pokepic, POKEPIC_VANISHED) ^ 1);
        } else {
            data->delay--;
        }
    } else {
        Pokepic_SetAttr(data->pokepic, POKEPIC_VANISHED, FALSE);
        BattleController_EmitClearCommand(data->battleSystem, data->battler, BATTLE_COMMAND_FLICKER_BATTLER);
        Heap_Free(data);
        SysTask_Destroy(task);
    }
}
