#include "frontier/battle_castle.h"

#include "heap.h"
#include "player_avatar.h"
#include "save_vars_flags.h"
#include "sys_vars.h"
#include "unk_02030A98.h"
#include "unk_0205BFF0.h"

extern CastleContext *gBattleCastle;
void ov80_0222A840(SaveData *saveData);

// The resume path schedules two stack argument stores differently in C.
#ifdef NONMATCHING
u32 BattleCastleData_Alloc(SaveData *saveData, u32 resume, u8 type, u16 slot1, u16 slot2, u16 slot3, u16 *result) {
    u16 i;
    gBattleCastle = Heap_Alloc(HEAP_ID_FIELD2, sizeof(CastleContext));
    MI_CpuClear8(gBattleCastle, sizeof(CastleContext));
    CastleContext *ctx = gBattleCastle;
    ctx->save = sub_02030CC8(saveData);
    ctx->saveData = saveData;
    ctx->heapID = HEAP_ID_FIELD2;
    ctx = gBattleCastle;
    ctx->playerParty = SaveArray_Party_Alloc(HEAP_ID_FIELD2);
    ctx->opponentParty = SaveArray_Party_Alloc(HEAP_ID_FIELD2);
    ctx->result = result;

    void *save = ctx->save;
    u32 records = sub_02030E08(saveData);
    if (resume == 0) {
        ctx = gBattleCastle;
        ctx->type = type;
        ctx->battleIndex = 0;
        sub_02030CBC(save);

        u8 continuing;
        if (gBattleCastle->type == FRONTIER_MODE_LINK_3) {
            continuing = Save_VarsFlags_GetVar4052(Save_VarsFlags_Get(gBattleCastle->saveData));
        } else {
            continuing = sub_02030E58(records, 9, gBattleCastle->type, 0, 0);
        }

        if (continuing == TRUE) {
            gBattleCastle->winStreak = FrontierSave_GetStat(Save_Frontier_GetStatic(gBattleCastle->saveData), sub_0205C1A0(gBattleCastle->type), sub_0205C268(sub_0205C1A0(gBattleCastle->type)));
        } else {
            ctx = gBattleCastle;
            ctx->winStreak = 0;
            sub_02031108(Save_Frontier_GetStatic(ctx->saveData), sub_0205C1F0(gBattleCastle->type), sub_0205C268(sub_0205C1F0(ctx->type)), 0);
            sub_02031108(Save_Frontier_GetStatic(gBattleCastle->saveData), sub_0205C218(type), sub_0205C268(sub_0205C218(type)), 0);
            for (i = 0; i < 3; i++) {
                sub_02031108(Save_Frontier_GetStatic(gBattleCastle->saveData), sub_0205C174(gBattleCastle->type, i), sub_0205C268(sub_0205C174(gBattleCastle->type, i)), 1);
            }
        }

        ctx = gBattleCastle;
        ctx->setIndex = ctx->winStreak / 7;
        ctx->unk18 = 0;
        ctx->partySlots[0] = slot1;
        ctx->partySlots[1] = slot2;
        ctx->partySlots[2] = slot3;
        ctx->unk20 = FrontierSave_GetStat(Save_Frontier_GetStatic(gBattleCastle->saveData), sub_0205C1F0(gBattleCastle->type), sub_0205C268(sub_0205C1F0(ctx->type)));
        sub_02031228(Save_Frontier_GetStatic(gBattleCastle->saveData), sub_0205C1F0(gBattleCastle->type), sub_0205C268(sub_0205C1F0(ctx->type)), 10);
    } else {
        ctx = gBattleCastle;
        ctx->type = sub_02030D84(save, 0, 0, 0, 0);
        ctx->battleIndex = sub_02030D84(save, 1, 0, 0, 0);
        CastleContext *current = gBattleCastle;
        current->winStreak = FrontierSave_GetStat(Save_Frontier_GetStatic(current->saveData), sub_0205C1A0(gBattleCastle->type), sub_0205C268(sub_0205C1A0(ctx->type)));
        current->setIndex = current->winStreak / 7;
        for (i = 0; i < 3; i++) {
            gBattleCastle->partySlots[i] = sub_02030D84(save, 7, i, 0, 0);
        }
    }

    for (i = 0; i < 3; i++) {
        ctx = gBattleCastle;
        Pokemon *mon = Party_GetMonByIndex(SaveArray_Party_Get(ctx->saveData), ctx->partySlots[i]);
        ctx = gBattleCastle;
        ctx->heldItems[i] = GetMonData(mon, MON_DATA_HELD_ITEM, NULL);
    }

    Party *party = SaveArray_Party_Get(ctx->saveData);
    int count = BattleCastle_GetMonCount(gBattleCastle->type, FALSE);
    for (i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, gBattleCastle->partySlots[i]);
        Party_AddMon(gBattleCastle->playerParty, mon);
        mon = Party_GetMonByIndex(gBattleCastle->playerParty, i);
        u32 item = ITEM_NONE;
        SetMonData(mon, MON_DATA_HELD_ITEM, &item);
        if (GetMonData(mon, MON_DATA_LEVEL, NULL) > 50) {
            u32 exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), 50);
            SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
            CalcMonLevelAndStats(mon);
        }
    }

    if (BattleCastle_MultiplayerCheck(gBattleCastle->type) == TRUE) {
        ov80_0222A840(gBattleCastle->saveData);
    }
    return (u32)gBattleCastle;
}
#else
extern int _s32_div_f(int dividend, int divisor);

