#ifndef POKEHEARTGOLD_BATTLE_CASTLE_H
#define POKEHEARTGOLD_BATTLE_CASTLE_H

#include "frontier/frontier_battle.h"

typedef struct CastleContext {
    u8 unk0[0x10];
    u8 type;
    u8 battleIndex;
    u8 unk12[0x16];
    Party *playerParty;
    Party *opponentParty;
    u16 trainerIds[14];
    u8 unk4C[0x9DC];
} CastleContext;

u8 BattleCastle_GetMonCount(u8 type, BOOL bothTrainers);
u8 BattleCastle_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleCastle_NewBattleSetup(CastleContext *ctx, FrontierLaunchArgs *args);
u32 ov80_02237E88(CastleContext *ctx);

#endif // POKEHEARTGOLD_BATTLE_CASTLE_H
