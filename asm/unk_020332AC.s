	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020333D8
sub_020333D8: ; 0x020333D8
	push {r3, r4, r5, lr}
	ldrh r1, [r0, #2]
	cmp r1, #0
	beq _020333F4
	add r0, r1, #0
	bl sub_02032858
	mov r0, #9
	bl sub_02032844
	mov r0, #1
	bl sub_02039AD8
	pop {r3, r4, r5, pc}
_020333F4:
	ldr r2, _0203344C ; =_021D4124
	ldrh r1, [r0, #8]
	ldrh r5, [r0, #0xa]
	ldr r0, [r2, #4]
	ldr r3, _02033450 ; =0x0000133E
	ldrh r4, [r0, r3]
	cmp r4, r5
	bls _02033414
	strh r5, [r0, r3]
	mov r4, #1
	sub r0, r1, #1
	lsl r4, r0
	ldr r2, [r2, #4]
	add r0, r3, #2
	strh r4, [r2, r0]
	b _02033428
_02033414:
	cmp r4, r5
	bne _02033428
	add r2, r3, #2
	ldrh r5, [r0, r2]
	mov r4, #1
	sub r2, r1, #1
	lsl r4, r2
	orr r4, r5
	add r2, r3, #2
	strh r4, [r0, r2]
_02033428:
	add r0, r1, #1
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	bl sub_0203335C
	cmp r0, #0x18
	bne _0203343E
	mov r0, #7
	bl sub_02032844
	pop {r3, r4, r5, pc}
_0203343E:
	cmp r0, #2
	beq _02033448
	mov r0, #9
	bl sub_02032844
_02033448:
	pop {r3, r4, r5, pc}
	nop
_0203344C: .word _021D4124
_02033450: .word 0x0000133E
	thumb_func_end sub_020333D8

	thumb_func_start sub_02033454
sub_02033454: ; 0x02033454
	push {r3, lr}
	add r3, r1, #0
	mov r1, #0x1e
	str r1, [sp]
	mov r1, #3
	mov r2, #0x11
	bl WM_MeasureChannel
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02033454
