	.include "macros.inc"
	.include "unk_02035900.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_0203622C
sub_0203622C: ; 0x0203622C
	push {r4, lr}
	ldr r0, _02036248 ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02036240
	bl sub_02035DA4
_02036240:
	ldr r0, _02036248 ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	nop
_02036248: .word _021D4140
	thumb_func_end sub_0203622C

	thumb_func_start sub_0203624C
sub_0203624C: ; 0x0203624C
	push {r4, lr}
	ldr r0, _0203626C ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _02036266
	ldr r0, _02036270 ; =0x000006AD
	mov r1, #1
	strb r1, [r2, r0]
	bl sub_02035DA4
_02036266:
	ldr r0, _0203626C ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	.balign 4, 0
_0203626C: .word _021D4140
_02036270: .word 0x000006AD
	thumb_func_end sub_0203624C

	thumb_func_start sub_02036274
sub_02036274: ; 0x02036274
	push {r4, lr}
	ldr r0, _02036294 ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _0203628C
	bl sub_02035DA4
	bl sub_02034E2C
_0203628C:
	ldr r0, _02036294 ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	nop
_02036294: .word _021D4140
	thumb_func_end sub_02036274
