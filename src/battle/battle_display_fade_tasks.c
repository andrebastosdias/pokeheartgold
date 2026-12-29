#include "constants/battle_subscript.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "palette.h"
#include "sound.h"
#include "unk_020163E0.h"

void ov12_0226037C(SysTask *task, void *taskData) {
    BattleFadeTask *data = taskData;
    PaletteData *palette = BattleSystem_GetPaletteData(data->battleSystem);
    PokepicManager *manager = BattleSystem_GetPokepicManager(data->battleSystem);

    switch (data->state) {
    case 0:
        sub_0201649C(BattleSystem_GetMessageIcon(data->battleSystem), 1);
        PaletteData_BeginPaletteFade(palette, PLTTBUF_MAIN_BG_F | PLTTBUF_SUB_BG_F | PLTTBUF_MAIN_OBJ_F | PLTTBUF_SUB_OBJ_F, 0xFFFF, 1, 0, 16, RGB_BLACK);
        Pokepic_StartPaletteFadeAll(manager, 0, 16, 0, RGB_BLACK);
        GF_SndStartFadeOutBGM(0, 16);
        data->state++;
        // fallthrough
    case 1:
        if (!PaletteData_GetSelectedBuffersBitmask(palette)) {
            data->state++;
        }
        break;
    case 2:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}

void ov12_02260418(SysTask *task, void *taskData) {
    BattleVanishTask *data = taskData;
    u32 *animation = ov12_0223A8DC(data->battleSystem);

    switch (data->state) {
    case 0:
        if (data->opponentData->pokepic != NULL) {
            Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_VANISHED, data->toggle);
            if (data->toggle == TRUE) {
                data->state = 0xFF;
            } else {
                data->state++;
            }
        } else {
            data->state = 0xFF;
        }
        break;
    case 1:
        if (data->isSubstitute && !data->opponentData->substituteShown) {
            MoveAnimation move;
            BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_OUT, data->battler, data->battler, MOVE_NONE);
            ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
            data->state++;
        } else {
            data->state = 0xFF;
        }
        break;
    case 3: {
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
    case 2:
    case 4:
        ov07_0221C394(animation);
        if (!ov07_0221C3B0(animation)) {
            ov07_0221C3C0(animation);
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
