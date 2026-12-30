	.include "macros.inc"
	.include "overlay_80_022372D8.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237894
ov80_02237894: ; 0x02237894
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r6, r0, #0
	ldr r0, [sp, #0x2c]
	add r5, r3, #0
	str r0, [sp, #0x2c]
	ldr r0, [sp, #0x30]
	ldr r7, [sp, #0x28]
	str r0, [sp, #0x30]
	ldr r0, _022378F4 ; =0x00000133
	cmp r2, r0
	bne _022378B0
	mov r0, #0x1f
	b _022378C0
_022378B0:
	add r0, r0, #1
	cmp r2, r0
	bne _022378BA
	mov r0, #0x1f
	b _022378C0
_022378BA:
	add r0, r1, #0
	bl ov80_0223796C
_022378C0:
	mov r4, #0
	cmp r7, #0
	ble _022378EE
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	str r0, [sp, #0xc]
_022378CC:
	mov r0, #0
	str r0, [sp]
	ldr r0, [sp, #0x2c]
	ldr r3, [sp, #0xc]
	str r0, [sp, #4]
	ldr r0, [sp, #0x30]
	add r2, r4, #0
	str r0, [sp, #8]
	ldrh r1, [r5]
	add r0, r6, #0
	bl ov80_0222A4EC
	add r4, r4, #1
	add r5, r5, #2
	add r6, #0x38
	cmp r4, r7
	blt _022378CC
_022378EE:
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	nop
_022378F4: .word 0x00000133
	thumb_func_end ov80_02237894

	thumb_func_start ov80_022378F8
ov80_022378F8: ; 0x022378F8
	push {r3, lr}
	ldrb r1, [r0, #5]
	lsl r1, r1, #0x19
	lsr r1, r1, #0x17
	add r1, r0, r1
	ldrh r2, [r1, #0x18]
	ldr r1, _0223791C ; =0x0000FECD
	add r1, r2, r1
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	cmp r1, #1
	bhi _02237916
	bl ov80_022379C8
	pop {r3, pc}
_02237916:
	ldrb r0, [r0, #7]
	pop {r3, pc}
	nop
_0223791C: .word 0x0000FECD
	thumb_func_end ov80_022378F8

	thumb_func_start ov80_02237920
ov80_02237920: ; 0x02237920
	ldr r1, _02237928 ; =ov80_0223D4C0
	ldrb r0, [r1, r0]
	bx lr
	nop
_02237928: .word ov80_0223D4C0
	thumb_func_end ov80_02237920

	thumb_func_start ov80_0223792C
ov80_0223792C: ; 0x0223792C
	cmp r0, #2
	beq _02237934
	cmp r0, #3
	bne _02237938
_02237934:
	mov r0, #1
	bx lr
_02237938:
	mov r0, #0
	bx lr
	thumb_func_end ov80_0223792C

	thumb_func_start ov80_0223793C
ov80_0223793C: ; 0x0223793C
	push {r4, lr}
	add r4, r0, #0
	ldr r0, _02237968 ; =0x000006FC
	ldr r0, [r4, r0]
	bl SaveArray_Party_Get
	mov r1, #0x26
	lsl r1, r1, #4
	ldrb r1, [r4, r1]
	bl Party_GetMonByIndex
	mov r1, #0xa1
	mov r2, #0
	bl GetMonData
	mov r1, #0xa
	bl _s32_div_f
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	pop {r4, pc}
	nop
_02237968: .word 0x000006FC
	thumb_func_end ov80_0223793C

	thumb_func_start ov80_0223796C
ov80_0223796C: ; 0x0223796C
	push {r3, lr}
	bl ov80_022379C0
	lsl r1, r0, #2
	ldr r0, _0223797C ; =ov80_0223C5B8
	ldrb r0, [r0, r1]
	pop {r3, pc}
	nop
_0223797C: .word ov80_0223C5B8
	thumb_func_end ov80_0223796C
