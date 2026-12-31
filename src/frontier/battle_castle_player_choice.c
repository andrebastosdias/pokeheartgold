#include "frontier/battle_castle_actions.h"

#include "unk_02035900.h"

void BattleCastle_PreparePlayerChoice(CastlePlayerActions *ctx, u16 command, u8 slot) {
    ctx->packet.command = command;
    ctx->packet.slot = slot;

    if (sub_0203769C() == 0 && ctx->resolvedSlot == CASTLE_NO_CHOICE) {
        ctx->resolvedSlot = slot;
    }

    ctx->packet.resolvedSlot = ctx->resolvedSlot;
    ctx->packet.parameter = ctx->itemId;
    ctx->packet.action = ctx->action;
}

void BattleCastle_ReceivePlayerChoice(int netId, int size, void *data, void *context) {
    CastlePlayerActions *ctx = context;
    const CastleChoicePacket *packet = data;

    ctx->receivedCount++;
    if (netId == sub_0203769C()) {
        return;
    }

    ctx->partnerSlot = packet->slot;
    if (sub_0203769C() == 0) {
        if (ctx->resolvedSlot != CASTLE_NO_CHOICE) {
            ctx->partnerSlot = 0;
        } else {
            ctx->resolvedSlot = ctx->partnerSlot + ctx->slotCount;
            ctx->itemId = packet->parameter;
            ctx->action = packet->action;
        }
    } else {
        ctx->resolvedSlot = packet->resolvedSlot;
        ctx->itemId = packet->parameter;
        ctx->action = packet->action;
    }
}
