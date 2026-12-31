#include "battle/battle_party_menu.h"
#include "battle/battle_system.h"
#include "msgdata/msg/msg_0006.h"

#include "item.h"

u8 BattlePartyMenu_HandleItemTarget(BattlePartyMenuData *data) {
    BattlePartyMenu *menu = data->menu;

    if ((menu->slot == 0 && menu->embargoTurns[0]) || (menu->slot == 1 && menu->embargoTurns[1])) {
        ov08_0222057C(data);
        ov08_022201C0(data);
        data->menu->slot = PARTY_SIZE;
        data->nextState = BATTLE_PARTY_STATE_FADE_OUT;
        return BATTLE_PARTY_STATE_WAIT_PRINTER;
    }

    if (GetItemAttr(menu->item, ITEMATTR_PP_RESTORE, menu->heapId)
        && !GetItemAttr(menu->item, ITEMATTR_PP_RESTORE_ALL, menu->heapId)
        && !data->mons[menu->slot].isEgg) {
        data->nextState = BATTLE_PARTY_STATE_SHOW_PP_MOVES;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    }

    if (BattleSystem_RecoverStatus(menu->battleSystem, menu->battler, menu->partyOrder[menu->slot], 0, menu->item) == TRUE) {
        if (GetItemAttr(menu->item, ITEMATTR_PP_RESTORE_ALL, menu->heapId)) {
            data->nextState = BATTLE_PARTY_STATE_SHOW_PP_MOVES;
        } else if (BattlePartyMenu_GetSlotType(data, menu->slot) == BATTLE_PARTY_SLOT_LEAD
            && !GetItemAttr(menu->item, ITEMATTR_REVIVE, menu->heapId)) {
            BattlePartyMenu_ConsumeItem(menu->battleSystem, menu->item, menu->itemPocket, menu->heapId);
            data->mons[menu->slot].mon = BattleSystem_GetPartyMon(menu->battleSystem, menu->battler, menu->partyOrder[menu->slot]);
            menu->hpRestored = GetMonData(data->mons[menu->slot].mon, MON_DATA_HP, NULL);
            menu->hpRestored -= data->mons[menu->slot].hp;
            data->nextState = BATTLE_PARTY_STATE_FADE_OUT;
        } else {
            data->nextState = BATTLE_PARTY_STATE_ITEM_EFFECT;
        }
        data->itemEffectState = 0;
        return BATTLE_PARTY_STATE_WAIT_BUTTON;
    }

    ReadMsgDataIntoString(data->msgData, msg_0006_00081, data->message);
    ov08_022201C0(data);
    data->menu->slot = PARTY_SIZE;
    data->nextState = BATTLE_PARTY_STATE_FADE_OUT;
    return BATTLE_PARTY_STATE_WAIT_PRINTER;
}
