#include "battle/battle_party_menu.h"

#include "item.h"

BOOL BattlePartyMenu_IsSelectedMoveHM(BattlePartyMenuData *data) {
    BattlePartyMenu *menu = data->menu;
    u16 move;

    if (menu->moveSlot == MAX_MON_MOVES) {
        move = menu->newMove;
    } else {
        move = data->mons[menu->slot].moves[menu->moveSlot].move;
    }

    return MoveIsHM(move);
}
