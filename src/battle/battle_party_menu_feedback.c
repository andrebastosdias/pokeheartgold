#include "battle/battle_party_menu.h"

#include "render_window.h"
#include "system.h"
#include "text.h"

u8 BattlePartyMenu_PrintMessage(BattlePartyMenuData *data) {
    ov08_022201C0(data);
    data->nextState = BATTLE_PARTY_STATE_ERASE_MESSAGE;
    return BATTLE_PARTY_STATE_WAIT_PRINTER;
}

u8 BattlePartyMenu_EraseMessage(BattlePartyMenuData *data) {
    Window_EraseMessageBox(&data->messageWindow, FALSE);
    return BATTLE_PARTY_STATE_SELECT_ACTION;
}

u8 BattlePartyMenu_WaitForPrinter(BattlePartyMenuData *data) {
    if (TextPrinterCheckActive(data->printer) == FALSE) {
        return BATTLE_PARTY_STATE_WAIT_DISMISS;
    }
    return BATTLE_PARTY_STATE_WAIT_PRINTER;
}

u8 BattlePartyMenu_WaitForDismiss(BattlePartyMenuData *data) {
    if ((gSystem.newKeys & (PAD_BUTTON_A | PAD_BUTTON_B)) || System_GetTouchNew() == TRUE) {
        return data->nextState;
    }
    return BATTLE_PARTY_STATE_WAIT_DISMISS;
}

u8 BattlePartyMenu_WaitForButton(BattlePartyMenuData *data) {
    if (data->buttonAnimating == FALSE) {
        return data->nextState;
    }
    return BATTLE_PARTY_STATE_WAIT_BUTTON;
}
