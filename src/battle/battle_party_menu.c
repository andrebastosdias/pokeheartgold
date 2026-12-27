#include "battle/battle_party_menu.h"

#include "battle/battle_system.h"
#include "msgdata/msg/msg_0006.h"

#include "message_format.h"

static inline void FormatSwitchMessage(BattlePartyMenuData *data, BattlePartyMenuMon *entry, int msgId) {
    String *msg = NewString_ReadMsgData(data->msgData, msgId);
    BufferBoxMonNickname(data->msgFormat, 0, Mon_GetBoxMon(entry->mon));
    StringExpandPlaceholders(data->msgFormat, data->message, msg);
    String_Delete(msg);
}

BOOL BattlePartyMenu_CheckSwitch(BattlePartyMenuData *data) {
    BattlePartyMenuMon *entry = &data->mons[data->menu->slot];

    if (BattlePartyMenu_IsPartnerSlot(data, data->menu->slot) == TRUE) {
        String *msg = NewString_ReadMsgData(data->msgData, msg_0006_00080);
        int partner = BattleSystem_GetBattlerIdPartner(data->menu->battleSystem, data->menu->battler);
        BufferTrainerNameFromDataStruct(data->msgFormat, 0, BattleSystem_GetTrainer(data->menu->battleSystem, partner));
        StringExpandPlaceholders(data->msgFormat, data->message, msg);
        String_Delete(msg);
        return FALSE;
    }

    if (entry->hp == 0) {
        FormatSwitchMessage(data, entry, msg_0006_00077);
        return FALSE;
    }

    u8 partySlot = data->menu->partyOrder[data->menu->slot];
    if (data->menu->activeSlot == partySlot || data->menu->partnerSlot == partySlot) {
        FormatSwitchMessage(data, entry, msg_0006_00076);
        return FALSE;
    }

    if (BattlePartyMenu_IsEgg(data) == TRUE) {
        ReadMsgDataIntoString(data->msgData, msg_0006_00079, data->message);
        return FALSE;
    }

    if (data->menu->doublesSelection != PARTY_SIZE && data->menu->doublesSelection == data->menu->partyOrder[data->menu->slot]) {
        entry = &data->mons[data->menu->slot];
        FormatSwitchMessage(data, entry, msg_0006_00093);
        return FALSE;
    }

    if (data->menu->switchBlocked) {
        entry = &data->mons[data->initialSlot];
        FormatSwitchMessage(data, entry, msg_0006_00078);
        return FALSE;
    }

    return TRUE;
}

u8 BattlePartyMenu_IsEgg(BattlePartyMenuData *data) {
    return data->mons[data->menu->slot].isEgg ? TRUE : FALSE;
}
