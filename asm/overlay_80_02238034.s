	.include "macros.inc"
	.include "overlay_80_02238034.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02238034
ov80_02238034: ; 0x02238034
	push {r3, r4, r5, lr}
	cmp r0, #0
	bne _02238054
	mov r0, #7
	add r3, r2, #1
	mul r0, r1
	add r0, r3, r0
	cmp r0, #0x15
	bne _0223804A
	ldr r0, _0223808C ; =0x00000137
	pop {r3, r4, r5, pc}
_0223804A:
	cmp r0, #0x31
	bne _02238054
	mov r0, #0x4e
	lsl r0, r0, #2
	pop {r3, r4, r5, pc}
_02238054:
	cmp r1, #8
	blo _0223805A
	mov r1, #7
_0223805A:
	cmp r2, #6
	beq _02238062
	cmp r2, #0xd
	bne _02238070
_02238062:
	ldr r0, _02238090 ; =ov80_0223D518
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _02238094 ; =ov80_0223D51A
	ldrh r0, [r0, r1]
	sub r5, r0, r4
	b _0223807C
_02238070:
	ldr r0, _02238098 ; =ov80_0223D514
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _0223809C ; =ov80_0223D516
	ldrh r0, [r0, r1]
	sub r5, r0, r4
_0223807C:
	bl LCRandom
	add r1, r5, #0
	bl _s32_div_f
	add r0, r4, r1
	pop {r3, r4, r5, pc}
	nop
_0223808C: .word 0x00000137
_02238090: .word ov80_0223D518
_02238094: .word ov80_0223D51A
_02238098: .word ov80_0223D514
_0223809C: .word ov80_0223D516
	thumb_func_end ov80_02238034

	thumb_func_start ov80_022380A0
ov80_022380A0: ; 0x022380A0
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r6, r2, #0
	str r0, [sp]
	str r1, [sp, #4]
	add r7, r3, #0
	mov r4, #0
	add r5, r6, #0
_022380B0:
	ldr r0, [sp]
	ldr r1, [sp, #4]
	add r2, r4, #0
	bl ov80_02238034
	mov r1, #0
	strh r0, [r5]
	cmp r4, #0
	ble _022380D6
	lsl r0, r4, #1
	ldrh r3, [r6, r0]
	add r2, r6, #0
_022380C8:
	ldrh r0, [r2]
	cmp r0, r3
	beq _022380D6
	add r1, r1, #1
	add r2, r2, #2
	cmp r1, r4
	blt _022380C8
_022380D6:
	cmp r1, r4
	bne _022380DE
	add r5, r5, #2
	add r4, r4, #1
_022380DE:
	cmp r4, r7
	blt _022380B0
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_022380A0
    .rodata

ov80_0223D514: ; 0x0223D514
	.byte 0x00, 0x00

ov80_0223D516: ; 0x0223D516
	.byte 0x63, 0x00

ov80_0223D518: ; 0x0223D518
	.byte 0x64, 0x00

ov80_0223D51A: ; 0x0223D51A
	.byte 0x77, 0x00, 0x50, 0x00, 0x77, 0x00
	.byte 0x78, 0x00, 0x8B, 0x00, 0x64, 0x00, 0x8B, 0x00, 0x8C, 0x00, 0x9F, 0x00, 0x78, 0x00, 0x9F, 0x00
	.byte 0xA0, 0x00, 0xB3, 0x00, 0x8C, 0x00, 0xB3, 0x00, 0xB4, 0x00, 0xC7, 0x00, 0xA0, 0x00, 0xC7, 0x00
	.byte 0xC8, 0x00, 0xDB, 0x00, 0xB4, 0x00, 0xDB, 0x00, 0xDC, 0x00, 0xEF, 0x00, 0xC8, 0x00, 0x2B, 0x01
	.byte 0xC8, 0x00, 0x2B, 0x01
