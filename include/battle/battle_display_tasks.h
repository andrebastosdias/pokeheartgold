#ifndef POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H
#define POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H

#include "battle/battle.h"
#include "battle/battle_message_structs.h"

#include "overlay_07.h"

typedef struct BattleTrainerEncounterTask {
    BattleSystem *battleSystem;
    Pokepic *pokepic;
    UnkBattleSystemSub17C *background;
    ManagedSprite *sprite;
    u8 command;
    u8 battler;
    u8 state;
    u8 facing;
    s16 targetX;
    u16 flashStarted : 1;
    int battlerType;
    int delay;
    int scrollSteps;
} BattleTrainerEncounterTask;

typedef struct BattleMoveAnimationTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    Pokepic *pokepic;
    u32 *animation;
    MoveAnimation move;
    u8 command;
    u8 battler;
    u8 state;
    u8 disableHpBars;
    u8 maskG3Updates;
} BattleMoveAnimationTask;

typedef struct BattleFlickerTask {
    BattleSystem *battleSystem;
    Pokepic *pokepic;
    u8 battler;
    u8 count;
    u8 delay;
} BattleFlickerTask;

typedef struct BattleFadeTask {
    BattleSystem *battleSystem;
    u8 command;
    u8 battler;
    u8 state;
} BattleFadeTask;

typedef struct BattleVanishTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    MoveAnimation move;
    u8 command;
    u8 battler;
    u8 state;
    u8 toggle;
    BOOL isSubstitute;
} BattleVanishTask;

typedef struct BattleMosaicTask {
    BattleSystem *battleSystem;
    Pokepic *pokepic;
    u8 command;
    u8 battler;
    u8 state;
    u8 intensity;
    u8 timer;
    u8 wait;
} BattleMosaicTask;

typedef struct BattlePartyGaugeTask {
    BattleSystem *battleSystem;
    u8 command;
    u8 battler;
    u8 battlerType;
    u8 state;
    u8 status[PARTY_SIZE];
    u8 switching;
} BattlePartyGaugeTask;

typedef struct BattleFaintTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    Pokepic *pokepic;
    MoveAnimation animation;
    u8 command;
    u8 battler;
    u8 state;
    u8 facing;
    u16 species;
    u8 gender;
    u8 form;
    u32 personality;
    u16 isSubstitute;
    u16 isTransformed;
} BattleFaintTask;

typedef struct BattleMessageTask {
    BattleSystem *battleSystem;
    u8 command;
    u8 battler;
    u8 printer;
} BattleMessageTask;

typedef struct BattleAlertTask {
    BattleSystem *battleSystem;
    u8 command;
    u8 battler;
    u8 printer;
    u8 state;
    u8 delay;
} BattleAlertTask;

void ov12_0225CE28(SysTask *task, void *taskData);
void ov12_0225DA18(SysTask *task, void *taskData);
void ov12_0225DA8C(SysTask *task, void *taskData);
void ov12_0225FD14(SysTask *task, void *taskData);
void ov12_0225FF80(SysTask *task, void *taskData);
void ov12_0225FFDC(SysTask *task, void *taskData);
void ov12_022600F0(SysTask *task, void *taskData);
void ov12_0226037C(SysTask *task, void *taskData);
void ov12_02260418(SysTask *task, void *taskData);
void ov12_022605D0(SysTask *task, void *taskData);
void ov12_02260614(SysTask *task, void *taskData);
void ov12_02260B30(SysTask *task, void *taskData);
void ov12_02260BA0(SysTask *task, void *taskData);
void ov12_02260C58(SysTask *task, void *taskData);
ManagedSprite *ov12_02261B2C(BattleSystem *battleSystem, int position, int trainerClass, int battlerType, BOOL useAlternate, s16 x, s16 y);
void ov12_02261B80(BattleSystem *battleSystem, OpponentData *opponentData, u32 *animation, MoveAnimation *move);
void ov12_02261CA8(BattleSystem *battleSystem, MoveAnimation *move, BattleSpriteData *data, int battler);
void ov12_02261D30(u8 *disableHpBars, u8 *maskG3Updates, int animMode, int secondaryAnimID, u16 move);
BOOL ov12_02261DC8(BattleTrainerEncounterTask *data, ManagedSprite *sprite);
u8 ov12_02261EF0(BattleSystem *battleSystem, int battler, u8 trainerClass);

#endif // POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H
