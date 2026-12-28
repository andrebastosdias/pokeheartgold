#include "battle/battle_party_menu.h"

u8 BattlePartyMenu_ShowParty(BattlePartyMenuData *data) {
    ov08_0221D840(data, 0);
    return BATTLE_PARTY_STATE_SELECT_SLOT;
}

u8 BattlePartyMenu_ShowActions(BattlePartyMenuData *data) {
    ov08_0221D840(data, 1);
    return BATTLE_PARTY_STATE_SELECT_ACTION;
}
