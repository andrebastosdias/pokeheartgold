#ifndef POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H
#define POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H

#include "battle/battle.h"
#include "battle/battle_message_structs.h"

#include "overlay_07.h"

typedef struct BattleSendOutTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    BallCapsuleSealEffect *sealEffect;
    UnkBallData *ballData;
    void *spriteResources;
    PokepicTemplate template;
    u32 *animation;
    MoveAnimation move;
    u8 command;
    u8 battler;
    u8 battlerType;
    u8 state;
    u8 facing;
    u8 yOffset;
    u16 species;
    u32 cryModulation;
    u8 selectedPartySlot;
    u8 nature;
    u16 capturedBall;
    s8 shadowHeight;
    s8 shadowXOffset;
    u8 isShiny;
    u8 shadowSize;
    u16 isQuickSendOut;
    u8 delay;
    u8 form;
    BOOL isSubstitute;
} BattleSendOutTask;

typedef struct BattleRecallBallTypes {
    int types[6];
} BattleRecallBallTypes;

typedef struct BattleRecallTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    Pokepic *pokepic;
    UnkBallData *ballData;
    MoveAnimation move;
    u8 command;
    u8 battler;
    u8 battlerType;
    u8 state;
    u8 yOffset;
    u16 capturedBall;
    BOOL isSubstitute;
    u32 selectedPartySlot;
} BattleRecallTask;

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

typedef struct BattleTrainerThrowTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    u8 command;
    u8 battler;
    u8 state;
    u8 facing;
    int backpic;
    int ballType;
    int delay;
    int ballMode;
} BattleTrainerThrowTask;

typedef struct BattleTrainerSlideOutTask {
    BattleSystem *battleSystem;
    OpponentData *opponentData;
    u8 command;
    u8 battler;
    u8 state;
    u8 facing;
    int unkC;
} BattleTrainerSlideOutTask;

typedef struct BattleTrainerSlideInTask {
    BattleSystem *battleSystem;
    ManagedSprite *sprite;
    u8 command;
    u8 battler;
    u8 state;
    u8 facing;
    s16 targetX;
} BattleTrainerSlideInTask;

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

void ov12_0225B960(SysTask *task, void *taskData);
void ov12_0225BE38(SysTask *task, void *taskData);
void ov12_0225C18C(SysTask *task, void *taskData);
void ov12_0225C6C8(SysTask *task, void *taskData);
void ov12_0225C9BC(SysTask *task, void *taskData);
void ov12_0225CC58(SysTask *task, void *taskData);
void ov12_0225CE28(SysTask *task, void *taskData);
void ov12_0225D138(SysTask *task, void *taskData);
void ov12_0225D644(SysTask *task, void *taskData);
void ov12_0225D890(SysTask *task, void *taskData);
void ov12_0225D990(SysTask *task, void *taskData);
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
Pokepic *ov12_022612A4(BattleSystem *battleSystem, PokepicManager *manager, PokepicTemplate *template, int x, int y, int z, int yOffset, int shadowHeight, int shadowXOffset, int shadowSize, int battler, PokepicAnimScript *script, PokepicCallback callback);
ManagedSprite *ov12_02261B2C(BattleSystem *battleSystem, int position, int trainerClass, int battlerType, BOOL useAlternate, s16 x, s16 y);
void ov12_02261B80(BattleSystem *battleSystem, OpponentData *opponentData, u32 *animation, MoveAnimation *move);
void ov12_02261CA8(BattleSystem *battleSystem, MoveAnimation *move, BattleSpriteData *data, int battler);
void ov12_02261D30(u8 *disableHpBars, u8 *maskG3Updates, int animMode, int secondaryAnimID, u16 move);
BOOL ov12_02261DC8(BattleTrainerEncounterTask *data, ManagedSprite *sprite);
u8 ov12_02261EF0(BattleSystem *battleSystem, int battler, u8 trainerClass);
void ov12_02261F38(BattleSystem *battleSystem, int battler, int battlerType, Pokepic *pokepic, NARC *narc, int species, int form, int facing, u32 cryModulation);

#endif // POKEHEARTGOLD_BATTLE_DISPLAY_TASKS_H
