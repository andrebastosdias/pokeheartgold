#include "frontier/overlay_80_022340E8.h"

#include "party.h"
#include "pokemon.h"

void BattleArcade_CopyHeldItem(Party *src, Party *dest, int srcSlot, int destSlot) {
    Pokemon *mon = Party_GetMonByIndex(src, srcSlot);
    u16 item = GetMonData(mon, MON_DATA_HELD_ITEM, NULL);
    mon = Party_GetMonByIndex(dest, destSlot);
    SetMonData(mon, MON_DATA_HELD_ITEM, &item);
}
