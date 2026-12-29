	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033494
sub_02033494: ; 0x02033494
	push {r4, r5, r6, r7}
	add r4, r0, #0
	mov r0, #0
	add r3, r0, #0
	add r2, r0, #0
	mov r1, #1
_020334A0:
	add r5, r1, #0
	lsl r5, r2
	tst r5, r4
	beq _020334B4
	add r0, r2, #1
	add r3, r3, #1
	lsl r0, r0, #0x10
	lsl r3, r3, #0x10
	asr r0, r0, #0x10
	lsr r3, r3, #0x10
_020334B4:
	add r2, r2, #1
	lsl r2, r2, #0x10
	asr r2, r2, #0x10
	cmp r2, #0x10
	blt _020334A0
	cmp r3, #1
	bls _02033512
	ldr r5, _02033518 ; =_021D4124
	ldr r2, _0203351C ; =0x00001338
	ldr r0, [r5, #4]
	ldr r1, _02033520 ; =0x00010DCD
	ldr r6, [r0, r2]
	add r7, r6, #0
	mul r7, r1
	ldr r1, _02033524 ; =0x00003039
	add r1, r7, r1
	str r1, [r0, r2]
	ldr r0, [r5, #4]
	mov r1, #1
	ldr r0, [r0, r2]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	mul r0, r3
	lsl r0, r0, #8
	lsr r2, r0, #0x10
	mov r3, #0
_020334E8:
	add r0, r4, #0
	tst r0, r1
	beq _02033502
	cmp r2, #0
	bne _020334FC
	add r0, r3, #1
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	pop {r4, r5, r6, r7}
	bx lr
_020334FC:
	sub r0, r2, #1
	lsl r0, r0, #0x10
	lsr r2, r0, #0x10
_02033502:
	lsl r0, r4, #0xf
	lsr r4, r0, #0x10
	add r0, r3, #1
	lsl r0, r0, #0x10
	asr r3, r0, #0x10
	cmp r3, #0x10
	blt _020334E8
	mov r0, #0
_02033512:
	pop {r4, r5, r6, r7}
	bx lr
	nop
_02033518: .word _021D4124
_0203351C: .word 0x00001338
_02033520: .word 0x00010DCD
_02033524: .word 0x00003039
	thumb_func_end sub_02033494

	thumb_func_start sub_02033528
sub_02033528: ; 0x02033528
	push {r4, r5, r6, lr}
	lsl r2, r0, #0x1b
	lsr r3, r2, #0x1b
	beq _02033536
	mov r2, #0x20
	sub r2, r2, r3
	add r0, r0, r2
_02033536:
	ldr r3, _020335AC ; =_021D4124
	ldr r2, _020335B0 ; =0x00001308
	str r0, [r3, #4]
	mov r4, #0
	str r4, [r0, r2]
	ldr r5, [r3, #4]
	sub r0, r2, #4
	str r4, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x10
	str r4, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x24
	strh r4, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	mov r6, #1
	add r0, #0x26
	strh r6, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x28
	str r4, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #8
	str r4, [r5, r0]
	ldr r0, [r3, #4]
	mov r6, #8
	str r4, [r0]
	ldr r0, [r3, #4]
	strh r4, [r0, #4]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x14
	str r4, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x2c
	strb r6, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x2d
	strb r4, [r5, r0]
	ldr r0, [r3, #4]
	add r2, #0x3a
	strb r4, [r0, r2]
	add r0, r1, #0
	bl sub_020335D4
	cmp r0, #0
	bne _020335A6
	add r0, r4, #0
	pop {r4, r5, r6, pc}
_020335A6:
	mov r0, #1
	pop {r4, r5, r6, pc}
	nop
_020335AC: .word _021D4124
_020335B0: .word 0x00001308
	thumb_func_end sub_02033528

	thumb_func_start sub_020335B4
sub_020335B4: ; 0x020335B4
	mov r0, #0x4e
	lsl r0, r0, #6
	bx lr
	.balign 4, 0
	thumb_func_end sub_020335B4

	thumb_func_start sub_020335BC
sub_020335BC: ; 0x020335BC
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #8
	bne _020335D0
	mov r0, #9
	bl sub_02032844
	mov r0, #0x19
	bl sub_02032858
_020335D0:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_020335BC

	thumb_func_start sub_020335D4
sub_020335D4: ; 0x020335D4
	push {r4, lr}
	add r4, r0, #0
	mov r0, #3
	bl sub_02032844
	cmp r4, #1
	bne _020335F2
	ldr r0, _02033618 ; =_021D4124
	ldr r1, _0203361C ; =sub_02033620
	ldr r0, [r0, #4]
	mov r2, #2
	add r0, #0x40
	bl WM_Initialize
	b _02033602
_020335F2:
	ldr r0, _02033618 ; =_021D4124
	ldr r1, _0203361C ; =sub_02033620
	ldr r0, [r0, #4]
	mov r2, #2
	add r0, #0x40
	mov r3, #0
	bl WM_InitializeForListening
_02033602:
	cmp r0, #2
	beq _02033614
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #0
	pop {r4, pc}
_02033614:
	mov r0, #1
	pop {r4, pc}
	.balign 4, 0
_02033618: .word _021D4124
_0203361C: .word sub_02033620
	thumb_func_end sub_020335D4

	thumb_func_start sub_02033620
sub_02033620: ; 0x02033620
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0203363A
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #5
	bl sub_02039AD8
	pop {r3, pc}
_0203363A:
	ldr r0, _02033660 ; =sub_020335BC
	bl WM_SetIndCallback
	cmp r0, #0
	beq _02033656
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #5
	bl sub_02039AD8
	pop {r3, pc}
_02033656:
	mov r0, #1
	bl sub_02032844
	pop {r3, pc}
	nop
_02033660: .word sub_020335BC
	thumb_func_end sub_02033620

	thumb_func_start sub_02033664
sub_02033664: ; 0x02033664
	bx lr
	.balign 4, 0
	thumb_func_end sub_02033664
