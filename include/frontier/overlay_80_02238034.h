#ifndef POKEHEARTGOLD_OVERLAY_80_02238034_H
#define POKEHEARTGOLD_OVERLAY_80_02238034_H

#include "frontier/frontier.h"
#include "frontier/overlay_80_022340E8.h"

void BattleArcade_ReceivePartnerParty(int netId, int size, void *data, void *context);
void BattleArcade_InitRoster(ArcadeContext *ctx);
int BattleArcade_GetLevel(ArcadeContext *ctx);
u8 BattleArcade_GetMonCount(u8 type, BOOL bothTrainers);
u8 BattleArcade_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleArcade_NewBattleSetup(ArcadeContext *ctx, FrontierLaunchArgs *args);
u32 BattleArcade_GetAIFlags(ArcadeContext *ctx);
u32 BattleArcade_GetEffectiveSetIndex(ArcadeContext *ctx);
u32 ov80_02238430(ArcadeContext *ctx, u8 a1);
BOOL BattleArcade_MultiplayerCheck(int type);
u32 ov80_022384BC(u8 a0);
void BattleArcade_BuildOpponentParty(ArcadeContext *ctx);

#endif
