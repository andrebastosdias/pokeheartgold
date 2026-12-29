	.include "macros.inc"
	.include "unk_02034354.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02034714
sub_02034714: ; 0x02034714
	ldr r1, _0203472C ; =_021D4130
	ldr r1, [r1]
	add r1, r1, r0
	mov r0, #0xe7
	lsl r0, r0, #2
	ldrb r0, [r1, r0]
	cmp r0, #1
	bne _02034728
	mov r0, #1
	bx lr
_02034728:
	mov r0, #0
	bx lr
	.balign 4, 0
_0203472C: .word _021D4130
	thumb_func_end sub_02034714

	thumb_func_start sub_02034730
sub_02034730: ; 0x02034730
	ldr r1, _0203474C ; =_021D4130
	mov r2, #1
	ldr r1, [r1]
	add r1, r1, r0
	mov r0, #0xe7
	lsl r0, r0, #2
	ldrb r0, [r1, r0]
	cmp r0, #2
	beq _02034748
	cmp r0, #1
	beq _02034748
	mov r2, #0
_02034748:
	add r0, r2, #0
	bx lr
	.balign 4, 0
_0203474C: .word _021D4130
	thumb_func_end sub_02034730

	thumb_func_start sub_02034750
sub_02034750: ; 0x02034750
	ldr r1, _02034768 ; =_021D4130
	ldr r1, [r1]
	add r1, r1, r0
	mov r0, #0xe7
	lsl r0, r0, #2
	ldrb r0, [r1, r0]
	cmp r0, #2
	bne _02034764
	mov r0, #1
	bx lr
_02034764:
	mov r0, #0
	bx lr
	.balign 4, 0
_02034768: .word _021D4130
	thumb_func_end sub_02034750

	thumb_func_start sub_0203476C
sub_0203476C: ; 0x0203476C
	ldr r1, _0203477C ; =_021D4130
	mov r2, #2
	ldr r1, [r1]
	add r1, r1, r0
	mov r0, #0xe7
	lsl r0, r0, #2
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_0203477C: .word _021D4130
	thumb_func_end sub_0203476C

	thumb_func_start sub_02034780
sub_02034780: ; 0x02034780
	ldr r1, _0203479C ; =_021D4130
	mov r0, #0
	ldr r3, [r1]
	mov r1, #0xe7
	lsl r1, r1, #2
_0203478A:
	ldrb r2, [r3, r1]
	cmp r2, #1
	beq _0203479A
	add r0, r0, #1
	add r3, r3, #1
	cmp r0, #8
	blt _0203478A
	mov r0, #0xff
_0203479A:
	bx lr
	.balign 4, 0
_0203479C: .word _021D4130
	thumb_func_end sub_02034780

	thumb_func_start sub_020347A0
sub_020347A0: ; 0x020347A0
	push {r3, r4}
	ldr r1, _020347C8 ; =_021D4130
	mov r0, #0
	ldr r4, [r1]
	mov r1, #0xe7
	add r3, r0, #0
	lsl r1, r1, #2
_020347AE:
	ldrb r2, [r4, r1]
	cmp r2, #2
	beq _020347B8
	cmp r2, #3
	bne _020347BA
_020347B8:
	add r0, r0, #1
_020347BA:
	add r3, r3, #1
	add r4, r4, #1
	cmp r3, #8
	blt _020347AE
	pop {r3, r4}
	bx lr
	nop
_020347C8: .word _021D4130
	thumb_func_end sub_020347A0
