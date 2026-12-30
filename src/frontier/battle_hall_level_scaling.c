#include "constants/pokemon.h"

#include "frontier/battle_hall.h"

#include "unk_02030A98.h"

void BattleHall_InitLevelScaling(HallContext *ctx) {
    ctx->levelSqrt = BattleHall_GetLevelSqrt(BattleHall_GetHighestLevel(ctx));
}

u16 BattleHall_CalcOpponentLevel(HallContext *ctx) {
    int i;
    fx32 base;
    int rank = BattleHall_GetTypeRank(ctx->selectedType, ctx->ranks[ctx->type]);
    int level = BattleHall_GetHighestLevel(ctx);
    if (ctx->type == FRONTIER_MODE_LINK_2) {
        return level;
    }

    base = FX32_CONST(level) - 3 * ctx->levelSqrt;
    f32 divisor = 5.0 * FX_FX32_TO_F32(ctx->levelSqrt);
    f32 rankBonus;
    if (level / divisor < 1.0) {
        rankBonus = rank;
    } else {
        rankBonus = FX_FX32_TO_F32(FX32_CONST(rank * level)) / divisor;
    }

    // Count the selected type even at rank zero, then remove it from the bonus
    f32 otherTypes = 0.0f;
    for (i = 0; i < NUMBER_OF_MON_TYPES; i++) {
        if (i == ctx->selectedType) {
            otherTypes += 1.0;
        } else if (BattleHall_GetTypeRank((u8)i, ctx->ranks[ctx->type]) != 0) {
            otherTypes += 1.0;
        }
    }
    if (otherTypes != 0.0) {
        otherTypes -= 1.0;
    }
    otherTypes *= 0.5;
    f32 scaledLevel = otherTypes + (FX_FX32_TO_F32(base) + rankBonus);
    int result = scaledLevel;
    if (scaledLevel != (int)scaledLevel) {
        result++;
    }
    if (result > level) {
        result = level;
    }
    if (result > MAX_LEVEL) {
        result = MAX_LEVEL;
    }
    return result;
}
