#include "constants/species.h"

#include "battle/battle_party_menu.h"

enum BattlePartySlotType BattlePartyMenu_GetSlotType(BattlePartyMenuData *data, int slot) {
    if (data->mons[slot].species == SPECIES_NONE) {
        return BATTLE_PARTY_SLOT_EMPTY;
    }

    if (slot == 0 || ((BattlePartyMenu_IsDoublesOrTag(data) || BattlePartyMenu_IsInterleaved(data)) && slot == 1)) {
        return BATTLE_PARTY_SLOT_LEAD;
    }

    return BATTLE_PARTY_SLOT_RESERVE;
}

static inline int AdvanceSlot(int slot, int direction) {
    slot += direction;
    if (slot < 0) {
        slot = PARTY_SIZE - 1;
    } else if (slot >= PARTY_SIZE) {
        slot = 0;
    }
    return slot;
}

u8 BattlePartyMenu_FindNextSlot(BattlePartyMenuData *data, int slot, int direction) {
    int start = slot;

    if (BattlePartyMenu_IsInterleaved(data) == TRUE) {
        u8 order[PARTY_SIZE] = { 0, 2, 4, 1, 3, 5 };
        for (slot = 0; slot < PARTY_SIZE; slot++) {
            if (start == order[slot]) {
                break;
            }
        }

        while (TRUE) {
            slot = AdvanceSlot(slot, direction);
            if (start == order[slot]) {
                break;
            }
            if (BattlePartyMenu_GetSlotType(data, order[slot]) != BATTLE_PARTY_SLOT_EMPTY && !data->mons[order[slot]].isEgg) {
                return order[slot];
            }
        }
    } else {
        while (TRUE) {
            slot = AdvanceSlot(slot, direction);
            if (start == slot) {
                break;
            }
            if (BattlePartyMenu_GetSlotType(data, slot) != BATTLE_PARTY_SLOT_EMPTY && !data->mons[slot].isEgg) {
                return slot;
            }
        }
    }

    return 0xFF;
}
