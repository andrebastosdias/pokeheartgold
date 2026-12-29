#include "constants/battle_subscript.h"
#include "constants/sndseq.h"

#include "battle/battle_controller.h"
#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "unk_02005D10.h"

extern const u8 ov12_0226D120[];
extern const BattleRecallBallTypes ov12_0226D128;
extern const u16 ov12_0226D15A[];

static inline UnkBallData *StartRecallBall(BattleRecallTask *data, BallThrow *ball, int type) {
    ball->type = type;
    ball->heapID = HEAP_ID_BATTLE;
    ball->mode = 5;
    ball->target = data->battler;
    ball->ball = data->capturedBall;
    ball->spriteSystem = BattleSystem_GetSpriteSystem(data->battleSystem);
    ball->paletteData = BattleSystem_GetPaletteData(data->battleSystem);
    ball->bgPrio = 1;
    ball->surface = 0;
    return ov07_02233DB8(ball);
}

void ov12_0225C9BC(SysTask *task, void *taskData) {
    BattleRecallTask *data = taskData;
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
        ov12_02261CA8(data->battleSystem, &data->move, &sprites, data->battler);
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
    case 4:
        if (data->battlerType & BATTLER_TYPE_IS_ENEMY) {
            BallThrow ball;
            data->ballData = StartRecallBall(data, &ball, ov12_0226D120[data->battlerType]);
        } else {
            BallThrow ball;
            BattleRecallBallTypes player = ov12_0226D128;
            data->ballData = StartRecallBall(data, &ball, player.types[data->battlerType]);
        }
        data->state = 5;
        Pokepic_StartPaletteFade(data->pokepic, 0, 16, 0, ov12_0226D15A[data->capturedBall]);
        switch (data->battlerType) {
        case BATTLER_TYPE_SOLO_PLAYER:
        case BATTLER_TYPE_PLAYER_SIDE_SLOT_1:
        case BATTLER_TYPE_PLAYER_SIDE_SLOT_2:
            sub_0200602C(SEQ_SE_DP_BOWA2, -117);
            break;
        case BATTLER_TYPE_SOLO_ENEMY:
        case BATTLER_TYPE_ENEMY_SIDE_SLOT_1:
        case BATTLER_TYPE_ENEMY_SIDE_SLOT_2:
            sub_0200602C(SEQ_SE_DP_BOWA2, 117);
            break;
        }
        break;
    case 5:
        if (!Pokepic_ResumePaletteFade(data->pokepic)) {
            data->state++;
        }
        break;
    case 6:
        Pokepic_AddAttr(data->pokepic, POKEPIC_AFFINEW, -32);
        Pokepic_AddAttr(data->pokepic, POKEPIC_AFFINEH, -32);
        sub_0200914C(data->pokepic, data->yOffset);
        if (Pokepic_GetAttr(data->pokepic, POKEPIC_AFFINEW) <= 0) {
            Pokepic_Delete(data->pokepic);
            data->state = 7;
        }
        break;
    case 7:
        if (!ov07_02233E88(data->ballData)) {
            ov07_02233ECC(data->ballData);
            data->state = 8;
        }
        break;
    case 8:
        BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
        Heap_Free(data);
        SysTask_Destroy(task);
        break;
    }
}
