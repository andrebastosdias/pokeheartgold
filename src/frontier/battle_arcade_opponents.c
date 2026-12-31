#include "frontier/overlay_80_02238034.h"

#include "heap.h"

void ov80_022383A8(ArcadeContext *ctx, Party *party, Pokemon *mon);

void BattleArcade_BuildOpponentParty(ArcadeContext *ctx) {
    SaveArray_Party_Init(ctx->opponentParty);
    int count = BattleArcade_GetOpponentMonCount(ctx->type, TRUE);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < count; i++) {
        FrontierMon_CopyToPokemon(&ctx->opponentMons[i], mon, BattleArcade_GetLevel(ctx));
        ov80_022383A8(ctx, ctx->opponentParty, mon);

        Pokemon *added = Party_GetMonByIndex(ctx->opponentParty, i);
        u32 item = ITEM_NONE;
        SetMonData(added, MON_DATA_HELD_ITEM, &item);
    }
    Heap_Free(mon);
}
