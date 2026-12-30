#include "frontier/battle_factory.h"

BOOL BattleFactory_MultiplayerCheck(u8 type) {
    switch (type) {
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        return TRUE;
    default:
        return FALSE;
    }
}

u32 BattleFactory_GetAIFlags(FactoryContext *ctx) {
    if (ctx->type == FRONTIER_MODE_SINGLE) {
        u16 trainerId = ctx->trainerIds[ctx->battleIndex];
        if (trainerId == 309 || trainerId == 310) {
            return 7;
        }
    }

    u32 setNumber = BattleFactory_GetEffectiveSetIndex(ctx);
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

u32 BattleFactory_GetEffectiveSetIndex(FactoryContext *ctx) {
    u32 setIndex = ctx->setIndex;
    if (BattleFactory_MultiplayerCheck(ctx->type) == TRUE && ctx->partnerSetIndex > ctx->setIndex) {
        setIndex = ctx->partnerSetIndex;
    }
    return setIndex;
}
