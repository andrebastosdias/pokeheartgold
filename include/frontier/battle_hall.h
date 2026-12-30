#ifndef POKEHEARTGOLD_BATTLE_HALL_H
#define POKEHEARTGOLD_BATTLE_HALL_H

#include "frontier/frontier_battle.h"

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
    u8 unk8[0x10];
    union {
        struct {
            u16 trainerIds[20];
            u8 unk40[0x220];
        };
        u16 trainerData[0x248 / sizeof(u16)];
    };
    u8 partyMonIndexes[2];
    u8 unk262[6];
    u16 monIds[20];
    FrontierMon opponentMons[20];
    u8 unk6F0[5];
    u8 selectedType;
    u8 unk6F6[6];
    SaveData *saveData;
    u8 unk700[4];
    u8 ranks[4][9];
    u8 unk728[0x670];
} HallContext;

u8 BattleHall_GetMonCount(u8 type);
u8 BattleHall_GetOpponentMonCount(u8 type);
BattleSetup *BattleHall_NewBattleSetup(HallContext *ctx, FrontierLaunchArgs *args);
u32 BattleHall_GetBattleType(u8 type);
u16 ov80_022379C8(HallContext *ctx);
BOOL BattleHall_ChangePersonalityAndCheckShiny(HallContext *ctx, int index);
void BattleHall_GenerateOpponentMons(FrontierMon *mons, int rank, u16 trainerId, const u16 *monIds, int count, enum HeapID heapID, NarcId narc);
int BattleHall_GetOpponentLevel(HallContext *ctx, int rank);
u32 BattleHall_GetOpponentIV(u32 rank);
u32 BattleHall_ClampRank(u32 rank);
u32 BattleHall_GetAIFlags(HallContext *ctx, int index, int rank);

#endif // POKEHEARTGOLD_BATTLE_HALL_H
