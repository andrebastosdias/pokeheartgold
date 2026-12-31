#include "frontier/overlay_80_02238034.h"

#include "heap.h"
#include "unk_02035900.h"

void BattleArcade_ReceivePartnerParty(int netId, int size, void *data, void *context) {
    ArcadeContext *ctx = context;
    ctx->receivedCount++;
    if (netId == sub_0203769C()) {
        return;
    }

    int count = BattleArcade_GetMonCount(ctx->type, FALSE);
    int monSize = SizeOfStructPokemon();
    Pokemon *mon = AllocMonZeroed(HEAP_ID_FIELD2);
    for (int i = 0; i < count; i++) {
        MI_CpuCopy8((u8 *)data + monSize * i, mon, monSize);
        Party_AddMon(ctx->playerParty, mon);
    }
    Heap_Free(mon);

    if (sub_0203769C() != 0) {
        Party_SwapSlots(ctx->playerParty, 0, 2);
        Party_SwapSlots(ctx->playerParty, 1, 3);
    }
}
