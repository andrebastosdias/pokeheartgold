#include "battle/battle_party_menu.h"
#include "battle/battle_system.h"

BOOL BattlePartyMenu_IsDoublesOrTag(BattlePartyMenuData *data) {
    u32 battleType = BattleSystem_GetBattleType(data->menu->battleSystem);

    if (battleType != BATTLE_TYPE_AI_PARTNER && battleType != BATTLE_TYPE_TRAINER_WITH_AI_PARTNER && (battleType & (BATTLE_TYPE_DOUBLES | BATTLE_TYPE_TAG))) {
        return TRUE;
    }

    return FALSE;
}

BOOL BattlePartyMenu_IsInterleaved(BattlePartyMenuData *data) {
    u32 battleType = BattleSystem_GetBattleType(data->menu->battleSystem);

    if (battleType != BATTLE_TYPE_AI_PARTNER && battleType != BATTLE_TYPE_TRAINER_WITH_AI_PARTNER && (battleType & BATTLE_TYPE_MULTI)) {
        return TRUE;
    }

    return FALSE;
}

BOOL BattlePartyMenu_IsPartnerSlot(BattlePartyMenuData *data, int slot) {
    if (BattlePartyMenu_IsInterleaved(data) == TRUE) {
        if (data->battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
            if (slot & 1) {
                return TRUE;
            }
        } else if (!(slot & 1)) {
            return TRUE;
        }
    }

    return FALSE;
}
