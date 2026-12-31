#ifndef POKEHEARTGOLD_FRONTIER_BATTLE_H
#define POKEHEARTGOLD_FRONTIER_BATTLE_H

#include "global.h"

#include "battle/battle_setup.h"
#include "frontier/frontier.h"

#include "filesystem_files_def.h"
#include "scrcmd_9.h"

#define FRONTIER_MODE_SINGLE 0
#define FRONTIER_MODE_DOUBLE 1
#define FRONTIER_MODE_LINK_2 2
#define FRONTIER_MODE_LINK_3 3

#define FRONTIER_LEVEL_CODE_50  120
#define FRONTIER_LEVEL_CODE_100 121

typedef struct FrontierTrainerRange {
    u16 lower;
    u16 upper;
    u16 lastLower;
    u16 lastUpper;
} FrontierTrainerRange;

extern const FrontierTrainerRange gBattleFactoryTrainerRanges[8];

void BattleFactory_SelectTrainers(u8 type, u32 set, u16 *trainerIds, int count);
void BattleCastle_SelectTrainers(u8 type, u32 set, u16 *trainerIds, int count);
void BattleArcade_SelectTrainers(u8 type, u32 set, u16 *trainerIds, int count);
void FrontierMon_InitTeam(FrontierMon *mons, const u16 *monIds, const u8 *ivs, const u32 *pids, u32 *generatedPids, int count, enum HeapID heapID, NarcId narc);
void Frontier_GenerateOpponentMons(u8 count, u16 trainerId, u16 partnerId, u16 *monIds, FrontierMon *mons, u8 *ivs, u32 *pids, u8 multiplayer);

void ov80_02229EF4(void *dest, u32 index, NarcId narc);
u16 *ov80_02229F04(FrontierTrainerHeader *trainer, u16 trainerId, enum HeapID heapID, NarcId narc);

u32 FrontierMon_Init(FrontierMon *mon, u16 monId, u32 otId, u32 pid, u8 iv, u8 replacementItemIndex, BOOL replaceItem, enum HeapID heapID, NarcId narc);
u32 FrontierMon_InitWithRandomOT(FrontierMon *mon, u16 monId, int index, u8 iv, u32 pid, enum HeapID heapID, NarcId narc);
void FrontierMon_CopyToPokemon(const FrontierMon *frontierMon, Pokemon *mon, int level);
void FrontierTrainer_CopyToBattleSetup(BattleSetup *setup, const FrontierTrainerHeader *trainer, int numMons, int battler, enum HeapID heapID);
BattleSetup *BattleTower_NewBattleSetup(FrontierFieldSystem *frontierFsys, FrontierLaunchArgs *args);

#endif // POKEHEARTGOLD_FRONTIER_BATTLE_H
