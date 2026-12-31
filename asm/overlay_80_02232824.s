	.include "macros.inc"
	.include "overlay_80_02232824.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_02232824
ov80_02232824: ; 0x02232824
	push {r3, lr}
	cmp r1, #0
	bne _02232830
	bl BattleCastle_InitRoster
	pop {r3, pc}
_02232830:
	bl ov80_02232908
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02232824
