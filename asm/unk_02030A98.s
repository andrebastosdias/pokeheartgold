#include "config.h"
	.include "macros.inc"
	.include "unk_02030A98.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02030A98
sub_02030A98: ; 0x02030A98
	ldr r3, _02030AA0 ; =MI_CpuFill8
	mov r1, #0
	mov r2, #4
	bx r3
	.balign 4, 0
_02030AA0: .word MI_CpuFill8
	thumb_func_end sub_02030A98

	thumb_func_start sub_02030AA4
sub_02030AA4: ; 0x02030AA4
	push {r3, r4}
	cmp r1, #0xa
	bne _02030ACE
	ldrb r1, [r3]
	cmp r1, #1
	blo _02030ABE
	mov r1, #1
	ldrb r3, [r0]
	lsl r1, r2
	orr r1, r3
	strb r1, [r0]
	pop {r3, r4}
	bx lr
_02030ABE:
	mov r1, #1
	add r3, r1, #0
	ldrb r4, [r0]
	lsl r3, r2
	mov r1, #0xff
	eor r1, r3
	and r1, r4
	strb r1, [r0]
_02030ACE:
	pop {r3, r4}
	bx lr
	.balign 4, 0
	thumb_func_end sub_02030AA4

	thumb_func_start sub_02030AD4
sub_02030AD4: ; 0x02030AD4
	cmp r1, #0xa
	bne _02030AE4
	ldrb r0, [r0]
	add r1, r0, #0
	asr r1, r2
	mov r0, #1
	and r0, r1
	bx lr
_02030AE4:
	mov r0, #0
	bx lr
	thumb_func_end sub_02030AD4

	thumb_func_start sub_02030AE8
sub_02030AE8: ; 0x02030AE8
	push {r3, lr}
	bl Save_Frontier_GetStatic
	ldr r1, _02030AF4 ; =0x00001618
	add r0, r0, r1
	pop {r3, pc}
	.balign 4, 0
_02030AF4: .word 0x00001618
	thumb_func_end sub_02030AE8

	thumb_func_start sub_02030AF8
sub_02030AF8: ; 0x02030AF8
	ldr r3, _02030B00 ; =MI_CpuFill8
	mov r1, #0
	mov r2, #0x54
	bx r3
	.balign 4, 0
_02030B00: .word MI_CpuFill8
	thumb_func_end sub_02030AF8

	thumb_func_start sub_02030B04
sub_02030B04: ; 0x02030B04
	push {r3, lr}
	bl Save_Frontier_GetStatic
	mov r1, #0x8e
	lsl r1, r1, #4
	add r0, r0, r1
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02030B04

	thumb_func_start sub_02030B14
sub_02030B14: ; 0x02030B14
	ldrb r0, [r0]
	lsl r0, r0, #0x1c
	lsr r0, r0, #0x1f
	bx lr
	thumb_func_end sub_02030B14

	thumb_func_start sub_02030B1C
sub_02030B1C: ; 0x02030B1C
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	lsl r1, r1, #0x1f
	ldrb r3, [r0]
	mov r2, #8
	lsr r1, r1, #0x1c
	bic r3, r2
	orr r1, r3
	strb r1, [r0]
	bx lr
	thumb_func_end sub_02030B1C

	thumb_func_start sub_02030B30
sub_02030B30: ; 0x02030B30
	push {r4, lr}
	ldr r3, [sp, #8]
	cmp r1, #4
	bhi _02030B82
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02030B44: ; jump table
	.short _02030B4E - _02030B44 - 2 ; case 0
	.short _02030B60 - _02030B44 - 2 ; case 1
	.short _02030B66 - _02030B44 - 2 ; case 2
	.short _02030B70 - _02030B44 - 2 ; case 3
	.short _02030B78 - _02030B44 - 2 ; case 4
_02030B4E:
	ldrb r4, [r0]
	ldrb r2, [r3]
	mov r1, #7
	bic r4, r1
	mov r1, #7
	and r1, r2
	orr r1, r4
	strb r1, [r0]
	pop {r4, pc}
_02030B60:
	ldrb r1, [r3]
	strb r1, [r0, #1]
	pop {r4, pc}
_02030B66:
	ldrh r3, [r3]
	lsl r1, r2, #1
	add r0, r0, r1
	strh r3, [r0, #4]
	pop {r4, pc}
_02030B70:
	ldrb r1, [r3]
	add r0, r0, r2
	strb r1, [r0, #2]
	pop {r4, pc}
_02030B78:
	ldrh r3, [r3]
	lsl r1, r2, #1
	add r0, r0, r1
	strh r3, [r0, #0x2c]
	pop {r4, pc}
_02030B82:
	bl GF_AssertFail
	pop {r4, pc}
	thumb_func_end sub_02030B30

	thumb_func_start sub_02030B88
sub_02030B88: ; 0x02030B88
	push {r3, lr}
	cmp r1, #4
	bhi _02030BC6
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02030B9A: ; jump table
	.short _02030BA4 - _02030B9A - 2 ; case 0
	.short _02030BAC - _02030B9A - 2 ; case 1
	.short _02030BB0 - _02030B9A - 2 ; case 2
	.short _02030BB8 - _02030B9A - 2 ; case 3
	.short _02030BBE - _02030B9A - 2 ; case 4
_02030BA4:
	ldrb r0, [r0]
	lsl r0, r0, #0x1d
	lsr r0, r0, #0x1d
	pop {r3, pc}
_02030BAC:
	ldrb r0, [r0, #1]
	pop {r3, pc}
_02030BB0:
	lsl r1, r2, #1
	add r0, r0, r1
	ldrh r0, [r0, #4]
	pop {r3, pc}
_02030BB8:
	add r0, r0, r2
	ldrb r0, [r0, #2]
	pop {r3, pc}
_02030BBE:
	lsl r1, r2, #1
	add r0, r0, r1
	ldrh r0, [r0, #0x2c]
	pop {r3, pc}
_02030BC6:
	bl GF_AssertFail
	mov r0, #0
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02030B88