// clang-format off
asm u32 BattleCastleData_Alloc(SaveData *saveData, u32 resume, u8 type, u16 slot1, u16 slot2, u16 slot3, u16 *result) {
    push {r3, r4, r5, r6, r7, lr}
    sub sp, #0x18
    add r7, r1, #0
    add r5, r0, #0
    ldr r1, =0x00000A28
    mov r0, #0xb
    add r6, r2, #0
    str r3, [sp, #4]
    bl Heap_Alloc
    ldr r1, =gBattleCastle
    ldr r2, =0x00000A28
    str r0, [r1, #0]
    mov r1, #0
    bl MI_CpuFill8
    ldr r0, =gBattleCastle
    ldr r4, [r0, #0]
    add r0, r5, #0
    bl sub_02030CC8
    str r0, [r4, #8]
    ldr r1, =gBattleCastle
    str r5, [r4, #4]
    mov r0, #0xb
    str r0, [r4, #0]
    ldr r4, [r1, #0]
    bl SaveArray_Party_Alloc
    str r0, [r4, #0x28]
    mov r0, #0xb
    bl SaveArray_Party_Alloc
    str r0, [r4, #0x2c]
    mov r0, #0xa2
    ldr r1, [sp, #0x38]
    lsl r0, r0, #4
    str r1, [r4, r0]
    add r0, r5, #0
    ldr r4, [r4, #8]
    bl sub_02030E08
    add r5, r0, #0
    cmp r7, #0
    beq newRun
    b resumeRun
newRun:
    ldr r0, =gBattleCastle
    ldr r1, [r0, #0]
    mov r0, #0
    strb r6, [r1, #0x10]
    strb r0, [r1, #0x11]
    add r0, r4, #0
    bl sub_02030CBC
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r2, [r0, #0x10]
    cmp r2, #3
    bne readRecord
    ldr r0, [r0, #4]
    bl Save_VarsFlags_Get
    bl Save_VarsFlags_GetVar4052
    b checkRecord
readRecord:
    mov r3, #0
    add r0, r5, #0
    mov r1, #9
    str r3, [sp, #0]
    bl sub_02030E58
checkRecord:
    lsl r0, r0, #0x18
    lsr r0, r0, #0x18
    cmp r0, #1
    bne initStats
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldr r0, [r0, #4]
    bl Save_Frontier_GetStatic
    add r5, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1A0
    add r4, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1A0
    bl sub_0205C268
    add r2, r0, #0
    add r0, r5, #0
    add r1, r4, #0
    bl FrontierSave_GetStat
    ldr r1, =gBattleCastle
    ldr r1, [r1, #0]
    strh r0, [r1, #0x14]
    b initSlots
initStats:
    ldr r0, =gBattleCastle
    ldr r4, [r0, #0]
    mov r0, #0
    strh r0, [r4, #0x14]
    ldr r0, [r4, #4]
    bl Save_Frontier_GetStatic
    add r5, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1F0
    add r7, r0, #0
    ldrb r0, [r4, #0x10]
    bl sub_0205C1F0
    bl sub_0205C268
    add r2, r0, #0
    add r0, r5, #0
    add r1, r7, #0
    mov r3, #0
    bl sub_02031108
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldr r0, [r0, #4]
    bl Save_Frontier_GetStatic
    add r4, r0, #0
    add r0, r6, #0
    bl sub_0205C218
    add r5, r0, #0
    add r0, r6, #0
    bl sub_0205C218
    bl sub_0205C268
    add r2, r0, #0
    add r0, r4, #0
    add r1, r5, #0
    mov r3, #0
    bl sub_02031108
    ldr r4, =gBattleCastle
    mov r5, #0
initRanks:
    ldr r0, [r4, #0]
    ldr r0, [r0, #4]
    bl Save_Frontier_GetStatic
    add r6, r0, #0
    ldr r0, [r4, #0]
    lsl r1, r5, #0x18
    ldrb r0, [r0, #0x10]
    lsr r1, r1, #0x18
    bl sub_0205C174
    add r7, r0, #0
    ldr r0, [r4, #0]
    lsl r1, r5, #0x18
    ldrb r0, [r0, #0x10]
    lsr r1, r1, #0x18
    bl sub_0205C174
    bl sub_0205C268
    add r2, r0, #0
    add r0, r6, #0
    add r1, r7, #0
    mov r3, #1
    bl sub_02031108
    add r0, r5, #1
    lsl r0, r0, #0x10
    lsr r5, r0, #0x10
    cmp r5, #3
    blo initRanks
initSlots:
    ldr r0, =gBattleCastle
    mov r1, #7
    ldr r5, [r0, #0]
    ldrh r0, [r5, #0x14]
    bl _s32_div_f
    strh r0, [r5, #0x16]
    mov r0, #0
    str r0, [r5, #0x18]
    add r1, r5, #0
    ldr r0, [sp, #4]
    add r1, #0x24
    strb r0, [r1, #0]
    add r1, sp, #0x20
    add r0, r5, #0
    ldrh r2, [r1, #0x10]
    add r0, #0x25
    strb r2, [r0, #0]
    add r0, r5, #0
    ldrh r1, [r1, #0x14]
    add r0, #0x26
    strb r1, [r0, #0]
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldr r0, [r0, #4]
    bl Save_Frontier_GetStatic
    add r4, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1F0
    add r6, r0, #0
    ldrb r0, [r5, #0x10]
    bl sub_0205C1F0
    bl sub_0205C268
    add r2, r0, #0
    add r0, r4, #0
    add r1, r6, #0
    bl FrontierSave_GetStat
    strh r0, [r5, #0x20]
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldr r0, [r0, #4]
    bl Save_Frontier_GetStatic
    add r4, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1F0
    add r6, r0, #0
    ldrb r0, [r5, #0x10]
    bl sub_0205C1F0
    bl sub_0205C268
    add r2, r0, #0
    add r0, r4, #0
    add r1, r6, #0
    mov r3, #0xa
    bl sub_02031228
    b saveItems
resumeRun:
    ldr r0, =gBattleCastle
    mov r1, #0
    ldr r5, [r0, #0]
    str r1, [sp, #0]
    add r0, r4, #0
    add r2, r1, #0
    add r3, r1, #0
    bl sub_02030D84
    strb r0, [r5, #0x10]
    mov r2, #0
    str r2, [sp, #0]
    add r0, r4, #0
    mov r1, #1
    add r3, r2, #0
    bl sub_02030D84
    strb r0, [r5, #0x11]
    ldr r0, =gBattleCastle
    ldr r6, [r0, #0]
    ldr r0, [r6, #4]
    bl Save_Frontier_GetStatic
    add r7, r0, #0
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl sub_0205C1A0
    str r0, [sp, #0xc]
    ldrb r0, [r5, #0x10]
    bl sub_0205C1A0
    bl sub_0205C268
    add r2, r0, #0
    ldr r1, [sp, #0xc]
    add r0, r7, #0
    bl FrontierSave_GetStat
    strh r0, [r6, #0x14]
    ldrh r0, [r6, #0x14]
    mov r1, #7
    bl _s32_div_f
    mov r5, #0
    strh r0, [r6, #0x16]
    ldr r7, =gBattleCastle
    add r6, r5, #0
readSlots:
    lsl r2, r5, #0x18
    add r0, r4, #0
    mov r1, #7
    lsr r2, r2, #0x18
    add r3, r6, #0
    str r6, [sp, #0]
    bl sub_02030D84
    ldr r1, [r7, #0]
    add r1, r1, r5
    add r1, #0x24
    strb r0, [r1, #0]
    add r0, r5, #1
    lsl r0, r0, #0x10
    lsr r5, r0, #0x10
    cmp r5, #3
    blo readSlots
saveItems:
    ldr r6, =gBattleCastle
    ldr r7, =0x0000036A
    mov r4, #0
saveItemLoop:
    ldr r5, [r6, #0]
    ldr r0, [r5, #4]
    bl SaveArray_Party_Get
    add r1, r5, r4
    add r1, #0x24
    ldrb r1, [r1, #0]
    bl Party_GetMonByIndex
    ldr r5, [r6, #0]
    mov r1, #6
    mov r2, #0
    bl GetMonData
    lsl r1, r4, #1
    add r1, r5, r1
    strh r0, [r1, r7]
    add r0, r4, #1
    lsl r0, r0, #0x10
    lsr r4, r0, #0x10
    cmp r4, #3
    blo saveItemLoop
    ldr r0, [r5, #4]
    bl SaveArray_Party_Get
    str r0, [sp, #8]
    ldr r0, =gBattleCastle
    mov r1, #0
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl BattleCastle_GetMonCount
    add r7, r0, #0
    mov r5, #0
    cmp r7, #0
    ble checkLink
    ldr r6, =gBattleCastle
copyPartyLoop:
    ldr r1, [r6, #0]
    ldr r0, [sp, #8]
    add r1, r1, r5
    add r1, #0x24
    ldrb r1, [r1, #0]
    bl Party_GetMonByIndex
    add r1, r0, #0
    ldr r0, [r6, #0]
    ldr r0, [r0, #0x28]
    bl Party_AddMon
    ldr r0, [r6, #0]
    add r1, r5, #0
    ldr r0, [r0, #0x28]
    bl Party_GetMonByIndex
    mov r1, #0
    str r1, [sp, #0x14]
    add r4, r0, #0
    mov r1, #6
    add r2, sp, #0x14
    bl SetMonData
    add r0, r4, #0
    mov r1, #0xa1
    mov r2, #0
    bl GetMonData
    cmp r0, #0x32
    bls nextSlot
    add r0, r4, #0
    mov r1, #5
    mov r2, #0
    bl GetMonData
    mov r1, #0x32
    bl GetMonExpBySpeciesAndLevel
    str r0, [sp, #0x10]
    add r0, r4, #0
    mov r1, #8
    add r2, sp, #0x10
    bl SetMonData
    add r0, r4, #0
    bl CalcMonLevelAndStats
nextSlot:
    add r0, r5, #1
    lsl r0, r0, #0x10
    lsr r5, r0, #0x10
    cmp r5, r7
    blt copyPartyLoop
checkLink:
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldrb r0, [r0, #0x10]
    bl BattleCastle_MultiplayerCheck
    cmp r0, #1
    bne done
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    ldr r0, [r0, #4]
    bl ov80_0222A840
done:
    ldr r0, =gBattleCastle
    ldr r0, [r0, #0]
    add sp, #0x18
    pop {r3, r4, r5, r6, r7, pc}
}
// clang-format on
#endif // NONMATCHING
