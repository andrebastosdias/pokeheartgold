#ifndef POKEHEARTGOLD_BATTLE_FACTORY_H
#define POKEHEARTGOLD_BATTLE_FACTORY_H

#include "frontier/frontier_battle.h"

typedef struct FactoryContext {
    u8 unk0[4];
    u8 type;
    u8 unk5;
    u8 battleIndex;
    u8 unk7[7];
    u16 setIndex;
    u8 unk10[8];
    u16 trainerIds[14];
    u8 unk34[0x4A0];
    Party *playerParty;
    Party *opponentParty;
    u8 unk4DC[0xA2];
    u16 partnerSetIndex;
    u8 unk580[0x188];
} FactoryContext;

u8 BattleFactory_GetMonCount(u8 type);
u8 BattleFactory_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleFactory_NewBattleSetup(FactoryContext *ctx, FrontierLaunchArgs *args);
BOOL BattleFactory_MultiplayerCheck(u8 type);
u32 BattleFactory_GetAIFlags(FactoryContext *ctx);
u32 BattleFactory_GetEffectiveSetIndex(FactoryContext *ctx);

#endif // POKEHEARTGOLD_BATTLE_FACTORY_H
