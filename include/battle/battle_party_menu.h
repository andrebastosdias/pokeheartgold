#ifndef POKEHEARTGOLD_BATTLE_PARTY_MENU_H
#define POKEHEARTGOLD_BATTLE_PARTY_MENU_H

#include "battle/battle_selection.h"

#include "touchscreen.h"

enum BattlePartyMenuState {
    BATTLE_PARTY_STATE_INIT,
    BATTLE_PARTY_STATE_SELECT_SLOT,
    BATTLE_PARTY_STATE_SELECT_ACTION,
    BATTLE_PARTY_STATE_SUMMARY,
    BATTLE_PARTY_STATE_MOVES,
    BATTLE_PARTY_STATE_MOVE_DETAIL,
    BATTLE_PARTY_STATE_SHOW_PARTY,
    BATTLE_PARTY_STATE_SHOW_ACTIONS,
    BATTLE_PARTY_STATE_SHOW_SUMMARY,
    BATTLE_PARTY_STATE_SHOW_MOVES,
    BATTLE_PARTY_STATE_SHOW_MOVE_DETAIL,
    BATTLE_PARTY_STATE_11,
    BATTLE_PARTY_STATE_12,
    BATTLE_PARTY_STATE_13,
    BATTLE_PARTY_STATE_14,
    BATTLE_PARTY_STATE_PRINT_MESSAGE,
    BATTLE_PARTY_STATE_ERASE_MESSAGE,
    BATTLE_PARTY_STATE_WAIT_PRINTER,
    BATTLE_PARTY_STATE_WAIT_DISMISS,
    BATTLE_PARTY_STATE_SELECT_MOVE,
    BATTLE_PARTY_STATE_20,
    BATTLE_PARTY_STATE_21,
    BATTLE_PARTY_STATE_WAIT_BUTTON,
    BATTLE_PARTY_STATE_23,
    BATTLE_PARTY_STATE_24,
    BATTLE_PARTY_STATE_FADE_OUT,
    BATTLE_PARTY_STATE_EXIT,
};

enum BattlePartyMenuAction {
    PARTY_ACTION_SWITCH,
    PARTY_ACTION_SUMMARY,
    PARTY_ACTION_CHECK_MOVES,
    PARTY_ACTION_CANCEL,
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
    SpriteManager *spriteManager;
    u8 unk1FB8[0x2076 - 0x1FB8];
    u8 initialSlot;
    u8 unk2077_0 : 4;
    u8 unk2077_4 : 4;
    u8 state;
    u8 nextState;
    u8 screen;
    u8 unk207B[0x2088 - 0x207B];
    BattlePartyMenuInput *input;
    u8 unk208C[3];
    u8 battlerType;
} BattlePartyMenuData;

void BattlePartyMenu_Start(BattlePartyMenu *menu);
u8 BattlePartyMenu_Init(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleSlot(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleAction(BattlePartyMenuData *data);
u8 ov08_0221C1C8(BattlePartyMenuData *data);
u8 ov08_0221C3C8(BattlePartyMenuData *data);
u8 ov08_0221C488(BattlePartyMenuData *data);
u8 ov08_0221C58C(BattlePartyMenuData *data);
u8 ov08_0221C604(BattlePartyMenuData *data);
u8 ov08_0221C6F8(BattlePartyMenuData *data);
u8 ov08_0221C814(BattlePartyMenuData *data);
u8 ov08_0221C918(BattlePartyMenuData *data);
u8 ov08_0221C924(BattlePartyMenuData *data);
u8 ov08_0221C930(BattlePartyMenuData *data);
u8 ov08_0221C93C(BattlePartyMenuData *data);
u8 ov08_0221C948(BattlePartyMenuData *data);
u8 ov08_0221C954(BattlePartyMenuData *data);
u8 ov08_0221C978(BattlePartyMenuData *data);
u8 ov08_0221C9A4(BattlePartyMenuData *data);
u8 ov08_0221C9C8(BattlePartyMenuData *data);
u8 ov08_0221CA08(BattlePartyMenuData *data);
u8 ov08_0221CA20(BattlePartyMenuData *data);
u8 ov08_0221CA34(BattlePartyMenuData *data);
u8 ov08_0221CA50(BattlePartyMenuData *data);
u8 ov08_0221CA78(BattlePartyMenuData *data);
u8 ov08_0221CA90(BattlePartyMenuData *data);
u8 ov08_0221CC38(BattlePartyMenuData *data);
u8 ov08_0221CD64(BattlePartyMenuData *data);
BOOL ov08_0221CD90(SysTask *task, BattlePartyMenuData *data);
void ov08_0221CDF8(BattlePartyMenuData *data);
void ov08_0221CF38(BattlePartyMenuData *data);
void ov08_0221D0F4(BattlePartyMenuData *data);
void ov08_0221D184(BattlePartyMenuData *data);
BOOL BattlePartyMenu_ReadSlot(BattlePartyMenuData *data);
u8 BattlePartyMenu_ReadAction(BattlePartyMenuData *data);
int ov08_0221D5D0(BattlePartyMenuData *data, const TouchscreenHitbox *hitboxes);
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
void ov08_0222145C(BattlePartyMenuData *data);
void ov08_0222171C(BattlePartyMenuData *data, u8 screen);
void ov08_022217C8(BattlePartyMenuData *data);
void ov08_022220AC(BattlePartyMenuData *data, int button);
void ov08_022220FC(BattlePartyMenuData *data);
void ov08_022221CC(BattlePartyMenuData *data, u8 screen);
void ov08_02222524(BattlePartyMenuData *data, u8 screen);
BattlePartyMenuInput *ov08_02224B64(enum HeapID heapId);
void ov08_02224B90(BattlePartyMenuInput *input, u8 keyPressed);
int ov08_02224C94(BattlePartyMenuInput *input);

#endif
