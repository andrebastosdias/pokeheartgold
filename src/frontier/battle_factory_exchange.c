#include "frontier/battle_factory.h"

#include "game_stats.h"
#include "heap.h"

void BattleFactory_BuildParties(FactoryContext *ctx) {
    int playerCount = BattleFactory_GetMonCount(ctx->type);
    int opponentCount = BattleFactory_GetOpponentMonCount(ctx->type, TRUE);
    SaveArray_Party_Init(ctx->playerParty);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < playerCount; i++) {
        FrontierMon_CopyToPokemon(&ctx->rentals[ctx->selection[i]], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->playerParty, mon);
        ctx->playerIds[i] = ctx->rentalIds[ctx->selection[i]];
    }

    for (int i = 0; i < opponentCount; i++) {
        FrontierMon_CopyToPokemon(&ctx->opponents[i], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->opponentParty, mon);
    }
    Heap_Free(mon);
}

void BattleFactory_SelectNextOpponents(FactoryContext *ctx) {
    int i;
    int playerCount;
    int partyCount;
    u16 species[8];
    u16 items[8];
    for (i = 0; i < 8; i++) {
        species[i] = 0;
        items[i] = 0;
    }

    u8 count = BattleFactory_GetOpponentMonCount(ctx->type, TRUE);
    partyCount = Party_GetCount(ctx->playerParty);
    playerCount = partyCount;
    for (i = 0; i < playerCount; i++) {
        Pokemon *mon = Party_GetMonByIndex(ctx->playerParty, i);
        species[i] = GetMonData(mon, MON_DATA_SPECIES, NULL);
        items[i] = GetMonData(mon, MON_DATA_HELD_ITEM, NULL);
    }

    partyCount = Party_GetCount(ctx->opponentParty);
    int opponentCount = partyCount;
    for (i = 0; i < opponentCount; i++) {
        Pokemon *mon = Party_GetMonByIndex(ctx->opponentParty, i);
        species[playerCount + i] = GetMonData(mon, MON_DATA_SPECIES, NULL);
        items[playerCount + i] = GetMonData(mon, MON_DATA_HELD_ITEM, NULL);
        ctx->rentalIds[i] = ctx->opponentIds[i];
    }

    const FactoryMonRange *range = BattleFactory_GetOpponentRange(ctx->trainerIds[ctx->battleIndex], ctx->levelMode);
    BattleFactory_SelectMonIds(species, items, playerCount + opponentCount, count, ctx->opponentIds, HEAP_ID_FIELD2, range, 0, ctx->opponentIVs);
    FrontierMon_InitTeam(ctx->opponents, ctx->opponentIds, ctx->opponentIVs, NULL, ctx->opponentPids, count, HEAP_ID_FIELD2, NARC_a_2_0_3);
}

void BattleFactory_SwapRental(FactoryContext *ctx) {
    if (ctx->selection[0] != 0xFF) {
        Pokemon *mon = Party_GetMonByIndex(ctx->opponentParty, ctx->selection[1]);
        Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(ctx->playerParty, ctx->selection[0], mon);
        ctx->playerIds[ctx->selection[0]] = ctx->rentalIds[ctx->selection[1]];
        BattleFactory_IncrementSwapCount(ctx);
        GameStats_Inc(Save_GameStats_Get(ctx->saveData), GAME_STAT_UNK65);
    }
}

void BattleFactory_BuildOpponentParty(FactoryContext *ctx) {
    BattleFactory_GetMonCount(ctx->type);
    int count = BattleFactory_GetOpponentMonCount(ctx->type, TRUE);
    SaveArray_Party_Init(ctx->opponentParty);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < count; i++) {
        FrontierMon_CopyToPokemon(&ctx->opponents[i], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->opponentParty, mon);
    }
    Heap_Free(mon);

    for (int i = 0; i < count; i++) {
        Party_GetMonByIndex(ctx->opponentParty, i);
    }
}

void BattleFactory_IncrementSwapCount(FactoryContext *ctx) {
    if (ctx->swapCount < 9999) {
        ctx->swapCount++;
    }
}
