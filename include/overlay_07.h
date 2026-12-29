#ifndef POKEHEARTGOLD_OVERLAY_07_H
#define POKEHEARTGOLD_OVERLAY_07_H

#include "battle/battle.h"

typedef struct {
    int battlerType;
    int ballTypeOverride;
    Pokemon *mon;
} BallCapsuleConfig;

typedef struct BallCapsuleSealEffect BallCapsuleSealEffect;

typedef struct BattleSpriteData {
    int battler;
    int unk4;
    UnkBattleSystemSub1D0 *unk8[BATTLER_MAX];
    void *pokepics[BATTLER_MAX];
    u16 species[BATTLER_MAX];
    u8 genders[BATTLER_MAX];
    u8 isShiny[BATTLER_MAX];
    u8 formNums[BATTLER_MAX];
    u32 personalities[BATTLER_MAX];
    u8 battlerTypes[BATTLER_MAX];
} BattleSpriteData;

u32 *ov07_0221BEDC(enum HeapID heapID);
BOOL ov07_0221BFE0(u32 *data);
BOOL ov07_0221C394(u32 *animation);
BOOL ov07_0221C3B0(u32 *animation);
BOOL ov07_0221C3C0(u32 *animation);
void *ov07_0221FDFC(BattleSystem *battleSystem, enum HeapID heapID);
void ov07_0221FE08(void *data);
void ov07_0223494C(BattleSpriteData *data, enum HeapID heapID);
void ov07_02234A20(BattleSpriteData *data, enum HeapID heapID);
void UnkBallData_SetBallAnimation(UnkBallData *data, s32 ballAnim);
BOOL ov07_02232F60(UnkBallData *data, s32 ballAnim_Unused); // IsBallAnimationPlaying?
UnkBallData *ov07_02233DB8(BallThrow *unkStruct_134);       // unkBallData_Init?
void ov07_02233ECC(UnkBallData *data);                      // unkBallData_Destroy?
void ov07_02233EFC(UnkBallData *data, int mode);
s32 ov07_02233F20(UnkBallData *data);
void ov07_0223449C(UnkBallData *data, BOOL draw);
void ov07_022344A8(UnkBallData *data, s16 x, s16 y);
void ov07_022344C0(UnkBallData *data, int value);
void ov07_022344C4(UnkBallData *data, u32 priority);
void ov07_022344D0(UnkBallData *data, int priority);
void ov07_022344DC(UnkBallData *data, int value);
int ov07_022344E4(s16 x1, s16 y1, s16 x2, s16 y2);
BallCapsuleSealEffect *ov07_02232694(enum HeapID heapId, const BallCapsuleConfig *cfg);
void ov07_022329B0(BallCapsuleSealEffect *sealEffect);
BOOL ov07_02232A04(BallCapsuleSealEffect *sealEffect);
void ov07_02232A44(BallCapsuleSealEffect *sealEffect);
BOOL ov07_02233EA0(UnkBallData *data);
BOOL ov07_02233E88(UnkBallData *data);
void ov07_02232AB8(BallCapsuleSealEffect *sealEffect);
BOOL ov07_02232A54(BallCapsuleSealEffect *sealEffect);
int ov07_02234B5C(int battlerType, int a1);

#endif // POKEHEARTGOLD_OVERLAY_07_H
