	.include "macros.inc"
	.include "overlay_00_thumb.inc"
	.include "global.inc"

	.text

	thumb_func_start ov00_021E6994
ov00_021E6994: ; 0x021E6994
	ldr r0, _021E69A0 ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E69A4 ; =0x00001090
	str r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E69A0: .word _0221A680
_021E69A4: .word 0x00001090
	thumb_func_end ov00_021E6994

	thumb_func_start ov00_021E69A8
ov00_021E69A8: ; 0x021E69A8
	push {r3, r4, r5, r6, r7, lr}
	add r7, r0, #0
	mov r4, #1
	bl sub_0203993C
	bl sub_02034084
	add r5, r0, #0
	beq _021E69DC
	bl sub_02037454
	sub r4, r0, #1
	cmp r4, #1
	bge _021E69C6
	mov r4, #1
_021E69C6:
	ldr r1, _021E6A3C ; =_0221A680
	ldr r6, _021E6A40 ; =0x000010D4
	ldr r0, [r1]
	mov r3, #1
	strh r3, [r0, r6]
	ldr r2, [r1]
	sub r0, r6, #4
	str r3, [r2, r0]
	ldr r0, [r1]
	add r1, r6, #2
	strh r3, [r0, r1]
_021E69DC:
	ldr r0, _021E6A3C ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E6A44 ; =0x00001090
	ldr r1, [r2, r0]
	cmp r1, #0
	bne _021E6A3A
	add r0, #0x14
	ldr r0, [r2, r0]
	cmp r0, #5
	bhi _021E6A18
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E69FC: ; jump table
	.short _021E6A18 - _021E69FC - 2 ; case 0
	.short _021E6A18 - _021E69FC - 2 ; case 1
	.short _021E6A08 - _021E69FC - 2 ; case 2
	.short _021E6A0C - _021E69FC - 2 ; case 3
	.short _021E6A10 - _021E69FC - 2 ; case 4
	.short _021E6A14 - _021E69FC - 2 ; case 5
_021E6A08:
	mov r1, #1
	b _021E6A22
_021E6A0C:
	mov r1, #2
	b _021E6A22
_021E6A10:
	mov r1, #3
	b _021E6A22
_021E6A14:
	mov r1, #4
	b _021E6A22
_021E6A18:
	cmp r5, #0
	bne _021E6A20
	mov r1, #4
	b _021E6A22
_021E6A20:
	mov r1, #3
_021E6A22:
	add r0, r7, #0
	add r2, r4, #0
	bl ov00_021E77F4
	ldr r0, _021E6A48 ; =ov00_021E6994
	bl ov00_021E7A1C
	ldr r0, _021E6A3C ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E6A44 ; =0x00001090
	str r2, [r1, r0]
_021E6A3A:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E6A3C: .word _0221A680
_021E6A40: .word 0x000010D4
_021E6A44: .word 0x00001090
_021E6A48: .word ov00_021E6994
	thumb_func_end ov00_021E69A8

	thumb_func_start ov00_021E6A4C
ov00_021E6A4C: ; 0x021E6A4C
	push {r3, lr}
	bl ov00_021E7A30
	ldr r1, _021E6A68 ; =_0221A680
	ldr r3, [r1]
	cmp r3, #0
	beq _021E6A66
	ldr r0, _021E6A6C ; =0x00001090
	mov r2, #0
	str r2, [r3, r0]
	ldr r1, [r1]
	sub r0, #0x10
	str r2, [r1, r0]
_021E6A66:
	pop {r3, pc}
	.balign 4, 0
_021E6A68: .word _0221A680
_021E6A6C: .word 0x00001090
	thumb_func_end ov00_021E6A4C

	thumb_func_start ov00_021E6A70
ov00_021E6A70: ; 0x021E6A70
	push {r4, r5, r6, lr}
	add r6, r1, #0
	mov r1, #0x64
	add r4, r0, #0
	bl _s32_div_f
	mov r1, #0xfa
	add r5, r0, #0
	add r0, r4, #0
	lsl r1, r1, #2
	bl _s32_div_f
	ldr r2, _021E6BC8 ; =0x00004E85
	cmp r4, r2
	bne _021E6A92
	mov r0, #1
	pop {r4, r5, r6, pc}
_021E6A92:
	cmp r0, #0x17
	bne _021E6A9A
	mov r0, #1
	pop {r4, r5, r6, pc}
_021E6A9A:
	add r1, r2, #7
	cmp r4, r1
	bne _021E6AA4
	mov r0, #2
	pop {r4, r5, r6, pc}
_021E6AA4:
	add r2, #9
	cmp r4, r2
	bne _021E6AAE
	mov r0, #3
	pop {r4, r5, r6, pc}
_021E6AAE:
	mov r1, #2
	lsl r1, r1, #8
	cmp r5, r1
	bne _021E6ABA
	mov r0, #4
	pop {r4, r5, r6, pc}
_021E6ABA:
	add r2, r1, #0
	sub r2, #0xc
	cmp r5, r2
	bne _021E6AC6
	mov r0, #5
	pop {r4, r5, r6, pc}
_021E6AC6:
	ldr r2, _021E6BCC ; =0x0000C79F
	cmp r4, r2
	bne _021E6AD0
	mov r0, #7
	pop {r4, r5, r6, pc}
_021E6AD0:
	sub r2, r1, #2
	cmp r5, r2
	bne _021E6ADA
	mov r0, #6
	pop {r4, r5, r6, pc}
_021E6ADA:
	sub r2, r1, #1
	cmp r5, r2
	bne _021E6AE4
	mov r0, #6
	pop {r4, r5, r6, pc}
_021E6AE4:
	add r1, r1, #1
	cmp r5, r1
	bne _021E6AEE
	mov r0, #6
	pop {r4, r5, r6, pc}
_021E6AEE:
	ldr r1, _021E6BD0 ; =0x0000CB20
	cmp r4, r1
	blt _021E6AFE
	add r1, r1, #3
	cmp r4, r1
	bgt _021E6AFE
	mov r0, #8
	pop {r4, r5, r6, pc}
_021E6AFE:
	ldr r1, _021E6BD4 ; =0x0000CB84
	cmp r4, r1
	blt _021E6B0E
	add r1, r1, #3
	cmp r4, r1
	bgt _021E6B0E
	mov r0, #8
	pop {r4, r5, r6, pc}
_021E6B0E:
	ldr r1, _021E6BD8 ; =0x0000CBE8
	cmp r4, r1
	blt _021E6B1E
	add r1, r1, #3
	cmp r4, r1
	bgt _021E6B1E
	mov r0, #8
	pop {r4, r5, r6, pc}
_021E6B1E:
	ldr r1, _021E6BDC ; =0x00013A2E
	cmp r4, r1
	bne _021E6B28
	mov r0, #9
	pop {r4, r5, r6, pc}
_021E6B28:
	cmp r0, #0x14
	bne _021E6B30
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B30:
	mov r1, #0x82
	lsl r1, r1, #2
	cmp r5, r1
	bne _021E6B3C
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B3C:
	add r2, r1, #1
	cmp r5, r2
	bne _021E6B46
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B46:
	add r2, r1, #2
	cmp r5, r2
	bne _021E6B50
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B50:
	add r2, r1, #3
	cmp r5, r2
	bne _021E6B5A
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B5A:
	add r2, r1, #0
	add r2, #0xa
	cmp r5, r2
	bne _021E6B66
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B66:
	add r2, r1, #0
	add r2, #0xb
	cmp r5, r2
	bne _021E6B72
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B72:
	add r1, #0xc
	cmp r5, r1
	bne _021E6B7C
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6B7C:
	ldr r1, _021E6BE0 ; =0x00002710
	cmp r4, r1
	bge _021E6B86
	mov r0, #0xe
	pop {r4, r5, r6, pc}
_021E6B86:
	cmp r0, #0x1f
	bne _021E6B8E
	mov r0, #0xc
	pop {r4, r5, r6, pc}
_021E6B8E:
	cmp r6, #7
	bhi _021E6BB6
	add r0, r6, r6
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E6B9E: ; jump table
	.short _021E6BAE - _021E6B9E - 2 ; case 0
	.short _021E6BAE - _021E6B9E - 2 ; case 1
	.short _021E6BAE - _021E6B9E - 2 ; case 2
	.short _021E6BB2 - _021E6B9E - 2 ; case 3
	.short _021E6BB2 - _021E6B9E - 2 ; case 4
	.short _021E6BB2 - _021E6B9E - 2 ; case 5
	.short _021E6BB2 - _021E6B9E - 2 ; case 6
	.short _021E6BBC - _021E6B9E - 2 ; case 7
_021E6BAE:
	mov r0, #0xb
	pop {r4, r5, r6, pc}
_021E6BB2:
	mov r0, #0xa
	pop {r4, r5, r6, pc}
_021E6BB6:
	bl GF_AssertFail
	b _021E6BC0
_021E6BBC:
	mov r0, #0xf
	pop {r4, r5, r6, pc}
_021E6BC0:
	mov r0, #0
	mvn r0, r0
	pop {r4, r5, r6, pc}
	nop
