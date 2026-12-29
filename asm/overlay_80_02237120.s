    .include "macros.inc"
	.include "overlay_80_02236B78.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237120
ov80_02237120: ; 0x02237120
	ldrb r0, [r0, #5]
	cmp r0, #0
	bne _0223712A
	mov r0, #0x32
	bx lr
_0223712A:
	mov r0, #0x64
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02237120

	thumb_func_start ov80_02237130
ov80_02237130: ; 0x02237130
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r0, #0
	mov r0, #0
	str r0, [sp]
	mov r0, #6
	mov r3, #0xa
	lsl r3, r3, #6
	str r0, [sp, #4]
	mov r0, #0xb
	str r0, [sp, #8]
	mov r0, #0xcd
	add r1, r3, #0
	add r2, r3, #0
	str r0, [sp, #0xc]
	add r0, r5, r3
	sub r1, #0x2c
	sub r2, #0x20
	sub r3, #0x18
	add r1, r5, r1
	add r2, r5, r2
	add r3, r5, r3
	bl ov80_0222A52C
	ldr r0, _022371A8 ; =0x000004D4
	ldr r0, [r5, r0]
	bl SaveArray_Party_Init
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	mov r0, #0xa
	lsl r0, r0, #6
	mov r7, #0
	add r4, r5, r0
_02237178:
	add r0, r5, #0
	bl ov80_02237120
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r0, _022371AC ; =0x000004F8
	ldr r1, _022371A8 ; =0x000004D4
	ldr r0, [r5, r0]
	ldr r1, [r5, r1]
	add r2, r6, #0
	bl ov80_0222A3BC
	add r7, r7, #1
	add r4, #0x38
	cmp r7, #6
	blt _02237178
	add r0, r6, #0
	bl Heap_Free
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_022371A8: .word 0x000004D4
_022371AC: .word 0x000004F8
	thumb_func_end ov80_02237130

	thumb_func_start ov80_022371B0
ov80_022371B0: ; 0x022371B0
	push {r4, r5, r6, r7, lr}
	sub sp, #0x84
	add r5, r0, #0
	ldr r0, _02237248 ; =0x000004D4
	ldr r0, [r5, r0]
	bl Party_GetCount
	add r4, r0, #0
	cmp r4, #2
	ble _022371D4
	ldr r6, _02237248 ; =0x000004D4
_022371C6:
	ldr r0, [r5, r6]
	sub r1, r4, #1
	bl Party_RemoveMon
	sub r4, r4, #1
	cmp r4, #2
	bgt _022371C6
_022371D4:
	ldr r3, _0223724C ; =0x00000584
	mov r0, #0
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	mov r0, #0xb
	add r2, r3, #0
	str r0, [sp, #8]
	mov r0, #0xcd
	add r1, r5, r3
	add r2, #0xc
	add r3, #0x14
	str r0, [sp, #0xc]
	add r0, sp, #0x14
	add r2, r5, r2
	add r3, r5, r3
	bl ov80_0222A52C
	mov r0, #0xb
	bl AllocMonZeroed
	add r7, r0, #0
	mov r0, #0
	str r0, [sp, #0x10]
	add r6, sp, #0x14
	add r4, r5, #0
_02237208:
	add r0, r5, #0
	bl ov80_02237120
	add r2, r0, #0
	add r0, r6, #0
	add r1, r7, #0
	bl FrontierMon_CopyToPokemon
	ldr r0, _02237250 ; =0x000004F8
	ldr r1, _02237248 ; =0x000004D4
	ldr r0, [r5, r0]
	ldr r1, [r5, r1]
	add r2, r7, #0
	bl ov80_0222A3BC
	ldr r0, _0223724C ; =0x00000584
	add r6, #0x38
	ldrh r1, [r4, r0]
	sub r0, #0x98
	strh r1, [r4, r0]
	ldr r0, [sp, #0x10]
	add r4, r4, #2
	add r0, r0, #1
	str r0, [sp, #0x10]
	cmp r0, #2
	blt _02237208
	add r0, r7, #0
	bl Heap_Free
	add sp, #0x84
	pop {r4, r5, r6, r7, pc}
	nop
_02237248: .word 0x000004D4
_0223724C: .word 0x00000584
_02237250: .word 0x000004F8
	thumb_func_end ov80_022371B0

	thumb_func_start ov80_02237254
ov80_02237254: ; 0x02237254
	cmp r0, #2
	beq _0223725C
	cmp r0, #3
	bne _02237260
_0223725C:
	mov r0, #1
	bx lr
_02237260:
	mov r0, #0
	bx lr
	thumb_func_end ov80_02237254

	thumb_func_start ov80_02237264
ov80_02237264: ; 0x02237264
	push {r3, lr}
	ldrb r1, [r0, #4]
	cmp r1, #0
	bne _02237284
	ldrb r1, [r0, #6]
	lsl r1, r1, #1
	add r1, r0, r1
	ldrh r2, [r1, #0x18]
	ldr r1, _022372B0 ; =0x0000FECB
	add r1, r2, r1
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	cmp r1, #1
	bhi _02237284
	mov r0, #7
	pop {r3, pc}
_02237284:
	bl ov80_022372B4
	add r0, r0, #1
	mov r1, #7
	cmp r0, #4
	bhi _022372AC
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0223729C: ; jump table
	.short _022372AC - _0223729C - 2 ; case 0
	.short _022372A6 - _0223729C - 2 ; case 1
	.short _022372A6 - _0223729C - 2 ; case 2
	.short _022372AA - _0223729C - 2 ; case 3
	.short _022372AA - _0223729C - 2 ; case 4
_022372A6:
	mov r1, #0
	b _022372AC
_022372AA:
	mov r1, #1
_022372AC:
	add r0, r1, #0
	pop {r3, pc}
	.balign 4, 0
_022372B0: .word 0x0000FECB
	thumb_func_end ov80_02237264

	thumb_func_start ov80_022372B4
ov80_022372B4: ; 0x022372B4
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldrb r0, [r5, #4]
	ldrh r4, [r5, #0xe]
	bl ov80_02237254
	cmp r0, #1
	bne _022372D0
	ldr r0, _022372D4 ; =0x0000057E
	ldrh r1, [r5, r0]
	ldrh r0, [r5, #0xe]
	cmp r1, r0
	bls _022372D0
	add r4, r1, #0
_022372D0:
	add r0, r4, #0
	pop {r3, r4, r5, pc}
	.balign 4, 0
_022372D4: .word 0x0000057E
	thumb_func_end ov80_022372B4
