#include "constants/balls.h"
#include "constants/battle_subscript.h"
#include "constants/sndseq.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "unk_02005D10.h"

extern const s16 ov12_0226D1E8[][6][2];

static inline void DeleteTrainerSprite(BattleTrainerThrowTask *data) {
    SpriteManager *manager = BattleSystem_GetSpriteManager(data->battleSystem);
    Sprite_DeleteAndFreeResources(data->opponentData->managedSprite);
    data->opponentData->managedSprite = NULL;
    SpriteManager_UnloadCharObjById(manager, 20015 + data->opponentData->battlerType);
    SpriteManager_UnloadPlttObjById(manager, 20010 + data->opponentData->battlerType);
    SpriteManager_UnloadCellObjById(manager, 20007 + data->opponentData->battlerType);
    SpriteManager_UnloadAnimObjById(manager, 20007 + data->opponentData->battlerType);
}

void ov12_0225D138(SysTask *task, void *taskData) {
    BattleTrainerThrowTask *data = taskData;
    u32 battleType = BattleSystem_GetBattleType(data->battleSystem);
    BallThrow ball;
    s16 x, y;
    int frame;

    switch (data->state) {
    case 0:
        if (data->ballType == GAME_THROW_POKE_BALL) {
            data->state = 1;
            break;
        }
        switch (data->ballType) {
        default:
        case GAME_THROW_SAFARI_BALL:
            ball.type = 15;
            data->ballMode = 3;
            ball.ball = BALL_SAFARI;
            break;
        case GAME_THROW_SAFARI_ROCK:
            ball.type = 12;
            data->ballMode = 0;
            ball.ball = 0x401;
            break;
        case GAME_THROW_SAFARI_BAIT:
            ball.type = 13;
            data->ballMode = 0;
            ball.ball = 0x402;
            break;
        case GAME_THROW_PARK_BALL:
            ball.type = 15;
            data->ballMode = 3;
            ball.ball = 0x400;
            break;
        }
        ball.heapID = HEAP_ID_BATTLE;
        ball.mode = 4;
        ball.target = data->battler;
        ball.spriteSystem = BattleSystem_GetSpriteSystem(data->battleSystem);
        ball.paletteData = BattleSystem_GetPaletteData(data->battleSystem);
        ball.surface = 0;
        ball.battleSystem = data->battleSystem;
        data->opponentData->ballData = ov07_02233DB8(&ball);
        ov07_022344C4(data->opponentData->ballData, 100);
        ov07_022344D0(data->opponentData->ballData, 2);
        ov07_022344C0(data->opponentData->ballData, 0);
        ManagedSprite_SetAnimationFrame(data->opponentData->managedSprite, 0);
        ManagedSprite_SetAnim(data->opponentData->managedSprite, 1);
        ManagedSprite_SetAnimateFlag(data->opponentData->managedSprite, TRUE);
        data->state = 3;
        break;
    case 1:
        if (data->facing == MON_PIC_FACING_FRONT) {
            ManagedSprite_OffsetPositionXY(data->opponentData->managedSprite, 5, 0);
            ManagedSprite_GetPositionXY(data->opponentData->managedSprite, &x, &y);
            if (x >= 160 && ov07_02233F20(data->opponentData->ballData) != 0) {
                ov07_0223449C(data->opponentData->ballData, TRUE);
                ov07_02233EFC(data->opponentData->ballData, 0);
                if ((battleType & BATTLE_TYPE_DOUBLES) && !(battleType & BATTLE_TYPE_MULTI)) {
                    OpponentData *partner = BattleSystem_GetOpponentData(data->battleSystem, BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler));
                    ov07_0223449C(partner->ballData, TRUE);
                    ov07_02233EFC(partner->ballData, 0);
                    ov07_022344DC(partner->ballData, 12);
                }
            } else if (x >= 296) {
                DeleteTrainerSprite(data);
                data->state = 6;
            }
        } else {
            ManagedSprite_SetAnimationFrame(data->opponentData->managedSprite, 0);
            ManagedSprite_SetAnim(data->opponentData->managedSprite, 1);
            ManagedSprite_SetAnimateFlag(data->opponentData->managedSprite, TRUE);
            data->state = 2;
        }
        break;
    case 2:
        ManagedSprite_OffsetPositionXY(data->opponentData->managedSprite, -5, 0);
        ManagedSprite_GetPositionXY(data->opponentData->managedSprite, &x, &y);
        if (data->opponentData->ballData != NULL) {
            frame = ManagedSprite_GetAnimationFrame(data->opponentData->managedSprite);
            if (ov12_0226D1E8[data->backpic][frame][0] != 0x7FFF) {
                ov07_0223449C(data->opponentData->ballData, TRUE);
                ov07_022344A8(data->opponentData->ballData, x + ov12_0226D1E8[data->backpic][frame][0], y + ov12_0226D1E8[data->backpic][frame][1]);
                if (frame == 3 && ov07_02233F20(data->opponentData->ballData) != 0) {
                    ov07_02233EFC(data->opponentData->ballData, 0);
                    ov07_022344C0(data->opponentData->ballData, 1);
                    if ((battleType & BATTLE_TYPE_DOUBLES) && !(battleType & BATTLE_TYPE_MULTI)) {
                        OpponentData *partner = BattleSystem_GetOpponentData(data->battleSystem, BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler));
                        ov07_022344A8(partner->ballData, x + ov12_0226D1E8[data->backpic][frame][0], y + ov12_0226D1E8[data->backpic][frame][1]);
                        ov07_0223449C(partner->ballData, TRUE);
                        ov07_02233EFC(partner->ballData, 0);
                        ov07_022344C0(partner->ballData, 1);
                    }
                }
            }
        }
        if (x <= -40) {
            DeleteTrainerSprite(data);
            data->state = 6;
        }
        break;
    case 3:
        ManagedSprite_GetPositionXY(data->opponentData->managedSprite, &x, &y);
        frame = ManagedSprite_GetAnimationFrame(data->opponentData->managedSprite);
        if (frame == 4) {
            data->delay = 8;
            data->state = 4;
        } else if (data->opponentData->ballData != NULL && ov12_0226D1E8[data->backpic][frame][0] != 0x7FFF) {
            ov07_022344A8(data->opponentData->ballData, x + ov12_0226D1E8[data->backpic][frame][0], y + ov12_0226D1E8[data->backpic][frame][1]);
            if (frame == 3 && data->ballMode != ov07_02233F20(data->opponentData->ballData)) {
                ov07_02233EFC(data->opponentData->ballData, data->ballMode);
                ov07_022344D0(data->opponentData->ballData, 1);
                ov07_022344C0(data->opponentData->ballData, 1);
                if (data->ballMode != 3) {
                    PlaySE(SEQ_SE_DP_THROW);
                }
            }
        }
        break;
    case 4:
        if (--data->delay == 0) {
            if (data->ballMode == 3) {
                data->state = 6;
            } else {
                data->state = 5;
            }
        }
        break;
    case 5:
        if (ov07_02233E88(data->opponentData->ballData) != TRUE) {
            ov07_02233ECC(data->opponentData->ballData);
            data->opponentData->ballData = NULL;
            data->state = 6;
        }
        break;
    case 6:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
