	.include "macros.inc"
	.include "overlay_80_0223437C.inc"
	.include "global.inc"

	.text

	thumb_func_start BattleArcadeData_Init
BattleArcadeData_Init: ; 0x0223437C
	push {r3, lr}
	cmp r1, #0
	bne _02234388
	bl BattleArcade_InitRoster
	pop {r3, pc}
_02234388:
	bl ov80_02234424
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end BattleArcadeData_Init
