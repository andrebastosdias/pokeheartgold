    .include "macros.inc"
	.include "overlay_80_02236B78.inc"
	.include "global.inc"

    .text

    thumb_func_start ov80_02236B78
ov80_02236B78: ; 0x02236B78
	push {r3, r4, r5, lr}
	cmp r1, #8
	blo _02236B80
	mov r1, #7
_02236B80:
	cmp r0, #0
	bne _02236B9C
	mov r0, #7
	add r3, r2, #1
	mul r0, r1
	add r0, r3, r0
	cmp r0, #0x15
	bne _02236B94
	ldr r0, _02236BCC ; =0x00000135
	pop {r3, r4, r5, pc}
_02236B94:
	cmp r0, #0x31
	bne _02236B9C
	ldr r0, _02236BD0 ; =0x00000136
	pop {r3, r4, r5, pc}
_02236B9C:
	cmp r2, #6
	beq _02236BA4
	cmp r2, #0xd
	bne _02236BB2
_02236BA4:
	ldr r0, _02236BD4 ; =ov80_0223C47C
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _02236BD8 ; =ov80_0223C47E
	ldrh r0, [r0, r1]
	sub r5, r0, r4
	b _02236BBE
_02236BB2:
	ldr r0, _02236BDC ; =ov80_0223C478
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _02236BE0 ; =ov80_0223C47A
	ldrh r0, [r0, r1]
	sub r5, r0, r4
_02236BBE:
	bl LCRandom
	add r1, r5, #0
	bl _s32_div_f
	add r0, r4, r1
	pop {r3, r4, r5, pc}
	.balign 4, 0
_02236BCC: .word 0x00000135
_02236BD0: .word 0x00000136
_02236BD4: .word ov80_0223C47C
_02236BD8: .word ov80_0223C47E
_02236BDC: .word ov80_0223C478
_02236BE0: .word ov80_0223C47A
	thumb_func_end ov80_02236B78

	thumb_func_start ov80_02236BE4
