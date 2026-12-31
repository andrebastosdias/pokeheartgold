#include "frontier/battle_factory.h"

#include "heap.h"

int BattleFactory_GetLevel(FactoryContext *ctx) {
    if (ctx->levelMode == 0) {
        return 50;
    }
    return 100;
}

void BattleFactory_RestoreRentals(FactoryContext *ctx) {
    FrontierMon_InitTeam(ctx->rentals, ctx->rentalIds, ctx->rentalIVs, ctx->rentalPids, NULL, PARTY_SIZE, HEAP_ID_FIELD2, NARC_a_2_0_3);
    SaveArray_Party_Init(ctx->playerParty);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < PARTY_SIZE; i++) {
        FrontierMon_CopyToPokemon(&ctx->rentals[i], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->playerParty, mon);
    }
    Heap_Free(mon);
}

void BattleFactory_RestorePartnerParty(FactoryContext *ctx) {
    FrontierMon partner[2];
    int count = Party_GetCount(ctx->playerParty);
    while (count > 2) {
        Party_RemoveMon(ctx->playerParty, count - 1);
        count--;
    }

    FrontierMon_InitTeam(partner, ctx->partnerRentalIds, ctx->partnerRentalIVs, ctx->partnerRentalPids, NULL, 2, HEAP_ID_FIELD2, NARC_a_2_0_3);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < 2; i++) {
        FrontierMon_CopyToPokemon(&partner[i], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->playerParty, mon);
        ctx->playerIds[i + 2] = ctx->partnerRentalIds[i];
    }
    Heap_Free(mon);
}
