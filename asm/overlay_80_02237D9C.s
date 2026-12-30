	.include "macros.inc"
	.include "overlay_80_02237A70.inc"
	.include "global.inc"

    .text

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
