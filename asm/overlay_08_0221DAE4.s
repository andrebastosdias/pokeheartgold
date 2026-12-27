	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221DAE4
ov08_0221DAE4: ; 0x0221DAE4
	push {r3, lr}
	ldr r0, [r0]
	ldr r0, [r0, #8]
	bl BattleSystem_GetBattleType
	cmp r0, #0x4a
	beq _0221DB00
	cmp r0, #0x4b
	beq _0221DB00
	mov r1, #0x12
	tst r0, r1
	beq _0221DB00
	mov r0, #1
	pop {r3, pc}
_0221DB00:
	mov r0, #0
	pop {r3, pc}
	thumb_func_end ov08_0221DAE4
