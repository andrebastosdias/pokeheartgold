#include "frontier/battle_hall.h"

void BattleHall_GenerateOpponentMons(FrontierMon *mons, int rank, u16 trainerId, const u16 *monIds, int count, enum HeapID heapID, NarcId narc) {
    u32 iv;
    if (trainerId == 307) {
        iv = 31;
    } else if (trainerId == 308) {
        iv = 31;
    } else {
        iv = BattleHall_GetOpponentIV(rank);
    }

    for (int i = 0; i < count; i++) {
        FrontierMon_InitWithRandomOT(&mons[i], monIds[i], i, iv, 0, heapID, narc);
    }
}

int BattleHall_GetOpponentLevel(HallContext *ctx, int rank) {
    u16 trainerId = ctx->trainerIds[(u8)(ctx->battleIndex * 2)];
    if (trainerId == 307 || trainerId == 308) {
        return BattleHall_GetHighestLevel(ctx);
    }
    return ctx->opponentLevel;
}
