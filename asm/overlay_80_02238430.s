	.include "macros.inc"
	.include "overlay_80_02238430.inc"
	.include "global.inc"

	.text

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
