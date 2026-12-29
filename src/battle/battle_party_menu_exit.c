#include "battle/battle_party_menu.h"

#include "systask_environment.h"

u8 BattlePartyMenu_FadeOut(BattlePartyMenuData *data) {
    PaletteData_BeginPaletteFade(data->palette, PLTTBUF_SUB_BG_F | PLTTBUF_SUB_OBJ_F, 0xFFFF, -8, 0, 16, RGB_BLACK);
    return BATTLE_PARTY_STATE_EXIT;
}

BOOL BattlePartyMenu_Exit(SysTask *task, BattlePartyMenuData *data) {
    if (PaletteData_GetSelectedBuffersBitmask(data->palette) != 0) {
        return FALSE;
    }

    ov08_0221D14C(data);
    ov08_02220A50(data);
    ov08_0221DD40(data);
    ov08_0221CF08(data->bgConfig);
    data->menu->keyPressed = BattlePartyMenuInput_GetButtonMode(data->input);
    BattlePartyMenuInput_Free(data->input);
    FontID_Release(FONT_UNK_4);
    data->menu->done = TRUE;
    DestroySysTaskAndEnvironment(task);
    return TRUE;
}
