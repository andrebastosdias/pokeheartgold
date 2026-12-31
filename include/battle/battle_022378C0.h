#ifndef POKEHEARTGOLD_BATTLE_022378C0_H
#define POKEHEARTGOLD_BATTLE_022378C0_H

#include "battle.h"
#include "battle_setup.h"
#include "overlay_manager.h"

extern const u8 sSoloTypes[2];
extern const u8 sLinkSoloTypes[2][2];
extern const u8 sLinkDoubleTypes[2][BATTLER_MAX];
extern const u8 sLinkMultiTypes[BATTLER_MAX][BATTLER_MAX];

BOOL Battle_Run(OverlayManager *man, int *state);
void ov12_02237B0C(BattleSystem *battleSystem);
void ov12_02237B6C(BattleSystem *battleSystem);
void ov12_02237BB8(BattleSystem *battleSystem);
void ov12_02237CC4(BattleSystem *battleSystem);
void ov12_02237D00(BattleSystem *battleSystem);
void ov12_02237ED0(BattleSystem *battleSystem, BOOL useTrainerAIOverlay);
void ov12_02237F18(OverlayManager *man);
BOOL ov12_02238358(OverlayManager *man);
void ov12_0223843C(OverlayManager *man);
void ov12_02238A68(BattleSystem *battleSystem, BattleSetup *setup);
BOOL ov12_022395BC(int trainerClass);
GF3DVramMan *ov12_02239644(void);
void ov12_022396E8(GF3DVramMan *vramMan);
void ov12_022396F0(void);
void ov12_02239730(void *data);
void ov12_022397E4(void *data);
void ov12_02239810(SysTask *task, void *data);
void ov12_02239854(SysTask *task, void *data);
void ov12_0223998C(SysTask *task, void *data);
void ov12_022399BC(void);
void ov12_022399D4(OverlayManager *man, BattleSetup *setup);
BOOL ov12_02239C28(OverlayManager *man);
void ov12_0223A088(OverlayManager *man);
BOOL ov12_0223A0D4(OverlayManager *man);
BOOL ov12_0223A218(OverlayManager *man);
BOOL ov12_0223A260(OverlayManager *man);
BOOL ov12_0223A3A8(OverlayManager *man);
BOOL ov12_0223A3F0(OverlayManager *man);
BOOL ov12_0223A5E4(OverlayManager *man);
void ov12_0223A620(BattleSystem *battleSystem);
void ov12_0223A664(BattleSystem *battleSystem, BattleSetup *setup);

// the following functions are static and have yet to be decompiled
void ov12_022387AC(BattleSystem *battleSystem, BgConfig *bgConfig);
void ov12_022389B8(BattleSystem *battleSystem);
void ov12_0223A7A0(void);
void BgConfig_CleanupBattleMenuBackgrounds(BgConfig *bgConfig);

// the following functions aren't static/haven't been checked to their status and are yet to be decompiled
void ov12_02238A30(BgConfig *config);
void ov12_02238A64(BattleSystem *battleSystem);

#endif
