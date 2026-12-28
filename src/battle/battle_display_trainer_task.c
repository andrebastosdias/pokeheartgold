#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

void ov12_0225CE28(SysTask *task, void *taskData) {
    BattleTrainerEncounterTask *data = taskData;
    u32 battleType = BattleSystem_GetBattleType(data->battleSystem);
    s16 bgX, bgY;
    s16 x, y;

    if (data->scrollSteps < 33 && data->state >= 2
        && (data->battlerType == BATTLER_TYPE_SOLO_PLAYER || data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1)) {
        BgSetPosTextAndCommit(BattleSystem_GetBgConfig(data->battleSystem), GF_BG_LYR_MAIN_3, BG_POS_OP_ADD_X, 4);
        data->scrollSteps++;
    }

    switch (data->state) {
    case 0:
        if (ManagedSprite_GetNumFrames(data->sprite) > 2) {
            ManagedSprite_SetAnimationFrame(data->sprite, 0);
            ManagedSprite_SetAnim(data->sprite, 2);
        }
        data->delay = 28;
        data->state = 1;
        // fallthrough
    case 1:
        if (--data->delay != 0) {
            break;
        }
        data->state = 2;
        // fallthrough
    case 2:
        ManagedSprite_GetPositionXY(data->background->unk0, &bgX, &bgY);
        ManagedSprite_GetPositionXY(data->sprite, &x, &y);
        if (data->facing == MON_PIC_FACING_FRONT) {
            if (data->battlerType == BATTLER_TYPE_SOLO_ENEMY || data->battlerType == BATTLER_TYPE_ENEMY_SIDE_SLOT_1) {
                if (bgX < 192) {
                    ManagedSprite_OffsetPositionXY(data->background->unk0, 8, 0);
                } else {
                    ManagedSprite_SetPositionXY(data->background->unk0, 192, 88);
                }
            }

            ManagedSprite_GetPositionXY(data->background->unk0, &bgX, &bgY);
            if (data->battlerType == BATTLER_TYPE_SOLO_ENEMY
                || (data->battlerType == BATTLER_TYPE_ENEMY_SIDE_SLOT_1
                    && (battleType == BATTLE_TYPE_TRAINER_DOUBLES || battleType == BATTLE_TYPE_FRONTIER_DOUBLES || battleType == BATTLE_TYPE_LINK_DOUBLES))) {
                ManagedSprite_SetPositionXY(data->sprite, bgX, y);
            } else if (data->battlerType == BATTLER_TYPE_ENEMY_SIDE_SLOT_1) {
                bgX = x - bgX;
                bgX -= 24;
                ManagedSprite_OffsetPositionXY(data->sprite, -bgX, 0);
            } else if (data->battlerType == BATTLER_TYPE_ENEMY_SIDE_SLOT_2) {
                bgX = bgX - x;
                bgX -= 16;
                ManagedSprite_OffsetPositionXY(data->sprite, bgX, 0);
            }

            ManagedSprite_GetPositionXY(data->sprite, &x, &y);
            if (x >= data->targetX) {
                ManagedSprite_SetPositionXY(data->sprite, data->targetX, y);
                if (data->battlerType == BATTLER_TYPE_SOLO_ENEMY || data->battlerType == BATTLER_TYPE_ENEMY_SIDE_SLOT_1) {
                    ManagedSprite_SetPositionXY(data->background->unk0, 192, 88);
                }

                if (ManagedSprite_GetNumFrames(data->sprite) > 1) {
                    ManagedSprite_SetAnimationFrame(data->sprite, 0);
                    ManagedSprite_SetAnim(data->sprite, 1);
                    data->flashStarted = FALSE;
                    data->state = 3;
                } else {
                    data->state = 4;
                }
            }
        } else {
            if (data->battlerType == BATTLER_TYPE_SOLO_PLAYER || data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                if (bgX > 64) {
                    ManagedSprite_OffsetPositionXY(data->background->unk0, -8, 0);
                } else {
                    ManagedSprite_SetPositionXY(data->background->unk0, 64, 136);
                }
            }

            ManagedSprite_GetPositionXY(data->background->unk0, &bgX, &bgY);
            if (data->battlerType == BATTLER_TYPE_SOLO_PLAYER
                || (data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1
                    && (battleType == BATTLE_TYPE_TRAINER_DOUBLES || battleType == BATTLE_TYPE_FRONTIER_DOUBLES || battleType == BATTLE_TYPE_TAG_DOUBLES || battleType == BATTLE_TYPE_LINK_DOUBLES))) {
                ManagedSprite_SetPositionXY(data->sprite, bgX, y);
            } else if (data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                bgX = bgX - x;
                bgX -= 24;
                ManagedSprite_OffsetPositionXY(data->sprite, bgX, 0);
            } else if (data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_2) {
                bgX = x - bgX;
                bgX -= 16;
                ManagedSprite_OffsetPositionXY(data->sprite, -bgX, 0);
            }

            ManagedSprite_GetPositionXY(data->sprite, &x, &y);
            if (data->pokepic != NULL) {
                Pokepic_SetAttr(data->pokepic, POKEPIC_X, x);
            }

            if (x <= data->targetX) {
                if (data->pokepic != NULL) {
                    Pokepic_Delete(data->pokepic);
                }

                ManagedSprite_SetPositionXY(data->sprite, data->targetX, y);
                if (data->battlerType == BATTLER_TYPE_SOLO_PLAYER || data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                    ManagedSprite_SetPositionXY(data->background->unk0, 64, 136);
                }
                data->state = 4;
            }
        }
        break;
    case 3:
        if (ManagedSprite_IsAnimated(data->sprite) == TRUE) {
            if (!ov12_02261DC8(data, data->sprite)) {
                break;
            }
        }
        data->state = 4;
        // fallthrough
    case 4:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
