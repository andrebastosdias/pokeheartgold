#include "frontier/battle_hall.h"

u32 BattleHall_GetBattleType(u8 type) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    case FRONTIER_MODE_DOUBLE:
        return BATTLE_TYPE_FRONTIER_DOUBLES;
    case FRONTIER_MODE_LINK_2:
        return BATTLE_TYPE_FRONTIER_DOUBLES | BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI;
    case FRONTIER_MODE_LINK_3:
        return BATTLE_TYPE_FRONTIER_DOUBLES | BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI;
    default:
        return BATTLE_TYPE_FRONTIER_SINGLES;
    }
}

u8 BattleHall_GetMonCount(u8 type) {
    if (type == FRONTIER_MODE_DOUBLE) {
        return 2;
    }
    return 1;
}

u8 BattleHall_GetOpponentMonCount(u8 type) {
    if (type == FRONTIER_MODE_DOUBLE) {
        return 2;
    }
    return 1;
}
