#include "frontier/frontier_battle.h"
#include "frontier/overlay_80_02238034.h"

BOOL BattleArcade_MultiplayerCheck(int type) {
    switch (type) {
    case FRONTIER_MODE_LINK_2:
    case FRONTIER_MODE_LINK_3:
        return TRUE;
    default:
        return FALSE;
    }
}
