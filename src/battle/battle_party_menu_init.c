#include "battle/battle_party_menu.h"

u8 BattlePartyMenu_Init(BattlePartyMenuData *data) {
    u8 nextState;

    G2S_BlendNone();

    if (data->menu->listMode == 3) {
        data->screen = 6;
        nextState = BATTLE_PARTY_STATE_SELECT_MOVE;
    } else {
        data->screen = 0;
        nextState = BATTLE_PARTY_STATE_SELECT_SLOT;
    }

    data->input = BattlePartyMenuInput_New(data->menu->heapId);
    ov08_0221D184(data);
    ov08_0221CDF8(data);
    ov08_0221CF38(data);
    ov08_0221D0F4(data);
    FontID_Alloc(FONT_UNK_4, data->menu->heapId);
    ov08_0221D8B0(data, data->screen);
    ov08_022221CC(data, data->screen);
    ov08_02222524(data, data->screen);
    ov08_022205E0(data);
    ov08_02220C5C(data, data->screen);
    ov08_0221DC00(data);
    ov08_0221DD70(data, data->screen);
    if (data->menu->keyPressed) {
        BattlePartyMenuInput_SetButtonMode(data->input, TRUE);
    }

    if (data->screen == 0 && BattlePartyMenu_IsPartnerSlot(data, 0) == TRUE) {
        data->menu->slot = 1;
    }
    ov08_0222171C(data, data->screen);
    ov08_0221D6CC(data, data->screen);
    PaletteData_BeginPaletteFade(data->palette, PLTTBUF_SUB_BG_F | PLTTBUF_SUB_OBJ_F, 0xFFFF, -8, 16, 0, RGB_BLACK);
    return nextState;
}
