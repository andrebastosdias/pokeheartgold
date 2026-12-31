#include "constants/sndseq.h"

#include "battle/battle_party_menu.h"

#include "unk_02005D10.h"

u8 BattlePartyMenu_HandleSlot(BattlePartyMenuData *data) {
    if (PaletteData_GetSelectedBuffersBitmask(data->palette) != 0) {
        return BATTLE_PARTY_STATE_SELECT_SLOT;
    }

    if (BattlePartyMenu_ReadSlot(data) == TRUE) {
        if (data->menu->slot == PARTY_SIZE) {
            if (data->menu->listMode != 1) {
                PlaySE(SEQ_SE_DP_DECIDE);
                ov08_022220AC(data, PARTY_SIZE);
                return BATTLE_PARTY_STATE_FADE_OUT;
            }
        } else {
            PlaySE(SEQ_SE_DP_DECIDE);
            ov08_022220AC(data, data->menu->slot);
            if (data->menu->listMode == 2) {
                return BattlePartyMenu_HandleItemTarget(data);
            }
            data->nextState = BATTLE_PARTY_STATE_SHOW_ACTIONS;
            return BATTLE_PARTY_STATE_WAIT_BUTTON;
        }
    }

    return BATTLE_PARTY_STATE_SELECT_SLOT;
}
