#include "frontier/frontier_battle.h"

#include "heap.h"
#include "party.h"
#include "pokemon.h"

#define MAX_BATTLE_TOWER_LEVEL 50

static void BattleTower_InitTrainer(BattleSetup *setup, const FrontierTrainer *trainer, int numMons, int battler, enum HeapID heapID);
static u32 BattleTower_GetBattleType(u32 towerMode);

BattleSetup *BattleTower_NewBattleSetup(FrontierFieldSystem *frontierFsys, FrontierLaunchArgs *args) {
    s32 i;
    BattleSetup *setup = BattleSetup_New(frontierFsys->heapID, BattleTower_GetBattleType(frontierFsys->towerMode));
    Party *party = SaveArray_Party_Get(args->saveData);
    sub_02051D18(setup, NULL, args->saveData, args->mapId, args->bagCursor, args->unk1C);
    setup->battleBg = BATTLE_BG_BATTLE_TOWER;
    setup->terrain = TERRAIN_BATTLE_TOWER;

    Pokemon *mon = AllocMonZeroed(frontierFsys->heapID);
    Party_InitWithMaxSize(setup->party[BATTLER_PLAYER], frontierFsys->numMons);
    for (i = 0; i < frontierFsys->numMons; i++) {
        CopyPokemonToPokemon(Party_GetMonByIndex(party, frontierFsys->partyMonIndexes[i]), mon);
        if (GetMonData(mon, MON_DATA_LEVEL, NULL) > MAX_BATTLE_TOWER_LEVEL) {
            u32 exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), MAX_BATTLE_TOWER_LEVEL);
            SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
            CalcMonLevelAndStats(mon);
        }
        BattleSetup_AddMonToParty(setup, mon, BATTLER_PLAYER);
    }
    Heap_Free(mon);
    BattleSetup_SetAllySideBattlersToPlayer(setup);

    BattleTower_InitTrainer(setup, &frontierFsys->opponents[0], frontierFsys->numMons, BATTLER_ENEMY, frontierFsys->heapID);
    for (i = 0; i < BATTLER_MAX; i++) {
        setup->trainer[i].data.aiFlags = 7;
    }
    switch (frontierFsys->towerMode) {
    case TOWER_MODE_MULTI:
        BattleTower_InitTrainer(setup, &frontierFsys->frontierStatTrainers[frontierFsys->multiBattleAllyID], frontierFsys->numMons, BATTLER_PLAYER2, frontierFsys->heapID);
        // fallthrough
    case TOWER_MODE_LINK:
    case TOWER_MODE_6:
        BattleTower_InitTrainer(setup, &frontierFsys->opponents[1], frontierFsys->numMons, BATTLER_ENEMY2, frontierFsys->heapID);
        break;
    }
    return setup;
}

static void BattleTower_InitTrainer(BattleSetup *setup, const FrontierTrainer *trainer, int numMons, int battler, enum HeapID heapID) {
    FrontierTrainer_CopyToBattleSetup(setup, &trainer->header, numMons, battler, heapID);
    Pokemon *mon = AllocMonZeroed(heapID);
    for (s32 i = 0; i < numMons; i++) {
        FrontierMon_CopyToPokemon(&trainer->frontierMons[i], mon, FRONTIER_LEVEL_CODE_50);
        Party_AddMon(setup->party[battler], mon);
    }
    Heap_Free(mon);
}

static u32 BattleTower_GetBattleType(u32 towerMode) {
    switch (towerMode) {
    case TOWER_MODE_SINGLE:
    case TOWER_MODE_WIFI:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    case TOWER_MODE_DOUBLE:
        return BATTLE_TYPE_FRONTIER_DOUBLES;
    case TOWER_MODE_MULTI:
        return BATTLE_TYPE_FRONTIER_WITH_AI_PARTNER;
    case TOWER_MODE_LINK:
    case TOWER_MODE_6:
        return BATTLE_TYPE_FRONTIER_DOUBLES | BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI;
    default:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    }
}
