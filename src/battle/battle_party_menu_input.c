#include "battle/battle_party_menu.h"

#include "list_menu_items.h"

extern const TouchscreenHitbox ov08_02224F1C[];
extern const TouchscreenHitbox ov08_02224E54[];

BOOL BattlePartyMenu_ReadSlot(BattlePartyMenuData *data) {
    int slot = BattlePartyMenu_FindTouch(data, ov08_02224F1C);

    if (slot == TOUCH_MENU_NO_INPUT) {
        slot = BattlePartyMenuInput_ReadButtons(data->input);
        if (slot == LIST_CANCEL) {
            slot = PARTY_SIZE;
        } else if (slot == LIST_NOTHING_CHOSEN) {
            return FALSE;
        }

        if (slot == PARTY_SIZE || BattlePartyMenu_GetSlotType(data, slot) != BATTLE_PARTY_SLOT_EMPTY) {
            data->menu->slot = slot;
            return TRUE;
        }
    } else if (slot == PARTY_SIZE || BattlePartyMenu_GetSlotType(data, slot) != BATTLE_PARTY_SLOT_EMPTY) {
        data->menu->slot = slot;
        ov08_022217C8(data);
        return TRUE;
    }

    return FALSE;
}

u8 BattlePartyMenu_ReadAction(BattlePartyMenuData *data) {
    int action = BattlePartyMenu_FindTouch(data, ov08_02224E54);

    if (action == TOUCH_MENU_NO_INPUT) {
        action = BattlePartyMenuInput_ReadButtons(data->input);
        if (action == LIST_CANCEL) {
            action = PARTY_ACTION_CANCEL;
        } else if (action == LIST_NOTHING_CHOSEN) {
            return 0xFF;
        }
    } else {
        ov08_022217C8(data);
    }

    return action;
}