_021E6BC8: .word 0x00004E85
_021E6BCC: .word 0x0000C79F
_021E6BD0: .word 0x0000CB20
_021E6BD4: .word 0x0000CB84
_021E6BD8: .word 0x0000CBE8
_021E6BDC: .word 0x00013A2E
_021E6BE0: .word 0x00002710
	thumb_func_end ov00_021E6A70

	thumb_func_start ov00_021E6BE4
ov00_021E6BE4: ; 0x021E6BE4
	push {r3, lr}
	cmp r0, #0
	bne _021E6C44
	ldr r0, _021E6C60 ; =_0221A680
	ldr r2, _021E6C64 ; =0x00001070
	ldr r0, [r0]
	ldr r1, [r0, r2]
	cmp r1, #0x12
	bhi _021E6C5C
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_021E6C02: ; jump table
	.short _021E6C5C - _021E6C02 - 2 ; case 0
	.short _021E6C5C - _021E6C02 - 2 ; case 1
	.short _021E6C5C - _021E6C02 - 2 ; case 2
	.short _021E6C5C - _021E6C02 - 2 ; case 3
	.short _021E6C40 - _021E6C02 - 2 ; case 4
	.short _021E6C28 - _021E6C02 - 2 ; case 5
	.short _021E6C5C - _021E6C02 - 2 ; case 6
	.short _021E6C28 - _021E6C02 - 2 ; case 7
	.short _021E6C28 - _021E6C02 - 2 ; case 8
	.short _021E6C5C - _021E6C02 - 2 ; case 9
	.short _021E6C5C - _021E6C02 - 2 ; case 10
	.short _021E6C5C - _021E6C02 - 2 ; case 11
	.short _021E6C5C - _021E6C02 - 2 ; case 12
	.short _021E6C5C - _021E6C02 - 2 ; case 13
	.short _021E6C40 - _021E6C02 - 2 ; case 14
	.short _021E6C5C - _021E6C02 - 2 ; case 15
	.short _021E6C5C - _021E6C02 - 2 ; case 16
	.short _021E6C40 - _021E6C02 - 2 ; case 17
	.short _021E6C40 - _021E6C02 - 2 ; case 18
_021E6C28:
	add r2, #0x20
	ldr r0, [r0, r2]
	cmp r0, #0
	beq _021E6C34
	bl ov00_021E79CC
_021E6C34:
	ldr r0, _021E6C60 ; =_0221A680
	mov r2, #0x10
	ldr r1, [r0]
	ldr r0, _021E6C64 ; =0x00001070
	str r2, [r1, r0]
	b _021E6C5C
_021E6C40:
	mov r0, #1
	pop {r3, pc}
_021E6C44:
	ldr r0, _021E6C60 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6C64 ; =0x00001070
	ldr r0, [r1, r0]
	cmp r0, #4
	beq _021E6C58
	cmp r0, #0x11
	beq _021E6C58
	cmp r0, #0x12
	bne _021E6C5C
_021E6C58:
	mov r0, #1
	pop {r3, pc}
_021E6C5C:
	mov r0, #0
	pop {r3, pc}
	.balign 4, 0
_021E6C60: .word _0221A680
_021E6C64: .word 0x00001070
	thumb_func_end ov00_021E6BE4

	thumb_func_start ov00_021E6C68
ov00_021E6C68: ; 0x021E6C68
	push {r3, lr}
	ldr r0, _021E6C9C ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E6CA0 ; =0x00001070
	ldr r0, [r2, r0]
	cmp r0, #0x11
	beq _021E6C7E
	cmp r0, #0x12
	beq _021E6C7E
	cmp r0, #4
	bne _021E6C96
_021E6C7E:
	ldr r0, _021E6CA0 ; =0x00001070
	mov r1, #4
	str r1, [r2, r0]
	sub r2, r1, #5
	ldr r1, _021E6C9C ; =_0221A680
	add r0, #0x28
	ldr r1, [r1]
	str r2, [r1, r0]
	bl ov00_021E7130
	mov r0, #1
	pop {r3, pc}
_021E6C96:
	mov r0, #0
	pop {r3, pc}
	nop
_021E6C9C: .word _0221A680
_021E6CA0: .word 0x00001070
	thumb_func_end ov00_021E6C68

	thumb_func_start ov00_021E6CA4
ov00_021E6CA4: ; 0x021E6CA4
	ldr r1, _021E6CB4 ; =_0221A680
	ldr r2, [r1]
	cmp r2, #0
	beq _021E6CB2
	mov r1, #0x3f
	lsl r1, r1, #6
	str r0, [r2, r1]
_021E6CB2:
	bx lr
	.balign 4, 0
_021E6CB4: .word _0221A680
	thumb_func_end ov00_021E6CA4

	thumb_func_start ov00_021E6CB8
ov00_021E6CB8: ; 0x021E6CB8
	push {r3, lr}
	bl DWC_ShutdownFriendsMatch
	bl DWC_CleanupInet
	bl ov00_021E6A4C
	bl ov00_021E5AE8
	pop {r3, pc}
	thumb_func_end ov00_021E6CB8

	thumb_func_start ov00_021E6CCC
ov00_021E6CCC: ; 0x021E6CCC
	push {r3, r4}
	ldr r3, _021E6CE0 ; =_0221A680
	ldr r2, _021E6CE4 ; =0x00001064
	ldr r4, [r3]
	str r0, [r4, r2]
	ldr r3, [r3]
	add r0, r2, #4
	str r1, [r3, r0]
	pop {r3, r4}
	bx lr
	.balign 4, 0
_021E6CE0: .word _0221A680
_021E6CE4: .word 0x00001064
	thumb_func_end ov00_021E6CCC

	thumb_func_start ov00_021E6CE8
ov00_021E6CE8: ; 0x021E6CE8
	push {r3, r4, r5, lr}
	ldr r0, _021E6D50 ; =_0221A680
	ldr r1, _021E6D54 ; =0x00001064
	ldr r0, [r0]
	ldr r2, [r0, r1]
	cmp r2, #0
	beq _021E6D4E
	add r1, #8
	ldr r2, [r0, r1]
	mov r1, #0x1f
	add r5, r2, #0
	and r5, r1
	mov r1, #0xc
	add r4, r5, #0
	mul r4, r1
	add r1, #0xf4
	ldr r0, [r0, r1]
	add r0, r0, r4
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _021E6D3E
	ldr r0, _021E6D50 ; =_0221A680
	ldr r3, _021E6D54 ; =0x00001064
	ldr r2, [r0]
	mov r0, #1
	lsl r0, r0, #8
	ldr r1, [r2, r3]
	ldr r0, [r2, r0]
	add r3, r3, #4
	ldr r2, [r2, r3]
	add r0, r0, r4
	add r3, r2, #0
	mul r3, r5
	add r1, r1, r3
	add r2, sp, #0
	bl DWC_GetFriendStatusData
	ldr r1, _021E6D50 ; =_0221A680
	ldr r1, [r1]
	add r2, r1, r5
	ldr r1, _021E6D58 ; =0x00001044
	strb r0, [r2, r1]
_021E6D3E:
	ldr r0, _021E6D50 ; =_0221A680
	ldr r1, _021E6D5C ; =0x0000106C
	ldr r3, [r0]
	ldr r0, [r3, r1]
	add r2, r0, #1
	mov r0, #0x1f
	and r0, r2
	str r0, [r3, r1]
_021E6D4E:
	pop {r3, r4, r5, pc}
	.balign 4, 0
_021E6D50: .word _0221A680
_021E6D54: .word 0x00001064
_021E6D58: .word 0x00001044
_021E6D5C: .word 0x0000106C
	thumb_func_end ov00_021E6CE8

	thumb_func_start ov00_021E6D60
ov00_021E6D60: ; 0x021E6D60
	ldr r3, _021E6D64 ; =DWC_SetOwnStatusData
	bx r3
	.balign 4, 0
_021E6D64: .word DWC_SetOwnStatusData
	thumb_func_end ov00_021E6D60

	thumb_func_start ov00_021E6D68
ov00_021E6D68: ; 0x021E6D68
	ldr r1, _021E6D74 ; =_0221A680
	ldr r1, [r1]
	add r1, r1, r0
	ldr r0, _021E6D78 ; =0x00001044
	ldrb r0, [r1, r0]
	bx lr
	.balign 4, 0
_021E6D74: .word _0221A680
_021E6D78: .word 0x00001044
	thumb_func_end ov00_021E6D68

	thumb_func_start ov00_021E6D7C
