#include "battle/battle_bag.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_0224E4FC.h"

int BattleBag_GetActivePartySlot(BattleBagData *data) {
    BattleBagArgs *args = data->args;
    BattleContext *ctx = BattleSystem_GetBattleContext(args->battleSystem);
    return ov12_022581D4(data->args->battleSystem, ctx, CTX_SELECTED_MON_INDEX, args->battler);
}

void BattleBag_ConsumeItem(BattleSystem *battleSystem, u16 itemId, u16 pocket, enum HeapID heapId) {
    Bag_TakeItem(BattleSystem_GetBag(battleSystem), itemId, 1, heapId);
    BagCursor_Battle_SetLastUsedItem(BattleSystem_GetBagCursor(battleSystem), itemId, pocket);
}
