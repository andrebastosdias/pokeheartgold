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
void ov12_022600F0(SysTask *task, void *taskData);
void ov12_022605D0(SysTask *task, void *taskData);
void ov12_02260614(SysTask *task, void *taskData);
ManagedSprite *ov12_02261B2C(BattleSystem *battleSystem, int position, int trainerClass, int battlerType, BOOL useAlternate, s16 x, s16 y);
void ov12_02261B80(BattleSystem *battleSystem, OpponentData *opponentData, u32 *animation, MoveAnimation *move);
void ov12_02261CA8(BattleSystem *battleSystem, MoveAnimation *move, BattleSpriteData *data, int battler);
BOOL ov12_02261DC8(BattleTrainerEncounterTask *data, ManagedSprite *sprite);
u8 ov12_02261EF0(BattleSystem *battleSystem, int battler, u8 trainerClass);

#endif // POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H
