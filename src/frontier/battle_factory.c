#include "frontier/battle_factory.h"

#include "heap.h"
#include "party.h"
#include "pokemon.h"
#include "unk_02034354.h"
#include "unk_02035900.h"
#include "use_item_on_mon.h"

static u32 BattleFactory_GetBattleType(u8 type);

BattleSetup *BattleFactory_NewBattleSetup(FactoryContext *ctx, FrontierLaunchArgs *args) {
    int i;
    FrontierTrainerHeader trainer;
    u8 playerCount = BattleFactory_GetMonCount(ctx->type);
    u8 opponentCount = BattleFactory_GetOpponentMonCount(ctx->type, FALSE);

    HealParty(ctx->playerParty);
    HealParty(ctx->opponentParty);

    BattleSetup *setup = BattleSetup_New(HEAP_ID_FIELD2, BattleFactory_GetBattleType(ctx->type));
    sub_02051D18(setup, NULL, args->saveData, args->mapId, args->bagCursor, args->unk1C);
    setup->battleBg = BATTLE_BG_BATTLE_FACTORY;
    setup->terrain = TERRAIN_BATTLE_FACTORY;

    Party_InitWithMaxSize(setup->party[BATTLER_PLAYER], playerCount);
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < playerCount; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(ctx->playerParty, i), mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_PLAYER);
    }
    Heap_Free(mon);
    BattleSetup_SetAllySideBattlersToPlayer(setup);

    Heap_Free(ov80_02229F04(&trainer, ctx->trainerIds[ctx->battleIndex], HEAP_ID_FIELD2, NARC_a_2_0_2));
    FrontierTrainer_CopyToBattleSetup(setup, &trainer, opponentCount, BATTLER_ENEMY, HEAP_ID_FIELD2);
    Party_InitWithMaxSize(setup->party[BATTLER_ENEMY], BattleFactory_GetOpponentMonCount(ctx->type, FALSE));
    for (i = 0; i < BATTLER_MAX; i++) {
        setup->trainer[i].data.aiFlags = BattleFactory_GetAIFlags(ctx);
    }
    mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < opponentCount; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(ctx->opponentParty, i), mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_ENEMY);
    }
    Heap_Free(mon);

    switch (ctx->type) {
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        BattleSetup_SetAllySideBattlersToPlayer(setup);
        PlayerProfile_Copy(sub_02034818(1 - sub_0203769C()), setup->profile[BATTLER_PLAYER2]);
        Heap_Free(ov80_02229F04(&trainer, ctx->trainerIds[ctx->battleIndex + 7], HEAP_ID_FIELD2, NARC_a_2_0_2));
        FrontierTrainer_CopyToBattleSetup(setup, &trainer, opponentCount, BATTLER_ENEMY2, HEAP_ID_FIELD2);
        Party_InitWithMaxSize(setup->party[BATTLER_ENEMY2], BattleFactory_GetOpponentMonCount(ctx->type, FALSE));
        mon = AllocMonZeroed(HEAP_ID_FIELD2);
        for (i = 0; i < opponentCount; i++) {
            CopyPokemonToPokemon(Party_GetMonByIndex(ctx->opponentParty, opponentCount + i), mon);
            BattleSetup_AddMonToParty(setup, mon, BATTLER_ENEMY2);
        }
        Heap_Free(mon);
        break;
    }
    return setup;
}

static u32 BattleFactory_GetBattleType(u8 type) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    case FRONTIER_MODE_DOUBLE:
        return BATTLE_TYPE_FRONTIER_DOUBLES;
    case FRONTIER_MODE_LINK_2:
        return BATTLE_TYPE_FRONTIER_DOUBLES | BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI;
    case FRONTIER_MODE_LINK_3:
        return BATTLE_TYPE_FRONTIER_DOUBLES | BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI;
    default:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    }
}
