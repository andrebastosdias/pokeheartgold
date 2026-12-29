	.include "macros.inc"
	.include "overlay_80_02236450.inc"
	.include "global.inc"

    .text

	thumb_func_start ov80_02236ABC
ov80_02236ABC: ; 0x02236ABC
	ldrb r3, [r0, #0x10]
	mov r2, #8
	bic r3, r2
	lsl r2, r1, #0x18
	lsr r2, r2, #0x18
	lsl r2, r2, #0x1f
	lsr r2, r2, #0x1c
	orr r2, r3
	strb r2, [r0, #0x10]
	ldr r2, _02236AD4 ; =0x0000083E
	strh r1, [r0, r2]
	bx lr
	.balign 4, 0
_02236AD4: .word 0x0000083E
	thumb_func_end ov80_02236ABC

	thumb_func_start ov80_02236AD8
ov80_02236AD8: ; 0x02236AD8
	ldrb r0, [r0, #0x10]
	lsl r0, r0, #0x1c
	lsr r0, r0, #0x1f
	bne _02236AE6
	ldrh r0, [r1]
	cmp r0, #0
	beq _02236AEA
_02236AE6:
	mov r0, #1
	bx lr
_02236AEA:
	mov r0, #0
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02236AD8

	thumb_func_start ov80_02236AF0
ov80_02236AF0: ; 0x02236AF0
	push {r3, lr}
	bl ov80_02236B30
	cmp r0, #0
	bne _02236AFE
	mov r0, #0x81
	pop {r3, pc}
_02236AFE:
	mov r0, #0xcd
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02236AF0

	thumb_func_start ov80_02236B04
ov80_02236B04: ; 0x02236B04
	push {r3, lr}
	bl ov80_02236B30
	cmp r0, #0
	bne _02236B12
	mov r0, #0x80
	pop {r3, pc}
_02236B12:
	mov r0, #0xcc
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02236B04

	thumb_func_start ov80_02236B18
ov80_02236B18: ; 0x02236B18
	push {r3, lr}
	bl ov80_02236B30
	cmp r0, #0
	bne _02236B26
	ldr r0, _02236B2C ; =0x000002D3
	pop {r3, pc}
_02236B26:
	mov r0, #0xb5
	lsl r0, r0, #2
	pop {r3, pc}
	.balign 4, 0
_02236B2C: .word 0x000002D3
	thumb_func_end ov80_02236B18

	thumb_func_start ov80_02236B30
ov80_02236B30: ; 0x02236B30
	push {r3, r4, r5, lr}
	cmp r0, #3
	beq _02236B3A
	cmp r0, #6
	bne _02236B74
_02236B3A:
	mov r0, #0
	bl sub_02034818
	add r5, r0, #0
	bne _02236B48
	bl GF_AssertFail
_02236B48:
	mov r0, #1
	bl sub_02034818
	add r4, r0, #0
	bne _02236B56
	bl GF_AssertFail
_02236B56:
	add r0, r5, #0
	bl PlayerProfile_GetVersion
	add r5, r0, #0
	add r0, r4, #0
	bl PlayerProfile_GetVersion
	cmp r5, #0
	beq _02236B6C
	cmp r0, #0
	bne _02236B70
_02236B6C:
	mov r0, #0
	pop {r3, r4, r5, pc}
_02236B70:
	mov r0, #1
	pop {r3, r4, r5, pc}
_02236B74:
	mov r0, #1
	pop {r3, r4, r5, pc}
	thumb_func_end ov80_02236B30
