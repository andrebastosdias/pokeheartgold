#include "frontier/overlay_80_02238034.h"

void BattleArcade_SetPartyAfterBattle(ArcadeContext *ctx) {
    int index = ctx->battleIndex;
    u8 count = BattleArcade_GetOpponentMonCount(ctx->type, TRUE);
    Frontier_GenerateOpponentMons(count, ctx->trainerIds[index], ctx->trainerIds[index + 7], ctx->opponentMonIds, ctx->opponentMons, ctx->opponentIVs, ctx->opponentPids, BattleArcade_MultiplayerCheck(ctx->type));
    BattleArcade_BuildOpponentParty(ctx);
}
