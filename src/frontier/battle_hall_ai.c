#include "frontier/battle_hall.h"

#include "party.h"
#include "pokemon.h"

u32 BattleHall_GetBossRank(HallContext *ctx) {
    Party *party = SaveArray_Party_Get(ctx->saveData);
    Pokemon *mon = Party_GetMonByIndex(party, ctx->partyMonIndexes[0]);
    int level = GetMonData(mon, MON_DATA_LEVEL, NULL);
    return (u8)(level / 10);
}

u32 BattleHall_GetOpponentIV(u32 rank) {
    return gBattleHallRankData[BattleHall_ClampRank(rank)].iv;
}

u32 BattleHall_GetAIFlags(HallContext *ctx, int index, int rank) {
    u32 flags;

    rank++;
    if (rank >= 8) {
        flags = 7;
    } else if (rank >= 4) {
        flags = AI_FLAG_BASIC;
    } else {
        flags = 0;
    }

    if (ctx->type == FRONTIER_MODE_SINGLE) {
        // The caller already doubled the battle index. Doubling again can read past trainerIds
        u16 trainerId = ctx->trainerData[(u8)(index * 2)];
        if (trainerId == 307 || trainerId == 308) {
            flags = 7;
        }
    }
    if (ctx->type == FRONTIER_MODE_LINK_2) {
        flags = 7;
    }
    return flags;
}

u32 BattleHall_ClampRank(u32 rank) {
    if (rank >= 10) {
        rank = 9;
    }
    return rank;
}
