	.include "macros.inc"
	.include "overlay_80_0222BDD4.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_0222BDD4
ov80_0222BDD4: ; 0x0222BDD4
	push {r3, r4, r5, lr}
	add r5, r0, #0
	mov r0, #2
	lsl r0, r0, #8
	add r4, r1, #0
	cmp r2, r0
	ble _0222BDE6
	bl GF_AssertFail
_0222BDE6:
	ldr r0, _0222BDF0 ; =0x00000674
	add r1, r4, r0
	lsl r0, r5, #9
	add r0, r1, r0
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0222BDF0: .word 0x00000674
	thumb_func_end ov80_0222BDD4
