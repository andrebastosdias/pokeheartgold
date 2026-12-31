#include "frontier/battle_castle_actions.h"

#include "pokemon.h"
#include "unk_02005D10.h"

void BattleCastle_ToggleOpponentLevel(CastleOpponentActions *ctx, u8 slot, u8 adjustment) {
    u32 exp;

    ov83_02247944(&ctx->messageWindow, Options_GetFrame(ctx->options));
    Pokemon *mon = Party_GetMonByIndex(ctx->party, ov83_02247768(ctx->monCount, slot));
    ov83_02244AB0(ctx, 0, Mon_GetBoxMon(mon));

    if (adjustment == CASTLE_LEVEL_RAISED) {
        ctx->printerId = ov83_022448AC(ctx, 31, 1);
        PlaySE(SEQ_SE_DP_OPEN7);
    } else {
        ctx->printerId = ov83_022448AC(ctx, 32, 1);
        PlaySE(SEQ_SE_DP_CLOSE7);
    }

    if (ctx->levelAdjustments[ov83_02247768(ctx->monCount, slot)] == CASTLE_LEVEL_NORMAL) {
        ctx->levelAdjustments[ov83_02247768(ctx->monCount, slot)] = adjustment;
    } else {
        ctx->levelAdjustments[ov83_02247768(ctx->monCount, slot)] = CASTLE_LEVEL_NORMAL;
    }

    if (ctx->levelAdjustments[ov83_02247768(ctx->monCount, slot)] == CASTLE_LEVEL_NORMAL) {
        exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), 50);
        SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
        CalcMonLevelAndStats(mon);
    } else if (ctx->levelAdjustments[ov83_02247768(ctx->monCount, slot)] == CASTLE_LEVEL_RAISED) {
        exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), 55);
        SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
        CalcMonLevelAndStats(mon);
    } else {
        exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), 45);
        SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
        CalcMonLevelAndStats(mon);
    }

    ov83_022448E4(ctx, &ctx->hpWindow);
    ov83_022449D4(ctx, &ctx->levelWindow);
    if (ctx->cursor == slot) {
        ov83_02245D48(ctx);
        ov83_02246114(ctx, 0);
    }
}
