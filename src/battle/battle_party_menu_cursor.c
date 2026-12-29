#include "battle/battle_party_menu.h"

BattlePartyMenuInput *BattlePartyMenuInput_New(enum HeapID heapId) {
    BattlePartyMenuInput *input = Heap_Alloc(heapId, sizeof(BattlePartyMenuInput));
    memset(input, 0, sizeof(BattlePartyMenuInput));
    return input;
}

void BattlePartyMenuInput_Free(BattlePartyMenuInput *input) {
    Heap_Free(input);
}

BattleCursor *BattlePartyMenuInput_GetCursor(BattlePartyMenuInput *input) {
    return input->cursor;
}
