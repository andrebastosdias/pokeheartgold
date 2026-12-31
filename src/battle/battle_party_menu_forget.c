#include "constants/sndseq.h"

#include "battle/battle_party_menu.h"

#include "list_menu_items.h"
#include "unk_02005D10.h"

extern const TouchscreenHitbox ov08_02224E44[];

enum {
    FORGET_MOVE_CONFIRM,
    FORGET_MOVE_TOGGLE_CONTEST,
    FORGET_MOVE_CANCEL,
};

u8 BattlePartyMenu_HandleForgetMove(BattlePartyMenuData *data) {
    int selection = BattlePartyMenu_FindTouch(data, ov08_02224E44);

    if (selection == TOUCH_MENU_NO_INPUT) {
        selection = BattlePartyMenuInput_ReadButtons(data->input);
        if (selection == LIST_CANCEL) {
            selection = FORGET_MOVE_CANCEL;
        }
    } else {
        ov08_022217C8(data);
    }

    switch (selection) {
    case FORGET_MOVE_CONFIRM:
        PlaySE(SEQ_SE_DP_DECIDE);
        if (data->showContestMoves == 0) {
            ov08_022220AC(data, 28);
        } else {
            ov08_022220AC(data, 29);
        }

        if (BattlePartyMenu_IsSelectedMoveHM(data) == TRUE) {
            ov08_0221F220(data);
            if (data->showContestMoves == 0) {
                ov08_0221DB7C(data);
            } else {
                ov08_0221DBB4(data);
            }
            data->nextState = BATTLE_PARTY_STATE_CONFIRM_FORGET_MOVE;
        } else {
            data->nextState = BATTLE_PARTY_STATE_FADE_OUT;
        }
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    case FORGET_MOVE_TOGGLE_CONTEST:
        if (data->canToggleContestMoves) {
            PlaySE(SEQ_SE_DP_DECIDE);
            ov08_022220AC(data, 18);
            data->showContestMoves ^= 1;
            data->forgetMoveSelection = selection;
            data->nextState = BATTLE_PARTY_STATE_SHOW_FORGET_MOVE;
            return BATTLE_PARTY_STATE_WAIT_BUTTON;
        }
        break;
    case FORGET_MOVE_CANCEL:
        PlaySE(SEQ_SE_DP_DECIDE);
        ov08_022220AC(data, 6);
        data->forgetMoveSelection = FORGET_MOVE_CONFIRM;
        data->nextState = BATTLE_PARTY_STATE_SHOW_MOVE_SELECTION;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    }

    return BATTLE_PARTY_STATE_CONFIRM_FORGET_MOVE;
}
