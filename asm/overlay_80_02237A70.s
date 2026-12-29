	.include "macros.inc"
	.include "overlay_80_02237A70.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02237A70
ov80_02237A70: ; 0x02237A70
	push {r3, r4, r5, lr}
	cmp r0, #0
	bne _02237A8E
	mov r0, #7
	add r3, r2, #1
	mul r0, r1
	add r0, r3, r0
	cmp r0, #0x15
	bne _02237A86
	ldr r0, _02237AC4 ; =0x00000139
	pop {r3, r4, r5, pc}
_02237A86:
	cmp r0, #0x31
	bne _02237A8E
	ldr r0, _02237AC8 ; =0x0000013A
	pop {r3, r4, r5, pc}
_02237A8E:
	cmp r1, #8
	blo _02237A94
	mov r1, #7
_02237A94:
	cmp r2, #6
	beq _02237A9C
	cmp r2, #0xd
	bne _02237AAA
_02237A9C:
	ldr r0, _02237ACC ; =ov80_0223D4D8
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _02237AD0 ; =ov80_0223D4DA
	ldrh r0, [r0, r1]
	sub r5, r0, r4
	b _02237AB6
_02237AAA:
	ldr r0, _02237AD4 ; =ov80_0223D4D4
	lsl r1, r1, #3
	ldrh r4, [r0, r1]
	ldr r0, _02237AD8 ; =ov80_0223D4D6
	ldrh r0, [r0, r1]
	sub r5, r0, r4
_02237AB6:
	bl LCRandom
	add r1, r5, #0
	bl _s32_div_f
	add r0, r4, r1
	pop {r3, r4, r5, pc}
	.balign 4, 0
_02237AC4: .word 0x00000139
_02237AC8: .word 0x0000013A
_02237ACC: .word ov80_0223D4D8
_02237AD0: .word ov80_0223D4DA
_02237AD4: .word ov80_0223D4D4
_02237AD8: .word ov80_0223D4D6
	thumb_func_end ov80_02237A70

	thumb_func_start ov80_02237ADC
ov80_02237ADC: ; 0x02237ADC
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r6, r2, #0
	str r0, [sp]
	str r1, [sp, #4]
	add r7, r3, #0
	mov r4, #0
	add r5, r6, #0
_02237AEC:
	ldr r0, [sp]
	ldr r1, [sp, #4]
	add r2, r4, #0
	bl ov80_02237A70
	mov r1, #0
	strh r0, [r5]
	cmp r4, #0
	ble _02237B12
	lsl r0, r4, #1
	ldrh r3, [r6, r0]
	add r2, r6, #0
_02237B04:
	ldrh r0, [r2]
	cmp r0, r3
	beq _02237B12
	add r1, r1, #1
	add r2, r2, #2
	cmp r1, r4
	blt _02237B04
_02237B12:
	cmp r1, r4
	bne _02237B1A
	add r5, r5, #2
	add r4, r4, #1
_02237B1A:
	cmp r4, r7
	blt _02237AEC
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02237ADC
    .rodata

ov80_0223D4D4: ; 0x0223D4D4
	.byte 0x00, 0x00

ov80_0223D4D6: ; 0x0223D4D6
	.byte 0x63, 0x00

ov80_0223D4D8: ; 0x0223D4D8
	.byte 0x64, 0x00

ov80_0223D4DA: ; 0x0223D4DA
	.byte 0x77, 0x00, 0x50, 0x00, 0x77, 0x00
	.byte 0x78, 0x00, 0x8B, 0x00, 0x64, 0x00, 0x8B, 0x00, 0x8C, 0x00, 0x9F, 0x00, 0x78, 0x00, 0x9F, 0x00
	.byte 0xA0, 0x00, 0xB3, 0x00, 0x8C, 0x00, 0xB3, 0x00, 0xB4, 0x00, 0xC7, 0x00, 0xA0, 0x00, 0xC7, 0x00
	.byte 0xC8, 0x00, 0xDB, 0x00, 0xB4, 0x00, 0xDB, 0x00, 0xDC, 0x00, 0xEF, 0x00, 0xC8, 0x00, 0x2B, 0x01
	.byte 0xC8, 0x00, 0x2B, 0x01
