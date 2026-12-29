	.include "macros.inc"
	.include "overlay_80_02237A70.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237D88
ov80_02237D88: ; 0x02237D88
	mov r0, #0x32
	bx lr
	thumb_func_end ov80_02237D88

	thumb_func_start ov80_02237D8C
ov80_02237D8C: ; 0x02237D8C
	cmp r0, #2
	beq _02237D94
	cmp r0, #3
	bne _02237D98
_02237D94:
	mov r0, #1
	bx lr
_02237D98:
	mov r0, #0
	bx lr
	thumb_func_end ov80_02237D8C

	thumb_func_start ov80_02237D9C
ov80_02237D9C: ; 0x02237D9C
	push {r3, r4, r5, r6, r7, lr}
	add r7, r0, #0
	bl Party_GetCount
	add r6, r0, #0
	mov r4, #0
	cmp r6, #0
	ble _02237DF2
_02237DAC:
	add r0, r7, #0
	add r1, r4, #0
	bl Party_GetMonByIndex
	mov r1, #0xac
	mov r2, #0
	add r5, r0, #0
	bl GetMonData
	cmp r0, #0
	beq _02237DEC
	add r0, r5, #0
	mov r1, #0xa3
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	bne _02237DDE
	mov r0, #1
	str r0, [sp]
	add r0, r5, #0
	mov r1, #0xa3
	add r2, sp, #0
	bl SetMonData
_02237DDE:
	mov r0, #0
	str r0, [sp]
	add r0, r5, #0
	mov r1, #0xa0
	add r2, sp, #0
	bl SetMonData
_02237DEC:
	add r4, r4, #1
	cmp r4, r6
	blt _02237DAC
_02237DF2:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02237D9C

	thumb_func_start ov80_02237DF4
