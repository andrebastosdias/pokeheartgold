#include "frontier/frontier_battle.h"
#include "frontier/overlay_80_02238034.h"

u32 BattleArcade_GetAIFlags(ArcadeContext *ctx) {
    if (ctx->type == FRONTIER_MODE_SINGLE) {
        u16 trainerId = ctx->trainerIds[ctx->battleIndex];
        if (trainerId == 311 || trainerId == 312) {
            return 7;
        }
    }

    u32 setNumber = BattleArcade_GetEffectiveSetIndex(ctx);
    setNumber++;
    u32 flags = 7;
    switch (setNumber) {
    case 1:
    case 2:
        flags = 0;
        break;
    case 3:
    case 4:
        flags = AI_FLAG_BASIC;
        break;
    }
    return flags;
}

u32 BattleArcade_GetEffectiveSetIndex(ArcadeContext *ctx) {
    u32 setIndex = ctx->setIndex;
    if (BattleArcade_MultiplayerCheck(ctx->type) == TRUE && ctx->partnerSetIndex > ctx->setIndex) {
        setIndex = ctx->partnerSetIndex;
    }
    return setIndex;
}
