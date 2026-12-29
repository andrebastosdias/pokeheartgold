	.include "macros.inc"
	.include "overlay_80_022372D8.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237820
ov80_02237820: ; 0x02237820
	push {r4, lr}
	mov r2, #0x38
	mul r2, r1
	mov r1, #0x2a
	lsl r1, r1, #4
	add r1, r0, r1
	ldr r4, [r1, r2]
	ldr r3, _0223784C ; =0x0003D0A9
	cmp r4, r3
	bls _02237838
	sub r3, r4, r3
	b _0223783A
_02237838:
	add r3, r4, r3
_0223783A:
	str r3, [r1, r2]
	add r3, r0, r2
	mov r0, #0xa7
	lsl r0, r0, #2
	ldr r0, [r3, r0]
	ldr r1, [r1, r2]
	bl CalcShininessByOtIdAndPersonality
	pop {r4, pc}
	.balign 4, 0
_0223784C: .word 0x0003D0A9
	thumb_func_end ov80_02237820
