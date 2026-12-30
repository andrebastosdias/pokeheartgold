#include "frontier/frontier_battle.h"
#include "frontier/overlay_80_02238034.h"

#include "heap.h"
#include "party.h"
#include "pokemon.h"
#include "unk_02034354.h"
#include "unk_02035900.h"
#include "use_item_on_mon.h"

static u32 BattleArcade_GetBattleType(u8 type);

u8 BattleArcade_GetMonCount(u8 type, BOOL bothTrainers) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
    case FRONTIER_MODE_DOUBLE:
        return 3;
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        if (bothTrainers == FALSE) {
            return 2;
        } else {
            return 4;
        }
    default:
        GF_ASSERT(FALSE);
        return 3;
    }
}

u8 BattleArcade_GetOpponentMonCount(u8 type, BOOL bothTrainers) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
    case FRONTIER_MODE_DOUBLE:
        return 3;
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        if (bothTrainers == FALSE) {
            return 2;
        } else {
            return 4;
        }
    default:
        GF_ASSERT(FALSE);
        return 3;
    }
}

BattleSetup *BattleArcade_NewBattleSetup(ArcadeContext *ctx, FrontierLaunchArgs *args) {
    int i;
    FrontierTrainerHeader trainer;
    u8 playerCount = BattleArcade_GetMonCount(ctx->type, FALSE);
    u8 opponentCount = BattleArcade_GetOpponentMonCount(ctx->type, FALSE);

    BattleSetup *setup = BattleSetup_New(HEAP_ID_FIELD2, BattleArcade_GetBattleType(ctx->type));
    sub_02051D18(setup, NULL, args->saveData, args->mapId, args->bagCursor, args->unk1C);
    setup->battleBg = BATTLE_BG_BATTLE_ARCADE;
    setup->terrain = TERRAIN_BATTLE_ARCADE;

    setup->weatherType = ctx->weather;
    Party *playerParty = ctx->playerParty;
    Party *opponentParty = ctx->opponentParty;
    if (ctx->boardEvent == ARCADE_EVENT_SWAP_PARTIES) {
        playerParty = ctx->opponentParty;
        opponentParty = ctx->playerParty;
    }

    Party_InitWithMaxSize(setup->party[BATTLER_PLAYER], playerCount);
    u8 firstSlot;
    if (sub_0203769C() == 0) {
        firstSlot = 0;
    } else {
        firstSlot = 2;
    }
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < playerCount; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(playerParty, firstSlot + i), mon);
        BattleSetup_AddMonToParty(setup, mon, BATTLER_PLAYER);
    }
    Heap_Free(mon);
    BattleSetup_SetAllySideBattlersToPlayer(setup);

    Heap_Free(ov80_02229F04(&trainer, ctx->trainerIds[ctx->battleIndex], HEAP_ID_FIELD2, NARC_a_2_0_2));
    FrontierTrainer_CopyToBattleSetup(setup, &trainer, opponentCount, BATTLER_ENEMY, HEAP_ID_FIELD2);
    Party_InitWithMaxSize(setup->party[BATTLER_ENEMY], BattleArcade_GetOpponentMonCount(ctx->type, FALSE));
    for (i = 0; i < BATTLER_MAX; i++) {
        setup->trainer[i].data.aiFlags = BattleArcade_GetAIFlags(ctx);
    }
    mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (i = 0; i < opponentCount; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(opponentParty, i), mon);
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
        Party_InitWithMaxSize(setup->party[BATTLER_ENEMY2], BattleArcade_GetOpponentMonCount(ctx->type, FALSE));
        mon = AllocMonZeroed(HEAP_ID_FIELD2);
        for (i = 0; i < opponentCount; i++) {
            CopyPokemonToPokemon(Party_GetMonByIndex(opponentParty, opponentCount + i), mon);
            BattleSetup_AddMonToParty(setup, mon, BATTLER_ENEMY2);
        }
        Heap_Free(mon);
        break;
    }
    HealParty(ctx->playerParty);
    HealParty(ctx->opponentParty);
    return setup;
}

static u32 BattleArcade_GetBattleType(u8 type) {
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
