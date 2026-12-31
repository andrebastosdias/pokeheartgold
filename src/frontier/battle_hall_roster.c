#include "frontier/battle_hall.h"

#include "party.h"
#include "pokemon.h"
#include "unk_02030A98.h"

void BattleHall_PrepareRoster(HallContext *ctx, u16 unused) {
    u8 boss = 0;
    int count = 1;
    if (ctx->type != FRONTIER_MODE_SINGLE) {
        count = 2;
    }
    u8 rank = BattleHall_GetTypeRank(ctx->selectedType, ctx->ranks[ctx->type]);
    ctx->opponentLevel = BattleHall_CalcOpponentLevel(ctx);
    BattleHall_SelectTrainerClasses(ctx->selectedType, count, rank, ctx->battleIndex, ctx->trainerIds);
    BattleHall_SelectTrainers(ctx->type, count, ctx->setIndex, rank, ctx->battleIndex, ctx->trainerIds);

    u8 index = ctx->battleIndex * 2;
    if (ctx->trainerIds[index] == 307 || ctx->trainerIds[index] == 308) {
        rank = BattleHall_GetBossRank(ctx);
    }
    if (ctx->trainerIds[index] == 307) {
        boss = 1;
    }
    if (ctx->trainerIds[index] == 308) {
        boss = 2;
    }
    Pokemon *mon = Party_GetMonByIndex(ctx->playerParty, 0);
    u16 species = GetMonData(mon, MON_DATA_SPECIES, NULL);
    // Even in doubles, only the first slot gets a new ID
    BattleHall_SelectMonIds(1, ctx->monType, rank, ctx->battleIndex, species, ctx->monIds, boss);
}
