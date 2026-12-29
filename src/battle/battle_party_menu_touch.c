#include "battle/battle_party_menu.h"

int BattlePartyMenu_FindTouch(BattlePartyMenuData *data, const TouchscreenHitbox *hitboxes) {
    return TouchscreenHitbox_FindRectAtTouchNew(hitboxes);
}
