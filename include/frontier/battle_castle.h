#ifndef POKEHEARTGOLD_BATTLE_CASTLE_H
#define POKEHEARTGOLD_BATTLE_CASTLE_H

#include "frontier/frontier_battle.h"

typedef struct CastleContext {
    u8 unk0[0x10];
    u8 type;
    u8 battleIndex;
    u8 unk12[4];
    u16 setIndex;
    u8 unk18[0x10];
    Party *playerParty;
    Party *opponentParty;
    u16 trainerIds[14];
    u8 unk4C[0x9C6];
    u16 partnerSetIndex;
    u8 unkA14[0x14];
} CastleContext;

u8 BattleCastle_GetMonCount(u8 type, BOOL bothTrainers);
u8 BattleCastle_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleCastle_NewBattleSetup(CastleContext *ctx, FrontierLaunchArgs *args);
BOOL BattleCastle_MultiplayerCheck(u8 type);
u32 BattleCastle_GetAIFlags(CastleContext *ctx);
u32 BattleCastle_GetEffectiveSetIndex(CastleContext *ctx);

#endif // POKEHEARTGOLD_BATTLE_CASTLE_H
