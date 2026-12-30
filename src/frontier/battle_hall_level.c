#include "frontier/battle_hall.h"

#include "party.h"
#include "pokemon.h"

u16 BattleHall_GetHighestLevel(HallContext *ctx) {
    Party *party = SaveArray_Party_Get(ctx->saveData);
    Pokemon *mon = Party_GetMonByIndex(party, ctx->partyMonIndexes[0]);
    u16 level = GetMonData(mon, MON_DATA_LEVEL, NULL);
    if (BattleHall_GetMonCount(ctx->type) == 2) {
        mon = Party_GetMonByIndex(party, ctx->partyMonIndexes[1]);
        u16 secondLevel = GetMonData(mon, MON_DATA_LEVEL, NULL);
        if (level <= secondLevel) {
            level = secondLevel;
        }
        return level;
    }
    if (BattleHall_MultiplayerCheck(ctx->type) == TRUE) {
        if (level <= ctx->partnerLevel) {
            level = ctx->partnerLevel;
        }
        return level;
    }
    return level;
}

fx32 BattleHall_GetLevelSqrt(u32 level) {
    return FX_Sqrt(FX32_CONST(level));
}
