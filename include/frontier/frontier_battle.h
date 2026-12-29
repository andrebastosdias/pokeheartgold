#ifndef POKEHEARTGOLD_FRONTIER_BATTLE_H
#define POKEHEARTGOLD_FRONTIER_BATTLE_H

#include "global.h"

#include "battle/battle_setup.h"
#include "frontier/frontier.h"

#include "scrcmd_9.h"

#define FRONTIER_LEVEL_CODE_50  120
#define FRONTIER_LEVEL_CODE_100 121

void FrontierMon_CopyToPokemon(const FrontierMon *frontierMon, Pokemon *mon, int level);
void FrontierTrainer_CopyToBattleSetup(BattleSetup *setup, const FrontierTrainerHeader *trainer, int numMons, int battler, enum HeapID heapID);
BattleSetup *BattleTower_NewBattleSetup(FrontierFieldSystem *frontierFsys, FrontierLaunchArgs *args);

#endif // POKEHEARTGOLD_FRONTIER_BATTLE_H
