	.include "macros.inc"
	.include "overlay_80_02234424.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_02234424
ov80_02234424: ; 0x02234424
	push {r4, r5, r6, r7, lr}
	sub sp, #0x18c
	add r5, r0, #0
	bl ov80_022344D4
	mov r4, #0
	add r6, r5, #0
	add r7, r4, #0
_02234434:
	str r7, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #5
	lsr r2, r2, #0x18
	add r3, r7, #0
	bl sub_02030F34
	add r1, r6, #0
	add r1, #0x78
	add r4, r4, #1
	add r6, r6, #2
	strh r0, [r1]
	cmp r4, #0xe
	blt _02234434
	mov r6, #0
	add r4, sp, #0x30
	add r7, r5, #0
_02234458:
	mov r0, #0
	str r0, [sp]
	lsl r2, r6, #0x18
	ldr r0, [r5, #8]
	mov r1, #7
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030F34
	strh r0, [r4]
	ldrh r1, [r4]
	mov r0, #0xc5
	lsl r0, r0, #2
	strh r1, [r7, r0]
	add r6, r6, #1
	add r4, r4, #2
	add r7, r7, #2
	cmp r6, #4
	blt _02234458
	add r0, sp, #0x18
	str r0, [sp]
	mov r0, #4
	str r0, [sp, #4]
	mov r0, #0xb
	str r0, [sp, #8]
	mov r0, #0xcd
	str r0, [sp, #0xc]
	add r0, sp, #0x3c
	add r1, sp, #0x30
	add r2, sp, #0x10
	mov r3, #0
	bl FrontierMon_InitTeam
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	mov r7, #0
	add r4, sp, #0x3c
_022344A6:
	add r0, r5, #0
	bl BattleArcade_GetLevel
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r1, [r5, #0x74]
	add r0, r5, #0
	add r2, r6, #0
	bl ov80_022383A8
	add r7, r7, #1
	add r4, #0x38
	cmp r7, #4
	blt _022344A6
	add r0, r6, #0
	bl Heap_Free
	add sp, #0x18c
	pop {r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02234424

	thumb_func_start ov80_022344D4
ov80_022344D4: ; 0x022344D4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r5, r0, #0
	ldr r0, [r5, #0x70]
	bl Party_GetCount
	lsl r0, r0, #0x18
	lsr r7, r0, #0x18
	mov r4, #0
	cmp r7, #0
	ble _0223451A
_022344EA:
	ldr r0, [r5, #0x70]
	add r1, r4, #0
	bl Party_GetMonByIndex
	add r6, r0, #0
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #4
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030F34
	add r1, sp, #4
	strh r0, [r1]
	add r0, r6, #0
	mov r1, #6
	add r2, sp, #4
	bl SetMonData
	add r4, r4, #1
	cmp r4, r7
	blt _022344EA
_0223451A:
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_022344D4

	thumb_func_start BattleArcadeData_Free
BattleArcadeData_Free: ; 0x02234520
	push {r4, lr}
	add r4, r0, #0
	beq _0223454A
	ldr r0, [r4, #0x70]
	cmp r0, #0
	beq _02234530
	bl Heap_Free
_02234530:
	ldr r0, [r4, #0x74]
	cmp r0, #0
	beq _0223453A
	bl Heap_Free
_0223453A:
	ldr r2, _0223454C ; =0x00000A88
	add r0, r4, #0
	mov r1, #0
	bl MI_CpuFill8
	add r0, r4, #0
	bl Heap_Free
_0223454A:
	pop {r4, pc}
	.balign 4, 0
_0223454C: .word 0x00000A88
	thumb_func_end BattleArcadeData_Free

	thumb_func_start ov80_02234550
ov80_02234550: ; 0x02234550
	push {r3, r4, r5, r6, r7, lr}
	ldr r7, _02234570 ; =0x00000418
	add r5, r0, #0
	add r6, r1, #0
	mov r4, #0
_0223455A:
	lsl r1, r4, #0x18
	add r0, r6, #0
	lsr r1, r1, #0x18
	bl ov80_02234574
	strh r0, [r5, r7]
	add r4, r4, #1
	add r5, r5, #2
	cmp r4, #6
	blt _0223455A
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02234570: .word 0x00000418
	thumb_func_end ov80_02234550

	thumb_func_start ov80_02234574
ov80_02234574: ; 0x02234574
	push {r3, lr}
	cmp r1, #6
	blo _02234582
	bl GF_AssertFail
	mov r0, #0
	pop {r3, pc}
_02234582:
	ldrh r0, [r0, #0x38]
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02234574

	thumb_func_start ov80_02234588
ov80_02234588: ; 0x02234588
	push {r4, r5, r6, r7, lr}
	sub sp, #0x14
	add r5, r0, #0
	ldr r0, [r5, #4]
	add r4, r1, #0
	bl sub_02030FA0
	str r0, [sp, #4]
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	ldrb r1, [r5, #0x10]
	add r0, sp, #8
	strb r1, [r0, #8]
	mov r1, #0
	add r0, sp, #0x10
	str r0, [sp]
	ldr r0, [r5, #8]
	add r2, r1, #0
	add r3, r1, #0
	bl sub_02030EB4
	ldr r0, [r5, #8]
	mov r1, #1
	bl sub_02030EA0
	mov r2, #0
	ldrb r1, [r5, #0x11]
	add r0, sp, #8
	add r3, r2, #0
	strb r1, [r0, #8]
	add r0, sp, #0x10
	str r0, [sp]
	ldr r0, [r5, #8]
	mov r1, #2
	bl sub_02030EB4
	mov r2, #0
	ldrb r1, [r5, #0x1c]
	add r0, sp, #8
	add r3, r2, #0
	strb r1, [r0, #8]
	add r0, sp, #0x10
	str r0, [sp]
	ldr r0, [r5, #8]
	mov r1, #3
	bl sub_02030EB4
	mov r2, #0
	ldrb r1, [r5, #0x12]
	add r0, sp, #8
	add r3, r2, #0
	strb r1, [r0, #8]
	add r0, sp, #0x10
	str r0, [sp]
	ldr r0, [r5, #8]
	mov r1, #1
	bl sub_02030EB4
	ldr r0, [r5, #4]
	bl Save_Frontier_GetStatic
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C2C0
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C2C0
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0x18]
	add r0, r6, #0
	add r1, r7, #0
	bl sub_02031108
	cmp r4, #2
	beq _0223468E
	ldr r0, [r5, #4]
	bl Save_Frontier_GetStatic
	add r4, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C2E8
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C2E8
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0x18]
	add r0, r4, #0
	add r1, r6, #0
	bl sub_0203126C
	add r0, r5, #0
	add r0, #0x2f
	ldrb r1, [r0]
	add r0, sp, #8
	mov r3, #0
	strb r1, [r0, #8]
	add r0, sp, #0x10
	str r0, [sp]
	ldrb r2, [r5, #0x10]
	ldr r0, [sp, #4]
	mov r1, #8
	bl sub_02030FB0
	ldrb r0, [r5, #0x10]
	cmp r0, #3
	bne _0223468E
	ldr r0, [r5, #4]
	bl Save_Frontier_GetStatic
	add r4, r0, #0
	mov r0, #0x6e
	bl sub_0205C268
	add r3, r5, #0
	add r3, #0x2f
	add r2, r0, #0
	ldrb r3, [r3]
	add r0, r4, #0
	mov r1, #0x6e
	bl sub_02031108
_0223468E:
	mov r4, #0
	add r6, sp, #8
	add r7, sp, #8
_02234694:
	lsl r0, r4, #1
	add r0, r5, r0
	add r0, #0x78
	ldrh r0, [r0]
	lsl r2, r4, #0x18
	mov r1, #5
	strh r0, [r7]
	str r6, [sp]
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030EB4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #0xe
	blo _02234694
	mov r4, #0
	add r6, sp, #0x10
	add r7, sp, #8
_022346BE:
	add r0, r5, r4
	add r0, #0x2c
	ldrb r0, [r0]
	lsl r2, r4, #0x18
	mov r1, #6
	strb r0, [r7, #8]
	str r6, [sp]
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030EB4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #3
	blo _022346BE
	ldr r0, [r5, #0x70]
	bl Party_GetCount
	add r6, r0, #0
	ldr r4, _02234760 ; =0x00000000
	beq _0223471C
	add r7, sp, #8
_022346EE:
	ldr r0, [r5, #0x70]
	add r1, r4, #0
	bl Party_GetMonByIndex
	mov r1, #6
	mov r2, #0
	bl GetMonData
	add r1, sp, #8
	strh r0, [r1]
	str r7, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #4
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030EB4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r6
	blo _022346EE
_0223471C:
	ldr r0, [r5, #0x74]
	bl Party_GetCount
	add r6, r0, #0
	ldr r4, _02234760 ; =0x00000000
	beq _0223475A
	add r7, sp, #8
_0223472A:
	ldr r0, [r5, #0x74]
	add r1, r4, #0
	bl Party_GetMonByIndex
	lsl r0, r4, #1
	add r1, r5, r0
	mov r0, #0xc5
	lsl r0, r0, #2
	ldrh r1, [r1, r0]
	add r0, sp, #8
	lsl r2, r4, #0x18
	strh r1, [r0]
	str r7, [sp]
	ldr r0, [r5, #8]
	mov r1, #7
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030EB4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r6
	blo _0223472A
_0223475A:
	add sp, #0x14
	pop {r4, r5, r6, r7, pc}
	nop
_02234760: .word 0x00000000
	thumb_func_end ov80_02234588

	thumb_func_start ov80_02234764
ov80_02234764: ; 0x02234764
	ldrb r1, [r0, #0x11]
	add r1, r1, #1
	strb r1, [r0, #0x11]
	ldrb r0, [r0, #0x11]
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02234764

	thumb_func_start ov80_02234770
ov80_02234770: ; 0x02234770
	ldrb r0, [r0, #0x11]
	bx lr
	thumb_func_end ov80_02234770

	thumb_func_start ov80_02234774
ov80_02234774: ; 0x02234774
	push {r4, lr}
	sub sp, #0x30
	add r4, r0, #0
	bl ov80_022347A8
	lsl r1, r0, #0x18
	lsr r1, r1, #0x17
	add r1, r4, r1
	add r1, #0x78
	ldrh r1, [r1]
	add r0, sp, #0
	mov r2, #0xb
	mov r3, #0xcc
	bl ov80_02229F04
	bl Heap_Free
	add r0, sp, #0
	ldrh r0, [r0, #4]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	bl ov80_0222A30C
	add sp, #0x30
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov80_02234774

	thumb_func_start ov80_022347A8
ov80_022347A8: ; 0x022347A8
	ldrb r2, [r0, #0x11]
	mov r0, #7
	mul r0, r1
	add r0, r2, r0
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	bx lr
	.balign 4, 0
	thumb_func_end ov80_022347A8

	thumb_func_start ov80_022347B8
ov80_022347B8: ; 0x022347B8
	ldr r3, _022347C0 ; =ov80_02234588
	mov r1, #1
	bx r3
	nop
_022347C0: .word ov80_02234588
	thumb_func_end ov80_022347B8

	thumb_func_start ov80_022347C4
ov80_022347C4: ; 0x022347C4
	add r1, r0, #0
	mov r2, #1
	add r1, #0x2f
	strb r2, [r1]
	ldrh r1, [r0, #0x1a]
	cmp r1, #8
	bhs _022347D6
	add r1, r1, #1
	strh r1, [r0, #0x1a]
_022347D6:
	ldr r3, _022347E0 ; =ov80_02234588
	mov r1, #0
	strb r1, [r0, #0x11]
	bx r3
	nop
_022347E0: .word ov80_02234588
	thumb_func_end ov80_022347C4

	thumb_func_start BattleArcade_SetPartyBeforeBattle
BattleArcade_SetPartyBeforeBattle: ; 0x022347E4
	ldr r3, _022347E8 ; =BattleArcade_BuildOpponentParty
	bx r3
	.balign 4, 0
_022347E8: .word BattleArcade_BuildOpponentParty
	thumb_func_end BattleArcade_SetPartyBeforeBattle
