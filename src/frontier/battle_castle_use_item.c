#include "frontier/battle_castle_actions.h"

#include "use_item_on_mon.h"

void BattleCastle_UseRecoveryItem(Pokemon *mon, u16 itemId) {
    UseItemOnPokemon(mon, itemId, 0, 0, HEAP_ID_107);
}
