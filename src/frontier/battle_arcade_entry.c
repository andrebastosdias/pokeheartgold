#include "frontier/overlay_80_02238034.h"

#include "heap.h"
#include "player_avatar.h"
#include "save_vars_flags.h"
#include "sys_vars.h"
#include "unk_02030A98.h"
#include "unk_0205BFF0.h"

extern ArcadeContext *gBattleArcade;
void ov80_0222A840(SaveData *saveData);

u32 BattleArcadeData_Alloc(SaveData *saveData, u32 resume, u8 type, u16 slot1, u16 slot2, u16 slot3, u16 *result) {
    u16 i;
    gBattleArcade = Heap_Alloc(HEAP_ID_FIELD2, sizeof(ArcadeContext));
    MI_CpuClear8(gBattleArcade, sizeof(ArcadeContext));
    ArcadeContext *ctx = gBattleArcade;
    ctx->save = sub_02030E88(saveData);
    ctx->saveData = saveData;
    ctx->heapID = HEAP_ID_FIELD2;
    ctx = gBattleArcade;
    ctx->playerParty = SaveArray_Party_Alloc(HEAP_ID_FIELD2);
    ctx->opponentParty = SaveArray_Party_Alloc(HEAP_ID_FIELD2);
    ctx->result = result;
    ctx->boardEvent = 32;

    void *save = ctx->save;
    void *records = sub_02030FA0(saveData);
    if (resume == 0) {
        ctx = gBattleArcade;
        ctx->type = type;
        ctx->battleIndex = 0;
        ctx->cursorSpeed = 3;
        ctx->randomFlag = FALSE;
        sub_02030E7C(save);

        u8 continuing;
        if (gBattleArcade->type == FRONTIER_MODE_LINK_3) {
            continuing = Save_VarsFlags_GetVar4052(Save_VarsFlags_Get(gBattleArcade->saveData));
        } else {
            continuing = sub_02030FE4(records, 8, gBattleArcade->type, 0, 0);
        }

        if (continuing == TRUE) {
            ctx = gBattleArcade;
            ctx->winStreak = FrontierSave_GetStat(Save_Frontier_GetStatic(ctx->saveData), sub_0205C2C0(gBattleArcade->type), sub_0205C268(sub_0205C2C0(ctx->type)));
        } else {
            gBattleArcade->winStreak = 0;
        }

        ctx = gBattleArcade;
        ctx->setIndex = ctx->winStreak / 7;
        ctx->unk24 = 0;
        ctx->partySlots[0] = slot1;
        ctx->partySlots[1] = slot2;
        ctx->partySlots[2] = slot3;
    } else {
        gBattleArcade->type = sub_02030F34(save, 0, 0, 0, 0);
        u8 battleIndex = sub_02030F34(save, 2, 0, 0, 0);
        ctx = gBattleArcade;
        ctx->battleIndex = battleIndex;
        ctx->cursorSpeed = sub_02030F34(save, 3, 0, 0, 0);
        ctx->randomFlag = sub_02030F34(save, 1, 0, 0, 0);
        ArcadeContext *current = gBattleArcade;
        current->winStreak = FrontierSave_GetStat(Save_Frontier_GetStatic(current->saveData), sub_0205C2C0(gBattleArcade->type), sub_0205C268(sub_0205C2C0(ctx->type)));
        current->setIndex = current->winStreak / 7;
        for (i = 0; i < 3; i++) {
            ctx = gBattleArcade;
            ctx->partySlots[i] = sub_02030F34(save, 6, i, 0, 0);
        }
    }

    ArcadeContext *dest;
    for (u16 i = 0; i < 3; i++) {
        ctx = gBattleArcade;
        Pokemon *mon = Party_GetMonByIndex(SaveArray_Party_Get(ctx->saveData), ctx->partySlots[i]);
        dest = gBattleArcade;
        dest->heldItems[i] = GetMonData(mon, MON_DATA_HELD_ITEM, NULL);
    }

    Party *party = SaveArray_Party_Get(dest->saveData);
    int count = BattleArcade_GetMonCount(gBattleArcade->type, FALSE);
    for (i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, gBattleArcade->partySlots[i]);
        Party_AddMon(gBattleArcade->playerParty, mon);
        mon = Party_GetMonByIndex(gBattleArcade->playerParty, i);
        u32 item = ITEM_NONE;
        SetMonData(mon, MON_DATA_HELD_ITEM, &item);
        if (GetMonData(mon, MON_DATA_LEVEL, NULL) > 50) {
            u32 exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), 50);
            SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
            CalcMonLevelAndStats(mon);
        }
    }

    if (BattleArcade_MultiplayerCheck(gBattleArcade->type) == TRUE) {
        ov80_0222A840(gBattleArcade->saveData);
    }
    return (u32)gBattleArcade;
}
