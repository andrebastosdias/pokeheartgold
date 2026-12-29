#include "constants/battle_subscript.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_send_out.h"

#include "unk_02016EDC.h"

extern const u8 ov12_0226D120[];

void ov12_0225C18C(SysTask *task, void *taskData) {
    BattleSendOutTask *data = taskData;
    u32 *animation = ov12_0223A8DC(data->battleSystem);

    switch (data->state) {
    case 0: {
        BallThrow ball;
        PokepicAnimScript script[10];
        ball.type = ov12_0226D120[data->battlerType];
        ball.heapID = HEAP_ID_BATTLE;
        ball.target = data->battler;
        ball.ball = data->capturedBall;
        ball.spriteSystem = BattleSystem_GetSpriteSystem(data->battleSystem);
        ball.paletteData = BattleSystem_GetPaletteData(data->battleSystem);
        ball.bgPrio = 1;
        ball.surface = 0;
        if (data->isQuickSendOut == TRUE) {
            ball.mode = 1;
        } else {
            ball.mode = 0;
        }
        data->ballData = ov07_02233DB8(&ball);
        CreateSendOutPokepic(data, script);
        data->spriteResources = NULL;
        data->spriteResources = ov07_0221FDFC(data->battleSystem, HEAP_ID_BATTLE);
        data->state++;
        break;
    }
    case 1: {
        BallCapsuleConfig config = { 0 };
        config.battlerType = data->battlerType;
        config.mon = BattleSystem_GetPartyMon(data->battleSystem, data->battler, data->selectedPartySlot);
        config.ballTypeOverride = data->capturedBall;
        data->sealEffect = ov07_02232694(HEAP_ID_BATTLE, &config);
        ov07_022329B0(data->sealEffect);
        data->state++;
        break;
    }
    case 2:
        if ((ov07_02233F20(data->ballData) == 0 || data->isQuickSendOut)
            && ov07_02232A04(data->sealEffect) == TRUE && ov07_02233EA0(data->ballData) == TRUE) {
            if (data->spriteResources != NULL) {
                ov07_0221FE08(data->spriteResources);
            }
            RevealSendOutPokepic(data);
            data->state++;
        }
        break;
    case 3:
        if (ov07_02233E88(data->ballData) != TRUE) {
            data->state++;
        }
        // fallthrough
    case 4:
        UpdateSendOutScale(data);
        break;
    case 5:
        if (!ov07_02232A54(data->sealEffect)) {
            data->state = 6;
        }
        break;
    case 6:
        if (sub_02017068(ov12_0223B750(data->battleSystem), data->battler) == TRUE && !Pokepic_IsAnimActive(data->opponentData->pokepic)) {
            ov07_02233ECC(data->ballData);
            ov07_02232AB8(data->sealEffect);
            if (data->isShiny) {
                MoveAnimation move;
                BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SHINY, data->battler, data->battler, MOVE_NONE);
                ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
                data->state = 7;
            } else {
                data->state = 8;
            }
        }
        break;
    case 7:
    case 9:
    case 11:
        ov07_0221C394(animation);
        if (!ov07_0221C3B0(animation)) {
            ov07_0221C3C0(animation);
            data->state++;
        }
        break;
    case 8:
        if (data->isSubstitute) {
            MoveAnimation move;
            BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_OUT, data->battler, data->battler, MOVE_NONE);
            ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
            data->state++;
        } else {
            data->state = 0xFF;
        }
        break;
    case 10: {
        BattleSpriteData sprites;
        MoveAnimation move;
        ov12_02261CA8(data->battleSystem, &data->move, &sprites, data->battler);
        ov07_02234A20(&sprites, HEAP_ID_BATTLE);
        BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_IN, data->battler, data->battler, MOVE_NONE);
        ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
        data->opponentData->substituteShown = TRUE;
        data->state++;
        break;
    }
    default:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
