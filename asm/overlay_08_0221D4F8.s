	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221D4F8
ov08_0221D4F8: ; 0x0221D4F8
	push {r3, r4, r5, lr}
	ldr r1, _0221D538 ; =ov08_02224E68
	add r5, r0, #0
	bl ov08_0221D5D0
	add r4, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r4, r0
	bne _0221D52C
	ldr r0, _0221D53C ; =0x00002088
	ldr r0, [r5, r0]
	bl ov08_02224C94
	add r4, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r4, r0
	bne _0221D522
	mov r4, #3
	b _0221D532
_0221D522:
	add r0, r0, #1
	cmp r4, r0
	bne _0221D532
	mov r0, #0xff
	pop {r3, r4, r5, pc}
_0221D52C:
	add r0, r5, #0
	bl ov08_022217C8
_0221D532:
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0221D538: .word ov08_02224E68
_0221D53C: .word 0x00002088
	thumb_func_end ov08_0221D4F8

	thumb_func_start ov08_0221D540
ov08_0221D540: ; 0x0221D540
	push {r3, r4, r5, lr}
	ldr r1, _0221D580 ; =ov08_02224F5C
	add r5, r0, #0
	bl ov08_0221D5D0
	add r4, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r4, r0
	bne _0221D574
	ldr r0, _0221D584 ; =0x00002088
	ldr r0, [r5, r0]
	bl ov08_02224C94
	add r4, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r4, r0
	bne _0221D56A
	mov r4, #7
	b _0221D57A
_0221D56A:
	add r0, r0, #1
	cmp r4, r0
	bne _0221D57A
	mov r0, #0xff
	pop {r3, r4, r5, pc}
_0221D574:
	add r0, r5, #0
	bl ov08_022217C8
_0221D57A:
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0221D580: .word ov08_02224F5C
_0221D584: .word 0x00002088
	thumb_func_end ov08_0221D540

	thumb_func_start ov08_0221D588
ov08_0221D588: ; 0x0221D588
	push {r3, r4, r5, lr}
	ldr r1, _0221D5C8 ; =ov08_02224E7C
	add r5, r0, #0
	bl ov08_0221D5D0
	add r4, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r4, r0
	bne _0221D5BC
	ldr r0, _0221D5CC ; =0x00002088
	ldr r0, [r5, r0]
	bl ov08_02224C94
	add r4, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r4, r0
	bne _0221D5B2
	mov r4, #4
	b _0221D5C2
_0221D5B2:
	add r0, r0, #1
	cmp r4, r0
	bne _0221D5C2
	mov r0, #0xff
	pop {r3, r4, r5, pc}
_0221D5BC:
	add r0, r5, #0
	bl ov08_022217C8
_0221D5C2:
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0221D5C8: .word ov08_02224E7C
_0221D5CC: .word 0x00002088
	thumb_func_end ov08_0221D588

	thumb_func_start ov08_0221D5D0
ov08_0221D5D0: ; 0x0221D5D0
	ldr r3, _0221D5D8 ; =TouchscreenHitbox_FindRectAtTouchNew
	add r0, r1, #0
	bx r3
	nop
_0221D5D8: .word TouchscreenHitbox_FindRectAtTouchNew
	thumb_func_end ov08_0221D5D0
