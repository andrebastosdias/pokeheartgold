#include "frontier/battle_castle.h"

#include "unk_02035900.h"

void BattleCastle_SetPartyAfterBattle(CastleContext *ctx) {
    int index = ctx->battleIndex;
    u8 count = BattleCastle_GetOpponentMonCount(ctx->type, TRUE);
    Frontier_GenerateOpponentMons(count, ctx->trainerIds[index], ctx->trainerIds[index + 7], ctx->opponentMonIds, ctx->opponentMons, ctx->opponentIVs, ctx->opponentPids, BattleCastle_MultiplayerCheck(ctx->type));
    BattleCastle_BuildOpponentParty(ctx);
}

void BattleCastle_UpdatePlayerParty(CastleContext *ctx) {
    int first = sub_0203769C() == 0 ? 0 : 2;
    int count = BattleCastle_GetMonCount(ctx->type, FALSE);
    Party_GetCount(ctx->playerParty);
    for (int i = first; i < count + first; i++) {
        Pokemon *mon = Party_GetMonByIndex(ctx->playerParty, i);
        ctx->movePP[i - first][0] = GetMonData(mon, MON_DATA_MOVE1_PP, NULL);
        ctx->movePP[i - first][1] = GetMonData(mon, MON_DATA_MOVE2_PP, NULL);
        ctx->movePP[i - first][2] = GetMonData(mon, MON_DATA_MOVE3_PP, NULL);
        ctx->movePP[i - first][3] = GetMonData(mon, MON_DATA_MOVE4_PP, NULL);
    }

    BattleCastle_ReviveAndCureParty(ctx->playerParty);
    for (int i = 0; i < 4; i++) {
        ctx->unk370[i] = 0;
        ctx->unk374[i] = 0;
        ctx->unk378[i] = 0;
        ctx->unk37C[i] = 0;
    }
}
