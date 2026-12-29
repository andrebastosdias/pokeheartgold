#include "constants/battle_subscript.h"
#include "constants/sndseq.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "unk_02005D10.h"

void ov12_022600F0(SysTask *task, void *taskData) {
    BattleFaintTask *data = taskData;
    u32 *animation = ov12_0223A8DC(data->battleSystem);

    switch (data->state) {
    case 0:
        if (data->isSubstitute) {
            MoveAnimation move;
            BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_OUT, data->battler, data->battler, MOVE_NONE);
            ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
            data->state++;
        } else {
            data->state = 4;
        }
        break;
    case 2: {
        BattleSpriteData sprites;
        MoveAnimation move;
        ov12_02261CA8(data->battleSystem, &data->animation, &sprites, data->battler);
        ov07_0223494C(&sprites, HEAP_ID_BATTLE);
        BattleController_SetMoveAnimation(data->battleSystem, NULL, &move, 1, BATTLE_ANIMATION_SUB_IN, data->battler, data->battler, MOVE_NONE);
        ov12_02261B80(data->battleSystem, data->opponentData, animation, &move);
        data->opponentData->substituteShown = FALSE;
        data->state++;
        break;
    }
    case 1:
    case 3:
        ov07_0221C394(animation);
        if (!ov07_0221C3B0(animation)) {
            ov07_0221C3C0(animation);
            data->state++;
        }
        break;
    case 4: {
        int pan = data->facing == MON_PIC_FACING_FRONT ? 117 : -117;
        sub_0207204C(BattleSystem_GetChatotVoice(data->battleSystem, data->battler), 5, data->species, data->form, pan, 127, data->isTransformed, HEAP_ID_BATTLE, 0);
        data->state++;
        // fallthrough
    }
    case 5:
        // A nonzero return means the cry is still playing
        if (!IsCryFinished()) {
            data->state++;
        }
        break;
    case 6:
        if (data->facing == MON_PIC_FACING_FRONT) {
            sub_0200602C(SEQ_SE_DP_POKE_DEAD3, 117);
        } else {
            sub_0200602C(SEQ_SE_DP_POKE_DEAD3, -117);
        }
        if (Pokepic_GetAttr(data->pokepic, POKEPIC_SHADOW_H) > 0) {
            data->state = 7;
        } else {
            data->state = 8;
        }
        break;
    case 7: {
        int height = Pokepic_GetAttr(data->pokepic, POKEPIC_SHADOW_H) - 8;
        if (height < 0) {
            height = 0;
        }
        Pokepic_SetAttr(data->pokepic, POKEPIC_SHADOW_H, height);
        if (height != 0) {
            break;
        }
        data->state++;
        // fallthrough
    }
    case 8: {
        int height = 80 - GetMonPicHeightBySpeciesGenderForm(data->species, data->gender, data->facing, data->form, data->personality);
        Pokepic_SetVisible(data->pokepic, 0, 0, 80, height);
        data->state++;
        break;
    }
    case 9: {
        Pokepic_SetAttr(data->pokepic, POKEPIC_Y, Pokepic_GetAttr(data->pokepic, POKEPIC_Y) + 8);
        int height = Pokepic_GetAttr(data->pokepic, POKEPIC_H) - 8;
        if (height < 0) {
            height = 0;
        }
        Pokepic_SetAttr(data->pokepic, POKEPIC_H, height);
        if (height == 0) {
            Pokepic_Delete(data->pokepic);
            data->state++;
        }
        break;
    }
    case 10:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
