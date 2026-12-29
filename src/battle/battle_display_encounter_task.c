#include "constants/battle_subscript.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_send_out.h"

#include "sound_02004A44.h"
#include "unk_02016EDC.h"

void ov12_0225B960(SysTask *task, void *taskData) {
    BattleSendOutTask *data = taskData;

    switch (data->state) {
    case 0:
        data->delay = 0;
        data->spriteResources = NULL;
        if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_MULTI) {
            if (!(BattleSystem_GetBattleSpecial(data->battleSystem) & BATTLE_SPECIAL_RECORDED) && data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                data->spriteResources = ov07_0221FDFC(data->battleSystem, HEAP_ID_BATTLE);
            }
        } else if (!(BattleSystem_GetBattleSpecial(data->battleSystem) & BATTLE_SPECIAL_RECORDED)) {
            if (BattleSystem_IsInitialized(data->battleSystem) == TRUE && data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                data->spriteResources = ov07_0221FDFC(data->battleSystem, HEAP_ID_BATTLE);
            } else if (data->battlerType == BATTLER_TYPE_SOLO_PLAYER) {
                data->spriteResources = ov07_0221FDFC(data->battleSystem, HEAP_ID_BATTLE);
            }
        }
        data->state++;
        break;
    case 1: {
        BallCapsuleConfig config = { 0 };
        config.battlerType = data->battlerType;
        config.mon = BattleSystem_GetPartyMon(data->battleSystem, data->battler, data->selectedPartySlot);
        data->sealEffect = ov07_02232694(HEAP_ID_BATTLE, &config);
        ov07_022329B0(data->sealEffect);
        data->state++;
        break;
    }
    case 2:
        if (ov07_02233F20(data->opponentData->ballData) == 0
            && ov07_02232A04(data->sealEffect) == TRUE && ov07_02233EA0(data->opponentData->ballData) == TRUE) {
            PokepicAnimScript script[10];
            if (data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_2) {
                data->delay++;
                if (data->delay < 12) {
                    break;
                }
                data->delay = 0;
            }
            CreateSendOutPokepic(data, script);
            RevealSendOutPokepic(data);
            if (data->spriteResources != NULL) {
                ov07_0221FE08(data->spriteResources);
                data->spriteResources = NULL;
            }
            data->state++;
        }
        break;
    case 3:
        if (ov07_02233E88(data->opponentData->ballData) != TRUE) {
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
            ov07_02233ECC(data->opponentData->ballData);
            data->opponentData->ballData = NULL;
            ov07_02232AB8(data->sealEffect);
            if (data->isShiny) {
                MoveAnimation move;
                data->animation = ov07_0221BEDC(HEAP_ID_BATTLE);
                BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SHINY, data->battler, data->battler, MOVE_NONE);
                ov12_02261B80(data->battleSystem, data->opponentData, data->animation, &move);
                data->state = 7;
            } else {
                data->state = 0xFF;
            }
        }
        break;
    case 7:
        ov07_0221C394(data->animation);
        if (!ov07_0221C3B0(data->animation)) {
            ov07_0221C3C0(data->animation);
            ov07_0221BFE0(data->animation);
            data->state = 0xFF;
        }
        break;
    default:
        sub_02005B58(0);
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
