	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221D6CC
ov08_0221D6CC: ; 0x0221D6CC
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	cmp r1, #2
	bne _0221D74A
	ldr r0, [r6]
	add r2, r6, #4
	ldrb r1, [r0, #0x11]
	mov r0, #0x50
	mul r0, r1
	add r0, r2, r0
	ldrb r1, [r0, #0x16]
	lsl r1, r1, #0x19
	lsr r1, r1, #0x19
	cmp r1, #0x64
	bhs _0221D6F6
	ldr r2, [r0, #0x20]
	ldr r1, [r0, #0x24]
	ldr r0, [r0, #0x1c]
	sub r1, r1, r2
	sub r0, r0, r2
	b _0221D6FA
_0221D6F6:
	mov r1, #0
	add r0, r1, #0
_0221D6FA:
	mov r2, #0x40
	bl CalculateHpBarPixelsLength
	add r4, r0, #0
	mov r5, #0
	mov r7, #0x1e
_0221D706:
	cmp r4, #8
	blo _0221D70E
	add r1, r7, #0
	b _0221D716
_0221D70E:
	add r0, r4, #0
	add r0, #0x16
	lsl r0, r0, #0x10
	lsr r1, r0, #0x10
_0221D716:
	add r2, r5, #0
	add r2, #0xa
	lsl r2, r2, #0x10
	add r0, r6, #0
	lsr r2, r2, #0x10
	mov r3, #8
	bl ov08_0221D74C
	cmp r4, #8
	bhs _0221D72E
	mov r4, #0
	b _0221D734
_0221D72E:
	sub r4, #8
	lsl r0, r4, #0x18
	lsr r4, r0, #0x18
_0221D734:
	add r0, r5, #1
	lsl r0, r0, #0x18
	lsr r5, r0, #0x18
	cmp r5, #8
	blo _0221D706
	mov r0, #0x79
	lsl r0, r0, #2
	ldr r0, [r6, r0]
	mov r1, #7
	bl ScheduleBgTilemapBufferTransfer
_0221D74A:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov08_0221D6CC

	thumb_func_start ov08_0221D74C
ov08_0221D74C: ; 0x0221D74C
	push {r3, r4, r5, lr}
	sub sp, #0x10
	add r5, r1, #0
	lsl r1, r3, #0x18
	lsr r1, r1, #0x18
	str r1, [sp]
	mov r1, #1
	str r1, [sp, #4]
	add r4, r2, #0
	str r1, [sp, #8]
	mov r1, #0x10
	str r1, [sp, #0xc]
	mov r1, #0x79
	lsl r1, r1, #2
	ldr r0, [r0, r1]
	lsl r3, r4, #0x18
	mov r1, #7
	add r2, r5, #0
	lsr r3, r3, #0x18
	bl FillBgTilemapRect
	add sp, #0x10
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov08_0221D74C

	thumb_func_start ov08_0221D77C
ov08_0221D77C: ; 0x0221D77C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r0, #0
	mov r0, #0xe
	str r0, [sp]
	mov r0, #1
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0x10
	lsl r6, r2, #1
	add r4, r1, #0
	str r0, [sp, #0xc]
	mov r0, #0x79
	add r7, r6, #2
	lsl r0, r0, #2
	lsl r3, r7, #0x18
	ldr r0, [r5, r0]
	mov r1, #7
	add r2, r4, #0
	lsr r3, r3, #0x18
	bl FillBgTilemapRect
	mov r0, #0xe
	str r0, [sp]
	mov r0, #1
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0x10
	str r0, [sp, #0xc]
	mov r0, #0x79
	add r6, r6, #3
	lsl r0, r0, #2
	add r2, r4, #1
	lsl r2, r2, #0x10
	lsl r3, r6, #0x18
	ldr r0, [r5, r0]
	mov r1, #7
	lsr r2, r2, #0x10
	lsr r3, r3, #0x18
	bl FillBgTilemapRect
	mov r0, #0xf
	str r0, [sp]
	mov r0, #1
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0x10
	str r0, [sp, #0xc]
	mov r0, #0x79
	add r2, r4, #0
	lsl r0, r0, #2
	add r2, #0x20
	lsl r2, r2, #0x10
	lsl r3, r7, #0x18
	ldr r0, [r5, r0]
	mov r1, #7
	lsr r2, r2, #0x10
	lsr r3, r3, #0x18
	bl FillBgTilemapRect
	mov r0, #0xf
	str r0, [sp]
	mov r0, #1
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0x10
	str r0, [sp, #0xc]
	mov r0, #0x79
	lsl r0, r0, #2
	add r4, #0x21
	lsl r2, r4, #0x10
	lsl r3, r6, #0x18
	ldr r0, [r5, r0]
	mov r1, #7
	lsr r2, r2, #0x10
	lsr r3, r3, #0x18
	bl FillBgTilemapRect
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov08_0221D77C

	thumb_func_start ov08_0221D81C
ov08_0221D81C: ; 0x0221D81C
	push {r4, r5, r6, lr}
	ldr r6, _0221D83C ; =0x00000125
	add r5, r0, #0
	mov r4, #0
_0221D824:
	lsl r2, r4, #0x18
	add r0, r5, #0
	add r1, r6, #0
	lsr r2, r2, #0x18
	bl ov08_0221D77C
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #6
	blo _0221D824
	pop {r4, r5, r6, pc}
	.balign 4, 0
_0221D83C: .word 0x00000125
	thumb_func_end ov08_0221D81C

	thumb_func_start ov08_0221D840
ov08_0221D840: ; 0x0221D840
	push {r3, r4, r5, lr}
	add r5, r0, #0
	add r4, r1, #0
	bl ov08_0221D8B0
	mov r0, #0x79
	lsl r0, r0, #2
	ldr r0, [r5, r0]
	mov r1, #4
	mov r2, #0
	bl BgFillTilemapBufferAndSchedule
	mov r0, #0x79
	lsl r0, r0, #2
	ldr r0, [r5, r0]
	mov r1, #5
	mov r2, #0
	bl BgFillTilemapBufferAndSchedule
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_02220C5C
	add r0, r5, #0
	bl ov08_0221DD28
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_0221DC3C
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_0221DD70
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_0221D6CC
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_0222171C
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_022221CC
	add r0, r5, #0
	add r1, r4, #0
	bl ov08_02222524
	ldr r0, _0221D8AC ; =0x0000207A
	strb r4, [r5, r0]
	pop {r3, r4, r5, pc}
	nop
_0221D8AC: .word 0x0000207A
	thumb_func_end ov08_0221D840

	thumb_func_start ov08_0221D8B0
ov08_0221D8B0: ; 0x0221D8B0
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	ldr r2, _0221D918 ; =ov08_02224F80
	add r5, r0, #0
	lsl r0, r1, #3
	mov r4, #0
	add r6, r2, r0
_0221D8BE:
	ldr r2, [r5]
	ldr r1, [r6]
	ldr r2, [r2, #0xc]
	mov r0, #0x47
	bl AllocAndReadWholeNarcMemberByIdPair
	add r1, sp, #0xc
	add r7, r0, #0
	bl NNS_G2dGetUnpackedScreenData
	mov r0, #0
	str r0, [sp]
	mov r0, #0x20
	str r0, [sp, #4]
	mov r0, #0x18
	str r0, [sp, #8]
	mov r0, #0x79
	lsl r0, r0, #2
	add r1, r4, #6
	ldr r2, [sp, #0xc]
	lsl r1, r1, #0x18
	ldr r0, [r5, r0]
	lsr r1, r1, #0x18
	add r2, #0xc
	mov r3, #0
	bl LoadRectToBgTilemapRect
	mov r0, #0x79
	lsl r0, r0, #2
	add r1, r4, #6
	lsl r1, r1, #0x18
	ldr r0, [r5, r0]
	lsr r1, r1, #0x18
	bl ScheduleBgTilemapBufferTransfer
	add r0, r7, #0
	bl Heap_Free
	add r4, r4, #1
	add r6, r6, #4
	cmp r4, #2
	blo _0221D8BE
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0221D918: .word ov08_02224F80
	thumb_func_end ov08_0221D8B0