ov80_02236BE4: ; 0x02236BE4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r6, r2, #0
	str r0, [sp]
	str r1, [sp, #4]
	add r7, r3, #0
	mov r4, #0
	add r5, r6, #0
_02236BF4:
	ldr r0, [sp]
	ldr r1, [sp, #4]
	add r2, r4, #0
	bl ov80_02236B78
	mov r1, #0
	strh r0, [r5]
	cmp r4, #0
	ble _02236C1A
	lsl r0, r4, #1
	ldrh r3, [r6, r0]
	add r2, r6, #0
_02236C0C:
	ldrh r0, [r2]
	cmp r0, r3
	beq _02236C1A
	add r1, r1, #1
	add r2, r2, #2
	cmp r1, r4
	blt _02236C0C
_02236C1A:
	cmp r1, r4
	bne _02236C22
	add r5, r5, #2
	add r4, r4, #1
_02236C22:
	cmp r4, r7
	blt _02236BF4
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02236BE4

	thumb_func_start ov80_02236C2C
ov80_02236C2C: ; 0x02236C2C
	push {r4, lr}
	cmp r1, #0
	bne _02236C38
	ldr r2, _02236C6C ; =ov80_0223C508
	ldr r1, _02236C70 ; =ov80_0223DD38
	b _02236C3C
_02236C38:
	ldr r2, _02236C74 ; =ov80_0223C558
	ldr r1, _02236C70 ; =ov80_0223DD38
_02236C3C:
	mov r4, #0xa
	str r2, [r1]
	mov r2, #0
	cmp r4, #0
	ble _02236C58
	ldr r1, _02236C70 ; =ov80_0223DD38
	ldr r3, [r1]
_02236C4A:
	ldrh r1, [r3]
	cmp r0, r1
	blt _02236C58
	add r2, r2, #1
	add r3, #8
	cmp r2, r4
	blt _02236C4A
_02236C58:
	cmp r2, r4
	blt _02236C62
	bl GF_AssertFail
	sub r2, r4, #1
_02236C62:
	ldr r0, _02236C70 ; =ov80_0223DD38
	ldr r1, [r0]
	lsl r0, r2, #3
	add r0, r1, r0
	pop {r4, pc}
	.balign 4, 0
_02236C6C: .word ov80_0223C508
_02236C70: .word ov80_0223DD38
_02236C74: .word ov80_0223C558
	thumb_func_end ov80_02236C2C

	thumb_func_start ov80_02236C78
ov80_02236C78: ; 0x02236C78
	cmp r0, #8
	blt _02236C7E
	mov r0, #7
_02236C7E:
	cmp r1, #0
	bne _02236C8A
	ldr r1, _02236C94 ; =ov80_0223C508
	lsl r0, r0, #3
	add r0, r1, r0
	bx lr
_02236C8A:
	ldr r1, _02236C98 ; =ov80_0223C4B8
	lsl r0, r0, #3
	add r0, r1, r0
	bx lr
	nop
_02236C94: .word ov80_0223C508
_02236C98: .word ov80_0223C4B8
	thumb_func_end ov80_02236C78

	thumb_func_start ov80_02236C9C
ov80_02236C9C: ; 0x02236C9C
	push {r4, r5, r6, r7, lr}
	sub sp, #0x84
	str r0, [sp]
	ldr r0, [sp, #0xa0]
	str r1, [sp, #4]
	str r0, [sp, #0xa0]
	ldr r0, [sp, #0xa8]
	add r7, r2, #0
	str r0, [sp, #0xa8]
	add r0, r3, #0
	str r3, [sp, #8]
	cmp r0, #6
	ble _02236CBA
	bl GF_AssertFail
_02236CBA:
	ldr r0, [sp, #0xa0]
	mov r4, #0
	ldrh r1, [r0, #4]
	ldrh r0, [r0, #2]
	sub r0, r1, r0
	add r1, sp, #0x88
	ldrh r5, [r1, #0x1c]
	str r0, [sp, #0x1c]
	add r0, r4, #0
	cmp r5, #0
	beq _02236CE8
	ldr r3, _02236DD0 ; =ov80_0223C464
	mov r0, #5
	add r2, r4, #0
_02236CD6:
	ldr r1, [r3]
	cmp r5, r1
	bgt _02236CE0
	add r0, r2, #0
	b _02236CE8
_02236CE0:
	add r2, r2, #1
	add r3, r3, #4
	cmp r2, #5
	blo _02236CD6
_02236CE8:
	ldr r1, [sp, #8]
	cmp r1, #0
	beq _02236DC8
	add r1, sp, #0x24
	str r1, [sp, #0x14]
	ldr r1, [sp, #0x98]
	str r1, [sp, #0x10]
	ldr r1, [sp, #8]
	sub r0, r1, r0
	str r0, [sp, #0xc]
_02236CFC:
	ldr r0, [sp, #0xc]
	cmp r4, r0
	blt _02236D30
	ldr r0, [sp, #0xa0]
	ldrb r0, [r0, #7]
	cmp r0, #1
	bne _02236D30
	ldr r0, [sp, #0xa0]
	ldrh r1, [r0, #0xc]
	ldrh r0, [r0, #0xa]
	sub r0, r1, r0
	str r0, [sp, #0x1c]
	bl LCRandom
	ldr r1, [sp, #0x1c]
	add r1, r1, #1
	bl _s32_div_f
	ldr r0, [sp, #0xa0]
	ldrh r0, [r0, #0xc]
	sub r0, r0, r1
	str r0, [sp, #0x18]
	ldr r0, [sp, #0xa0]
	ldrb r0, [r0, #0xe]
	str r0, [sp, #0x20]
	b _02236D4A
_02236D30:
	bl LCRandom
	ldr r1, [sp, #0x1c]
	add r1, r1, #1
	bl _s32_div_f
	ldr r0, [sp, #0xa0]
	ldrh r0, [r0, #4]
	sub r0, r0, r1
	str r0, [sp, #0x18]
	ldr r0, [sp, #0xa0]
	ldrb r0, [r0, #6]
	str r0, [sp, #0x20]
_02236D4A:
	ldr r0, [sp, #0x14]
	ldr r1, [sp, #0x18]
	mov r2, #0xcd
	bl ov80_02229EF4
	mov r2, #0
	cmp r4, #0
	ble _02236D78
	ldr r1, [sp, #0x14]
	ldr r3, [sp, #0x14]
	ldrh r1, [r1]
	ldrh r3, [r3, #0xc]
	add r0, sp, #0x24
_02236D64:
	ldrh r5, [r0]
	cmp r5, r1
	beq _02236D78
	ldrh r5, [r0, #0xc]
	cmp r5, r3
	beq _02236D78
	add r2, r2, #1
	add r0, #0x10
	cmp r2, r4
	blt _02236D64
_02236D78:
	cmp r2, r4
	bne _02236DC2
	mov r3, #0
	cmp r7, #0
	ble _02236DA4
	ldr r2, [sp, #0x14]
	ldr r5, [sp, #0x14]
	ldrh r2, [r2]
	ldrh r6, [r5, #0xc]
	ldr r0, [sp]
	ldr r1, [sp, #4]
_02236D8E:
	ldrh r5, [r0]
	cmp r2, r5
	beq _02236DA4
	ldrh r5, [r1]
	cmp r6, r5
	beq _02236DA4
	add r3, r3, #1
	add r0, r0, #2
	add r1, r1, #2
	cmp r3, r7
	blt _02236D8E
_02236DA4:
	cmp r3, r7
	bne _02236DC2
	ldr r1, [sp, #0x18]
	ldr r0, [sp, #0x10]
	strh r1, [r0]
	ldr r1, [sp, #0x20]
	ldr r0, [sp, #0xa8]
	strb r1, [r0, r4]
	ldr r0, [sp, #0x14]
	add r4, r4, #1
	add r0, #0x10
	str r0, [sp, #0x14]
	ldr r0, [sp, #0x10]
	add r0, r0, #2
	str r0, [sp, #0x10]
_02236DC2:
	ldr r0, [sp, #8]
	cmp r4, r0
	bne _02236CFC
_02236DC8:
	mov r0, #0
	add sp, #0x84
	pop {r4, r5, r6, r7, pc}
	nop
_02236DD0: .word ov80_0223C464
	thumb_func_end ov80_02236C9C
    .data

ov80_0223DD38: ; 0x0223DD38
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
