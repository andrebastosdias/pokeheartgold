#include "constants/items.h"

#include "frontier/battle_castle_actions.h"

#include "pokemon.h"
#include "unk_02005D10.h"

void BattleCastle_RecoverMon(CastlePlayerActions *ctx, u8 slot, u8 action) {
    Pokemon *mon = Party_GetMonByIndex(ctx->party, ov83_02247768(ctx->monCount, slot));

    ov83_0224777C(ctx->saveData, ctx->type, 0);
    ov83_02240C60(ctx, 0, Mon_GetBoxMon(mon));
    ov83_02247944(&ctx->messageWindow, Options_GetFrame(ctx->options));
    ctx->printerId = ov83_0223FD14(ctx, gBattleCastleRecoveryMessages[action - 1], 1);

    switch (action) {
    case CASTLE_ACTION_RECOVER_HP:
        BattleCastle_UseRecoveryItem(mon, ITEM_MAX_POTION);
        break;
    case CASTLE_ACTION_RECOVER_PP:
        BattleCastle_UseRecoveryItem(mon, ITEM_MAX_ELIXIR);
        break;
    case CASTLE_ACTION_RECOVER_BOTH:
        BattleCastle_UseRecoveryItem(mon, ITEM_MAX_POTION);
        BattleCastle_UseRecoveryItem(mon, ITEM_MAX_ELIXIR);
        break;
    default:
        GF_ASSERT(FALSE);
        break;
    }

    PlaySE(SEQ_SE_DP_KAIFUKU);
}

void BattleCastle_GiveHeldItem(CastlePlayerActions *ctx, u8 slot, u16 itemId) {
    Pokemon *mon = Party_GetMonByIndex(ctx->party, ov83_02247768(ctx->monCount, slot));

    SetMonData(mon, MON_DATA_HELD_ITEM, &itemId);
    if (ctx->cursor == slot) {
        ov83_02241E18(ctx);
        ov83_022421E0(ctx, 0);
    }
    ov83_0224755C(ctx->heldItemIcons[ov83_02247768(ctx->monCount, slot)], TRUE);
    ov83_02240C60(ctx, 0, Mon_GetBoxMon(mon));
    BufferItemName(ctx->messageFormat, 1, itemId);
    ctx->printerId = ov83_0223FD14(ctx, 59, 1);
    PlaySE(SEQ_SE_DP_UG_020);
}
