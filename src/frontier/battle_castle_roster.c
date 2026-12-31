#include "frontier/battle_castle.h"

void BattleCastle_InitRoster(CastleContext *ctx) {
    u8 playerCount = Party_GetCount(ctx->playerParty);
    for (int i = 0; i < playerCount; i++) {
        Pokemon *mon = Party_GetMonByIndex(ctx->playerParty, i);
        ctx->movePP[i][0] = GetMonData(mon, MON_DATA_MOVE1_PP, NULL);
        ctx->movePP[i][1] = GetMonData(mon, MON_DATA_MOVE2_PP, NULL);
        ctx->movePP[i][2] = GetMonData(mon, MON_DATA_MOVE3_PP, NULL);
        ctx->movePP[i][3] = GetMonData(mon, MON_DATA_MOVE4_PP, NULL);
    }

    BattleCastle_SelectTrainers(ctx->type, BattleCastle_GetEffectiveSetIndex(ctx), ctx->trainerIds, NELEMS(ctx->trainerIds));
    int index = ctx->battleIndex;
    u8 count = BattleCastle_GetOpponentMonCount(ctx->type, TRUE);
    Frontier_GenerateOpponentMons(count, ctx->trainerIds[index], ctx->trainerIds[index + 7], ctx->opponentMonIds, ctx->opponentMons, ctx->opponentIVs, ctx->opponentPids, BattleCastle_MultiplayerCheck(ctx->type));
}
