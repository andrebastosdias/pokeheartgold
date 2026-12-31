#ifndef POKEHEARTGOLD_BATTLE_PARTY_MENU_H
#define POKEHEARTGOLD_BATTLE_PARTY_MENU_H

#include "battle/battle_cursor.h"
#include "battle/battle_selection.h"

#include "touchscreen.h"
#include "unk_02020A0C.h"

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
    BATTLE_PARTY_STATE_SHOW_MOVE_SELECTION,
    BATTLE_PARTY_STATE_SHOW_FORGET_MOVE,
    BATTLE_PARTY_STATE_SHOW_PP_MOVES,
    BATTLE_PARTY_STATE_14,
    BATTLE_PARTY_STATE_PRINT_MESSAGE,
    BATTLE_PARTY_STATE_ERASE_MESSAGE,
    BATTLE_PARTY_STATE_WAIT_PRINTER,
    BATTLE_PARTY_STATE_WAIT_DISMISS,
    BATTLE_PARTY_STATE_SELECT_MOVE,
    BATTLE_PARTY_STATE_CONFIRM_FORGET_MOVE,
    BATTLE_PARTY_STATE_SELECT_PP_MOVE,
    BATTLE_PARTY_STATE_WAIT_BUTTON,
    BATTLE_PARTY_STATE_ITEM_EFFECT,
    BATTLE_PARTY_STATE_ALL_PP_EFFECT,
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

typedef struct BattlePartyMenuMove {
    u16 move;
    u8 pp;
    u8 maxPP;
    u8 type;
    u8 category;
    u8 accuracy;
    u8 power;
} BattlePartyMenuMove;

typedef struct BattlePartyMenuMon {
    Pokemon *mon;
    u16 species;
    u8 unk06[0xA];
    u16 hp;
    u8 unk12[5];
    u8 gender : 3;
    u8 statusIcon : 4;
    u8 isEgg : 1;
    u8 unk18[0x30 - 0x18];
    BattlePartyMenuMove moves[MAX_MON_MOVES];
} BattlePartyMenuMon;

typedef struct BattlePartyMenuInput {
    BattleCursor *cursor;
    const DpadMenuBox *boxes;
    u8 buttonMode;
    u8 selection;
    u8 returnSelection;
    u32 enabledMask;
} BattlePartyMenuInput;

typedef struct BattlePartyMenuData {
    BattlePartyMenu *menu;
    BattlePartyMenuMon mons[PARTY_SIZE];
    BgConfig *bgConfig;
    PaletteData *palette;
    u8 unk1EC[0x1FA3 - 0x1EC];
    u8 unk1FA3_0 : 7;
    u8 buttonAnimating : 1;
    u8 unk1FA4[4];
    MsgData *msgData;
    MessageFormat *msgFormat;
    String *message;
    SpriteManager *spriteManager;
    u8 unk1FB8[0x2060 - 0x1FB8];
    Window messageWindow;
    u8 unk2070[0x2076 - 0x2070];
    u8 initialSlot;
    u8 showContestMoves : 4;
    u8 canToggleContestMoves : 4;
    u8 state;
    u8 nextState;
    u8 screen;
    u8 printer;
    u8 itemEffectState;
    u8 unk207D[0x2088 - 0x207D];
    BattlePartyMenuInput *input;
    u8 actionSelection;
    u8 moveSelection;
    u8 forgetMoveSelection;
    u8 battlerType;
} BattlePartyMenuData;

