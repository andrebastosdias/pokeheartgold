	.include "macros.inc"
	.include "overlay_80_02237A70.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237EFC
ov80_02237EFC: ; 0x02237EFC
	push {r3, r4, r5, lr}
	sub sp, #0x48
	add r5, r0, #0
	add r0, r1, #0
	add r4, r2, #0
	bl BattleCastle_GetEffectiveSetIndex
	add r1, r0, #0
	add r0, sp, #0xc
	bl ov80_02237F3C
	mov r0, #6
	str r0, [sp]
	mov r0, #0xa
	str r0, [sp, #4]
	mov r0, #3
	lsl r1, r4, #0x18
	str r0, [sp, #8]
	add r0, r5, #0
	lsr r1, r1, #0x18
	add r2, sp, #0xc
	mov r3, #0xb
	bl LoadRectToBgTilemapRect
	lsl r1, r4, #0x18
	add r0, r5, #0
	lsr r1, r1, #0x18
	bl ScheduleBgTilemapBufferTransfer
	add sp, #0x48
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_02237EFC

	thumb_func_start ov80_02237F3C
ov80_02237F3C: ; 0x02237F3C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	str r0, [sp]
	add r0, r1, #0
	bl ov80_02237F9C
	mov r3, #0
	add r4, sp, #4
	mov r1, #4
_02237F4E:
	strb r3, [r4]
	sub r2, r1, r3
	strb r2, [r4, #5]
	add r3, r3, #1
	add r4, r4, #1
	cmp r3, #5
	blo _02237F4E
	mov r1, #0x60
	mov r7, #0
	mul r1, r0
	mov r5, #1
	add r1, #0x10
	add r2, r7, #0
	lsl r5, r5, #0xa
_02237F6A:
	ldr r4, [sp]
	lsl r6, r2, #1
	mov r0, #0
	add r3, sp, #4
	add r4, r4, r6
_02237F74:
	ldrb r6, [r3]
	add r6, r6, r1
	strh r6, [r4]
	cmp r0, #5
	blo _02237F84
	ldrh r6, [r4]
	orr r6, r5
	strh r6, [r4]
_02237F84:
	add r0, r0, #1
	add r3, r3, #1
	add r4, r4, #2
	cmp r0, #0xa
	blo _02237F74
	add r7, r7, #1
	add r1, #0x20
	add r2, #0xa
	cmp r7, #3
	blo _02237F6A
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02237F3C

	thumb_func_start ov80_02237F9C
ov80_02237F9C: ; 0x02237F9C
	cmp r0, #8
	blo _02237FA2
	mov r0, #7
_02237FA2:
	bx lr
	thumb_func_end ov80_02237F9C

	thumb_func_start ov80_02237FA4
ov80_02237FA4: ; 0x02237FA4
	push {r3, r4, r5, r6, r7, lr}
	add r4, r1, #0
	add r5, r0, #0
	add r0, r4, #0
	add r6, r2, #0
	bl sub_0205C1F0
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	add r3, r6, #0
	bl sub_02031248
	add r0, r4, #0
	bl sub_0205C218
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	add r1, r0, r6
	ldr r0, _02238030 ; =0x0000270F
	cmp r1, r0
	ble _0223800E
	add r0, r4, #0
	bl sub_0205C218
	add r6, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	ldr r3, _02238030 ; =0x0000270F
	add r0, r5, #0
	add r1, r6, #0
	bl sub_02031108
	pop {r3, r4, r5, r6, r7, pc}
_0223800E:
	add r0, r4, #0
	bl sub_0205C218
	add r7, r0, #0
	add r0, r4, #0
	bl sub_0205C218
	bl sub_0205C268
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	add r3, r6, #0
	bl sub_02031228
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02238030: .word 0x0000270F
	thumb_func_end ov80_02237FA4
