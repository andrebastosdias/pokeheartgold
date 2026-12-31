#include "frontier/overlay_80_02238034.h"

extern const u8 ov80_0223BE98[3][2];

void BattleArcade_InitRoster(ArcadeContext *ctx) {
    BattleArcade_SelectTrainers(ctx->type, BattleArcade_GetEffectiveSetIndex(ctx), ctx->trainerIds, NELEMS(ctx->trainerIds));
    int index = ctx->battleIndex;
    u8 count = BattleArcade_GetOpponentMonCount(ctx->type, TRUE);
    Frontier_GenerateOpponentMons(count, ctx->trainerIds[index], ctx->trainerIds[index + 7], ctx->opponentMonIds, ctx->opponentMons, ctx->opponentIVs, ctx->opponentPids, BattleArcade_MultiplayerCheck(ctx->type));

    int set = BattleArcade_GetEffectiveSetIndex(ctx);
    for (u32 i = 0; i < NELEMS(ov80_0223BE98); i++) {
        if (set >= ov80_0223BE98[i][0]) {
            ctx->cursorSpeed = ov80_0223BE98[i][1];
            break;
        }
    }
}
