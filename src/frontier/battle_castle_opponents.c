#include "frontier/battle_castle.h"

#include "heap.h"

void ov80_02237E18(CastleContext *ctx, Party *party, Pokemon *mon);

void BattleCastle_BuildOpponentParty(CastleContext *ctx) {
    SaveArray_Party_Init(ctx->opponentParty);
    int count = BattleCastle_GetOpponentMonCount(ctx->type, TRUE);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < count; i++) {
        FrontierMon_CopyToPokemon(&ctx->opponentMons[i], mon, BattleCastle_GetLevel(ctx));
        ov80_02237E18(ctx, ctx->opponentParty, mon);
    }
    Heap_Free(mon);
}