ov80_02237DF4: ; 0x02237DF4
	push {r4, lr}
	sub sp, #8
	ldr r0, [r0, #4]
	add r4, r1, #0
	bl Save_PlayerData_GetProfile
	mov r3, #0
	add r1, r0, #0
	str r3, [sp]
	mov r0, #0xb
	str r0, [sp, #4]
	add r0, r4, #0
	mov r2, #4
	bl sub_0207217C
	add sp, #8
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov80_02237DF4

	thumb_func_start ov80_02237E18
ov80_02237E18: ; 0x02237E18
	push {r3, r4, r5, lr}
	add r4, r2, #0
	add r5, r1, #0
	add r1, r4, #0
	bl ov80_02237DF4
	add r0, r5, #0
	add r1, r4, #0
	bl Party_AddMon
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_02237E18

	thumb_func_start ov80_02237E30
ov80_02237E30: ; 0x02237E30
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldr r0, [r5, #0x2c]
	bl SaveArray_Party_Init
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleCastle_GetOpponentMonCount
	str r0, [sp]
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	ldr r0, [sp]
	mov r7, #0
	cmp r0, #0
	ble _02237E7E
	mov r0, #0xa2
	lsl r0, r0, #2
	add r4, r5, r0
_02237E5A:
	add r0, r5, #0
	bl ov80_02237D88
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r1, [r5, #0x2c]
	add r0, r5, #0
	add r2, r6, #0
	bl ov80_02237E18
	ldr r0, [sp]
	add r7, r7, #1
	add r4, #0x38
	cmp r7, r0
	blt _02237E5A
_02237E7E:
	add r0, r6, #0
	bl Heap_Free
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02237E30

	thumb_func_start ov80_02237E88
ov80_02237E88: ; 0x02237E88
	push {r3, lr}
	ldrb r1, [r0, #0x10]
	cmp r1, #0
	bne _02237EA8
	ldrb r1, [r0, #0x11]
	lsl r1, r1, #1
	add r1, r0, r1
	ldrh r2, [r1, #0x30]
	ldr r1, _02237ED4 ; =0x0000FEC7
	add r1, r2, r1
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	cmp r1, #1
	bhi _02237EA8
	mov r0, #7
	pop {r3, pc}
_02237EA8:
	bl ov80_02237ED8
	add r0, r0, #1
	mov r1, #7
	cmp r0, #4
	bhi _02237ED0
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02237EC0: ; jump table
	.short _02237ED0 - _02237EC0 - 2 ; case 0
	.short _02237ECA - _02237EC0 - 2 ; case 1
	.short _02237ECA - _02237EC0 - 2 ; case 2
	.short _02237ECE - _02237EC0 - 2 ; case 3
	.short _02237ECE - _02237EC0 - 2 ; case 4
_02237ECA:
	mov r1, #0
	b _02237ED0
_02237ECE:
	mov r1, #1
_02237ED0:
	add r0, r1, #0
	pop {r3, pc}
	.balign 4, 0
_02237ED4: .word 0x0000FEC7
	thumb_func_end ov80_02237E88

	thumb_func_start ov80_02237ED8
ov80_02237ED8: ; 0x02237ED8
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	ldrh r4, [r5, #0x16]
	bl ov80_02237D8C
	cmp r0, #1
	bne _02237EF4
	ldr r0, _02237EF8 ; =0x00000A12
	ldrh r1, [r5, r0]
	ldrh r0, [r5, #0x16]
	cmp r1, r0
	bls _02237EF4
	add r4, r1, #0
_02237EF4:
	add r0, r4, #0
	pop {r3, r4, r5, pc}
	.balign 4, 0
_02237EF8: .word 0x00000A12
	thumb_func_end ov80_02237ED8

	thumb_func_start ov80_02237EFC
ov80_02237EFC: ; 0x02237EFC
	push {r3, r4, r5, lr}
	sub sp, #0x48
	add r5, r0, #0
	add r0, r1, #0
	add r4, r2, #0
	bl ov80_02237ED8
	add r1, r0, #0
	add r0, sp, #0xc
	bl ov80_02237F3C
	mov r0, #6
	str r0, [sp]
	mov r0, #0xa
	str r0, [sp, #4]
	mov r0, #3
	lsl r1, r4, #0x18
	str r0, [sp, #8]
	add r0, r5, #0
	lsr r1, r1, #0x18
	add r2, sp, #0xc
	mov r3, #0xb
	bl LoadRectToBgTilemapRect
	lsl r1, r4, #0x18
	add r0, r5, #0
	lsr r1, r1, #0x18
	bl ScheduleBgTilemapBufferTransfer
	add sp, #0x48
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_02237EFC

	thumb_func_start ov80_02237F3C
ov80_02237F3C: ; 0x02237F3C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	str r0, [sp]
	add r0, r1, #0
	bl ov80_02237F9C
	mov r3, #0
	add r4, sp, #4
	mov r1, #4
_02237F4E:
	strb r3, [r4]
	sub r2, r1, r3
	strb r2, [r4, #5]
	add r3, r3, #1
	add r4, r4, #1
	cmp r3, #5
	blo _02237F4E
	mov r1, #0x60
	mov r7, #0
	mul r1, r0
	mov r5, #1
	add r1, #0x10
	add r2, r7, #0
	lsl r5, r5, #0xa
_02237F6A:
	ldr r4, [sp]
	lsl r6, r2, #1
	mov r0, #0
	add r3, sp, #4
	add r4, r4, r6
_02237F74:
	ldrb r6, [r3]
	add r6, r6, r1
	strh r6, [r4]
	cmp r0, #5
	blo _02237F84
	ldrh r6, [r4]
	orr r6, r5
	strh r6, [r4]
_02237F84:
	add r0, r0, #1
	add r3, r3, #1
	add r4, r4, #2
	cmp r0, #0xa
	blo _02237F74
	add r7, r7, #1
	add r1, #0x20
	add r2, #0xa
	cmp r7, #3
	blo _02237F6A
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02237F3C

	thumb_func_start ov80_02237F9C
ov80_02237F9C: ; 0x02237F9C
	cmp r0, #8
	blo _02237FA2
	mov r0, #7
_02237FA2:
	bx lr
	thumb_func_end ov80_02237F9C

	thumb_func_start ov80_02237FA4
ov80_02237FA4: ; 0x02237FA4
	push {r3, r4, r5, r6, r7, lr}
	add r4, r1, #0
	add r5, r0, #0
	add r0, r4, #0
	add r6, r2, #0
	bl sub_0205C1F0
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	add r3, r6, #0
	bl sub_02031248
	add r0, r4, #0
	bl sub_0205C218
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	add r1, r0, r6
	ldr r0, _02238030 ; =0x0000270F
	cmp r1, r0
	ble _0223800E
	add r0, r4, #0
	bl sub_0205C218
	add r6, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	ldr r3, _02238030 ; =0x0000270F
	add r0, r5, #0
	add r1, r6, #0
	bl sub_02031108
	pop {r3, r4, r5, r6, r7, pc}
_0223800E:
	add r0, r4, #0
	bl sub_0205C218
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	add r3, r6, #0
	bl sub_02031228
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02238030: .word 0x0000270F
	thumb_func_end ov80_02237FA4
