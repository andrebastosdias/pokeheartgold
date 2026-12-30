#include "frontier/battle_hall.h"

#include "heap.h"
#include "party.h"
#include "pokemon.h"
#include "unk_02030A98.h"
#include "unk_02034354.h"
#include "unk_02035900.h"
#include "use_item_on_mon.h"

// A multiple of 25 keeps the nature unchanged
#define HALL_PERSONALITY_STEP 250025

BattleSetup *BattleHall_NewBattleSetup(HallContext *ctx, FrontierLaunchArgs *args) {
    int i;
    FrontierTrainerHeader trainer;
    int rank;
    Pokemon *mon;
    u8 index = ctx->battleIndex * 2;
    u8 playerCount = BattleHall_GetMonCount(ctx->type);
    u8 opponentCount = BattleHall_GetOpponentMonCount(ctx->type);
    Party *party = SaveArray_Party_Get(ctx->saveData);
    HealParty(party);

    BattleSetup *setup = BattleSetup_New(HEAP_ID_FIELD2, BattleHall_GetBattleType(ctx->type));
    sub_02051D18(setup, NULL, args->saveData, args->mapId, args->bagCursor, args->unk1C);
    setup->battleBg = BATTLE_BG_BATTLE_HALL;
    setup->terrain = TERRAIN_BATTLE_HALL;

    Party_InitWithMaxSize(setup->party[BATTLER_PLAYER], playerCount);
    mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < playerCount; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(party, ctx->partyMonIndexes[i]), mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_PLAYER);
    }
    Heap_Free(mon);
    BattleSetup_SetAllySideBattlersToPlayer(setup);

    Heap_Free(ov80_02229F04(&trainer, ctx->trainerIds[index], HEAP_ID_FIELD2, NARC_a_2_0_2));
    FrontierTrainer_CopyToBattleSetup(setup, &trainer, opponentCount, BATTLER_ENEMY, HEAP_ID_FIELD2);
    Party_InitWithMaxSize(setup->party[BATTLER_ENEMY], opponentCount);

    rank = BattleHall_GetTypeRank(ctx->selectedType, ctx->ranks[ctx->type]);
    if (ctx->type == FRONTIER_MODE_LINK_2) {
        rank = 9;
    }
    u32 aiFlags = BattleHall_GetAIFlags(ctx, index, rank);
    for (i = 0; i < BATTLER_MAX; i++) {
        setup->trainer[i].data.aiFlags = aiFlags;
    }
    BattleHall_GenerateOpponentMons(&ctx->opponentMons[index], rank, ctx->trainerIds[index], &ctx->monIds[index], opponentCount, HEAP_ID_FIELD2, NARC_a_2_0_4);
    // Each opponent uses the same record with a new non-shiny personality
    mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < opponentCount; i++) {
        while (BattleHall_ChangePersonalityAndCheckShiny(ctx, index)) {}
        FrontierMon_CopyToPokemon(&ctx->opponentMons[index], mon, (u8)BattleHall_GetOpponentLevel(ctx, rank));
        UpdateMonAbility(mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_ENEMY);
    }
    Heap_Free(mon);

    switch (ctx->type) {
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        BattleSetup_SetAllySideBattlersToPlayer(setup);
        PlayerProfile_Copy(sub_02034818(1 - sub_0203769C()), setup->profile[BATTLER_PLAYER2]);
        Heap_Free(ov80_02229F04(&trainer, ctx->trainerIds[index + 1], HEAP_ID_FIELD2, NARC_a_2_0_2));
        FrontierTrainer_CopyToBattleSetup(setup, &trainer, opponentCount, BATTLER_ENEMY2, HEAP_ID_FIELD2);
        Party_InitWithMaxSize(setup->party[BATTLER_ENEMY2], opponentCount);
        mon = AllocMonZeroed(HEAP_ID_FIELD2);
        while (BattleHall_ChangePersonalityAndCheckShiny(ctx, index)) {}
        FrontierMon_CopyToPokemon(&ctx->opponentMons[index], mon, (u8)BattleHall_GetOpponentLevel(ctx, rank));
        UpdateMonAbility(mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_ENEMY2);
        Heap_Free(mon);
        break;
    }
    return setup;
}

BOOL BattleHall_ChangePersonalityAndCheckShiny(HallContext *ctx, int index) {
    if (ctx->opponentMons[index].pid > HALL_PERSONALITY_STEP) {
        ctx->opponentMons[index].pid -= HALL_PERSONALITY_STEP;
    } else {
        ctx->opponentMons[index].pid += HALL_PERSONALITY_STEP;
    }
    return CalcShininessByOtIdAndPersonality(ctx->opponentMons[index].otId, ctx->opponentMons[index].pid);
}
