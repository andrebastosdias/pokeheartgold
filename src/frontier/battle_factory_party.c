#include "frontier/battle_factory.h"

u8 BattleFactory_GetMonCount(u8 type) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
    case FRONTIER_MODE_DOUBLE:
        return 3;
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        return 2;
    default:
        return 0;
    }
}

u8 BattleFactory_GetOpponentMonCount(u8 type, BOOL bothTrainers) {
    switch (type) {
    case FRONTIER_MODE_SINGLE:
    case FRONTIER_MODE_DOUBLE:
        return 3;
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        if (bothTrainers == FALSE) {
            return 2;
        } else {
            return 4;
        }
    default:
        return 0;
    }
}
