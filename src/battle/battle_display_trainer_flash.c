#include "global.h"

#include "battle/battle_display_tasks.h"

#include "brightness.h"

typedef struct BattleTrainerFlashTask {
    int state;
    int unk4;
} BattleTrainerFlashTask;

void ov12_02261E40(SysTask *task, void *taskData);

BOOL ov12_02261DC8(BattleTrainerEncounterTask *data, ManagedSprite *sprite) {
    BOOL done = FALSE;
    u32 attr = ManagedSprite_GetUserAttrForCurrentAnimFrame(data->sprite);

    switch (attr) {
    case 1:
        if (!data->flashStarted) {
            data->flashStarted = TRUE;
            BattleTrainerFlashTask *flash = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleTrainerFlashTask));
            flash->state = 0;
            flash->unk4 = 0;
            SysTask_CreateOnMainQueue(ov12_02261E40, flash, 0);
        }
        break;
    case 0xFFF:
        done = TRUE;
        break;
    default:
        if ((attr & 0xF00) == 0x100) {
            u8 anim = attr & 0xFF;
            if (anim != 0) {
                ManagedSprite_SetAnimationFrame(data->sprite, 0);
                ManagedSprite_SetAnim(data->sprite, anim - 1);
                done = TRUE;
            }
        }
        break;
    }

    return done;
}

void ov12_02261E40(SysTask *task, void *taskData) {
    BattleTrainerFlashTask *data = taskData;
    const GXBlendPlaneMask planes = GX_BLEND_PLANEMASK_BG0 | GX_BLEND_PLANEMASK_BG2 | GX_BLEND_PLANEMASK_BG3 | GX_BLEND_PLANEMASK_OBJ | GX_BLEND_PLANEMASK_BD;

    switch (data->state) {
    case 0:
        // IsBrightnessTransitionActive returns TRUE when the screen is idle
        if (!IsBrightnessTransitionActive(SCREEN_MASK_MAIN)) {
            data->state = 2;
            break;
        }
        StartBrightnessTransition(4, 16, 0, planes, SCREEN_MASK_MAIN);
        data->state++;
        break;
    case 1:
        if (IsBrightnessTransitionActive(SCREEN_MASK_MAIN) == TRUE) {
            StartBrightnessTransition(4, 0, 16, planes, SCREEN_MASK_MAIN);
            data->state++;
        }
        break;
    case 2:
        if (IsBrightnessTransitionActive(SCREEN_MASK_MAIN) == TRUE) {
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}
