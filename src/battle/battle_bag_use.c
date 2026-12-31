#include "battle/battle_bag.h"
#include "battle/battle_system.h"
#include "msgdata/msg.naix"
#include "msgdata/msg/msg_0005.h"
#include "msgdata/msg/msg_0040.h"

#include "filesystem_files_def.h"
#include "message_format.h"

#define BATTLE_USE_FUNC_ESCAPE 3

static inline u8 ShowItemMessage(BattleBagData *data) {
    ov08_02223B20(data);
    data->nextState = BATTLE_BAG_STATE_ERASE_MESSAGE;
    return BATTLE_BAG_STATE_WAIT_PRINTER;
}

static inline u8 RejectItem(BattleBagData *data, int msgId) {
    ReadMsgDataIntoString(data->msgData, msgId, data->message);
    return ShowItemMessage(data);
}

u8 BattleBag_TryUseItem(BattleBagData *data) {
    BattleBagArgs *args = data->args;

    if (data->pocket == BTLPOCKETLIST_BATTLE_ITEMS) {
        int partySlot = BattleBag_GetActivePartySlot(data);
        int useFunc = GetItemAttr(args->itemId, ITEMATTR_BATTLEUSEFUNC, args->heapId);

        if (args->embargoTurns && args->itemId != ITEM_GUARD_SPEC_ && useFunc != BATTLE_USE_FUNC_ESCAPE) {
            Pokemon *mon = BattleSystem_GetPartyMon(args->battleSystem, args->battler, partySlot);
            String *msg = NewString_ReadMsgData(data->msgData, msg_0005_00046);
            BufferBoxMonNickname(data->msgFormat, 0, Mon_GetBoxMon(mon));
            BufferMoveName(data->msgFormat, 1, MOVE_EMBARGO);
            StringExpandPlaceholders(data->msgFormat, data->message, msg);
            String_Delete(msg);
            return ShowItemMessage(data);
        }

        if (BattleSystem_RecoverStatus(args->battleSystem, args->battler, partySlot, 0, args->itemId) == TRUE) {
            BattleBag_ConsumeItem(args->battleSystem, args->itemId, data->pocket, args->heapId);
            return BATTLE_BAG_STATE_FADE_OUT;
        }

        if (useFunc == BATTLE_USE_FUNC_ESCAPE) {
            if (!(BattleSystem_GetBattleType(args->battleSystem) & BATTLE_TYPE_TRAINER)) {
                BattleBag_ConsumeItem(args->battleSystem, args->itemId, data->pocket, args->heapId);
                return BATTLE_BAG_STATE_FADE_OUT;
            }

            MsgData *msgData = NewMsgDataFromNarc(MSGDATA_LOAD_LAZY, NARC_msgdata_msg, msg_0040, args->heapId);
            String *msg = NewString_ReadMsgData(msgData, msg_0040_00037);
            BufferPlayersName(data->msgFormat, 0, args->playerProfile);
            StringExpandPlaceholders(data->msgFormat, data->message, msg);
            String_Delete(msg);
            DestroyMsgData(msgData);
            return ShowItemMessage(data);
        }

        return RejectItem(data, msg_0005_00034);
    } else if (data->pocket == BTLPOCKETLIST_BALLS) {
        if (args->hasTwoOpponents == TRUE) {
            return RejectItem(data, msg_0005_00044);
        }
        if (args->semiInvulnerable == TRUE) {
            return RejectItem(data, msg_0005_00047);
        }
        if (args->substitute == TRUE) {
            return RejectItem(data, msg_0005_00048);
        }

        Party *party = BattleSystem_GetParty(args->battleSystem, args->battler);
        PCStorage *storage = BattleSystem_GetPcStorage(args->battleSystem);
        if (Party_GetCount(party) == PARTY_SIZE && PCStorage_FindFirstBoxWithEmptySlot(storage) == NUM_BOXES) {
            return RejectItem(data, msg_0005_00045);
        }
    }

    return BATTLE_BAG_STATE_FADE_OUT;
}
