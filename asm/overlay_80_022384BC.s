	.include "macros.inc"
	.include "overlay_80_02238034.inc"
	.include "global.inc"

    .text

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
