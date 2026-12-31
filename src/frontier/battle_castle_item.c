#include "frontier/battle_castle_actions.h"

u16 BattleCastle_GetHeldItemId(CastlePlayerActions *ctx, u16 index, u8 action) {
    ov83_0224777C(ctx->saveData, ctx->type, 1);

    if (action == CASTLE_ACTION_GIVE_BERRY) {
        return gBattleCastleBerries[index];
    } else {
        return gBattleCastleHeldItems.items[index];
    }
}