ov00_021E6D7C: ; 0x021E6D7C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r4, r1, #0
	add r7, r2, #0
	bl ov00_021E7314
	cmp r0, #0
	beq _021E6D92
	mov r0, #3
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_021E6D92:
	ldr r1, _021E6E84 ; =_0221A680
	ldr r0, _021E6E88 ; =0x00001070
	ldr r2, [r1]
	ldr r3, [r2, r0]
	cmp r3, #4
	beq _021E6DC2
	add r3, r0, #0
	add r3, #0x5c
	ldr r3, [r2, r3]
	add r4, r3, #1
	add r3, r0, #0
	add r3, #0x5c
	str r4, [r2, r3]
	ldr r1, [r1]
	add r0, #0x5c
	ldr r0, [r1, r0]
	cmp r0, #0x78
	ble _021E6DBC
	mov r0, #2
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_021E6DBC:
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_021E6DC2:
	bl ov00_021E7300
	ldr r2, _021E6E84 ; =_0221A680
	ldr r1, _021E6E8C ; =0x000010D8
	ldr r0, [r2]
	mov r3, #0
	str r3, [r0, r1]
	add r0, r1, #0
	ldr r3, [r2]
	mov r6, #1
	add r0, #0xd
	strb r6, [r3, r0]
	add r0, r1, #0
	ldr r3, [r2]
	sub r0, #0x44
	str r5, [r3, r0]
	sub r1, #0x5c
	ldr r0, [r2]
	cmp r7, #0
	str r4, [r0, r1]
	beq _021E6DEE
	mov r4, #2
_021E6DEE:
	ldr r0, _021E6E84 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E6E90 ; =0x000010A0
	cmp r5, #0
	str r2, [r1, r0]
	bge _021E6E12
	lsl r0, r4, #0x18
	mov r2, #0
	ldr r1, _021E6E94 ; =ov00_021E6ED8
	ldr r3, _021E6E98 ; =ov00_021E6FE0
	lsr r0, r0, #0x18
	str r2, [sp]
	bl DWC_SetupGameServer
	mov r3, #1
	ldr r1, _021E6E84 ; =_0221A680
	b _021E6E24
_021E6E12:
	ldr r1, _021E6E9C ; =ov00_021E6FBC
	mov r2, #0
	ldr r3, _021E6E98 ; =ov00_021E6FE0
	add r0, r5, #0
	str r2, [sp]
	bl DWC_ConnectToGameServerAsync
	ldr r1, _021E6E84 ; =_0221A680
	mov r3, #2
_021E6E24:
	ldr r2, [r1]
	ldr r1, _021E6EA0 ; =0x00001074
	cmp r0, #0
	str r3, [r2, r1]
	ldr r0, _021E6EA4 ; =0x000010CC
	bne _021E6E4E
	ldr r1, _021E6E84 ; =_0221A680
	ldr r3, [r1]
	ldr r2, [r3, r0]
	add r2, r2, #1
	str r2, [r3, r0]
	ldr r1, [r1]
	ldr r0, [r1, r0]
	cmp r0, #0x78
	ble _021E6E48
	mov r0, #2
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_021E6E48:
	mov r0, #1
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_021E6E4E:
	ldr r1, _021E6E84 ; =_0221A680
	mov r3, #0
	ldr r2, [r1]
	str r3, [r2, r0]
	ldr r1, [r1]
	mov r2, #5
	sub r0, #0x5c
	str r2, [r1, r0]
	ldr r0, _021E6EA8 ; =ov00_021E6428
	bl DWC_SetUserSendCallback
	ldr r0, _021E6EAC ; =ov00_021E6484
	bl DWC_SetUserRecvCallback
	ldr r0, _021E6EB0 ; =ov00_021E6554
	mov r1, #0
	bl DWC_SetConnectionClosedCallback
	ldr r0, _021E6EB4 ; =ov00_021E6240
	bl DWC_SetUserRecvTimeoutCallback
	ldr r1, _021E6E84 ; =_0221A680
	mov r0, #0
	ldr r2, [r1]
	ldr r1, _021E6EB8 ; =0x00001078
	str r0, [r2, r1]
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E6E84: .word _0221A680
_021E6E88: .word 0x00001070
_021E6E8C: .word 0x000010D8
_021E6E90: .word 0x000010A0
_021E6E94: .word ov00_021E6ED8
_021E6E98: .word ov00_021E6FE0
_021E6E9C: .word ov00_021E6FBC
_021E6EA0: .word 0x00001074
_021E6EA4: .word 0x000010CC
_021E6EA8: .word ov00_021E6428
_021E6EAC: .word ov00_021E6484
_021E6EB0: .word ov00_021E6554
_021E6EB4: .word ov00_021E6240
_021E6EB8: .word 0x00001078
	thumb_func_end ov00_021E6D7C

	thumb_func_start ov00_021E6EBC
ov00_021E6EBC: ; 0x021E6EBC
	ldr r0, _021E6ED0 ; =_0221A680
	ldr r1, [r0]
	cmp r1, #0
	beq _021E6ECA
	ldr r0, _021E6ED4 ; =0x00001094
	ldr r0, [r1, r0]
	bx lr
_021E6ECA:
	mov r0, #0
	mvn r0, r0
	bx lr
	.balign 4, 0
_021E6ED0: .word _0221A680
_021E6ED4: .word 0x00001094
	thumb_func_end ov00_021E6EBC

	thumb_func_start ov00_021E6ED8
