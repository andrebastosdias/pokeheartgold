#ifndef POKEHEARTGOLD_BATTLE_PARTY_MENU_H
#define POKEHEARTGOLD_BATTLE_PARTY_MENU_H

#include "battle/battle_selection.h"

enum BattlePartyMenuState {
    BATTLE_PARTY_STATE_SELECT_SLOT = 1,
    BATTLE_PARTY_STATE_SELECT_ACTION = 2,
    BATTLE_PARTY_STATE_SHOW_PARTY = 6,
    BATTLE_PARTY_STATE_SHOW_SUMMARY = 8,
    BATTLE_PARTY_STATE_SHOW_MOVES = 9,
    BATTLE_PARTY_STATE_PRINT_MESSAGE = 15,
    BATTLE_PARTY_STATE_SELECT_MOVE = 19,
    BATTLE_PARTY_STATE_WAIT_BUTTON = 22,
    BATTLE_PARTY_STATE_FADE_OUT = 25,
};

enum BattlePartySlotType {
    BATTLE_PARTY_SLOT_EMPTY,
    BATTLE_PARTY_SLOT_LEAD,
    BATTLE_PARTY_SLOT_RESERVE,
};

typedef struct BattlePartyMenuMon {
    Pokemon *mon;
    u16 species;
    u8 unk06[0xA];
    u16 hp;
    u8 unk12[5];
    u8 gender : 3;
    u8 statusIcon : 4;
    u8 isEgg : 1;
    u8 unk18[0x38];
} BattlePartyMenuMon;

typedef struct BattlePartyMenuInput BattlePartyMenuInput;

typedef struct BattlePartyMenuData {
    BattlePartyMenu *menu;
    BattlePartyMenuMon mons[PARTY_SIZE];
    BgConfig *bgConfig;
    PaletteData *palette;
    u8 unk1EC[0x1FA8 - 0x1EC];
    MsgData *msgData;
    MessageFormat *msgFormat;
    String *message;
    u8 unk1FB4[0x2076 - 0x1FB4];
    u8 initialSlot;
    u8 unk2077;
    u8 state;
    u8 nextState;
    u8 screen;
    u8 unk207B[0x2088 - 0x207B];
    BattlePartyMenuInput *input;
    u8 unk208C[3];
    u8 battlerType;
} BattlePartyMenuData;

void ov08_0221BE20(BattlePartyMenu *menu);
u8 BattlePartyMenu_Init(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleAction(BattlePartyMenuData *data);
void ov08_0221CDF8(BattlePartyMenuData *data);
void ov08_0221CF38(BattlePartyMenuData *data);
void ov08_0221D0F4(BattlePartyMenuData *data);
void ov08_0221D184(BattlePartyMenuData *data);
u8 ov08_0221D4B0(BattlePartyMenuData *data);
enum BattlePartySlotType BattlePartyMenu_GetSlotType(BattlePartyMenuData *data, int slot);
u8 BattlePartyMenu_FindNextSlot(BattlePartyMenuData *data, int slot, int direction);
void ov08_0221D6CC(BattlePartyMenuData *data, u8 screen);
void ov08_0221D8B0(BattlePartyMenuData *data, u8 screen);
BOOL BattlePartyMenu_CheckSwitch(BattlePartyMenuData *data);
u8 BattlePartyMenu_IsEgg(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsDoublesOrTag(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsInterleaved(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsPartnerSlot(BattlePartyMenuData *data, int slot);
void ov08_0221DC00(BattlePartyMenuData *data);
void ov08_0221DD70(BattlePartyMenuData *data, u8 screen);
void ov08_022205E0(BattlePartyMenuData *data);
void ov08_02220C5C(BattlePartyMenuData *data, u8 screen);
void ov08_0222171C(BattlePartyMenuData *data, u8 screen);
void ov08_022220AC(BattlePartyMenuData *data, int button);
void ov08_022221CC(BattlePartyMenuData *data, u8 screen);
void ov08_02222524(BattlePartyMenuData *data, u8 screen);
BattlePartyMenuInput *ov08_02224B64(enum HeapID heapId);
void ov08_02224B90(BattlePartyMenuInput *input, u8 keyPressed);

#endif
