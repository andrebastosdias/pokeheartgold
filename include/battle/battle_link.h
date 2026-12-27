#ifndef POKEHEARTGOLD_BATTLE_LINK_H
#define POKEHEARTGOLD_BATTLE_LINK_H

#include "battle/battle.h"
#include "battle/battle_setup.h"

enum BattleLinkSync {
    LINK_SYNC_START = 50,
    LINK_SYNC_PRIORITY,
    LINK_SYNC_PROFILE,
    LINK_SYNC_TRAINER,
    LINK_SYNC_PARTY,
    LINK_SYNC_CHATOT,
    LINK_SYNC_PAL_PAD,
    LINK_SYNC_TRAINER_1,
    LINK_SYNC_TRAINER_3,
    LINK_SYNC_PARTY_1,
    LINK_SYNC_PARTY_3,
};

typedef struct BattleLinkSetup {
    BattleSetup *setup;
    BgConfig *bgConfig;
    Window *windows;
    PaletteData *palette;
    SavePalPad *palPad[BATTLER_MAX];
    union {
        u8 raw[0x1000];
        PlayerProfile profile;
        Trainer trainer;
        Party party;
        SOUND_CHATOT chatot;
        SavePalPad palPad;
    } send;
    u8 received;
    u8 state;
    u16 timeout;
    struct WaitingIcon *waitingIcon;
} BattleLinkSetup;

void sub_02074E5C(BattleSystem *battleSystem);
void sub_02074EC4(BattleLinkSetup *link);
void sub_02074F9C(BattleSystem *battleSystem, int recipient, int battler, void *message, u8 size);
BOOL sub_02075074(BattleLinkSetup *link, int priority);
BOOL sub_020750E0(BattleLinkSetup *link);
BOOL sub_02075108(BattleLinkSetup *link);
BOOL sub_0207514C(BattleLinkSetup *link);
BOOL sub_02075178(BattleLinkSetup *link);
BOOL sub_020751B8(BattleLinkSetup *link);
BOOL sub_020751DC(BattleLinkSetup *link);
BOOL sub_02075220(BattleLinkSetup *link);
BOOL sub_02075248(BattleLinkSetup *link);
BOOL sub_0207527C(BattleLinkSetup *link);
BOOL sub_020752D8(BattleLinkSetup *link);
BOOL sub_0207531C(BattleLinkSetup *link, int battler);
BOOL sub_02075350(BattleLinkSetup *link, int battler, int syncId);
BOOL sub_020753A8(BattleLinkSetup *link, int battler);
BOOL sub_020753D4(BattleLinkSetup *link, int battler, int syncId);

#endif
