	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020332AC
sub_020332AC: ; 0x020332AC
	ldr r0, _020332B8 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020332BC ; =0x00001330
	ldr r0, [r1, r0]
	bx lr
	nop
_020332B8: .word _021D4124
_020332BC: .word 0x00001330
	thumb_func_end sub_020332AC

	thumb_func_start sub_020332C0
sub_020332C0: ; 0x020332C0
	push {r3, r4, r5, lr}
	sub sp, #8
	add r0, sp, #0
	bl OS_GetMacAddress
	ldr r0, _02033348 ; =0x027FFC3C
	ldr r3, [r0]
	add r0, sp, #0
	ldrh r2, [r0, #4]
	ldrh r1, [r0, #2]
	ldrh r0, [r0]
	add r0, r0, r3
	add r0, r1, r0
	add r1, r2, r0
	ldr r3, _0203334C ; =_021D4124
	ldr r2, _02033350 ; =0x00001338
	ldr r0, [r3, #4]
	str r1, [r0, r2]
	ldr r0, [r3, #4]
	ldr r1, _02033354 ; =0x00010DCD
	ldr r4, [r0, r2]
	add r5, r4, #0
	mul r5, r1
	ldr r1, _02033358 ; =0x00003039
	mov r4, #0
	add r1, r5, r1
	str r1, [r0, r2]
	ldr r1, [r3, #4]
	add r0, r2, #4
	strh r4, [r1, r0]
	ldr r1, [r3, #4]
	mov r4, #0x65
	add r0, r2, #6
	strh r4, [r1, r0]
	mov r0, #3
	bl sub_02032844
	mov r0, #1
	bl sub_0203335C
	cmp r0, #0x18
	bne _0203332C
	mov r0, #0x18
	bl sub_02032858
	mov r0, #9
	bl sub_02032844
	mov r0, #1
	bl sub_02039AD8
	add sp, #8
	mov r0, #0
	pop {r3, r4, r5, pc}
_0203332C:
	cmp r0, #2
	beq _02033340
	bl sub_02032858
	mov r0, #9
	bl sub_02032844
	add sp, #8
	mov r0, #0
	pop {r3, r4, r5, pc}
_02033340:
	mov r0, #1
	add sp, #8
	pop {r3, r4, r5, pc}
	nop
_02033348: .word 0x027FFC3C
_0203334C: .word _021D4124
_02033350: .word 0x00001338
_02033354: .word 0x00010DCD
_02033358: .word 0x00003039
	thumb_func_end sub_020332C0

	thumb_func_start sub_0203335C
sub_0203335C: ; 0x0203335C
	push {r4, lr}
	add r4, r0, #0
	bl WM_GetAllowedChannel
	mov r1, #2
	lsl r1, r1, #0xe
	cmp r0, r1
	bne _02033382
	mov r0, #3
	bl sub_02032858
	mov r0, #9
	bl sub_02032844
	mov r0, #1
	bl sub_02039AD8
	mov r0, #3
	pop {r4, pc}
_02033382:
	cmp r0, #0
	bne _0203339C
	mov r0, #0x16
	bl sub_02032858
	mov r0, #9
	bl sub_02032844
	mov r0, #1
	bl sub_02039AD8
	mov r0, #0x18
	pop {r4, pc}
_0203339C:
	mov r2, #1
	sub r1, r4, #1
	lsl r2, r1
	add r1, r2, #0
	tst r1, r0
	bne _020333C4
	mov r2, #1
_020333AA:
	add r1, r4, #1
	lsl r1, r1, #0x10
	lsr r4, r1, #0x10
	cmp r4, #0x10
	bls _020333B8
	mov r0, #0x18
	pop {r4, pc}
_020333B8:
	sub r1, r4, #1
	add r3, r2, #0
	lsl r3, r1
	add r1, r3, #0
	tst r1, r0
	beq _020333AA
_020333C4:
	ldr r0, _020333D4 ; =sub_020333D8
	add r1, r4, #0
	bl sub_02033454
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	pop {r4, pc}
	nop
_020333D4: .word sub_020333D8
	thumb_func_end sub_0203335C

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

	thumb_func_start sub_02033468
sub_02033468: ; 0x02033468
	push {r3, lr}
	mov r0, #1
	bl sub_02032844
	ldr r0, _0203348C ; =_021D4124
	ldr r1, [r0, #4]
	mov r0, #0x4d
	lsl r0, r0, #6
	ldrh r0, [r1, r0]
	bl sub_02033494
	ldr r2, _0203348C ; =_021D4124
	ldr r1, _02033490 ; =0x0000133C
	ldr r3, [r2, #4]
	strh r0, [r3, r1]
	ldr r0, [r2, #4]
	ldrh r0, [r0, r1]
	pop {r3, pc}
	.balign 4, 0
_0203348C: .word _021D4124
_02033490: .word 0x0000133C
	thumb_func_end sub_02033468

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

	thumb_func_start sub_02033668
sub_02033668: ; 0x02033668
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r6, r1, #0
	add r7, r2, #0
	add r4, r3, #0
	bl sub_0203993C
	bl sub_020340C4
	cmp r0, #0
	beq _0203368C
	ldr r0, _0203372C ; =sub_02033664
	mov r2, #0x64
	ldr r1, _02033730 ; =0x0000FFFF
	mov r3, #5
	str r2, [sp]
	bl WM_SetLifeTime
_0203368C:
	ldr r1, _02033734 ; =_021D4124
	mov r0, #7
	ldr r2, [r1, #4]
	ldr r1, _02033738 ; =0x00001308
	lsl r0, r0, #6
	str r0, [r2, r1]
	ldr r0, _02033734 ; =_021D4124
	mov r3, #0xe0
	ldr r2, [r0, #4]
	sub r0, r1, #4
	str r3, [r2, r0]
	ldr r0, _02033734 ; =_021D4124
	add r1, #0xc
	ldr r0, [r0, #4]
	str r5, [r0, r1]
	mov r0, #3
	bl sub_02032844
	ldr r1, _02033734 ; =_021D4124
	cmp r5, #0
	ldr r0, [r1, #4]
	strh r6, [r0, #0xc]
	ldr r0, [r1, #4]
	strh r7, [r0, #0x32]
	add r0, sp, #8
	ldrh r2, [r0, #0x10]
	ldr r0, [r1, #4]
	strh r2, [r0, #0x18]
	beq _020336CC
	cmp r5, #4
	beq _020336E6
	b _020336F2
_020336CC:
	ldr r0, [r1, #4]
	mov r2, #0xc0
	strh r2, [r0, #0x34]
	cmp r4, #5
	blo _020336DE
	ldr r0, [r1, #4]
	mov r2, #0xc
	strh r2, [r0, #0x36]
	b _020336F2
_020336DE:
	ldr r0, [r1, #4]
	mov r2, #0x26
	strh r2, [r0, #0x36]
	b _020336F2
_020336E6:
	ldr r0, [r1, #4]
	mov r2, #0x64
	strh r2, [r0, #0x34]
	ldr r0, [r1, #4]
	mov r2, #0xc
	strh r2, [r0, #0x36]
_020336F2:
	ldr r1, _02033734 ; =_021D4124
	ldr r0, [r1, #4]
	strh r4, [r0, #0x10]
	ldr r2, [r1, #4]
	mov r0, #0
	strh r0, [r2, #0x16]
	ldr r2, [r1, #4]
	cmp r5, #2
	strh r0, [r2, #0x12]
	ldr r2, [sp, #0x1c]
	ldr r1, [r1, #4]
	strh r2, [r1, #0xe]
	bne _0203370E
	mov r0, #1
_0203370E:
	ldr r1, _02033734 ; =_021D4124
	cmp r5, #0
	ldr r1, [r1, #4]
	strh r0, [r1, #0x14]
	beq _02033720
	cmp r5, #2
	beq _02033720
	cmp r5, #4
	bne _02033726
_02033720:
	bl sub_02032874
	pop {r3, r4, r5, r6, r7, pc}
_02033726:
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0203372C: .word sub_02033664
_02033730: .word 0x0000FFFF
_02033734: .word _021D4124
_02033738: .word 0x00001308
	thumb_func_end sub_02033668

	thumb_func_start sub_0203373C
sub_0203373C: ; 0x0203373C
	push {r3, r4, r5, r6, lr}
	sub sp, #4
	add r5, r0, #0
	add r4, r1, #0
	bl sub_0203993C
	bl sub_020340C4
	cmp r0, #0
	beq _0203375E
	ldr r0, _020337BC ; =sub_02033664
	mov r2, #0x64
	ldr r1, _020337C0 ; =0x0000FFFF
	mov r3, #5
	str r2, [sp]
	bl WM_SetLifeTime
_0203375E:
	ldr r2, _020337C4 ; =_021D4124
	mov r3, #2
	ldr r0, [r2, #4]
	ldr r1, _020337C8 ; =0x00001308
	lsl r3, r3, #8
	str r3, [r0, r1]
	sub r0, r1, #4
	ldr r3, [r2, #4]
	mov r6, #0x40
	str r6, [r3, r0]
	ldr r0, [r2, #4]
	add r1, #0xc
	str r5, [r0, r1]
	mov r0, #3
	bl sub_02032844
	cmp r5, #1
	beq _0203378A
	cmp r5, #3
	beq _0203378A
	cmp r5, #5
	bne _020337B4
_0203378A:
	ldr r1, _020337C4 ; =_021D4124
	add r0, r4, #0
	ldr r2, [r1, #4]
	ldr r1, _020337CC ; =0x00001220
	add r1, r2, r1
	mov r2, #0xc0
	bl MI_CpuCopy8
	ldr r0, _020337C4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020337CC ; =0x00001220
	add r0, r1, r0
	mov r1, #0xc0
	bl DC_FlushRange
	bl DC_WaitWriteBufferEmpty
	bl sub_02032E9C
	add sp, #4
	pop {r3, r4, r5, r6, pc}
_020337B4:
	mov r0, #0
	add sp, #4
	pop {r3, r4, r5, r6, pc}
	nop
_020337BC: .word sub_02033664
_020337C0: .word 0x0000FFFF
_020337C4: .word _021D4124
_020337C8: .word 0x00001308
_020337CC: .word 0x00001220
	thumb_func_end sub_0203373C

	thumb_func_start sub_020337D0
sub_020337D0: ; 0x020337D0
	push {r3, lr}
	ldr r2, _020337F4 ; =_021D4124
	ldr r3, [r2, #4]
	ldr r2, _020337F8 ; =0x00001318
	str r0, [r3, r2]
	lsl r0, r1, #0x10
	ldr r1, _020337FC ; =sub_020331CC
	lsr r0, r0, #0x10
	mov r2, #0
	bl WM_SetPortCallback
	cmp r0, #0
	beq _020337F2
	mov r0, #9
	bl sub_02032844
_020337F0:
	b _020337F0
_020337F2:
	pop {r3, pc}
	.balign 4, 0
_020337F4: .word _021D4124
_020337F8: .word 0x00001318
_020337FC: .word sub_020331CC
	thumb_func_end sub_020337D0

	thumb_func_start sub_02033800
sub_02033800: ; 0x02033800
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r4, r1, #0
	add r6, r2, #0
	add r7, r3, #0
	bl sub_020338F4
	cmp r0, #0
	bne _02033820
	bl sub_02033250
	mov r1, #0xfe
	tst r0, r1
	bne _02033820
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_02033820:
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	add r3, r7, #0
	bl sub_0203314C
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end sub_02033800

	thumb_func_start sub_02033830
sub_02033830: ; 0x02033830
	push {r3, lr}
	ldr r0, _02033850 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033854 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #2
	bne _02033840
_0203383E:
	b _0203383E
_02033840:
	bl sub_02033108
	cmp r0, #0
	bne _0203384E
	mov r0, #0xa
	bl sub_02032844
_0203384E:
	pop {r3, pc}
	.balign 4, 0
_02033850: .word _021D4124
_02033854: .word 0x00001310
	thumb_func_end sub_02033830

	thumb_func_start sub_02033858
sub_02033858: ; 0x02033858
	push {r3, lr}
	ldr r0, _020338C4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020338C8 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #1
	beq _020338C2
	cmp r0, #6
	beq _0203387E
	cmp r0, #5
	beq _0203387E
	cmp r0, #4
	beq _0203387E
	mov r0, #3
	bl sub_02032844
	bl sub_02033830
	pop {r3, pc}
_0203387E:
	mov r0, #3
	bl sub_02032844
	ldr r0, _020338C4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020338CC ; =0x00001314
	ldr r0, [r1, r0]
	cmp r0, #5
	bhi _020338C2
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0203389C: ; jump table
	.short _020338B6 - _0203389C - 2 ; case 0
	.short _020338A8 - _0203389C - 2 ; case 1
	.short _020338C2 - _0203389C - 2 ; case 2
	.short _020338C2 - _0203389C - 2 ; case 3
	.short _020338B6 - _0203389C - 2 ; case 4
	.short _020338A8 - _0203389C - 2 ; case 5
_020338A8:
	bl sub_02033080
	cmp r0, #0
	bne _020338C2
	bl sub_02033830
	pop {r3, pc}
_020338B6:
	bl sub_02032B0C
	cmp r0, #0
	bne _020338C2
	bl sub_02033830
_020338C2:
	pop {r3, pc}
	.balign 4, 0
_020338C4: .word _021D4124
_020338C8: .word 0x00001310
_020338CC: .word 0x00001314
	thumb_func_end sub_02033858

	thumb_func_start sub_020338D0
sub_020338D0: ; 0x020338D0
	push {r3, lr}
	mov r0, #3
	bl sub_02032844
	ldr r0, _020338F0 ; =sub_02033214
	bl WM_End
	cmp r0, #2
	beq _020338EC
	mov r0, #9
	bl sub_02032844
	mov r0, #0
	pop {r3, pc}
_020338EC:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_020338F0: .word sub_02033214
	thumb_func_end sub_020338D0
