#include "constants/moves.h"
#include "constants/sndseq.h"

#include "battle/battle_party_menu.h"
#include "battle/battle_system.h"
#include "msgdata/msg/msg_0006.h"

#include "list_menu_items.h"
#include "unk_02005D10.h"

extern const TouchscreenHitbox ov08_02224E94[];

u8 BattlePartyMenu_HandlePPMove(BattlePartyMenuData *data) {
    BattlePartyMenu *menu = data->menu;
    int moveSlot = BattlePartyMenu_FindTouch(data, ov08_02224E94);

    if (moveSlot == TOUCH_MENU_NO_INPUT) {
        moveSlot = BattlePartyMenuInput_ReadButtons(data->input);
        if (moveSlot == LIST_CANCEL) {
            moveSlot = MAX_MON_MOVES;
        }
    } else {
        ov08_022217C8(data);
    }

    switch (moveSlot) {
    case 0:
    case 1:
    case 2:
    case 3:
        if (data->mons[menu->slot].moves[moveSlot].move == MOVE_NONE) {
            break;
        }
        data->menu->moveSlot = moveSlot;
        PlaySE(SEQ_SE_DP_DECIDE);
        ov08_022220AC(data, (u8)(19 + moveSlot));

        if (BattleSystem_RecoverStatus(menu->battleSystem, menu->battler, menu->partyOrder[menu->slot], moveSlot, menu->item) == TRUE) {
            data->itemEffectState = 0;
            data->nextState = BATTLE_PARTY_STATE_ITEM_EFFECT;
            return BATTLE_PARTY_STATE_WAIT_BUTTON;
        }

        ReadMsgDataIntoString(data->msgData, msg_0006_00081, data->message);
        ov08_022201C0(data);
        data->menu->slot = PARTY_SIZE;
        data->nextState = BATTLE_PARTY_STATE_FADE_OUT;
        return BATTLE_PARTY_STATE_WAIT_PRINTER;
    case MAX_MON_MOVES:
        PlaySE(SEQ_SE_DP_DECIDE);
        ov08_022220AC(data, 6);
        data->nextState = BATTLE_PARTY_STATE_SHOW_PARTY;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    }

    return BATTLE_PARTY_STATE_SELECT_PP_MOVE;
}
