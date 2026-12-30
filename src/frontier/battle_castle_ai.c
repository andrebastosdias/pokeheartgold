#include "frontier/battle_castle.h"

u32 BattleCastle_GetAIFlags(CastleContext *ctx) {
    if (ctx->type == FRONTIER_MODE_SINGLE) {
        u16 trainerId = ctx->trainerIds[ctx->battleIndex];
        if (trainerId == 313 || trainerId == 314) {
            return 7;
        }
    }

    u32 setNumber = BattleCastle_GetEffectiveSetIndex(ctx);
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

u32 BattleCastle_GetEffectiveSetIndex(CastleContext *ctx) {
    u32 setIndex = ctx->setIndex;
    if (BattleCastle_MultiplayerCheck(ctx->type) == TRUE && ctx->partnerSetIndex > ctx->setIndex) {
        setIndex = ctx->partnerSetIndex;
    }
    return setIndex;
}