ov00_021E6ED8: ; 0x021E6ED8
	push {r3, r4, r5, r6, r7, lr}
	ldr r7, _021E6FA0 ; =_0221A680
	add r3, r0, #0
	add r0, r1, #0
	add r6, r2, #0
	mov r4, #0
	ldr r2, [r7]
	ldr r1, _021E6FA4 ; =0x000010A0
	ldr r5, [sp, #0x18]
	str r4, [r2, r1]
	cmp r3, #0
	bne _021E6F9E
	cmp r0, #0
	bne _021E6F92
	bl sub_0203993C
	bl sub_02034098
	cmp r0, #0
	beq _021E6F08
	sub r0, r4, #1
	cmp r5, r0
	bne _021E6F08
	mov r4, #1
_021E6F08:
	ldr r0, _021E6FA0 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6FA8 ; =0x00000FBC
	ldr r1, [r1, r0]
	cmp r1, #0
	beq _021E6F1E
	add r0, r5, #0
	blx r1
	cmp r0, #0
	bne _021E6F1E
	mov r4, #1
_021E6F1E:
	ldr r0, _021E6FA0 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6FAC ; =0x000010E0
	ldrb r0, [r1, r0]
	cmp r0, #0
	bne _021E6F2E
	cmp r4, #0
	beq _021E6F66
_021E6F2E:
	bl DWC_GetAIDBitmap
	ldr r1, _021E6FA0 ; =_0221A680
	ldr r2, [r1]
	ldr r1, _021E6FB0 ; =0x000010D8
	ldr r1, [r2, r1]
	mvn r1, r1
	and r0, r1
	str r0, [sp]
	bl DWC_GetAIDBitmap
	add r4, r0, #0
	ldr r0, [sp]
	cmp r0, #0
	beq _021E6F66
	add r0, sp, #0
	bl DWC_CloseConnectionHardBitmap
	ldr r0, [sp]
	eor r0, r4
	cmp r0, #1
	bne _021E6F9E
	ldr r0, _021E6FA0 ; =_0221A680
	mov r2, #6
	ldr r1, [r0]
	ldr r0, _021E6FB4 ; =0x00001070
	str r2, [r1, r0]
	pop {r3, r4, r5, r6, r7, pc}
_021E6F66:
	ldr r0, _021E6FA0 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6FB8 ; =0x00001094
	str r5, [r1, r0]
	bl DWC_GetAIDBitmap
	ldr r2, _021E6FA0 ; =_0221A680
	ldr r1, _021E6FB0 ; =0x000010D8
	ldr r3, [r2]
	str r0, [r3, r1]
	ldr r2, [r2]
	ldr r0, [r2, r1]
	cmp r0, #1
	bne _021E6F8A
	mov r0, #6
	sub r1, #0x68
	str r0, [r2, r1]
	pop {r3, r4, r5, r6, r7, pc}
_021E6F8A:
	add r0, r5, #0
	bl ov00_021E6388
	pop {r3, r4, r5, r6, r7, pc}
_021E6F92:
	cmp r6, #0
	bne _021E6F9E
	ldr r0, [r7]
	sub r2, r4, #1
	sub r1, #8
	str r2, [r0, r1]
_021E6F9E:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E6FA0: .word _0221A680
_021E6FA4: .word 0x000010A0
_021E6FA8: .word 0x00000FBC
_021E6FAC: .word 0x000010E0
_021E6FB0: .word 0x000010D8
_021E6FB4: .word 0x00001070
_021E6FB8: .word 0x00001094
	thumb_func_end ov00_021E6ED8

	thumb_func_start ov00_021E6FBC
ov00_021E6FBC: ; 0x021E6FBC
	push {r4, lr}
	ldr r2, _021E6FD8 ; =_0221A680
	mov r4, #0
	ldr r3, [r2]
	ldr r2, _021E6FDC ; =0x000010A0
	cmp r0, #0
	str r4, [r3, r2]
	bne _021E6FD6
	cmp r1, #0
	bne _021E6FD6
	ldr r0, [sp, #8]
	bl ov00_021E6388
_021E6FD6:
	pop {r4, pc}
	.balign 4, 0
_021E6FD8: .word _0221A680
_021E6FDC: .word 0x000010A0
	thumb_func_end ov00_021E6FBC

	thumb_func_start ov00_021E6FE0
ov00_021E6FE0: ; 0x021E6FE0
	push {r3, lr}
	ldr r2, _021E7004 ; =_0221A680
	ldr r1, _021E7008 ; =0x00001098
	ldr r3, [r2]
	str r0, [r3, r1]
	ldr r3, [r2]
	add r2, r1, #0
	sub r2, #0xe4
	ldr r2, [r3, r2]
	cmp r2, #0
	beq _021E7000
	sub r1, #0xe0
	lsl r0, r0, #0x10
	ldr r1, [r3, r1]
	lsr r0, r0, #0x10
	blx r2
_021E7000:
	pop {r3, pc}
	nop
_021E7004: .word _0221A680
_021E7008: .word 0x00001098
	thumb_func_end ov00_021E6FE0

	thumb_func_start ov00_021E700C
ov00_021E700C: ; 0x021E700C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x18
	ldr r0, _021E7074 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	bl DWC_CheckHasProfile
	cmp r0, #0
	bne _021E7034
	ldr r0, _021E7074 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	add r1, sp, #0xc
	bl DWC_CreateExchangeToken
	b _021E7044
_021E7034:
	ldr r0, _021E7074 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	add r1, sp, #0
	bl DWC_CreateExchangeToken
_021E7044:
	mov r4, #0
	mov r7, #1
	ldr r6, _021E7074 ; =_0221A680
	add r5, r4, #0
	lsl r7, r7, #8
_021E704E:
	mov r0, #1
	ldr r1, [r6]
	lsl r0, r0, #8
	ldr r0, [r1, r0]
	add r0, r0, r5
	bl DWC_GetFriendDataType
	ldr r0, [r6]
	ldr r0, [r0, r7]
	add r0, r0, r5
	bl DWC_IsBuddyFriendData
	add r4, r4, #1
	add r5, #0xc
	cmp r4, #0x20
	blt _021E704E
	add sp, #0x18
	pop {r3, r4, r5, r6, r7, pc}
	nop
_021E7074: .word _0221A680
	thumb_func_end ov00_021E700C

	thumb_func_start ov00_021E7078
ov00_021E7078: ; 0x021E7078
	ldr r3, _021E707C ; =ov00_021E7AA4
	bx r3
	.balign 4, 0
_021E707C: .word ov00_021E7AA4
	thumb_func_end ov00_021E7078

	thumb_func_start ov00_021E7080
ov00_021E7080: ; 0x021E7080
	ldr r0, _021E7094 ; =_0221A680
	ldr r1, [r0]
	cmp r1, #0
	beq _021E708E
	ldr r0, _021E7098 ; =0x0000109C
	ldr r0, [r1, r0]
	bx lr
_021E708E:
	mov r0, #0
	bx lr
	nop
_021E7094: .word _0221A680
_021E7098: .word 0x0000109C
	thumb_func_end ov00_021E7080

	thumb_func_start ov00_021E709C
ov00_021E709C: ; 0x021E709C
	ldr r0, _021E70B0 ; =_0221A680
	ldr r1, [r0]
	cmp r1, #0
	beq _021E70AA
	ldr r0, _021E70B4 ; =0x00001098
	ldr r0, [r1, r0]
	bx lr
_021E70AA:
	mov r0, #0
	bx lr
	nop
_021E70B0: .word _0221A680
_021E70B4: .word 0x00001098
	thumb_func_end ov00_021E709C

	thumb_func_start ov00_021E70B8
ov00_021E70B8: ; 0x021E70B8
	ldr r1, _021E70C4 ; =_0221A680
	ldr r2, [r1]
	ldr r1, _021E70C8 ; =0x0000109C
	str r0, [r2, r1]
	bx lr
	nop
_021E70C4: .word _0221A680
_021E70C8: .word 0x0000109C
	thumb_func_end ov00_021E70B8

	thumb_func_start ov00_021E70CC
ov00_021E70CC: ; 0x021E70CC
	ldr r1, _021E70D8 ; =_0221A680
	ldr r2, [r1]
	ldr r1, _021E70DC ; =0x000010D6
	strh r0, [r2, r1]
	bx lr
	nop
_021E70D8: .word _0221A680
_021E70DC: .word 0x000010D6
	thumb_func_end ov00_021E70CC

	thumb_func_start ov00_021E70E0
ov00_021E70E0: ; 0x021E70E0
	ldr r0, _021E70EC ; =_0221A680
	mov r2, #2
	ldr r1, [r0]
	ldr r0, _021E70F0 ; =0x000010E0
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E70EC: .word _0221A680
_021E70F0: .word 0x000010E0
	thumb_func_end ov00_021E70E0

	thumb_func_start ov00_021E70F4
ov00_021E70F4: ; 0x021E70F4
	push {r3, lr}
	ldr r0, _021E7124 ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E7128 ; =0x000010E0
	ldrb r1, [r2, r0]
	cmp r1, #0
	bne _021E710E
	mov r1, #1
	strb r1, [r2, r0]
	ldr r0, _021E712C ; =ov00_021E70E0
	mov r1, #0
	bl DWC_StopSCMatchingAsync
_021E710E:
	ldr r0, _021E7124 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E7128 ; =0x000010E0
	ldrb r0, [r1, r0]
	cmp r0, #2
	bne _021E711E
	mov r0, #1
	pop {r3, pc}
_021E711E:
	mov r0, #0
	pop {r3, pc}
	nop
_021E7124: .word _0221A680
_021E7128: .word 0x000010E0
_021E712C: .word ov00_021E70E0
	thumb_func_end ov00_021E70F4

	thumb_func_start ov00_021E7130
ov00_021E7130: ; 0x021E7130
	ldr r0, _021E713C ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E7140 ; =0x000010E0
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E713C: .word _0221A680
_021E7140: .word 0x000010E0
	thumb_func_end ov00_021E7130

	thumb_func_start ov00_021E7144
ov00_021E7144: ; 0x021E7144
	ldr r3, _021E7148 ; =DWC_GetNumConnectionHost
	bx r3
	.balign 4, 0
_021E7148: .word DWC_GetNumConnectionHost
	thumb_func_end ov00_021E7144

	thumb_func_start ov00_021E714C
ov00_021E714C: ; 0x021E714C
	push {r4, lr}
	cmp r0, #0
	beq _021E71B4
	ldr r2, _021E7208 ; =_0221A680
	ldr r0, _021E720C ; =0x00001088
	ldr r3, [r2]
	mov r4, #0xb
	str r4, [r3, r0]
	ldr r2, [r2]
	sub r0, #0xf0
	ldr r0, [r2, r0]
	cmp r0, #0
	bne _021E7204
	add r0, r1, #0
	ldr r1, _021E7210 ; =0x0000F020
	bl Heap_Alloc
	ldr r2, _021E7208 ; =_0221A680
	ldr r1, _021E7214 ; =0x00000F98
	ldr r3, [r2]
	str r0, [r3, r1]
	ldr r0, [r2]
	mov r2, #0
	ldr r0, [r0, r1]
	mov r1, #0x1f
	add r0, #0x1f
	bic r0, r1
	mov r1, #0xf
	lsl r1, r1, #0xc
	bl NNS_FndCreateExpHeapEx
	ldr r2, _021E7208 ; =_0221A680
	ldr r1, _021E7218 ; =0x00000F9C
	ldr r3, [r2]
	str r0, [r3, r1]
	ldr r0, [r2]
	ldr r0, [r0, r1]
	mov r1, #0x10
	bl NNS_FndSetGroupIDForExpHeap
	ldr r0, _021E7208 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E7218 ; =0x00000F9C
	ldr r0, [r1, r0]
	bl NNS_FndGetTotalFreeSizeForExpHeap
	ldr r1, _021E7208 ; =_0221A680
	ldr r2, [r1]
	mov r1, #0xfa
	lsl r1, r1, #4
	str r0, [r2, r1]
	pop {r4, pc}
_021E71B4:
	ldr r2, _021E7208 ; =_0221A680
	ldr r0, _021E721C ; =0x00001084
	ldr r4, [r2]
	add r1, r0, #4
	ldr r3, [r4, r0]
	str r3, [r4, r1]
	add r1, r0, #0
	ldr r4, [r2]
	sub r1, #0xec
	ldr r1, [r4, r1]
	cmp r1, #0
	beq _021E7204
	sub r0, #0xe8
	ldr r0, [r4, r0]
	bl NNS_FndGetTotalFreeSizeForExpHeap
	mov r1, #0xfa
	lsl r1, r1, #4
	ldr r2, [r4, r1]
	cmp r2, r0
	beq _021E71E6
	mov r0, #1
	bl sub_02039AD8
	pop {r4, pc}
_021E71E6:
	sub r0, r1, #4
	ldr r0, [r4, r0]
	bl NNS_FndDestroyExpHeap
	ldr r0, _021E7208 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E7214 ; =0x00000F98
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _021E7208 ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E7214 ; =0x00000F98
	str r2, [r1, r0]
_021E7204:
	pop {r4, pc}
	nop
_021E7208: .word _0221A680
_021E720C: .word 0x00001088
_021E7210: .word 0x0000F020
_021E7214: .word 0x00000F98
_021E7218: .word 0x00000F9C
_021E721C: .word 0x00001084
	thumb_func_end ov00_021E714C

	thumb_func_start ov00_021E7220
ov00_021E7220: ; 0x021E7220
	ldr r1, _021E722C ; =_0221A680
	ldr r2, [r1]
	ldr r1, _021E7230 ; =0x000010E5
	strb r0, [r2, r1]
	bx lr
	nop
_021E722C: .word _0221A680
_021E7230: .word 0x000010E5
	thumb_func_end ov00_021E7220

	thumb_func_start ov00_021E7234
ov00_021E7234: ; 0x021E7234
	push {r4, lr}
	ldr r1, _021E7274 ; =_0221A680
	lsl r4, r0, #2
	ldr r3, [r1]
	mov r1, #0x3e
	add r2, r3, r4
	lsl r1, r1, #6
	ldr r1, [r2, r1]
	cmp r1, #0
	beq _021E7270
	add r2, r3, r0
	ldr r0, _021E7278 ; =0x000010E1
	ldrb r0, [r2, r0]
	cmp r0, #1
	bne _021E725A
	add r0, r1, #0
	bl Heap_Free
	b _021E7262
_021E725A:
	mov r0, #0
	add r2, r0, #0
	bl ov00_021E6638
_021E7262:
	ldr r0, _021E7274 ; =_0221A680
	mov r2, #0
	ldr r0, [r0]
	add r1, r0, r4
	mov r0, #0x3e
	lsl r0, r0, #6
	str r2, [r1, r0]
_021E7270:
	pop {r4, pc}
	nop
_021E7274: .word _0221A680
_021E7278: .word 0x000010E1
	thumb_func_end ov00_021E7234

	thumb_func_start ov00_021E727C
ov00_021E727C: ; 0x021E727C
	push {r3, r4, r5, lr}
	add r5, r0, #0
	bl ov00_021E7234
	ldr r0, _021E72F4 ; =_0221A680
	lsl r4, r5, #2
	ldr r2, [r0]
	mov r0, #0x3e
	add r1, r2, r4
	lsl r0, r0, #6
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E72F0
	ldr r1, _021E72F8 ; =0x00001088
	ldr r0, [r2, r1]
	cmp r0, #0xb
	bne _021E72B4
	sub r1, #0x68
	bl Heap_Alloc
	ldr r2, _021E72F4 ; =_0221A680
	ldr r1, [r2]
	add r3, r1, r4
	mov r1, #0x3e
	lsl r1, r1, #6
	str r0, [r3, r1]
	mov r3, #1
	b _021E72CC
_021E72B4:
	mov r0, #0
	sub r1, #0x88
	mov r2, #0x20
	bl ov00_021E65D4
	ldr r2, _021E72F4 ; =_0221A680
	ldr r1, [r2]
	add r3, r1, r4
	mov r1, #0x3e
	lsl r1, r1, #6
	str r0, [r3, r1]
	mov r3, #0
_021E72CC:
	ldr r0, [r2]
	mov r2, #0x3e
	add r1, r0, r5
	ldr r0, _021E72FC ; =0x000010E1
	lsl r2, r2, #6
	strb r3, [r1, r0]
	ldr r1, _021E72F4 ; =_0221A680
	lsl r0, r5, #0x18
	ldr r1, [r1]
	mov r3, #0x1f
	add r1, r1, r4
	ldr r1, [r1, r2]
	lsr r0, r0, #0x18
	add r1, #0x1f
	bic r1, r3
	add r2, #0x80
	bl DWC_SetRecvBuffer
_021E72F0:
	pop {r3, r4, r5, pc}
	nop
_021E72F4: .word _0221A680
_021E72F8: .word 0x00001088
_021E72FC: .word 0x000010E1
	thumb_func_end ov00_021E727C

	thumb_func_start ov00_021E7300
ov00_021E7300: ; 0x021E7300
	push {r4, lr}
	mov r4, #0
_021E7304:
	add r0, r4, #0
	bl ov00_021E7234
	add r4, r4, #1
	cmp r4, #4
	blt _021E7304
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov00_021E7300

	thumb_func_start ov00_021E7314
ov00_021E7314: ; 0x021E7314
	ldr r0, _021E7320 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E7324 ; =0x000010E6
	ldrb r0, [r1, r0]
	bx lr
	nop
_021E7320: .word _0221A680
_021E7324: .word 0x000010E6
	thumb_func_end ov00_021E7314

	thumb_func_start ov00_021E7328
ov00_021E7328: ; 0x021E7328
	ldr r0, _021E7334 ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E7338 ; =0x000010E6
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E7334: .word _0221A680
_021E7338: .word 0x000010E6
	thumb_func_end ov00_021E7328

	thumb_func_start ov00_021E733C
ov00_021E733C: ; 0x021E733C
	push {r3, r4, r5, lr}
	bl MIC_Init
	bl PM_Init
	mov r0, #1
	bl PM_SetAmp
	mov r0, #3
	bl PM_SetAmpGain
	ldr r0, _021E73CC ; =_0221A684
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r3, _021E73D0 ; =0x00001A78
	add r5, r2, #0
	str r2, [r1, r3]
	add r1, r3, #0
	ldr r4, [r0, #4]
	add r1, #0xc
	str r2, [r4, r1]
	ldr r4, [r0, #4]
	add r1, r3, #4
	str r2, [r4, r1]
	add r1, r3, #0
	ldr r4, [r0, #4]
	add r1, #8
	str r2, [r4, r1]
	ldr r1, [r0, #4]
	add r3, #0x10
	str r2, [r1, r3]
	ldr r3, _021E73D4 ; =0x00001A8C
	add r1, r2, #0
_021E737E:
	ldr r4, [r0, #4]
	add r2, r2, #1
	add r4, r4, r5
	add r5, r5, #2
	strh r1, [r4, r3]
	cmp r2, #0x10
	blt _021E737E
	ldr r0, _021E73CC ; =_0221A684
	ldr r2, [r0, #4]
	ldr r0, _021E73D8 ; =0x00001AAC
	str r1, [r2, r0]
	mov r0, #1
	bl VCT_EnableVAD
	bl NNS_SndInit
	ldr r0, _021E73CC ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E73DC ; =0x000019F8
	add r0, r1, r0
	bl NNS_SndStrmInit
	ldr r1, _021E73CC ; =_0221A684
	mov r0, #0
	ldr r2, [r1, #4]
	ldr r1, _021E73E0 ; =0x0000110C
	add r1, r2, r1
	mov r2, #0x22
	lsl r2, r2, #6
	bl MIi_CpuClearFast
	ldr r0, _021E73CC ; =_0221A684
	mov r1, #0
	str r1, [r0]
	mov r0, #1
	bl VCT_EnableEchoCancel
	pop {r3, r4, r5, pc}
	nop
_021E73CC: .word _0221A684
_021E73D0: .word 0x00001A78
_021E73D4: .word 0x00001A8C
_021E73D8: .word 0x00001AAC
_021E73DC: .word 0x000019F8
_021E73E0: .word 0x0000110C
	thumb_func_end ov00_021E733C

	thumb_func_start ov00_021E73E4
ov00_021E73E4: ; 0x021E73E4
	bx lr
	.balign 4, 0
	thumb_func_end ov00_021E73E4

	thumb_func_start ov00_021E73E8
ov00_021E73E8: ; 0x021E73E8
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	add r4, r2, #0
	add r6, r3, #0
	ldr r7, [sp, #0x1c]
	cmp r0, #0
	bne _021E7410
	mov r7, #0
	cmp r5, #0
	bls _021E748A
_021E73FC:
	ldr r0, [r4]
	mov r1, #0
	add r2, r6, #0
	bl MI_CpuFill8
	add r7, r7, #1
	add r4, r4, #4
	cmp r7, r5
	blo _021E73FC
	pop {r3, r4, r5, r6, r7, pc}
_021E7410:
	ldr r0, _021E748C ; =_0221A684
	ldr r1, _021E7490 ; =0x00001A59
	ldr r0, [r0, #4]
	ldrb r2, [r0, r1]
	cmp r2, #0
	beq _021E7432
	add r1, r1, #3
	add r0, r0, r1
	ldr r1, _021E7494 ; =ov00_021E73E4
	mov r2, #0
	bl MIC_StartAutoSamplingAsync
	ldr r1, _021E748C ; =_0221A684
	mov r0, #0
	ldr r2, [r1, #4]
	ldr r1, _021E7490 ; =0x00001A59
	strb r0, [r2, r1]
_021E7432:
	bl MIC_GetLastSamplingAddress
	sub r0, r0, r7
	cmp r0, r6
	bhs _021E743E
	add r7, r7, r6
_021E743E:
	ldr r0, _021E7498 ; =0x027FFFA8
	ldrh r1, [r0]
	mov r0, #2
	lsl r0, r0, #0xe
	and r0, r1
	asr r0, r0, #0xf
	beq _021E7454
	ldr r0, _021E748C ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E749C ; =0x0000110C
	add r7, r1, r0
_021E7454:
	ldr r0, _021E748C ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E74A0 ; =0x000019F0
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E7468
	add r0, r7, #0
	add r1, r6, #0
	bl VCT_SendAudio
_021E7468:
	mov r7, #0
	cmp r5, #0
	bls _021E7480
_021E746E:
	ldr r0, [r4]
	add r1, r6, #0
	mov r2, #0
	bl VCT_ReceiveAudio
	add r7, r7, #1
	add r4, r4, #4
	cmp r7, r5
	blo _021E746E
_021E7480:
	ldr r0, _021E748C ; =_0221A684
	mov r2, #2
	ldr r1, [r0, #4]
	ldr r0, _021E74A4 ; =0x00001A58
	strb r2, [r1, r0]
_021E748A:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E748C: .word _0221A684
_021E7490: .word 0x00001A59
_021E7494: .word ov00_021E73E4
_021E7498: .word 0x027FFFA8
_021E749C: .word 0x0000110C
_021E74A0: .word 0x000019F0
_021E74A4: .word 0x00001A58
	thumb_func_end ov00_021E73E8

	thumb_func_start ov00_021E74A8
ov00_021E74A8: ; 0x021E74A8
	push {r4, lr}
	ldr r1, _021E74F4 ; =_0221A684
	ldr r2, [r1, #4]
	ldr r1, _021E74F8 ; =0x00001A54
	ldr r4, [r2, r1]
	cmp r4, #0
	bne _021E74CA
	bl VCT_CreateSession
	add r4, r0, #0
	bne _021E74C2
	mov r0, #0
	pop {r4, pc}
_021E74C2:
	mov r1, #0
	bl VCT_Request
	b _021E74D2
_021E74CA:
	add r0, r4, #0
	mov r1, #0
	bl VCT_Request
_021E74D2:
	cmp r0, #0
	beq _021E74E8
	add r0, r4, #0
	bl VCT_DeleteSession
	ldr r1, _021E74F4 ; =_0221A684
	mov r0, #0
	ldr r2, [r1, #4]
	ldr r1, _021E74F8 ; =0x00001A54
	str r0, [r2, r1]
	pop {r4, pc}
_021E74E8:
	ldr r0, _021E74F4 ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E74F8 ; =0x00001A54
	str r4, [r1, r0]
	mov r0, #1
	pop {r4, pc}
	.balign 4, 0
_021E74F4: .word _0221A684
_021E74F8: .word 0x00001A54
	thumb_func_end ov00_021E74A8

	thumb_func_start ov00_021E74FC
ov00_021E74FC: ; 0x021E74FC
	push {r3, lr}
	ldr r0, _021E753C ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7540 ; =0x00001A54
	ldr r0, [r1, r0]
	cmp r0, #0
	beq _021E7536
	ldr r1, [r0, #0xc]
	cmp r1, #4
	bne _021E7536
	mov r1, #0
	bl VCT_Response
	cmp r0, #0
	beq _021E751E
	mov r0, #0
	pop {r3, pc}
_021E751E:
	ldr r0, _021E753C ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7540 ; =0x00001A54
	ldr r0, [r1, r0]
	bl VCT_StartStreaming
	cmp r0, #0
	beq _021E7532
	mov r0, #1
	pop {r3, pc}
_021E7532:
	mov r0, #0
	pop {r3, pc}
_021E7536:
	mov r0, #0
	pop {r3, pc}
	nop
_021E753C: .word _0221A684
_021E7540: .word 0x00001A54
	thumb_func_end ov00_021E74FC

	thumb_func_start ov00_021E7544
ov00_021E7544: ; 0x021E7544
	push {r3, lr}
	cmp r1, #7
	beq _021E755C
	cmp r1, #9
	beq _021E7554
	cmp r1, #0xc
	beq _021E7564
	pop {r3, pc}
_021E7554:
	add r0, r2, #0
	bl ov00_021E7638
	pop {r3, pc}
_021E755C:
	add r0, r2, #0
	bl VCT_StartStreaming
	pop {r3, pc}
_021E7564:
	add r0, r2, #0
	bl ov00_021E7638
	pop {r3, pc}
	thumb_func_end ov00_021E7544

	thumb_func_start ov00_021E756C
ov00_021E756C: ; 0x021E756C
	push {r4, lr}
	add r4, r2, #0
	cmp r1, #0xc
	bhi _021E7624
	add r0, r1, r1
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E7580: ; jump table
	.short _021E7624 - _021E7580 - 2 ; case 0
	.short _021E759A - _021E7580 - 2 ; case 1
	.short _021E7616 - _021E7580 - 2 ; case 2
	.short _021E761E - _021E7580 - 2 ; case 3
	.short _021E75DA - _021E7580 - 2 ; case 4
	.short _021E7624 - _021E7580 - 2 ; case 5
	.short _021E7624 - _021E7580 - 2 ; case 6
	.short _021E75EA - _021E7580 - 2 ; case 7
	.short _021E75BA - _021E7580 - 2 ; case 8
	.short _021E75CE - _021E7580 - 2 ; case 9
	.short _021E7624 - _021E7580 - 2 ; case 10
	.short _021E761E - _021E7580 - 2 ; case 11
	.short _021E761E - _021E7580 - 2 ; case 12
_021E759A:
	ldr r0, _021E7628 ; =_0221A684
	ldr r2, [r0, #4]
	ldr r0, _021E762C ; =0x00001A54
	ldr r1, [r2, r0]
	cmp r1, #0
	beq _021E75B6
	add r0, r4, #0
	mov r1, #3
	bl VCT_Response
	add r0, r4, #0
	bl VCT_DeleteSession
	pop {r4, pc}
_021E75B6:
	str r4, [r2, r0]
	pop {r4, pc}
_021E75BA:
	add r0, r4, #0
	mov r1, #0
	bl VCT_Response
	add r0, r4, #0
	bl ov00_021E7638
	bl ov00_021E6A4C
	pop {r4, pc}
_021E75CE:
	add r0, r4, #0
	bl ov00_021E7638
	bl ov00_021E6A4C
	pop {r4, pc}
_021E75DA:
	add r0, r4, #0
	mov r1, #4
	bl VCT_Response
	add r0, r4, #0
	bl ov00_021E7638
	pop {r4, pc}
_021E75EA:
	ldr r0, _021E7628 ; =_0221A684
	ldr r2, [r4]
	ldr r1, [r0, #4]
	ldr r0, _021E7630 ; =0x000019E8
	ldr r0, [r1, r0]
	cmp r2, r0
	beq _021E7600
	add r0, r4, #0
	bl ov00_021E7638
	pop {r4, pc}
_021E7600:
	add r0, r4, #0
	bl VCT_StartStreaming
	cmp r0, #0
	beq _021E7624
	ldr r0, _021E7628 ; =_0221A684
	mov r2, #2
	ldr r1, [r0, #4]
	ldr r0, _021E7634 ; =0x000019EC
	str r2, [r1, r0]
	pop {r4, pc}
_021E7616:
	add r0, r4, #0
	bl ov00_021E7638
	pop {r4, pc}
_021E761E:
	add r0, r4, #0
	bl ov00_021E7638
_021E7624:
	pop {r4, pc}
	nop
_021E7628: .word _0221A684
_021E762C: .word 0x00001A54
_021E7630: .word 0x000019E8
_021E7634: .word 0x000019EC
	thumb_func_end ov00_021E756C

	thumb_func_start ov00_021E7638
ov00_021E7638: ; 0x021E7638
	push {r4, lr}
	add r4, r0, #0
	bl VCT_StopStreaming
	add r0, r4, #0
	bl VCT_DeleteSession
	ldr r0, _021E7654 ; =_0221A684
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r0, _021E7658 ; =0x00001A54
	str r2, [r1, r0]
	pop {r4, pc}
	nop
_021E7654: .word _0221A684
_021E7658: .word 0x00001A54
	thumb_func_end ov00_021E7638

	thumb_func_start ov00_021E765C
ov00_021E765C: ; 0x021E765C
	push {r4, r5, r6, lr}
	bl OS_GetTick
	add r4, r0, #0
	ldr r0, _021E778C ; =_0221A684
	add r5, r1, #0
	ldr r0, [r0, #8]
	sub r1, r4, r0
	mov r0, #0xfa
	lsl r0, r0, #8
	mul r0, r1
	ldr r1, _021E7790 ; =0x000082EA
	bl _u32_div_f
	ldr r1, _021E778C ; =_0221A684
	ldr r3, _021E7794 ; =0x0000411A
	ldr r2, [r1]
	sub r0, r0, r3
	add r2, r2, r0
	ldr r0, _021E7798 ; =0xFFFFD8F0
	str r2, [r1]
	cmp r2, r0
	bge _021E768E
	mov r0, #0
	str r0, [r1]
_021E768E:
	ldr r0, _021E778C ; =_0221A684
	str r4, [r0, #8]
	str r5, [r0, #0xc]
	bl VCT_Main
	ldr r4, _021E778C ; =_0221A684
	ldr r0, _021E7794 ; =0x0000411A
	ldr r1, [r4]
	cmp r1, r0
	blt _021E76B4
	add r6, r0, #0
	add r5, r0, #0
_021E76A6:
	bl VCT_Main
	ldr r0, [r4]
	sub r0, r0, r6
	str r0, [r4]
	cmp r0, r5
	bge _021E76A6
_021E76B4:
	ldr r0, _021E778C ; =_0221A684
	ldr r2, [r0, #4]
	mov r0, #0x6a
	lsl r0, r0, #6
	ldr r1, [r2, r0]
	cmp r1, #0
	beq _021E7708
	sub r0, r0, #4
	ldr r0, [r2, r0]
	cmp r0, #3
	bhi _021E76FC
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E76D6: ; jump table
	.short _021E76DE - _021E76D6 - 2 ; case 0
	.short _021E76E6 - _021E76D6 - 2 ; case 1
	.short _021E76EE - _021E76D6 - 2 ; case 2
	.short _021E76F6 - _021E76D6 - 2 ; case 3
_021E76DE:
	mov r0, #3
	bl PM_SetAmpGain
	b _021E76FC
_021E76E6:
	mov r0, #2
	bl PM_SetAmpGain
	b _021E76FC
_021E76EE:
	mov r0, #1
	bl PM_SetAmpGain
	b _021E76FC
_021E76F6:
	mov r0, #0
	bl PM_SetAmpGain
_021E76FC:
	ldr r0, _021E778C ; =_0221A684
	mov r2, #0
	ldr r1, [r0, #4]
	mov r0, #0x6a
	lsl r0, r0, #6
	str r2, [r1, r0]
_021E7708:
	ldr r3, _021E778C ; =_0221A684
	ldr r2, _021E779C ; =0x000019E8
	ldr r0, [r3, #4]
	ldr r1, [r0, r2]
	cmp r1, #3
	beq _021E7788
	add r1, r2, #4
	ldr r1, [r0, r1]
	cmp r1, #0
	beq _021E7724
	cmp r1, #1
	beq _021E7768
	cmp r1, #2
	pop {r4, r5, r6, pc}
_021E7724:
	bl ov00_021E6964
	cmp r0, #0
	bne _021E774A
	mov r0, #1
	bl ov00_021E74A8
	cmp r0, #0
	beq _021E7788
	ldr r1, _021E778C ; =_0221A684
	ldr r0, _021E77A0 ; =0x000019EC
	ldr r2, [r1, #4]
	mov r3, #1
	str r3, [r2, r0]
	ldr r1, [r1, #4]
	mov r2, #0x3c
	add r0, #0x6e
	strh r2, [r1, r0]
	pop {r4, r5, r6, pc}
_021E774A:
	bl ov00_021E6964
	cmp r0, #1
	bne _021E7788
	mov r0, #0
	bl ov00_021E74FC
	cmp r0, #0
	beq _021E7788
	ldr r0, _021E778C ; =_0221A684
	mov r2, #2
	ldr r1, [r0, #4]
	ldr r0, _021E77A0 ; =0x000019EC
	str r2, [r1, r0]
	pop {r4, r5, r6, pc}
_021E7768:
	add r1, r2, #0
	add r1, #0x72
	ldrh r1, [r0, r1]
	sub r4, r1, #1
	add r1, r2, #0
	add r1, #0x72
	strh r4, [r0, r1]
	add r0, r2, #0
	ldr r3, [r3, #4]
	add r0, #0x72
	ldrh r0, [r3, r0]
	cmp r0, #0
	bne _021E7788
	mov r1, #0
	add r0, r2, #4
	str r1, [r3, r0]
_021E7788:
	pop {r4, r5, r6, pc}
	nop
_021E778C: .word _0221A684
_021E7790: .word 0x000082EA
_021E7794: .word 0x0000411A
_021E7798: .word 0xFFFFD8F0
_021E779C: .word 0x000019E8
_021E77A0: .word 0x000019EC
	thumb_func_end ov00_021E765C

	thumb_func_start ov00_021E77A4
ov00_021E77A4: ; 0x021E77A4
	push {r3, lr}
	ldr r3, _021E77C8 ; =_0221A684
	ldr r3, [r3, #4]
	cmp r3, #0
	bne _021E77B2
	mov r0, #0
	pop {r3, pc}
_021E77B2:
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	bl VCT_HandleData
	cmp r0, #0
	beq _021E77C2
	mov r0, #1
	pop {r3, pc}
_021E77C2:
	mov r0, #0
	pop {r3, pc}
	nop
_021E77C8: .word _0221A684
	thumb_func_end ov00_021E77A4

	thumb_func_start ov00_021E77CC
ov00_021E77CC: ; 0x021E77CC
	push {r4, r5, r6, lr}
	add r4, r2, #0
	add r4, #0x20
	add r5, r0, #0
	add r6, r1, #0
	add r0, r3, #0
	add r1, r4, #0
	bl Heap_Alloc
	str r0, [r5]
	mov r1, #0
	add r2, r4, #0
	bl MI_CpuFill8
	ldr r1, [r5]
	mov r0, #0x1f
	add r1, #0x1f
	bic r1, r0
	str r1, [r6]
	pop {r4, r5, r6, pc}
	thumb_func_end ov00_021E77CC

	thumb_func_start ov00_021E77F4
ov00_021E77F4: ; 0x021E77F4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x38
	add r5, r0, #0
	add r6, r1, #0
	add r0, sp, #0x14
	mov r1, #0
	strb r1, [r0]
	strb r1, [r0, #1]
	strb r1, [r0, #2]
	ldr r0, _021E797C ; =_0221A684
	add r4, r2, #0
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _021E7858
	str r1, [sp, #0x10]
	ldr r1, _021E7980 ; =_0221A688
	ldr r2, _021E7984 ; =0x00001AB0
	add r0, sp, #0x10
	add r3, r5, #0
	bl ov00_021E77CC
	ldr r0, _021E797C ; =_0221A684
	mov r2, #0x22
	ldr r3, [sp, #0x10]
	ldr r1, [r0, #4]
	lsl r2, r2, #6
	str r3, [r1, r2]
	ldr r1, [r0, #4]
	add r0, r2, #0
	add r0, #8
	add r2, r2, #4
	add r0, r1, r0
	add r1, r1, r2
	mov r2, #0x8f
	lsl r2, r2, #6
	mul r2, r4
	add r2, #0x20
	add r3, r5, #0
	bl ov00_021E77CC
	ldr r1, _021E797C ; =_0221A684
	ldr r0, _021E7988 ; =0x000019F4
	ldr r2, [r1, #4]
	str r5, [r2, r0]
	ldr r1, [r1, #4]
	mov r2, #0
	sub r0, #0x68
	str r2, [r1, r0]
	bl ov00_021E733C
_021E7858:
	ldr r3, _021E797C ; =_0221A684
	mov r5, #0x22
	ldr r0, [r3, #4]
	ldr r2, _021E798C ; =0x00001A5C
	mov r1, #3
	str r1, [r0, r2]
	ldr r1, [r3, #4]
	add r0, r2, #4
	str r1, [r1, r0]
	add r0, r2, #0
	ldr r1, [r3, #4]
	lsl r5, r5, #6
	add r0, #8
	str r5, [r1, r0]
	mov r5, #0x41
	add r0, r2, #0
	ldr r1, [r3, #4]
	lsl r5, r5, #6
	add r0, #0xc
	str r5, [r1, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	mov r1, #1
	add r0, #0x10
	str r1, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	mov r7, #0
	add r0, #0x14
	str r7, [r5, r0]
	add r0, r2, #0
	ldr r5, [r3, #4]
	add r0, #0x18
	str r7, [r5, r0]
	sub r0, r2, #3
	ldr r5, [r3, #4]
	sub r2, #0x64
	strb r1, [r5, r0]
	ldr r0, [r3, #4]
	add r0, r0, r2
	add r2, sp, #0x14
	bl NNS_SndStrmAllocChannel
	ldr r0, _021E797C ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7990 ; =0x000019F8
	add r0, r1, r0
	add r1, r7, #0
	bl NNS_SndStrmSetVolume
	ldr r0, _021E797C ; =_0221A684
	ldr r3, _021E7994 ; =0x0000088C
	ldr r2, [r0, #4]
	mov r0, #0x41
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	ldr r0, _021E7998 ; =ov00_021E73E8
	mov r1, #1
	str r0, [sp, #8]
	ldr r0, _021E7990 ; =0x000019F8
	str r2, [sp, #0xc]
	add r0, r2, r0
	add r2, r2, r3
	sub r3, #0xc
	bl NNS_SndStrmSetup
	ldr r1, _021E797C ; =_0221A684
	ldr r0, _021E799C ; =0x000019EC
	ldr r2, [r1, #4]
	add r3, r7, #0
	str r3, [r2, r0]
	ldr r1, [r1, #4]
	add r0, #0x68
	str r3, [r1, r0]
	bl sub_0203993C
	bl sub_02034084
	cmp r0, #0
	bne _021E7900
	mov r0, #1
	str r0, [sp, #0x20]
	b _021E7904
_021E7900:
	mov r0, #3
	str r0, [sp, #0x20]
_021E7904:
	ldr r1, _021E797C ; =_0221A684
	ldr r3, [sp, #0x20]
	ldr r2, [r1, #4]
	ldr r0, _021E79A0 ; =0x000019E8
	str r3, [r2, r0]
	ldr r1, [r1, #4]
	sub r0, #0x58
	add r0, r1, r0
	str r0, [sp, #0x18]
	str r4, [sp, #0x1c]
	bl DWC_GetMyAID
	add r1, sp, #0x10
	strb r0, [r1, #0x14]
	mov r0, #0
	ldrb r1, [r1, #0x14]
	mvn r0, r0
	cmp r1, r0
	bne _021E792E
	bl GF_AssertFail
_021E792E:
	ldr r0, _021E797C ; =_0221A684
	ldr r1, _021E79A0 ; =0x000019E8
	ldr r0, [r0, #4]
	ldr r1, [r0, r1]
	cmp r1, #3
	bne _021E7940
	ldr r1, _021E79A4 ; =ov00_021E7544
	str r1, [sp, #0x30]
	b _021E7944
_021E7940:
	ldr r1, _021E79A8 ; =ov00_021E756C
	str r1, [sp, #0x30]
_021E7944:
	mov r1, #0
	str r1, [sp, #0x34]
	ldr r1, _021E79AC ; =0x00000884
	ldr r0, [r0, r1]
	str r0, [sp, #0x28]
	mov r0, #0x8f
	lsl r0, r0, #6
	mul r0, r4
	add r0, #0x20
	str r0, [sp, #0x2c]
	add r0, sp, #0x18
	bl VCT_Init
	ldr r0, _021E797C ; =_0221A684
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r0, _021E79B0 ; =0x000019F0
	str r2, [r1, r0]
	add r0, r6, #0
	bl VCT_SetCodec
	bl ov00_021E79B4
	mov r0, #1
	bl VCT_EnableEchoCancel
	add sp, #0x38
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E797C: .word _0221A684
_021E7980: .word _0221A688
_021E7984: .word 0x00001AB0
_021E7988: .word 0x000019F4
_021E798C: .word 0x00001A5C
_021E7990: .word 0x000019F8
_021E7994: .word 0x0000088C
_021E7998: .word ov00_021E73E8
_021E799C: .word 0x000019EC
_021E79A0: .word 0x000019E8
_021E79A4: .word ov00_021E7544
_021E79A8: .word ov00_021E756C
_021E79AC: .word 0x00000884
_021E79B0: .word 0x000019F0
	thumb_func_end ov00_021E77F4

	thumb_func_start ov00_021E79B4
ov00_021E79B4: ; 0x021E79B4
	ldr r0, _021E79C0 ; =_0221A684
	ldr r3, _021E79C4 ; =NNS_SndStrmStart
	ldr r1, [r0, #4]
	ldr r0, _021E79C8 ; =0x000019F8
	add r0, r1, r0
	bx r3
	.balign 4, 0
_021E79C0: .word _0221A684
_021E79C4: .word NNS_SndStrmStart
_021E79C8: .word 0x000019F8
	thumb_func_end ov00_021E79B4

	thumb_func_start ov00_021E79CC
ov00_021E79CC: ; 0x021E79CC
	push {r3, lr}
	ldr r0, _021E7A14 ; =_0221A684
	ldr r1, _021E7A18 ; =0x00001A54
	ldr r2, [r0, #4]
	ldr r0, [r2, r1]
	cmp r0, #0
	beq _021E79E2
	sub r1, #0x68
	ldr r1, [r2, r1]
	cmp r1, #0
	bne _021E79E8
_021E79E2:
	bl ov00_021E6A4C
	pop {r3, pc}
_021E79E8:
	cmp r1, #1
	bne _021E79FC
	mov r1, #2
	bl VCT_Request
	cmp r0, #0
	beq _021E79FC
	bl ov00_021E6A4C
	pop {r3, pc}
_021E79FC:
	ldr r0, _021E7A14 ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7A18 ; =0x00001A54
	ldr r0, [r1, r0]
	mov r1, #1
	bl VCT_Request
	cmp r0, #0
	beq _021E7A12
	bl ov00_021E6A4C
_021E7A12:
	pop {r3, pc}
	.balign 4, 0
_021E7A14: .word _0221A684
_021E7A18: .word 0x00001A54
	thumb_func_end ov00_021E79CC

	thumb_func_start ov00_021E7A1C
ov00_021E7A1C: ; 0x021E7A1C
	ldr r1, _021E7A28 ; =_0221A684
	ldr r2, [r1, #4]
	ldr r1, _021E7A2C ; =0x0000198C
	str r0, [r2, r1]
	bx lr
	nop
_021E7A28: .word _0221A684
_021E7A2C: .word 0x0000198C
	thumb_func_end ov00_021E7A1C

	thumb_func_start ov00_021E7A30
ov00_021E7A30: ; 0x021E7A30
	push {r4, lr}
	ldr r0, _021E7A90 ; =_0221A684
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _021E7A8C
	ldr r0, _021E7A94 ; =0x0000198C
	ldr r4, [r1, r0]
	bl MIC_StopAutoSampling
	ldr r0, _021E7A90 ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7A98 ; =0x000019F8
	add r0, r1, r0
	bl NNS_SndStrmStop
	ldr r0, _021E7A90 ; =_0221A684
	ldr r1, [r0, #4]
	ldr r0, _021E7A98 ; =0x000019F8
	add r0, r1, r0
	bl NNS_SndStrmFreeChannel
	bl VCT_Cleanup
	ldr r0, _021E7A90 ; =_0221A684
	ldr r1, _021E7A9C ; =0x00000888
	ldr r2, [r0, #4]
	ldr r0, _021E7AA0 ; =0x000019F4
	ldr r1, [r2, r1]
	ldr r0, [r2, r0]
	bl Heap_FreeExplicit
	ldr r0, _021E7A90 ; =_0221A684
	mov r1, #0x22
	ldr r2, [r0, #4]
	ldr r0, _021E7AA0 ; =0x000019F4
	lsl r1, r1, #6
	ldr r0, [r2, r0]
	ldr r1, [r2, r1]
	bl Heap_FreeExplicit
	mov r1, #0
	ldr r0, _021E7A90 ; =_0221A684
	cmp r4, #0
	str r1, [r0, #4]
	beq _021E7A8C
	blx r4
_021E7A8C:
	pop {r4, pc}
	nop
_021E7A90: .word _0221A684
_021E7A94: .word 0x0000198C
_021E7A98: .word 0x000019F8
_021E7A9C: .word 0x00000888
_021E7AA0: .word 0x000019F4
	thumb_func_end ov00_021E7A30

	thumb_func_start ov00_021E7AA4
ov00_021E7AA4: ; 0x021E7AA4
	push {r3, lr}
	sub sp, #0x10
	ldr r0, _021E7AC8 ; =_0221A684
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _021E7AC2
	add r0, sp, #0
	bl VCT_GetVADInfo
	ldr r0, [sp, #4]
	cmp r0, #2
	ble _021E7AC2
	ldr r0, [sp]
	add sp, #0x10
	pop {r3, pc}
_021E7AC2:
	mov r0, #0
	add sp, #0x10
	pop {r3, pc}
	.balign 4, 0
_021E7AC8: .word _0221A684
	thumb_func_end ov00_021E7AA4

	thumb_func_start ov00_021E7ACC
ov00_021E7ACC: ; 0x021E7ACC
	ldr r0, _021E7AD8 ; =_0221A684
	mov r2, #1
	ldr r1, [r0, #4]
	ldr r0, _021E7ADC ; =0x000019F0
	str r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E7AD8: .word _0221A684
_021E7ADC: .word 0x000019F0
	thumb_func_end ov00_021E7ACC

	thumb_func_start ov00_021E7AE0
ov00_021E7AE0: ; 0x021E7AE0
	ldr r0, _021E7AEC ; =_0221A684
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r0, _021E7AF0 ; =0x000019F0
	str r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E7AEC: .word _0221A684
_021E7AF0: .word 0x000019F0
	thumb_func_end ov00_021E7AE0

	thumb_func_start ov00_021E7AF4
ov00_021E7AF4: ; 0x021E7AF4
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	ldr r0, _021E7B54 ; =_0221A684
	add r7, r1, #0
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _021E7B0A
	ldr r0, _021E7B58 ; =0x000019E8
	ldr r0, [r1, r0]
	cmp r0, #3
	beq _021E7B0E
_021E7B0A:
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E7B0E:
	mov r4, #0
	add r5, r4, #0
_021E7B12:
	cmp r4, r7
	beq _021E7B48
	mov r0, #1
	lsl r0, r4
	tst r0, r6
	beq _021E7B48
	ldr r0, _021E7B54 ; =_0221A684
	ldr r0, [r0, #4]
	add r1, r0, r5
	ldr r0, _021E7B5C ; =0x000019D8
	ldr r0, [r1, r0]
	cmp r0, #1
	beq _021E7B48
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	bl VCT_AddConferenceClient
	cmp r0, #0
	beq _021E7B3C
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E7B3C:
	ldr r0, _021E7B54 ; =_0221A684
	mov r1, #1
	ldr r0, [r0, #4]
	add r2, r0, r5
	ldr r0, _021E7B5C ; =0x000019D8
	str r1, [r2, r0]
_021E7B48:
	add r4, r4, #1
	add r5, r5, #4
	cmp r4, #4
	blt _021E7B12
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E7B54: .word _0221A684
_021E7B58: .word 0x000019E8
_021E7B5C: .word 0x000019D8
	thumb_func_end ov00_021E7AF4

	.bss

_0221A680:
	.space 0x4

_0221A684:
	.space 0x4

_0221A688:
	.space 0xC
