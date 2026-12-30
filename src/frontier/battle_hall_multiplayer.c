#include "frontier/battle_hall.h"

BOOL BattleHall_MultiplayerCheck(u8 type) {
    switch (type) {
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        return TRUE;
    default:
        return FALSE;
    }
}
