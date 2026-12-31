	.include "macros.inc"
	.include "overlay_80_02230AF8.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_02230AF8
ov80_02230AF8: ; 0x02230AF8
	push {r3, lr}
	cmp r1, #6
	bhi _02230B48
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02230B0A: ; jump table
	.short _02230B18 - _02230B0A - 2 ; case 0
	.short _02230B1E - _02230B0A - 2 ; case 1
	.short _02230B24 - _02230B0A - 2 ; case 2
	.short _02230B2A - _02230B0A - 2 ; case 3
	.short _02230B30 - _02230B0A - 2 ; case 4
	.short _02230B3A - _02230B0A - 2 ; case 5
	.short _02230B44 - _02230B0A - 2 ; case 6
_02230B18:
	bl ov80_0222B108
	pop {r3, pc}
_02230B1E:
	bl ov80_0222B174
	pop {r3, pc}
_02230B24:
	bl ov80_0222B1DC
	pop {r3, pc}
_02230B2A:
	bl ov80_0222B2C4
	pop {r3, pc}
_02230B30:
	lsl r1, r2, #0x18
	lsr r1, r1, #0x18
	bl ov80_0222B3B0
	pop {r3, pc}
_02230B3A:
	lsl r1, r2, #0x18
	lsr r1, r1, #0x18
	bl ov80_0222B3FC
	pop {r3, pc}
_02230B44:
	bl ov80_0222B448
_02230B48:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02230AF8

	thumb_func_start ov80_02230B4C
ov80_02230B4C: ; 0x02230B4C
	ldrb r3, [r0, #4]
	ldrh r2, [r0, #0xe]
	cmp r3, #1
	bhi _02230B62
	cmp r2, #8
	blo _02230B5C
	mov r1, #9
	b _02230B6E
_02230B5C:
	ldr r1, _02230B84 ; =ov80_0223BDD4
	ldrb r1, [r1, r2]
	b _02230B6E
_02230B62:
	cmp r2, #8
	blo _02230B6A
	mov r1, #0x15
	b _02230B6E
_02230B6A:
	ldr r1, _02230B88 ; =ov80_0223BDE0
	ldrb r1, [r1, r2]
_02230B6E:
	cmp r3, #0
	bne _02230B7E
	ldrh r0, [r0, #0xc]
	cmp r0, #0x15
	beq _02230B7C
	cmp r0, #0x31
	bne _02230B7E
_02230B7C:
	mov r1, #0x14
_02230B7E:
	add r0, r1, #0
	bx lr
	nop
_02230B84: .word ov80_0223BDD4
_02230B88: .word ov80_0223BDE0
	thumb_func_end ov80_02230B4C

	.bss

_0223DD40:
	.space 0x4
