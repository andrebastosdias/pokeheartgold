	.include "macros.inc"
	.include "overlay_80_02238034.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02238384
ov80_02238384: ; 0x02238384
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
	thumb_func_end ov80_02238384

	thumb_func_start ov80_022383A8
ov80_022383A8: ; 0x022383A8
	push {r3, r4, r5, lr}
	add r4, r2, #0
	add r5, r1, #0
	add r1, r4, #0
	bl ov80_02238384
	add r0, r5, #0
	add r1, r4, #0
	bl Party_AddMon
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_022383A8

	thumb_func_start ov80_022383C0
ov80_022383C0: ; 0x022383C0
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r5, r0, #0
	ldr r0, [r5, #0x74]
	bl SaveArray_Party_Init
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	str r0, [sp]
	mov r0, #0xb
	bl AllocMonZeroed
	add r7, r0, #0
	ldr r0, [sp]
	mov r6, #0
	cmp r0, #0
	ble _02238424
	mov r0, #0x33
	lsl r0, r0, #4
	add r4, r5, r0
_022383EC:
	add r0, r5, #0
	bl ov80_02238370
	add r2, r0, #0
	add r0, r4, #0
	add r1, r7, #0
	bl FrontierMon_CopyToPokemon
	ldr r1, [r5, #0x74]
	add r0, r5, #0
	add r2, r7, #0
	bl ov80_022383A8
	ldr r0, [r5, #0x74]
	add r1, r6, #0
	bl Party_GetMonByIndex
	mov r1, #0
	str r1, [sp, #4]
	mov r1, #6
	add r2, sp, #4
	bl SetMonData
	ldr r0, [sp]
	add r6, r6, #1
	add r4, #0x38
	cmp r6, r0
	blt _022383EC
_02238424:
	add r0, r7, #0
	bl Heap_Free
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_022383C0

	thumb_func_start ov80_02238430
ov80_02238430: ; 0x02238430
	push {r4, lr}
	add r4, r1, #0
	bl BattleArcade_GetEffectiveSetIndex
	cmp r4, #0x1c
	bne _02238440
	mov r0, #1
	pop {r4, pc}
_02238440:
	mov r0, #3
	pop {r4, pc}
	thumb_func_end ov80_02238430
