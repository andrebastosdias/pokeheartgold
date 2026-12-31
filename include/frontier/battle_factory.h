#ifndef POKEHEARTGOLD_BATTLE_FACTORY_H
#define POKEHEARTGOLD_BATTLE_FACTORY_H

#include "frontier/frontier_battle.h"

typedef struct FactoryContext {
    u8 unk0[4];
    u8 type;
    u8 levelMode;
    u8 battleIndex;
    u8 unk7;
    u16 swapCount;
    u8 unkA[4];
    u16 setIndex;
    u8 unk10[8];
    u16 trainerIds[14];
    u8 unk34[0x220];
    u16 rentalIds[6];
    u8 rentalIVs[6];
    u8 unk266[2];
    u32 rentalPids[6];
    FrontierMon rentals[6];
    u8 unk3D0[2];
    u16 opponentIds[4];
    u8 opponentIVs[4];
    u8 unk3DE[2];
    u32 opponentPids[4];
    FrontierMon opponents[4];
    u8 unk4D0[4];
    Party *playerParty;
    Party *opponentParty;
    u16 selection[6];
    u16 playerIds[6];
    void *save;
    SaveData *saveData;
    u8 unk4FC[0x82];
    u16 partnerSetIndex;
    u16 partnerSwapCount;
    u16 unk582;
    u16 partnerRentalIds[6];
    u8 partnerRentalIVs[6];
    u8 unk596[2];
    u32 partnerRentalPids[6];
    FrontierMon partnerRentals[6];
    u8 unk700[8];
} FactoryContext;

typedef struct FactoryMonRange {
    u16 trainerLimit;
    u16 lower;
    u16 upper;
    u8 iv;
    u8 canUpgrade;
} FactoryMonRange;

extern const int gBattleFactorySwapThresholds[5];
extern const FactoryMonRange gBattleFactoryOpenRentals[10];
extern const FactoryMonRange gBattleFactoryLevel50[10];
extern const FactoryMonRange gBattleFactoryOpenOpponents[10];

void ov80_0222A3BC(SaveData *saveData, Party *party, Pokemon *mon);
const FactoryMonRange *BattleFactory_GetOpponentRange(int trainerId, int levelMode);
const FactoryMonRange *BattleFactory_GetRentalRange(int set, int levelMode);
BOOL BattleFactory_SelectMonIds(const u16 *species, const u16 *items, int excludedCount, int count, u16 *ids, enum HeapID heapID, const FactoryMonRange *range, u16 swaps, u8 *ivs);
void BattleFactory_GenerateRentals(int set, int levelMode, u16 *ids, FrontierMon *mons, u8 *ivs, u32 *pids, u16 swaps, const u16 *species, const u16 *items);
void BattleFactory_GenerateOpponents(u8 count, int trainerId, int levelMode, const FrontierMon *rentals, u16 *ids, FrontierMon *mons, u8 *ivs, u32 *pids, int rentalCount);
int BattleFactory_GetLevel(FactoryContext *ctx);
void BattleFactory_RestoreRentals(FactoryContext *ctx);
void BattleFactory_RestorePartnerParty(FactoryContext *ctx);
void BattleFactory_InitRentals(FactoryContext *ctx);
void BattleFactory_ShuffleRental(FactoryContext *ctx, int slot, BOOL partner);
void BattleFactory_BuildParties(FactoryContext *ctx);
void BattleFactory_SelectNextOpponents(FactoryContext *ctx);
void BattleFactory_SwapRental(FactoryContext *ctx);
void BattleFactory_BuildOpponentParty(FactoryContext *ctx);
void BattleFactory_IncrementSwapCount(FactoryContext *ctx);

u8 BattleFactory_GetMonCount(u8 type);
u8 BattleFactory_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleFactory_NewBattleSetup(FactoryContext *ctx, FrontierLaunchArgs *args);
BOOL BattleFactory_MultiplayerCheck(u8 type);
u32 BattleFactory_GetAIFlags(FactoryContext *ctx);
u32 BattleFactory_GetEffectiveSetIndex(FactoryContext *ctx);

#endif // POKEHEARTGOLD_BATTLE_FACTORY_H
