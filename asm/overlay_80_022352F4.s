	.include "macros.inc"
	.include "overlay_80_022352F4.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_022352F4
ov80_022352F4: ; 0x022352F4
	ldrb r1, [r0, #0x1c]
	cmp r1, #7
	bhs _022352FE
	add r1, r1, #1
	strb r1, [r0, #0x1c]
_022352FE:
	bx lr
	thumb_func_end ov80_022352F4

	thumb_func_start ov80_02235300
ov80_02235300: ; 0x02235300
	ldrb r1, [r0, #0x1c]
	cmp r1, #0
	beq _0223530A
	sub r1, r1, #1
	strb r1, [r0, #0x1c]
_0223530A:
	bx lr
	thumb_func_end ov80_02235300

	thumb_func_start ov80_0223530C
ov80_0223530C: ; 0x0223530C
	mov r1, #1
	strb r1, [r0, #0x12]
	bx lr
	.balign 4, 0
	thumb_func_end ov80_0223530C

	thumb_func_start ov80_02235314
ov80_02235314: ; 0x02235314
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02235314

	thumb_func_start ov80_02235318
ov80_02235318: ; 0x02235318
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02235318

	thumb_func_start ov80_0223531C
ov80_0223531C: ; 0x0223531C
	bx lr
	.balign 4, 0
	thumb_func_end ov80_0223531C

	thumb_func_start ov80_02235320
ov80_02235320: ; 0x02235320
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02235320

	thumb_func_start ov80_02235324
ov80_02235324: ; 0x02235324
	ldrb r3, [r0, #0x10]
	ldrh r2, [r0, #0x1a]
	cmp r3, #1
	bhi _0223533A
	cmp r2, #8
	blo _02235334
	mov r1, #6
	b _02235346
_02235334:
	ldr r1, _0223535C ; =ov80_0223C01C
	ldrb r1, [r1, r2]
	b _02235346
_0223533A:
	cmp r2, #8
	blo _02235342
	mov r1, #0x11
	b _02235346
_02235342:
	ldr r1, _02235360 ; =ov80_0223C028
	ldrb r1, [r1, r2]
_02235346:
	cmp r3, #0
	bne _02235356
	ldrh r0, [r0, #0x18]
	cmp r0, #0x15
	beq _02235354
	cmp r0, #0x31
	bne _02235356
_02235354:
	mov r1, #0x14
_02235356:
	add r0, r1, #0
	bx lr
	nop
_0223535C: .word ov80_0223C01C
_02235360: .word ov80_0223C028
	thumb_func_end ov80_02235324
