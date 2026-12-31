#include "frontier/battle_factory.h"

#include "heap.h"
#include "math_util.h"

void BattleFactory_InitRentals(FactoryContext *ctx) {
    int i;
    FrontierMon rentals[PARTY_SIZE * 2];
    u16 species[PARTY_SIZE];
    u16 items[PARTY_SIZE];

    BattleFactory_SelectTrainers(ctx->type, BattleFactory_GetEffectiveSetIndex(ctx), ctx->trainerIds, NELEMS(ctx->trainerIds));
    BattleFactory_GenerateRentals(BattleFactory_GetEffectiveSetIndex(ctx), ctx->levelMode, ctx->rentalIds, ctx->rentals, ctx->rentalIVs, ctx->rentalPids, ctx->swapCount, NULL, NULL);
    BattleFactory_ShuffleRental(ctx, 4, FALSE);
    BattleFactory_ShuffleRental(ctx, 5, FALSE);

    int rentalCount = PARTY_SIZE;
    for (i = 0; i < PARTY_SIZE; i++) {
        rentals[i] = ctx->rentals[i];
    }

    if (BattleFactory_MultiplayerCheck(ctx->type) == TRUE) {
        for (i = 0; i < PARTY_SIZE; i++) {
            species[i] = ctx->rentals[i].species;
            items[i] = ctx->rentals[i].item;
        }
        BattleFactory_GenerateRentals(BattleFactory_GetEffectiveSetIndex(ctx), ctx->levelMode, ctx->partnerRentalIds, ctx->partnerRentals, ctx->partnerRentalIVs, ctx->partnerRentalPids, ctx->partnerSwapCount, species, items);
        BattleFactory_ShuffleRental(ctx, 4, TRUE);
        BattleFactory_ShuffleRental(ctx, 5, TRUE);

        rentalCount = PARTY_SIZE * 2;
        for (i = 0; i < PARTY_SIZE; i++) {
            rentals[i + PARTY_SIZE] = ctx->partnerRentals[i];
        }
    }

    u8 count = BattleFactory_GetOpponentMonCount(ctx->type, TRUE);
    BattleFactory_GenerateOpponents(count, ctx->trainerIds[ctx->battleIndex], ctx->levelMode, rentals, ctx->opponentIds, ctx->opponents, ctx->opponentIVs, ctx->opponentPids, rentalCount);
    for (i = 0; i < PARTY_SIZE; i++) {
        Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
        FrontierMon_CopyToPokemon(&ctx->rentals[i], mon, BattleFactory_GetLevel(ctx));
        ov80_0222A3BC(ctx->saveData, ctx->playerParty, mon);
        Heap_Free(mon);
    }
    for (i = 0; i < PARTY_SIZE; i++) {
        Party_GetMonByIndex(ctx->playerParty, i);
    }
}

void BattleFactory_ShuffleRental(FactoryContext *ctx, int slot, BOOL partner) {
    u16 other = LCRandom() % PARTY_SIZE;
    if (!partner) {
        u16 id = ctx->rentalIds[slot];
        u8 iv = ctx->rentalIVs[slot];
        u32 pid = ctx->rentalPids[slot];
        FrontierMon *chosen = &ctx->rentals[slot];
        FrontierMon mon = *chosen;
        ctx->rentalIds[slot] = ctx->rentalIds[other];
        ctx->rentalIVs[slot] = ctx->rentalIVs[other];
        ctx->rentalPids[slot] = ctx->rentalPids[other];
        *chosen = ctx->rentals[other];
        ctx->rentalIds[other] = id;
        ctx->rentalIVs[other] = iv;
        ctx->rentalPids[other] = pid;
        ctx->rentals[other] = mon;
    } else {
        FrontierMon *chosen;
        u16 id = ctx->partnerRentalIds[slot];
        u8 iv = ctx->partnerRentalIVs[slot];
        u32 pid = ctx->partnerRentalPids[slot];
        chosen = &ctx->partnerRentals[slot];
        FrontierMon mon = *chosen;
        ctx->partnerRentalIds[slot] = ctx->partnerRentalIds[other];
        ctx->partnerRentalIVs[slot] = ctx->partnerRentalIVs[other];
        ctx->partnerRentalPids[slot] = ctx->partnerRentalPids[other];
        *chosen = ctx->partnerRentals[other];
        ctx->partnerRentalIds[other] = id;
        ctx->partnerRentalIVs[other] = iv;
        ctx->partnerRentalPids[other] = pid;
        ctx->partnerRentals[other] = mon;
    }
}
