	.include "macros.inc"
	.include "overlay_80_02238034.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02238370
ov80_02238370: ; 0x02238370
	mov r0, #0x32
	bx lr
	thumb_func_end ov80_02238370

	thumb_func_start BattleArcade_MultiplayerCheck
BattleArcade_MultiplayerCheck: ; 0x02238374
	cmp r0, #2
	beq _0223837C
	cmp r0, #3
	bne _02238380
_0223837C:
	mov r0, #1
	bx lr
_02238380:
	mov r0, #0
	bx lr
	thumb_func_end BattleArcade_MultiplayerCheck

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
	bl ov80_02238498
	cmp r4, #0x1c
	bne _02238440
	mov r0, #1
	pop {r4, pc}
_02238440:
	mov r0, #3
	pop {r4, pc}
	thumb_func_end ov80_02238430

	thumb_func_start ov80_02238444
ov80_02238444: ; 0x02238444
	push {r3, lr}
	ldrb r1, [r0, #0x10]
	cmp r1, #0
	bne _02238466
	ldrb r1, [r0, #0x11]
	lsl r1, r1, #1
	add r1, r0, r1
	add r1, #0x78
	ldrh r2, [r1]
	ldr r1, _02238494 ; =0x0000FEC9
	add r1, r2, r1
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	cmp r1, #1
	bhi _02238466
	mov r0, #7
	pop {r3, pc}
_02238466:
	bl ov80_02238498
	add r0, r0, #1
	mov r1, #7
	cmp r0, #4
	bhi _0223848E
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0223847E: ; jump table
	.short _0223848E - _0223847E - 2 ; case 0
	.short _02238488 - _0223847E - 2 ; case 1
	.short _02238488 - _0223847E - 2 ; case 2
	.short _0223848C - _0223847E - 2 ; case 3
	.short _0223848C - _0223847E - 2 ; case 4
_02238488:
	mov r1, #0
	b _0223848E
_0223848C:
	mov r1, #1
_0223848E:
	add r0, r1, #0
	pop {r3, pc}
	nop
_02238494: .word 0x0000FEC9
	thumb_func_end ov80_02238444

	thumb_func_start ov80_02238498
ov80_02238498: ; 0x02238498
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	ldrh r4, [r5, #0x1a]
	bl BattleArcade_MultiplayerCheck
	cmp r0, #1
	bne _022384B4
	ldr r0, _022384B8 ; =0x00000A76
	ldrh r1, [r5, r0]
	ldrh r0, [r5, #0x1a]
	cmp r1, r0
	bls _022384B4
	add r4, r1, #0
_022384B4:
	add r0, r4, #0
	pop {r3, r4, r5, pc}
	.balign 4, 0
_022384B8: .word 0x00000A76
	thumb_func_end ov80_02238498

	thumb_func_start ov80_022384BC
ov80_022384BC: ; 0x022384BC
	cmp r0, #9
	bhs _022384C4
	mov r0, #0
	bx lr
_022384C4:
	cmp r0, #0x12
	bhs _022384CC
	mov r0, #1
	bx lr
_022384CC:
	cmp r0, #0x1b
	bhs _022384D4
	mov r0, #2
	bx lr
_022384D4:
	mov r0, #3
	bx lr
	thumb_func_end ov80_022384BC
