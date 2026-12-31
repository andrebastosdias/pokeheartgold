#include "constants/items.h"

#include "battle/battle_party_menu.h"
#include "battle/battle_system.h"

#include "bag.h"
#include "bag_cursor.h"

void BattlePartyMenu_ConsumeItem(BattleSystem *battleSystem, u16 item, u8 itemPocket, enum HeapID heapId) {
    if (item != ITEM_BLUE_FLUTE && item != ITEM_RED_FLUTE && item != ITEM_YELLOW_FLUTE) {
        Bag_TakeItem(BattleSystem_GetBag(battleSystem), item, 1, heapId);
    }
    BagCursor_Battle_SetLastUsedItem(BattleSystem_GetBagCursor(battleSystem), item, itemPocket);
}
