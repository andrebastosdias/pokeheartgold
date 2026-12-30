	.include "macros.inc"
	.include "overlay_80_022372D8.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237920
ov80_02237920: ; 0x02237920
	ldr r1, _02237928 ; =ov80_0223D4C0
	ldrb r0, [r1, r0]
	bx lr
	nop
_02237928: .word ov80_0223D4C0
	thumb_func_end ov80_02237920