void BattlePartyMenu_Start(BattlePartyMenu *menu);
u8 BattlePartyMenu_Init(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleSlot(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleAction(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleItemTarget(BattlePartyMenuData *data);
u8 ov08_0221C3C8(BattlePartyMenuData *data);
u8 ov08_0221C488(BattlePartyMenuData *data);
u8 ov08_0221C58C(BattlePartyMenuData *data);
u8 ov08_0221C604(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandleForgetMove(BattlePartyMenuData *data);
u8 BattlePartyMenu_HandlePPMove(BattlePartyMenuData *data);
u8 BattlePartyMenu_ShowParty(BattlePartyMenuData *data);
u8 BattlePartyMenu_ShowActions(BattlePartyMenuData *data);
u8 ov08_0221C930(BattlePartyMenuData *data);
u8 ov08_0221C93C(BattlePartyMenuData *data);
u8 ov08_0221C948(BattlePartyMenuData *data);
u8 ov08_0221C954(BattlePartyMenuData *data);
u8 ov08_0221C978(BattlePartyMenuData *data);
u8 ov08_0221C9A4(BattlePartyMenuData *data);
u8 ov08_0221C9C8(BattlePartyMenuData *data);
u8 BattlePartyMenu_PrintMessage(BattlePartyMenuData *data);
u8 BattlePartyMenu_EraseMessage(BattlePartyMenuData *data);
u8 BattlePartyMenu_WaitForPrinter(BattlePartyMenuData *data);
u8 BattlePartyMenu_WaitForDismiss(BattlePartyMenuData *data);
u8 BattlePartyMenu_WaitForButton(BattlePartyMenuData *data);
u8 ov08_0221CA90(BattlePartyMenuData *data);
u8 ov08_0221CC38(BattlePartyMenuData *data);
u8 BattlePartyMenu_FadeOut(BattlePartyMenuData *data);
BOOL BattlePartyMenu_Exit(SysTask *task, BattlePartyMenuData *data);
void ov08_0221CDF8(BattlePartyMenuData *data);
void ov08_0221CF08(BgConfig *bgConfig);
void ov08_0221CF38(BattlePartyMenuData *data);
void ov08_0221D0F4(BattlePartyMenuData *data);
void ov08_0221D14C(BattlePartyMenuData *data);
void ov08_0221D184(BattlePartyMenuData *data);
BOOL BattlePartyMenu_ReadSlot(BattlePartyMenuData *data);
u8 BattlePartyMenu_ReadAction(BattlePartyMenuData *data);
int BattlePartyMenu_FindTouch(BattlePartyMenuData *data, const TouchscreenHitbox *hitboxes);
enum BattlePartySlotType BattlePartyMenu_GetSlotType(BattlePartyMenuData *data, int slot);
u8 BattlePartyMenu_FindNextSlot(BattlePartyMenuData *data, int slot, int direction);
void ov08_0221D6CC(BattlePartyMenuData *data, u8 screen);
void ov08_0221D840(BattlePartyMenuData *data, u8 screen);
void ov08_0221D8B0(BattlePartyMenuData *data, u8 screen);
BOOL BattlePartyMenu_CheckSwitch(BattlePartyMenuData *data);
u8 BattlePartyMenu_IsEgg(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsDoublesOrTag(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsInterleaved(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsPartnerSlot(BattlePartyMenuData *data, int slot);
void BattlePartyMenu_ConsumeItem(BattleSystem *battleSystem, u16 item, u8 itemPocket, enum HeapID heapId);
BOOL BattlePartyMenu_IsSelectedMoveHM(BattlePartyMenuData *data);
void ov08_0221DB7C(BattlePartyMenuData *data);
void ov08_0221DBB4(BattlePartyMenuData *data);
void ov08_0221DC00(BattlePartyMenuData *data);
void ov08_0221DD40(BattlePartyMenuData *data);
void ov08_0221DD70(BattlePartyMenuData *data, u8 screen);
void ov08_0221F220(BattlePartyMenuData *data);
void ov08_022201C0(BattlePartyMenuData *data);
void ov08_0222057C(BattlePartyMenuData *data);
void ov08_022205E0(BattlePartyMenuData *data);
void ov08_02220A50(BattlePartyMenuData *data);
void ov08_02220C5C(BattlePartyMenuData *data, u8 screen);
void ov08_0222145C(BattlePartyMenuData *data);
void ov08_0222171C(BattlePartyMenuData *data, u8 screen);
void ov08_022217C8(BattlePartyMenuData *data);
void ov08_022220AC(BattlePartyMenuData *data, int button);
void ov08_022220FC(BattlePartyMenuData *data);
void ov08_022221CC(BattlePartyMenuData *data, u8 screen);
void ov08_02222524(BattlePartyMenuData *data, u8 screen);
BattlePartyMenuInput *BattlePartyMenuInput_New(enum HeapID heapId);
void BattlePartyMenuInput_Free(BattlePartyMenuInput *input);
BattleCursor *BattlePartyMenuInput_GetCursor(BattlePartyMenuInput *input);
u8 BattlePartyMenuInput_GetButtonMode(BattlePartyMenuInput *input);
void BattlePartyMenuInput_SetButtonMode(BattlePartyMenuInput *input, u8 buttonMode);
void BattlePartyMenuInput_SetCursor(BattlePartyMenuInput *input, BattleCursor *cursor);
void BattlePartyMenuInput_SetSelection(BattlePartyMenuInput *input, u8 selection);
void BattlePartyMenuInput_ResetSelection(BattlePartyMenuInput *input);
void BattlePartyMenuInput_SetLayout(BattlePartyMenuInput *input, const DpadMenuBox *boxes);
int BattlePartyMenuInput_ReadButtons(BattlePartyMenuInput *input);

#endif
