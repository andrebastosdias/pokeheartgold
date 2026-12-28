#include "constants/sndseq.h"

#include "battle/battle_party_menu.h"

#include "unk_02005D10.h"

enum {
    PARTY_ACTION_SWITCH,
    PARTY_ACTION_SUMMARY,
    PARTY_ACTION_CHECK_MOVES,
    PARTY_ACTION_CANCEL,
};

static inline void PressButton(BattlePartyMenuData *data, int button) {
    PlaySE(SEQ_SE_DP_DECIDE);
    ov08_022220AC(data, button);
}

u8 BattlePartyMenu_HandleAction(BattlePartyMenuData *data) {
    switch (ov08_0221D4B0(data)) {
    case PARTY_ACTION_SWITCH:
        PressButton(data, 7);
        if (BattlePartyMenu_CheckSwitch(data) == TRUE) {
            return BATTLE_PARTY_STATE_FADE_OUT;
        }
        data->nextState = BATTLE_PARTY_STATE_PRINT_MESSAGE;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    case PARTY_ACTION_SUMMARY:
        if (BattlePartyMenu_IsEgg(data) == TRUE) {
            break;
        }
        PressButton(data, 8);
        data->nextState = BATTLE_PARTY_STATE_SHOW_SUMMARY;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    case PARTY_ACTION_CHECK_MOVES:
        if (BattlePartyMenu_IsEgg(data) == TRUE) {
            break;
        }
        PressButton(data, 10);
        data->nextState = BATTLE_PARTY_STATE_SHOW_MOVES;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    case PARTY_ACTION_CANCEL:
        PressButton(data, 6);
        data->nextState = BATTLE_PARTY_STATE_SHOW_PARTY;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    }

    return BATTLE_PARTY_STATE_SELECT_ACTION;
}
