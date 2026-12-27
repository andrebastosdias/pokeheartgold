#ifndef POKEHEARTGOLD_OVERLAY_05_H
#define POKEHEARTGOLD_OVERLAY_05_H

#include "battle/battle_setup.h"

enum BattleLinkScreenType {
    LINK_SCREEN_PARTNER,
    LINK_SCREEN_VERSUS,
    LINK_SCREEN_RESULT,
};

typedef struct BattleLinkScreen {
    BattleSetup *setup;
    Party *party[BATTLER_MAX];
    String *name[BATTLER_MAX];
    enum HeapID heapId;
    u8 type;
    u8 layout;
    u8 result;
    u8 done;
    u8 unk2C;
} BattleLinkScreen;

void ov05_0221BA00(BattleLinkScreen *screen);

#endif // POKEHEARTGOLD_OVERLAY_05_H
