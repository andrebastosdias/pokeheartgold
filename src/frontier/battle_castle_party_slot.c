#include "frontier/battle_castle_actions.h"

// Peer zero adds slotCount to a choice from peer one.
u8 BattleCastle_GetPartySlot(u8 slotCount, u8 resolvedSlot) {
    if (resolvedSlot >= slotCount) {
        resolvedSlot -= slotCount;
    }

    return resolvedSlot;
}
