#ifndef POKEHEARTGOLD_BATTLE_HALL_H
#define POKEHEARTGOLD_BATTLE_HALL_H

#include "constants/pokemon.h"

#include "frontier/frontier_battle.h"

#define HALL_TRAINER_COUNT 300
#define HALL_MON_COUNT     477

typedef struct BattleHallMonRange {
    u16 first;
    u16 last;
} BattleHallMonRange;

extern const BattleHallMonRange gBattleHallBossMonRanges[4];
extern const BattleHallMonRange gBattleHallMonRanges[10];
extern const u16 gBattleHallTypeClasses[NUMBER_OF_MON_TYPES][4];
extern const u16 gBattleHallRankClasses[10][8];
extern const u16 gBattleHallTrainerClasses[HALL_TRAINER_COUNT];

typedef struct BattleHallMonTable {
    u16 species[HALL_MON_COUNT];
    u16 types[HALL_MON_COUNT][2];
} BattleHallMonTable;

extern const BattleHallMonTable gBattleHallMons;

typedef struct BattleHallRankData {
    u8 unk0;
    u8 iv;
    u8 unk2[2];
} BattleHallRankData;

extern const BattleHallRankData gBattleHallRankData[10];

typedef struct HallContext {
    u8 unk0[4];
    u8 type;
    u8 battleIndex;
    u8 unk6;
    u8 opponentLevel;
    u16 winStreak;
    u16 setIndex;
    fx32 levelSqrt;
    u8 unk10[8];
    union {
        struct {
            u16 trainerIds[20];
            u8 unk40[0x220];
        };
        u16 trainerData[0x248 / sizeof(u16)];
    };
    u8 partyMonIndexes[2];
    u8 unk262[2];
    Party *playerParty;
    u16 monIds[20];
    FrontierMon opponentMons[20];
    u8 unk6F0[4];
    u8 monType;
    u8 selectedType;
    u8 unk6F6[6];
    SaveData *saveData;
    u8 unk700[4];
    u8 ranks[4][9];
    u8 unk728[0x65C];
    u16 partnerLevel;
    u8 unkD86[0x12];
} HallContext;

void BattleHall_PrepareRoster(HallContext *ctx, u16 unused);
void BattleHall_SelectTrainerClasses(u8 typeIndex, int count, u8 rank, u8 battleIndex, u16 *trainerIds);
void BattleHall_SelectTrainers(u8 type, int count, u16 setIndex, u8 rank, u8 battleIndex, u16 *trainerIds);
void BattleHall_SelectMonIds(u8 count, u8 monType, u8 rank, u8 battleIndex, u16 species, u16 *monIds, u8 boss);
u32 BattleHall_GetBossRank(HallContext *ctx);
u8 BattleHall_GetMonCount(u8 type);
u8 BattleHall_GetOpponentMonCount(u8 type);
BattleSetup *BattleHall_NewBattleSetup(HallContext *ctx, FrontierLaunchArgs *args);
u32 BattleHall_GetBattleType(u8 type);
BOOL BattleHall_MultiplayerCheck(u8 type);
u16 BattleHall_GetHighestLevel(HallContext *ctx);
fx32 BattleHall_GetLevelSqrt(u32 level);
void BattleHall_InitLevelScaling(HallContext *ctx);
u16 BattleHall_CalcOpponentLevel(HallContext *ctx);
BOOL BattleHall_ChangePersonalityAndCheckShiny(HallContext *ctx, int index);
void BattleHall_GenerateOpponentMons(FrontierMon *mons, int rank, u16 trainerId, const u16 *monIds, int count, enum HeapID heapID, NarcId narc);
int BattleHall_GetOpponentLevel(HallContext *ctx, int rank);
u32 BattleHall_GetOpponentIV(u32 rank);
u32 BattleHall_ClampRank(u32 rank);
u32 BattleHall_GetAIFlags(HallContext *ctx, int index, int rank);

#endif // POKEHEARTGOLD_BATTLE_HALL_H
