	.include "macros.inc"
	.include "overlay_80_0222BA5C.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_0222BA5C
ov80_0222BA5C: ; 0x0222BA5C
	push {r3, r4, r5, lr}
	add r5, r0, #0
	mov r0, #2
	lsl r0, r0, #8
	add r4, r1, #0
	cmp r2, r0
	ble _0222BA6E
	bl GF_AssertFail
_0222BA6E:
	mov r0, #0x61
	lsl r0, r0, #4
	add r1, r4, r0
	lsl r0, r5, #9
	add r0, r1, r0
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_0222BA5C

    	thumb_func_start ov80_0222BA7C
ov80_0222BA7C: ; 0x0222BA7C
	push {r4, lr}
	add r4, r0, #0
	ldr r0, [r4, #4]
	bl sub_02030FA0
	ldrh r0, [r4, #0x18]
	ldr r1, _0222BAAC ; =0x00000426
	strh r0, [r4, r1]
	add r0, r1, #2
	ldrh r2, [r4, #0x1a]
	sub r1, r1, #2
	add r1, r4, r1
	strh r2, [r4, r0]
	mov r0, #0x41
	mov r2, #0x28
	bl sub_02037030
	cmp r0, #1
	bne _0222BAA6
	mov r0, #1
	pop {r4, pc}
_0222BAA6:
	mov r0, #0
	pop {r4, pc}
	nop
_0222BAAC: .word 0x00000426
	thumb_func_end ov80_0222BA7C

	thumb_func_start ov80_0222BAB0
ov80_0222BAB0: ; 0x0222BAB0
	push {r4, r5, r6, lr}
	add r6, r0, #0
	ldr r0, _0222BAD8 ; =0x00000A7C
	add r4, r3, #0
	ldrb r1, [r4, r0]
	add r5, r2, #0
	add r1, r1, #1
	strb r1, [r4, r0]
	bl sub_0203769C
	cmp r6, r0
	beq _0222BAD4
	ldrh r1, [r5, #2]
	ldr r0, _0222BADC ; =0x00000A78
	strh r1, [r4, r0]
	ldrh r1, [r5, #4]
	sub r0, r0, #2
	strh r1, [r4, r0]
_0222BAD4:
	pop {r4, r5, r6, pc}
	nop
_0222BAD8: .word 0x00000A7C
_0222BADC: .word 0x00000A78
	thumb_func_end ov80_0222BAB0

	thumb_func_start ov80_0222BAE0
ov80_0222BAE0: ; 0x0222BAE0
	push {r4, lr}
	add r1, r0, #0
	ldr r2, _0222BB14 ; =0x00000424
	mov r3, #0
	add r4, r1, #0
_0222BAEA:
	add r0, r4, #0
	add r0, #0x78
	ldrh r0, [r0]
	add r3, r3, #1
	strh r0, [r4, r2]
	add r4, r4, #2
	cmp r3, #0xe
	blt _0222BAEA
	ldr r2, _0222BB14 ; =0x00000424
	mov r0, #0x42
	add r1, r1, r2
	mov r2, #0x28
	bl sub_02037030
	cmp r0, #1
	bne _0222BB0E
	mov r0, #1
	pop {r4, pc}
_0222BB0E:
	mov r0, #0
	pop {r4, pc}
	nop
_0222BB14: .word 0x00000424
	thumb_func_end ov80_0222BAE0

	thumb_func_start ov80_0222BB18
ov80_0222BB18: ; 0x0222BB18
	push {r4, r5, r6, lr}
	add r6, r0, #0
	ldr r0, _0222BB50 ; =0x00000A7C
	add r4, r3, #0
	ldrb r1, [r4, r0]
	add r5, r2, #0
	add r1, r1, #1
	strb r1, [r4, r0]
	bl sub_0203769C
	cmp r6, r0
	beq _0222BB4C
	bl sub_0203769C
	cmp r0, #0
	beq _0222BB4C
	mov r2, #0
_0222BB3A:
	ldrh r1, [r5]
	add r0, r4, #0
	add r0, #0x78
	add r2, r2, #1
	strh r1, [r0]
	add r5, r5, #2
	add r4, r4, #2
	cmp r2, #0xe
	blt _0222BB3A
_0222BB4C:
	pop {r4, r5, r6, pc}
	nop
_0222BB50: .word 0x00000A7C
	thumb_func_end ov80_0222BB18

	thumb_func_start ov80_0222BB54
ov80_0222BB54: ; 0x0222BB54
	push {r3, r4, r5, r6, r7, lr}
	add r3, r0, #0
	mov r0, #0xc5
	ldr r1, _0222BBC8 ; =0x00000424
	mov r4, #0
	add r5, r3, #0
	lsl r0, r0, #2
_0222BB62:
	ldrh r2, [r5, r0]
	add r4, r4, #1
	strh r2, [r5, r1]
	add r5, r5, #2
	cmp r4, #4
	blt _0222BB62
	mov r0, #0xc7
	ldr r1, _0222BBCC ; =0x0000042C
	mov r5, #0
	add r4, r3, #0
	lsl r0, r0, #2
_0222BB78:
	add r2, r3, r5
	ldrb r2, [r2, r0]
	add r5, r5, #1
	strh r2, [r4, r1]
	add r4, r4, #2
	cmp r5, #4
	blt _0222BB78
	ldr r7, _0222BBC8 ; =0x00000424
	add r1, r3, #0
	mov r5, #0x32
	add r6, r7, #0
	mov r2, #0
	add r0, r3, #0
	add r1, #0x10
	lsl r5, r5, #4
	add r6, #8
_0222BB98:
	mov r4, #0x32
	lsl r4, r4, #4
	ldr r4, [r0, r4]
	add r2, r2, #1
	strh r4, [r1, r7]
	ldr r4, [r0, r5]
	add r0, r0, #4
	lsr r4, r4, #0x10
	strh r4, [r1, r6]
	add r1, r1, #2
	cmp r2, #4
	blt _0222BB98
	ldr r1, _0222BBC8 ; =0x00000424
	mov r0, #0x43
	add r1, r3, r1
	mov r2, #0x28
	bl sub_02037030
	cmp r0, #1
	bne _0222BBC4
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_0222BBC4:
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_0222BBC8: .word 0x00000424
_0222BBCC: .word 0x0000042C
	thumb_func_end ov80_0222BB54

	thumb_func_start ov80_0222BBD0
ov80_0222BBD0: ; 0x0222BBD0
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	ldr r0, _0222BC44 ; =0x00000A7C
	add r4, r3, #0
	ldrb r1, [r4, r0]
	add r5, r2, #0
	add r1, r1, #1
	strb r1, [r4, r0]
	bl sub_0203769C
	cmp r6, r0
	beq _0222BC42
	bl sub_0203769C
	cmp r0, #0
	beq _0222BC42
	mov r0, #0xc5
	mov r2, #0
	add r3, r5, #0
	add r6, r4, #0
	lsl r0, r0, #2
_0222BBFA:
	ldrh r1, [r3]
	add r2, r2, #1
	add r3, r3, #2
	strh r1, [r6, r0]
	add r6, r6, #2
	cmp r2, #4
	blt _0222BBFA
	mov r0, #0xc7
	mov r6, #0
	add r3, r5, #0
	lsl r0, r0, #2
_0222BC10:
	ldrh r2, [r3, #8]
	add r1, r4, r6
	add r6, r6, #1
	add r3, r3, #2
	strb r2, [r1, r0]
	cmp r6, #4
	blt _0222BC10
	mov r2, #0x32
	lsl r2, r2, #4
	mov r1, #0
	add r5, #0x10
	add r3, r2, #0
	add r6, r2, #0
_0222BC2A:
	ldrh r0, [r5]
	add r1, r1, #1
	str r0, [r4, r2]
	ldrh r7, [r5, #8]
	ldr r0, [r4, r3]
	add r5, r5, #2
	lsl r7, r7, #0x10
	orr r0, r7
	str r0, [r4, r6]
	add r4, r4, #4
	cmp r1, #4
	blt _0222BC2A
_0222BC42:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_0222BC44: .word 0x00000A7C
	thumb_func_end ov80_0222BBD0

	thumb_func_start ov80_0222BC48
ov80_0222BC48: ; 0x0222BC48
	push {r3, lr}
	ldr r2, _0222BC68 ; =0x00000424
	add r3, r0, #0
	strh r1, [r3, r2]
	add r1, r3, r2
	mov r0, #0x44
	mov r2, #0x28
	bl sub_02037030
	cmp r0, #1
	bne _0222BC62
	mov r0, #1
	pop {r3, pc}
_0222BC62:
	mov r0, #0
	pop {r3, pc}
	nop
_0222BC68: .word 0x00000424
	thumb_func_end ov80_0222BC48

	thumb_func_start ov80_0222BC6C
ov80_0222BC6C: ; 0x0222BC6C
	push {r4, r5, r6, lr}
	add r5, r0, #0
	ldr r0, _0222BC8C ; =0x00000A7C
	add r4, r3, #0
	ldrb r1, [r4, r0]
	add r6, r2, #0
	add r1, r1, #1
	strb r1, [r4, r0]
	bl sub_0203769C
	cmp r5, r0
	beq _0222BC8A
	ldrh r1, [r6]
	ldr r0, _0222BC90 ; =0x00000A74
	strb r1, [r4, r0]
_0222BC8A:
	pop {r4, r5, r6, pc}
	.balign 4, 0
_0222BC8C: .word 0x00000A7C
_0222BC90: .word 0x00000A74
	thumb_func_end ov80_0222BC6C

	thumb_func_start ov80_0222BC94
ov80_0222BC94: ; 0x0222BC94
	push {r3, lr}
	ldr r2, _0222BCB4 ; =0x00000424
	add r3, r0, #0
	strh r1, [r3, r2]
	add r1, r3, r2
	mov r0, #0x45
	mov r2, #0x28
	bl sub_02037030
	cmp r0, #1
	bne _0222BCAE
	mov r0, #1
	pop {r3, pc}
_0222BCAE:
	mov r0, #0
	pop {r3, pc}
	nop
_0222BCB4: .word 0x00000424
	thumb_func_end ov80_0222BC94

	thumb_func_start ov80_0222BCB8
ov80_0222BCB8: ; 0x0222BCB8
	push {r4, r5, r6, lr}
	add r5, r0, #0
	ldr r0, _0222BCD8 ; =0x00000A7C
	add r4, r3, #0
	ldrb r1, [r4, r0]
	add r6, r2, #0
	add r1, r1, #1
	strb r1, [r4, r0]
	bl sub_0203769C
	cmp r5, r0
	beq _0222BCD6
	ldrh r1, [r6]
	ldr r0, _0222BCDC ; =0x00000A75
	strb r1, [r4, r0]
_0222BCD6:
	pop {r4, r5, r6, pc}
	.balign 4, 0
_0222BCD8: .word 0x00000A7C
_0222BCDC: .word 0x00000A75
	thumb_func_end ov80_0222BCB8

	thumb_func_start ov80_0222BCE0
ov80_0222BCE0: ; 0x0222BCE0
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r7, r0, #0
	ldrb r0, [r7, #0x10]
	mov r1, #0
	bl BattleArcade_GetMonCount
	str r0, [sp]
	bl SizeOfStructPokemon
	add r6, r0, #0
	ldr r0, [sp]
	mov r4, #0
	cmp r0, #0
	ble _0222BD22
	ldr r0, _0222BD40 ; =0x00000474
	add r5, r4, #0
	add r0, r7, r0
	str r0, [sp, #4]
_0222BD06:
	ldr r0, [r7, #0x70]
	add r1, r4, #0
	bl Party_GetMonByIndex
	ldr r1, [sp, #4]
	add r2, r6, #0
	add r1, r1, r5
	bl MI_CpuCopy8
	ldr r0, [sp]
	add r4, r4, #1
	add r5, r5, r6
	cmp r4, r0
	blt _0222BD06
_0222BD22:
	ldr r1, _0222BD40 ; =0x00000474
	mov r2, #2
	mov r0, #0x46
	add r1, r7, r1
	lsl r2, r2, #8
	bl sub_02036FD8
	cmp r0, #1
	bne _0222BD3A
	add sp, #8
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_0222BD3A:
	mov r0, #0
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_0222BD40: .word 0x00000474
	thumb_func_end ov80_0222BCE0
