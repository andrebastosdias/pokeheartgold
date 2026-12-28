	.include "macros.inc"
	.include "overlay_00_thumb.inc"
	.include "global.inc"

	.text

	thumb_func_start ov00_021E5900
ov00_021E5900: ; 0x021E5900
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	str r0, [sp, #4]
	ldr r0, _021E5AC4 ; =_0221A680
	add r5, r1, #0
	ldr r0, [r0]
	add r4, r2, #0
	str r3, [sp]
	cmp r0, #0
	beq _021E5918
	bl GF_AssertFail
_021E5918:
	ldr r1, _021E5AC8 ; =0x00001108
	add r0, r5, #0
	bl Heap_Alloc
	ldr r2, _021E5AC8 ; =0x00001108
	add r6, r0, #0
	mov r1, #0
	bl MI_CpuFill8
	add r2, r6, #0
	add r2, #0x1f
	mov r0, #0x1f
	bic r2, r0
	ldr r1, _021E5AC4 ; =_0221A680
	ldr r0, _021E5ACC ; =0x00000F7C
	str r2, [r1]
	str r6, [r2, r0]
	ldr r6, [r1]
	ldr r2, [sp, #4]
	sub r3, r0, #4
	str r2, [r6, r3]
	add r3, r0, #0
	ldr r6, [r1]
	mov r2, #0
	add r3, #0x28
	str r2, [r6, r3]
	add r3, r0, #0
	ldr r6, [r1]
	add r3, #0x2c
	str r2, [r6, r3]
	add r3, r0, #0
	ldr r6, [r1]
	add r3, #0x44
	str r2, [r6, r3]
	ldr r3, [r1]
	add r0, #0xf4
	str r2, [r3, r0]
	ldr r0, [r1]
	ldr r2, _021E5AD0 ; =0x00001084
	str r5, [r0, r2]
	add r0, r2, #4
	ldr r3, [r1]
	add r2, #8
	str r5, [r3, r0]
	ldr r0, [r1]
	ldr r1, _021E5AD4 ; =0x00003020
	str r4, [r0, r2]
	add r0, r5, #0
	add r1, r4, r1
	bl Heap_Alloc
	ldr r3, _021E5AC4 ; =_0221A680
	mov r1, #0xf9
	ldr r2, [r3]
	lsl r1, r1, #4
	str r0, [r2, r1]
	add r0, r1, #0
	ldr r5, [r3]
	mov r2, #0
	add r0, #8
	str r2, [r5, r0]
	ldr r0, [r3]
	ldr r0, [r0, r1]
	mov r1, #0x1f
	add r0, #0x1f
	bic r0, r1
	add r1, r4, #0
	bl NNS_FndCreateExpHeapEx
	ldr r4, _021E5AC4 ; =_0221A680
	mov r6, #0
	ldr r2, [r4]
	ldr r1, _021E5AD8 ; =0x00000F94
	sub r7, r6, #1
	str r0, [r2, r1]
	add r0, r1, #0
	ldr r2, [r4]
	add r0, #8
	str r6, [r2, r0]
	ldr r0, [r4]
	ldr r2, _021E5ADC ; =0x000010A4
	str r6, [r0, r2]
	add r0, r2, #0
	ldr r3, [r4]
	sub r0, #0x10
	str r7, [r3, r0]
	add r0, r2, #0
	ldr r3, [r4]
	sub r0, #0x38
	str r6, [r3, r0]
	add r3, r2, #0
	ldr r5, [r4]
	ldr r0, [sp]
	sub r3, #0x28
	str r0, [r5, r3]
	add r0, r2, #0
	ldr r3, [r4]
	sub r0, #0x24
	str r6, [r3, r0]
	add r0, r2, #0
	ldr r3, [r4]
	add r0, #0x34
	str r6, [r3, r0]
	add r0, r2, #0
	ldr r3, [r4]
	sub r0, #0xc
	str r7, [r3, r0]
	add r3, r2, #0
	ldr r5, [r4]
	mov r0, #1
	sub r3, #8
	str r0, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x3a
	strb r6, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x28
	str r6, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x38
	strb r6, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x39
	strb r6, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x30
	strh r0, [r5, r3]
	add r3, r2, #0
	ldr r5, [r4]
	add r3, #0x2c
	str r0, [r5, r3]
	ldr r3, [r4]
	add r2, #0x32
	strh r0, [r3, r2]
	ldr r0, [sp, #4]
	cmp r0, #0
	beq _021E5A66
	ldr r0, [r4]
	sub r1, #0x1c
	ldr r0, [r0, r1]
	bl sub_0202C6F4
	bl sub_0202C08C
	add r2, r4, #0
	mov r1, #0xf1
	ldr r3, [r2]
	lsl r1, r1, #4
	str r0, [r3, r1]
	ldr r0, [r2]
	add r1, #0x68
	ldr r0, [r0, r1]
	bl sub_0202C6F4
	add r1, r6, #0
	bl sub_0202C23C
	add r1, r4, #0
	ldr r2, [r1]
	mov r1, #1
	lsl r1, r1, #8
	str r0, [r2, r1]
_021E5A66:
	ldr r2, _021E5AC4 ; =_0221A680
	ldr r1, _021E5AE0 ; =0x000010E5
	ldr r0, [r2]
	mov r3, #1
	strb r3, [r0, r1]
	mov r0, #0
	ldr r3, [r2]
	sub r1, #0x81
	str r0, [r3, r1]
	ldr r1, _021E5AE4 ; =0x00001044
	add r4, r0, #0
_021E5A7C:
	ldr r3, [r2]
	add r3, r3, r0
	add r0, r0, #1
	strb r4, [r3, r1]
	cmp r0, #0x20
	blt _021E5A7C
	bl ov00_021E700C
	ldr r0, _021E5AC4 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	bl DWC_CheckHasProfile
	cmp r0, #0
	bne _021E5AA4
	add sp, #8
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_021E5AA4:
	ldr r0, _021E5AC4 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	bl DWC_CheckValidConsole
	cmp r0, #0
	beq _021E5ABC
	add sp, #8
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E5ABC:
	mov r0, #2
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	nop
_021E5AC4: .word _0221A680
_021E5AC8: .word 0x00001108
_021E5ACC: .word 0x00000F7C
_021E5AD0: .word 0x00001084
_021E5AD4: .word 0x00003020
_021E5AD8: .word 0x00000F94
_021E5ADC: .word 0x000010A4
_021E5AE0: .word 0x000010E5
_021E5AE4: .word 0x00001044
	thumb_func_end ov00_021E5900

	thumb_func_start ov00_021E5AE8
ov00_021E5AE8: ; 0x021E5AE8
	push {r3, lr}
	ldr r0, _021E5B58 ; =_0221A680
	ldr r0, [r0]
	cmp r0, #0
	beq _021E5B52
	bl ov00_021E7300
	ldr r0, _021E5B58 ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E5B5C ; =0x00000F98
	ldr r1, [r2, r0]
	cmp r1, #0
	beq _021E5B20
	add r0, r0, #4
	ldr r0, [r2, r0]
	bl NNS_FndDestroyExpHeap
	ldr r0, _021E5B58 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5B5C ; =0x00000F98
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _021E5B58 ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E5B5C ; =0x00000F98
	str r2, [r1, r0]
_021E5B20:
	ldr r0, _021E5B58 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5B60 ; =0x00000F94
	ldr r0, [r1, r0]
	bl NNS_FndDestroyExpHeap
	ldr r0, _021E5B58 ; =_0221A680
	ldr r1, _021E5B64 ; =0x00001084
	ldr r2, [r0]
	ldr r0, [r2, r1]
	sub r1, #0xf4
	ldr r1, [r2, r1]
	bl Heap_FreeExplicit
	ldr r0, _021E5B58 ; =_0221A680
	ldr r1, _021E5B68 ; =0x00000F7C
	ldr r2, [r0]
	ldr r0, _021E5B64 ; =0x00001084
	ldr r1, [r2, r1]
	ldr r0, [r2, r0]
	bl Heap_FreeExplicit
	ldr r0, _021E5B58 ; =_0221A680
	mov r1, #0
	str r1, [r0]
_021E5B52:
	bl DWC_ClearError
	pop {r3, pc}
	.balign 4, 0
_021E5B58: .word _0221A680
_021E5B5C: .word 0x00000F98
_021E5B60: .word 0x00000F94
_021E5B64: .word 0x00001084
_021E5B68: .word 0x00000F7C
	thumb_func_end ov00_021E5AE8

	thumb_func_start ov00_021E5B6C
ov00_021E5B6C: ; 0x021E5B6C
	push {r3, lr}
	sub sp, #0x68
	ldr r0, _021E5C60 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5C64 ; =0x00001070
	ldr r0, [r1, r0]
	cmp r0, #4
	bhi _021E5C56
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E5B88: ; jump table
	.short _021E5B92 - _021E5B88 - 2 ; case 0
	.short _021E5BC8 - _021E5B88 - 2 ; case 1
	.short _021E5BF6 - _021E5B88 - 2 ; case 2
	.short _021E5C46 - _021E5B88 - 2 ; case 3
	.short _021E5C4C - _021E5B88 - 2 ; case 4
_021E5B92:
	ldr r0, _021E5C68 ; =ov00_021E65D4
	ldr r1, _021E5C6C ; =ov00_021E6638
	bl DWC_SetMemFunc
	ldr r0, _021E5C60 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E5C70 ; =0x00000F14
	mov r3, #0x14
	add r0, r1, r0
	mov r1, #2
	bl DWC_InitInetEx
	mov r0, #2
	bl DWC_SetAuthServer
	bl DWC_ConnectInetAsync
	ldr r1, _021E5C60 ; =_0221A680
	ldr r0, _021E5C64 ; =0x00001070
	ldr r2, [r1]
	mov r3, #1
	str r3, [r2, r0]
	ldr r1, [r1]
	mov r2, #0
	add r0, #0x20
	str r2, [r1, r0]
_021E5BC8:
	bl DWC_CheckInet
	cmp r0, #0
	beq _021E5BF0
	bl DWC_GetInetStatus
	cmp r0, #4
	bne _021E5BE4
	ldr r0, _021E5C60 ; =_0221A680
	mov r2, #2
	ldr r1, [r0]
	ldr r0, _021E5C64 ; =0x00001070
	str r2, [r1, r0]
	b _021E5BF6
_021E5BE4:
	ldr r0, _021E5C60 ; =_0221A680
	mov r2, #0xc
	ldr r1, [r0]
	ldr r0, _021E5C64 ; =0x00001070
	str r2, [r1, r0]
	b _021E5BF6
_021E5BF0:
	bl DWC_ProcessInet
	b _021E5C56
_021E5BF6:
	bl ov00_021E6690
	cmp r0, #0
	bne _021E5C5A
	ldr r0, _021E5C60 ; =_0221A680
	mov r2, #0xf1
	ldr r1, [r0]
	ldr r0, _021E5C74 ; =_0221640C
	lsl r2, r2, #4
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, #1
	lsl r0, r0, #8
	ldr r0, [r1, r0]
	ldr r3, _021E5C78 ; =_02216400
	str r0, [sp, #0xc]
	mov r0, #0x20
	str r0, [sp, #0x10]
	add r0, #0xe4
	add r0, r1, r0
	ldr r1, [r1, r2]
	ldr r2, _021E5C7C ; =0x000029E7
	bl DWC_InitFriendsMatch
	add r0, sp, #0x14
	bl OS_GetOwnerInfo
	mov r1, #0
	ldr r2, _021E5C80 ; =ov00_021E61A8
	add r0, sp, #0x18
	add r3, r1, #0
	bl DWC_LoginAsync
	ldr r0, _021E5C60 ; =_0221A680
	mov r2, #3
	ldr r1, [r0]
	ldr r0, _021E5C64 ; =0x00001070
	str r2, [r1, r0]
_021E5C46:
	bl DWC_ProcessFriendsMatch
	b _021E5C56
_021E5C4C:
	bl DWC_ProcessFriendsMatch
	add sp, #0x68
	mov r0, #0x1b
	pop {r3, pc}
_021E5C56:
	bl ov00_021E6690
_021E5C5A:
	add sp, #0x68
	pop {r3, pc}
	nop
_021E5C60: .word _0221A680
_021E5C64: .word 0x00001070
_021E5C68: .word ov00_021E65D4
_021E5C6C: .word ov00_021E6638
_021E5C70: .word 0x00000F14
_021E5C74: .word _0221640C
_021E5C78: .word _02216400
_021E5C7C: .word 0x000029E7
_021E5C80: .word ov00_021E61A8
	thumb_func_end ov00_021E5B6C

	thumb_func_start ov00_021E5C84
ov00_021E5C84: ; 0x021E5C84
	push {r3, r4}
	ldr r3, _021E5C98 ; =_0221A680
	ldr r2, _021E5C9C ; =0x00000FA4
	ldr r4, [r3]
	str r0, [r4, r2]
	ldr r3, [r3]
	add r0, r2, #4
	str r1, [r3, r0]
	pop {r3, r4}
	bx lr
	.balign 4, 0
_021E5C98: .word _0221A680
_021E5C9C: .word 0x00000FA4
	thumb_func_end ov00_021E5C84

	thumb_func_start ov00_021E5CA0
ov00_021E5CA0: ; 0x021E5CA0
	push {r3, r4}
	ldr r3, _021E5CB4 ; =_0221A680
	ldr r2, _021E5CB8 ; =0x00000FAC
	ldr r4, [r3]
	str r0, [r4, r2]
	ldr r3, [r3]
	add r0, r2, #4
	str r1, [r3, r0]
	pop {r3, r4}
	bx lr
	.balign 4, 0
_021E5CB4: .word _0221A680
_021E5CB8: .word 0x00000FAC
	thumb_func_end ov00_021E5CA0

	thumb_func_start ov00_021E5CBC
ov00_021E5CBC: ; 0x021E5CBC
	ldr r1, _021E5CC8 ; =_0221A680
	ldr r2, [r1]
	ldr r1, _021E5CCC ; =0x00000FBC
	str r0, [r2, r1]
	bx lr
	nop
_021E5CC8: .word _0221A680
_021E5CCC: .word 0x00000FBC
	thumb_func_end ov00_021E5CBC

	thumb_func_start ov00_021E5CD0
ov00_021E5CD0: ; 0x021E5CD0
	push {r3, r4}
	ldr r3, _021E5CE4 ; =_0221A680
	ldr r2, _021E5CE8 ; =0x00000FB4
	ldr r4, [r3]
	str r0, [r4, r2]
	ldr r3, [r3]
	add r0, r2, #4
	str r1, [r3, r0]
	pop {r3, r4}
	bx lr
	.balign 4, 0
_021E5CE4: .word _0221A680
_021E5CE8: .word 0x00000FB4
	thumb_func_end ov00_021E5CD0

	thumb_func_start ov00_021E5CEC
ov00_021E5CEC: ; 0x021E5CEC
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r0, #0
	ldr r0, _021E5DFC ; =_0221A680
	add r4, r1, #0
	ldr r0, [r0]
	add r6, r2, #0
	add r7, r3, #0
	cmp r0, #0
	bne _021E5D04
	bl GF_AssertFail
_021E5D04:
	ldr r0, _021E5DFC ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5E00 ; =0x00001070
	ldr r0, [r1, r0]
	cmp r0, #4
	beq _021E5D16
	add sp, #0x10
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E5D16:
	bl ov00_021E7300
	ldr r2, _021E5E04 ; =_0221602C
	add r1, sp, #8
	ldmia r2!, {r0, r2}
	str r0, [sp, #8]
	mov r0, #0xfa
	lsl r0, r0, #2
	str r2, [sp, #0xc]
	mul r0, r7
	str r0, [sp, #0xc]
	mov r0, #0
	mov r2, #8
	bl DWC_SetMatchingOption
	cmp r0, #0
	beq _021E5D3C
	bl GF_AssertFail
_021E5D3C:
	ldr r1, _021E5E08 ; =_02216414
	mov r0, #0
	add r2, r5, #0
	bl DWC_AddMatchKeyString
	cmp r0, #0
	bne _021E5D4E
	bl GF_AssertFail
_021E5D4E:
	ldr r0, _021E5DFC ; =_0221A680
	mov r2, #0x80
	ldr r1, [r0]
	ldr r0, _021E5E0C ; =0x00000FC4
	add r0, r1, r0
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, _021E5DFC ; =_0221A680
	ldr r2, _021E5E08 ; =_02216414
	ldr r1, [r0]
	ldr r0, _021E5E0C ; =0x00000FC4
	add r3, r5, #0
	add r0, r1, r0
	ldr r1, _021E5E10 ; =_02216034
	bl sprintf
	ldr r0, _021E5DFC ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5E0C ; =0x00000FC4
	add r0, r1, r0
	bl strlen
	cmp r0, #0x80
	blo _021E5D84
	bl GF_AssertFail
_021E5D84:
	cmp r6, #0
	beq _021E5D98
	ldr r0, _021E5DFC ; =_0221A680
	ldr r2, _021E5E0C ; =0x00000FC4
	ldr r3, [r0]
	mov r0, #1
	add r1, r3, r2
	add r2, r3, r2
	bl DWC_AddMatchKeyString
_021E5D98:
	ldr r2, _021E5DFC ; =_0221A680
	ldr r1, _021E5E00 ; =0x00001070
	ldr r0, [r2]
	mov r3, #5
	str r3, [r0, r1]
	add r0, r1, #0
	ldr r3, [r2]
	add r0, #0xc
	str r4, [r3, r0]
	ldr r0, _021E5E14 ; =ov00_021E6424
	mov r3, #0
	str r0, [sp]
	str r3, [sp, #4]
	lsl r0, r4, #0x18
	ldr r2, [r2]
	sub r1, #0xac
	add r1, r2, r1
	ldr r2, _021E5E18 ; =ov00_021E63CC
	lsr r0, r0, #0x18
	bl DWC_ConnectToAnybodyAsync
	ldr r0, _021E5DFC ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E5E1C ; =0x00001074
	str r2, [r1, r0]
	ldr r0, _021E5E20 ; =ov00_021E6428
	bl DWC_SetUserSendCallback
	ldr r0, _021E5E24 ; =ov00_021E6484
	bl DWC_SetUserRecvCallback
	ldr r0, _021E5E28 ; =ov00_021E6554
	mov r1, #0
	bl DWC_SetConnectionClosedCallback
	ldr r0, _021E5E2C ; =ov00_021E6240
	bl DWC_SetUserRecvTimeoutCallback
	ldr r2, _021E5DFC ; =_0221A680
	ldr r1, _021E5E30 ; =0x00001078
	ldr r0, [r2]
	mov r3, #0
	str r3, [r0, r1]
	ldr r2, [r2]
	mov r0, #1
	add r1, #0x6d
	strb r0, [r2, r1]
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E5DFC: .word _0221A680
_021E5E00: .word 0x00001070
_021E5E04: .word _0221602C
_021E5E08: .word _02216414
_021E5E0C: .word 0x00000FC4
_021E5E10: .word _02216034
_021E5E14: .word ov00_021E6424
_021E5E18: .word ov00_021E63CC
_021E5E1C: .word 0x00001074
_021E5E20: .word ov00_021E6428
_021E5E24: .word ov00_021E6484
_021E5E28: .word ov00_021E6554
_021E5E2C: .word ov00_021E6240
_021E5E30: .word 0x00001078
	thumb_func_end ov00_021E5CEC

	thumb_func_start ov00_021E5E34
ov00_021E5E34: ; 0x021E5E34
	ldr r0, _021E5E4C ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E5E50 ; =0x00001070
	ldr r1, [r2, r0]
	cmp r1, #0xa
	bne _021E5E46
	mov r1, #0xb
	str r1, [r2, r0]
	bx lr
_021E5E46:
	mov r1, #9
	str r1, [r2, r0]
	bx lr
	.balign 4, 0
_021E5E4C: .word _0221A680
_021E5E50: .word 0x00001070
	thumb_func_end ov00_021E5E34

	thumb_func_start ov00_021E5E54
ov00_021E5E54: ; 0x021E5E54
	push {r4, lr}
	ldr r2, _021E5F70 ; =_0221A680
	ldr r1, _021E5F74 ; =0x00001070
	ldr r3, [r2]
	ldr r4, [r3, r1]
	cmp r4, #0x10
	bls _021E5E64
	b _021E5F68
_021E5E64:
	add r4, r4, r4
	add r4, pc
	ldrh r4, [r4, #6]
	lsl r4, r4, #0x10
	asr r4, r4, #0x10
	add pc, r4
_021E5E70: ; jump table
	.short _021E5F68 - _021E5E70 - 2 ; case 0
	.short _021E5F68 - _021E5E70 - 2 ; case 1
	.short _021E5F68 - _021E5E70 - 2 ; case 2
	.short _021E5F68 - _021E5E70 - 2 ; case 3
	.short _021E5F68 - _021E5E70 - 2 ; case 4
	.short _021E5E92 - _021E5E70 - 2 ; case 5
	.short _021E5EC4 - _021E5E70 - 2 ; case 6
	.short _021E5EDC - _021E5E70 - 2 ; case 7
	.short _021E5F68 - _021E5E70 - 2 ; case 8
	.short _021E5F18 - _021E5E70 - 2 ; case 9
	.short _021E5EC4 - _021E5E70 - 2 ; case 10
	.short _021E5F32 - _021E5E70 - 2 ; case 11
	.short _021E5F4C - _021E5E70 - 2 ; case 12
	.short _021E5F68 - _021E5E70 - 2 ; case 13
	.short _021E5F68 - _021E5E70 - 2 ; case 14
	.short _021E5F68 - _021E5E70 - 2 ; case 15
	.short _021E5F52 - _021E5E70 - 2 ; case 16
_021E5E92:
	cmp r0, #0
	beq _021E5E9A
	mov r0, #6
	str r0, [r3, r1]
_021E5E9A:
	ldr r0, _021E5F70 ; =_0221A680
	ldr r2, _021E5F78 ; =0x00001074
	ldr r0, [r0]
	ldr r1, [r0, r2]
	cmp r1, #2
	bne _021E5F68
	add r1, r2, #0
	add r1, #0x20
	ldr r1, [r0, r1]
	cmp r1, #0
	blt _021E5F68
	add r3, r0, r1
	add r1, r2, #0
	sub r1, #0x30
	ldrb r1, [r3, r1]
	cmp r1, #6
	beq _021E5F68
	mov r3, #0xa
	sub r1, r2, #4
	str r3, [r0, r1]
	b _021E5F68
_021E5EC4:
	add r0, r1, #4
	ldr r0, [r3, r0]
	cmp r0, #0
	bne _021E5ED2
	bl DWC_CancelMatching
	b _021E5F68
_021E5ED2:
	bl DWC_CloseAllConnectionsHard
	bl ov00_021E5E34
	b _021E5F68
_021E5EDC:
	bl sub_0203993C
	bl sub_02034084
	cmp r0, #0
	bne _021E5EF4
	ldr r0, _021E5F70 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E5F7C ; =0x00001084
	ldr r0, [r1, r0]
	bl ov00_021E69A8
_021E5EF4:
	ldr r0, _021E5F70 ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E5F80 ; =0x0000109C
	ldr r1, [r2, r0]
	cmp r1, #0
	beq _021E5F04
	mov r1, #1
	b _021E5F06
_021E5F04:
	mov r1, #0
_021E5F06:
	add r0, #0x38
	strh r1, [r2, r0]
	ldr r0, _021E5F70 ; =_0221A680
	mov r2, #8
	ldr r1, [r0]
	ldr r0, _021E5F74 ; =0x00001070
	str r2, [r1, r0]
	mov r0, #0x14
	pop {r4, pc}
_021E5F18:
	mov r0, #4
	str r0, [r3, r1]
	add r0, r1, #0
	ldr r3, [r2]
	mov r4, #0
	add r0, #8
	str r4, [r3, r0]
	ldr r0, [r2]
	sub r3, r4, #1
	add r1, #0x28
	str r3, [r0, r1]
	mov r0, #0x15
	pop {r4, pc}
_021E5F32:
	mov r0, #4
	str r0, [r3, r1]
	add r0, r1, #0
	ldr r3, [r2]
	mov r4, #0
	add r0, #8
	str r4, [r3, r0]
	ldr r0, [r2]
	sub r3, r4, #1
	add r1, #0x28
	str r3, [r0, r1]
	mov r0, #0x16
	pop {r4, pc}
_021E5F4C:
	bl ov00_021E6690
	pop {r4, pc}
_021E5F52:
	add r1, #0x20
	ldr r0, [r3, r1]
	cmp r0, #0
	bne _021E5F68
	bl DWC_CloseAllConnectionsHard
	ldr r0, _021E5F70 ; =_0221A680
	mov r2, #0x11
	ldr r1, [r0]
	ldr r0, _021E5F74 ; =0x00001070
	str r2, [r1, r0]
_021E5F68:
	bl ov00_021E6850
	pop {r4, pc}
	nop
_021E5F70: .word _0221A680
_021E5F74: .word 0x00001070
_021E5F78: .word 0x00001074
_021E5F7C: .word 0x00001084
_021E5F80: .word 0x0000109C
	thumb_func_end ov00_021E5E54

	thumb_func_start ov00_021E5F84
ov00_021E5F84: ; 0x021E5F84
	push {r4, r5, r6, lr}
	add r5, r0, #0
	mov r0, #1
	add r4, r1, #0
	lsl r0, r0, #8
	cmp r4, r0
	blt _021E5F96
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E5F96:
	bl DWC_GetMyAID
	cmp r0, #0
	bne _021E5FB8
	ldr r0, _021E601C ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6020 ; =0x00000FA4
	ldr r3, [r1, r0]
	cmp r3, #0
	beq _021E5FB4
	lsl r2, r4, #0x10
	mov r0, #0
	add r1, r5, #0
	lsr r2, r2, #0x10
	blx r3
_021E5FB4:
	mov r0, #1
	pop {r4, r5, r6, pc}
_021E5FB8:
	ldr r0, _021E601C ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6024 ; =0x00001078
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E5FCC
	bl ov00_021E6790
	cmp r0, #0
	bne _021E5FD0
_021E5FCC:
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E5FD0:
	ldr r1, _021E601C ; =_0221A680
	ldr r0, _021E6028 ; =0x000010D4
	ldr r2, [r1]
	ldrh r3, [r2, r0]
	lsl r6, r3, #8
	mov r3, #1
	orr r3, r6
	str r3, [r2]
	add r3, r0, #0
	ldr r2, [r1]
	add r3, #8
	ldrb r3, [r2, r3]
	add r6, r3, #1
	add r3, r0, #0
	add r3, #8
	strb r6, [r2, r3]
	ldr r2, [r1]
	add r0, #8
	ldrb r0, [r2, r0]
	strb r0, [r2, #2]
	ldr r1, [r1]
	add r0, r5, #0
	add r1, r1, #4
	add r2, r4, #0
	bl MI_CpuCopy8
	ldr r2, _021E601C ; =_0221A680
	ldr r1, _021E6024 ; =0x00001078
	ldr r3, [r2]
	mov r0, #1
	str r0, [r3, r1]
	ldr r1, [r2]
	add r2, r4, #4
	bl DWC_SendReliableBitmap
	mov r0, #1
	pop {r4, r5, r6, pc}
	nop
_021E601C: .word _0221A680
_021E6020: .word 0x00000FA4
_021E6024: .word 0x00001078
_021E6028: .word 0x000010D4
	thumb_func_end ov00_021E5F84

	thumb_func_start ov00_021E602C
ov00_021E602C: ; 0x021E602C
	push {r4, r5, r6, lr}
	add r5, r0, #0
	mov r0, #1
	add r4, r1, #0
	lsl r0, r0, #8
	cmp r4, r0
	blt _021E603E
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E603E:
	bl DWC_GetMyAID
	cmp r0, #0
	beq _021E604A
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E604A:
	ldr r0, _021E60D8 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E60DC ; =0x00001078
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E605E
	bl ov00_021E6790
	cmp r0, #0
	bne _021E6062
_021E605E:
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6062:
	ldr r1, _021E60D8 ; =_0221A680
	ldr r0, _021E60E0 ; =0x000010D4
	ldr r2, [r1]
	ldrh r3, [r2, r0]
	lsl r6, r3, #8
	mov r3, #1
	orr r3, r6
	str r3, [r2]
	add r3, r0, #0
	ldr r2, [r1]
	add r3, #8
	ldrb r3, [r2, r3]
	add r6, r3, #1
	add r3, r0, #0
	add r3, #8
	strb r6, [r2, r3]
	ldr r2, [r1]
	add r0, #8
	ldrb r0, [r2, r0]
	strb r0, [r2, #2]
	ldr r1, [r1]
	add r0, r5, #0
	add r1, r1, #4
	add r2, r4, #0
	bl MI_CpuCopy8
	ldr r0, _021E60D8 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E60DC ; =0x00001078
	str r2, [r1, r0]
	bl DWC_GetAIDBitmap
	ldr r1, _021E60D8 ; =_0221A680
	add r2, r4, #4
	ldr r1, [r1]
	bl DWC_SendReliableBitmap
	cmp r0, #0
	bne _021E60BE
	ldr r1, _021E60D8 ; =_0221A680
	mov r0, #0
	ldr r2, [r1]
	ldr r1, _021E60DC ; =0x00001078
	str r0, [r2, r1]
	pop {r4, r5, r6, pc}
_021E60BE:
	ldr r0, _021E60D8 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E60E4 ; =0x00000FA8
	ldr r3, [r1, r0]
	cmp r3, #0
	beq _021E60D4
	lsl r2, r4, #0x10
	mov r0, #0
	add r1, r5, #0
	lsr r2, r2, #0x10
	blx r3
_021E60D4:
	mov r0, #1
	pop {r4, r5, r6, pc}
	.balign 4, 0
_021E60D8: .word _0221A680
_021E60DC: .word 0x00001078
_021E60E0: .word 0x000010D4
_021E60E4: .word 0x00000FA8
	thumb_func_end ov00_021E602C

	thumb_func_start ov00_021E60E8
ov00_021E60E8: ; 0x021E60E8
	push {r4, r5, r6, lr}
	add r5, r0, #0
	mov r0, #1
	add r4, r1, #0
	lsl r0, r0, #8
	cmp r4, r0
	blt _021E60FA
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E60FA:
	ldr r0, _021E6198 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E619C ; =0x00001078
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E610E
	bl ov00_021E6790
	cmp r0, #0
	bne _021E6112
_021E610E:
	mov r0, #0
	pop {r4, r5, r6, pc}
_021E6112:
	ldr r1, _021E6198 ; =_0221A680
	ldr r0, _021E61A0 ; =0x000010D4
	ldr r2, [r1]
	ldrh r3, [r2, r0]
	lsl r6, r3, #8
	mov r3, #1
	orr r3, r6
	str r3, [r2]
	add r3, r0, #0
	ldr r2, [r1]
	add r3, #8
	ldrb r3, [r2, r3]
	add r6, r3, #1
	add r3, r0, #0
	add r3, #8
	strb r6, [r2, r3]
	ldr r2, [r1]
	add r0, #8
	ldrb r0, [r2, r0]
	strb r0, [r2, #2]
	ldr r1, [r1]
	add r0, r5, #0
	add r1, r1, #4
	add r2, r4, #0
	bl MI_CpuCopy8
	ldr r0, _021E6198 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E619C ; =0x00001078
	str r2, [r1, r0]
	bl DWC_GetAIDBitmap
	ldr r1, _021E6198 ; =_0221A680
	lsl r0, r0, #0x10
	lsr r6, r0, #0x10
	ldr r1, [r1]
	add r0, r6, #0
	add r2, r4, #4
	bl DWC_SendReliableBitmap
	cmp r6, r0
	beq _021E6174
	ldr r1, _021E6198 ; =_0221A680
	mov r0, #0
	ldr r2, [r1]
	ldr r1, _021E619C ; =0x00001078
	str r0, [r2, r1]
	pop {r4, r5, r6, pc}
_021E6174:
	ldr r0, _021E6198 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E61A4 ; =0x00000FA8
	ldr r0, [r1, r0]
	cmp r0, #0
	beq _021E6194
	bl DWC_GetMyAID
	lsl r2, r4, #0x10
	ldr r3, _021E6198 ; =_0221A680
	add r1, r5, #0
	ldr r4, [r3]
	ldr r3, _021E61A4 ; =0x00000FA8
	lsr r2, r2, #0x10
	ldr r3, [r4, r3]
	blx r3
_021E6194:
	mov r0, #1
	pop {r4, r5, r6, pc}
	.balign 4, 0
_021E6198: .word _0221A680
_021E619C: .word 0x00001078
_021E61A0: .word 0x000010D4
_021E61A4: .word 0x00000FA8
	thumb_func_end ov00_021E60E8

	thumb_func_start ov00_021E61A8
ov00_021E61A8: ; 0x021E61A8
	push {r4, r5, lr}
	sub sp, #0xc
	add r5, r0, #0
	ldr r0, _021E6224 ; =_0221A680
	add r4, r2, #0
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	bl DWC_CheckDirtyFlag
	cmp r0, #0
	beq _021E61DA
	ldr r0, _021E6224 ; =_0221A680
	ldr r1, [r0]
	mov r0, #0xf1
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	bl DWC_ClearDirtyFlag
	ldr r0, _021E6224 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E6228 ; =0x000010E6
	strb r2, [r1, r0]
_021E61DA:
	cmp r5, #0
	bne _021E6214
	ldr r0, _021E622C ; =ov00_021E629C
	str r4, [sp]
	str r0, [sp, #4]
	ldr r2, _021E6224 ; =_0221A680
	str r4, [sp, #8]
	ldr r3, [r2]
	mov r2, #0xf1
	lsl r2, r2, #4
	ldr r2, [r3, r2]
	ldr r1, _021E6230 ; =ov00_021E6274
	ldr r3, _021E6234 ; =ov00_021E6298
	mov r0, #0
	bl DWC_UpdateServersAsync
	cmp r0, #0
	bne _021E6208
	mov r0, #1
	bl sub_02039AD8
	add sp, #0xc
	pop {r4, r5, pc}
_021E6208:
	ldr r0, _021E6238 ; =ov00_021E62D4
	mov r1, #0
	bl DWC_SetBuddyFriendCallback
	add sp, #0xc
	pop {r4, r5, pc}
_021E6214:
	ldr r0, _021E6224 ; =_0221A680
	mov r2, #0xc
	ldr r1, [r0]
	ldr r0, _021E623C ; =0x00001070
	str r2, [r1, r0]
	add sp, #0xc
	pop {r4, r5, pc}
	nop
_021E6224: .word _0221A680
_021E6228: .word 0x000010E6
_021E622C: .word ov00_021E629C
_021E6230: .word ov00_021E6274
_021E6234: .word ov00_021E6298
_021E6238: .word ov00_021E62D4
_021E623C: .word 0x00001070
	thumb_func_end ov00_021E61A8

	thumb_func_start ov00_021E6240
ov00_021E6240: ; 0x021E6240
	push {r3, lr}
	ldr r0, _021E6268 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E626C ; =0x000010A8
	ldr r0, [r1, r0]
	cmp r0, #0
	beq _021E6266
	bl DWC_CloseAllConnectionsHard
	ldr r1, _021E6268 ; =_0221A680
	mov r3, #0
	ldr r2, [r1]
	ldr r0, _021E6270 ; =0x00001098
	mvn r3, r3
	str r3, [r2, r0]
	ldr r1, [r1]
	mov r2, #0x12
	sub r0, #0x28
	str r2, [r1, r0]
_021E6266:
	pop {r3, pc}
	.balign 4, 0
_021E6268: .word _0221A680
_021E626C: .word 0x000010A8
_021E6270: .word 0x00001098
	thumb_func_end ov00_021E6240

	thumb_func_start ov00_021E6274
ov00_021E6274: ; 0x021E6274
	cmp r0, #0
	bne _021E6284
	ldr r0, _021E6290 ; =_0221A680
	mov r2, #4
	ldr r1, [r0]
	ldr r0, _021E6294 ; =0x00001070
	str r2, [r1, r0]
	bx lr
_021E6284:
	ldr r0, _021E6290 ; =_0221A680
	mov r2, #0xc
	ldr r1, [r0]
	ldr r0, _021E6294 ; =0x00001070
	str r2, [r1, r0]
	bx lr
	.balign 4, 0
_021E6290: .word _0221A680
_021E6294: .word 0x00001070
	thumb_func_end ov00_021E6274

	thumb_func_start ov00_021E6298
ov00_021E6298: ; 0x021E6298
	bx lr
	.balign 4, 0
	thumb_func_end ov00_021E6298

	thumb_func_start ov00_021E629C
ov00_021E629C: ; 0x021E629C
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldr r0, _021E62CC ; =_0221A680
	add r4, r1, #0
	ldr r1, [r0]
	ldr r0, _021E62D0 ; =0x00000F78
	ldr r0, [r1, r0]
	bl sub_0202C6F4
	add r1, r5, #0
	add r2, r4, #0
	bl sub_0202C5E4
	ldr r0, _021E62CC ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E62D0 ; =0x00000F78
	ldr r0, [r1, r0]
	bl Save_Frontier_GetStatic
	add r1, r5, #0
	add r2, r4, #0
	bl sub_02031214
	pop {r3, r4, r5, pc}
	.balign 4, 0
_021E62CC: .word _0221A680
_021E62D0: .word 0x00000F78
	thumb_func_end ov00_021E629C

	thumb_func_start ov00_021E62D4
ov00_021E62D4: ; 0x021E62D4
	bx lr
	.balign 4, 0
	thumb_func_end ov00_021E62D4

	thumb_func_start ov00_021E62D8
ov00_021E62D8: ; 0x021E62D8
	ldr r0, _021E62E8 ; =_0221A680
	ldr r3, _021E62EC ; =MI_CpuFill8
	ldr r1, [r0]
	ldr r0, _021E62F0 ; =0x000010AC
	mov r2, #0x20
	add r0, r1, r0
	mov r1, #0
	bx r3
	.balign 4, 0
_021E62E8: .word _0221A680
_021E62EC: .word MI_CpuFill8
_021E62F0: .word 0x000010AC
	thumb_func_end ov00_021E62D8

	thumb_func_start ov00_021E62F4
ov00_021E62F4: ; 0x021E62F4
	push {r3, r4, r5, r6, r7, lr}
	mov r5, #0
	add r4, r5, #0
_021E62FA:
	lsl r0, r5, #0x18
	lsr r0, r0, #0x18
	add r1, r4, #0
	bl DWC_SetRecvTimeoutTime
	add r5, r5, #1
	cmp r5, #4
	blt _021E62FA
	bl DWC_GetMyAID
	cmp r0, #0
	bne _021E6356
	ldr r6, _021E6378 ; =_0221A680
	ldr r0, _021E637C ; =0x0000107C
	ldr r1, [r6]
	mov r5, #0
	ldr r0, [r1, r0]
	cmp r0, #0
	ble _021E6366
	ldr r7, _021E637C ; =0x0000107C
	mov r4, #1
_021E6324:
	bl DWC_GetMyAID
	cmp r5, r0
	beq _021E634A
	bl DWC_GetAIDBitmap
	add r1, r4, #0
	lsl r1, r5
	tst r0, r1
	beq _021E634A
	lsl r0, r5, #0x18
	ldr r1, _021E6380 ; =0x00002710
	lsr r0, r0, #0x18
	bl DWC_SetRecvTimeoutTime
	cmp r0, #0
	bne _021E634A
	bl GF_AssertFail
_021E634A:
	ldr r0, [r6]
	add r5, r5, #1
	ldr r0, [r0, r7]
	cmp r5, r0
	blt _021E6324
	b _021E6366
_021E6356:
	ldr r1, _021E6380 ; =0x00002710
	mov r0, #0
	bl DWC_SetRecvTimeoutTime
	cmp r0, #0
	bne _021E6366
	bl GF_AssertFail
_021E6366:
	ldr r0, _021E6378 ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E6384 ; =0x000010A8
	str r2, [r1, r0]
	bl ov00_021E62D8
	pop {r3, r4, r5, r6, r7, pc}
	nop
_021E6378: .word _0221A680
_021E637C: .word 0x0000107C
_021E6380: .word 0x00002710
_021E6384: .word 0x000010A8
	thumb_func_end ov00_021E62F4

	thumb_func_start ov00_021E6388
ov00_021E6388: ; 0x021E6388
	push {r4, r5, r6, lr}
	ldr r4, _021E63C0 ; =_0221A680
	ldr r0, _021E63C4 ; =0x00001070
	ldr r1, [r4]
	mov r2, #7
	str r2, [r1, r0]
	ldr r1, [r4]
	add r0, #0xc
	ldr r0, [r1, r0]
	mov r5, #0
	cmp r0, #0
	ble _021E63BA
	ldr r6, _021E63C8 ; =0x0000107C
_021E63A2:
	bl DWC_GetMyAID
	cmp r5, r0
	beq _021E63B0
	add r0, r5, #0
	bl ov00_021E727C
_021E63B0:
	ldr r0, [r4]
	add r5, r5, #1
	ldr r0, [r0, r6]
	cmp r5, r0
	blt _021E63A2
_021E63BA:
	bl ov00_021E62F4
	pop {r4, r5, r6, pc}
	.balign 4, 0
_021E63C0: .word _0221A680
_021E63C4: .word 0x00001070
_021E63C8: .word 0x0000107C
	thumb_func_end ov00_021E6388

	thumb_func_start ov00_021E63CC
ov00_021E63CC: ; 0x021E63CC
	push {r4, lr}
	cmp r0, #0
	bne _021E63EA
	cmp r1, #0
	bne _021E63E4
	bl DWC_GetMyAID
	mov r1, #1
	sub r0, r1, r0
	bl ov00_021E6388
	b _021E63F4
_021E63E4:
	bl ov00_021E5E34
	b _021E63F4
_021E63EA:
	ldr r0, _021E6414 ; =_0221A680
	mov r2, #0xc
	ldr r1, [r0]
	ldr r0, _021E6418 ; =0x00001070
	str r2, [r1, r0]
_021E63F4:
	ldr r0, _021E6414 ; =_0221A680
	ldr r4, [r0]
	ldr r0, _021E641C ; =0x00000FB4
	ldr r0, [r4, r0]
	cmp r0, #0
	beq _021E6412
	bl DWC_GetMyAID
	ldr r3, _021E6414 ; =_0221A680
	ldr r2, _021E6420 ; =0x00000FB8
	ldr r3, [r3]
	ldr r1, [r4, r2]
	sub r2, r2, #4
	ldr r2, [r3, r2]
	blx r2
_021E6412:
	pop {r4, pc}
	.balign 4, 0
_021E6414: .word _0221A680
_021E6418: .word 0x00001070
_021E641C: .word 0x00000FB4
_021E6420: .word 0x00000FB8
	thumb_func_end ov00_021E63CC

	thumb_func_start ov00_021E6424
ov00_021E6424: ; 0x021E6424
	mov r0, #1
	bx lr
	thumb_func_end ov00_021E6424

	thumb_func_start ov00_021E6428
ov00_021E6428: ; 0x021E6428
	push {r3, r4}
	ldr r2, _021E6444 ; =_0221A680
	ldr r0, _021E6448 ; =0x00001078
	ldr r3, [r2]
	mov r4, #0
	str r4, [r3, r0]
	ldr r2, [r2]
	lsl r1, r1, #2
	add r1, r2, r1
	add r0, #0x34
	str r4, [r1, r0]
	pop {r3, r4}
	bx lr
	nop
_021E6444: .word _0221A680
_021E6448: .word 0x00001078
	thumb_func_end ov00_021E6428

	thumb_func_start ov00_021E644C
ov00_021E644C: ; 0x021E644C
	push {r4, lr}
	add r4, r0, #0
	bl sub_0203993C
	bl sub_02034084
	cmp r0, #0
	bne _021E647A
	mov r0, #1
	lsl r0, r0, #8
	tst r0, r4
	beq _021E6470
	ldr r0, _021E647C ; =_0221A680
	mov r2, #1
	ldr r1, [r0]
	ldr r0, _021E6480 ; =0x000010D0
	str r2, [r1, r0]
	pop {r4, pc}
_021E6470:
	ldr r0, _021E647C ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	ldr r0, _021E6480 ; =0x000010D0
	str r2, [r1, r0]
_021E647A:
	pop {r4, pc}
	.balign 4, 0
_021E647C: .word _0221A680
_021E6480: .word 0x000010D0
	thumb_func_end ov00_021E644C

	thumb_func_start ov00_021E6484
ov00_021E6484: ; 0x021E6484
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	str r0, [sp]
	add r4, r1, #0
	ldrb r3, [r4, #1]
	ldrb r6, [r4]
	add r7, r2, #0
	lsl r3, r3, #8
	mov ip, r3
	ldrb r3, [r4, #3]
	lsl r5, r3, #0x18
	ldrb r3, [r4, #2]
	lsl r3, r3, #0x10
	orr r3, r5
	mov r5, ip
	orr r3, r5
	orr r3, r6
	str r3, [sp, #4]
	ldr r3, _021E6544 ; =_0221A680
	ldr r5, _021E6548 ; =0x000010A8
	ldr r6, [r3]
	mov r3, #1
	str r3, [r6, r5]
	ldr r3, [sp, #4]
	lsl r3, r3, #0x18
	lsr r3, r3, #0x18
	cmp r3, #1
	bne _021E64D0
	ldr r0, [sp, #4]
	bl ov00_021E644C
	ldr r0, _021E6544 ; =_0221A680
	ldrb r2, [r4, #2]
	ldr r1, [r0]
	add r0, r5, #0
	add r0, #0x35
	strb r2, [r1, r0]
	b _021E64E2
_021E64D0:
	bl ov00_021E77A4
	cmp r0, #0
	bne _021E6540
	ldr r0, [sp, #4]
	bl ov00_021E644C
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
_021E64E2:
	sub r6, r7, #4
	mov r0, #0
	add r1, r6, #0
	mov r2, #4
	bl ov00_021E65D4
	add r5, r0, #0
	beq _021E6540
	add r0, r4, #4
	add r1, r5, #0
	add r2, r6, #0
	bl MI_CpuCopy8
	bl DWC_GetMyAID
	cmp r0, #0
	bne _021E651E
	ldr r0, _021E6544 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E654C ; =0x00000FA4
	ldr r3, [r1, r0]
	cmp r3, #0
	beq _021E6536
	add r2, r6, #0
	lsl r2, r2, #0x10
	ldr r0, [sp]
	add r1, r5, #0
	lsr r2, r2, #0x10
	blx r3
	b _021E6536
_021E651E:
	ldr r0, _021E6544 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6550 ; =0x00000FA8
	ldr r3, [r1, r0]
	cmp r3, #0
	beq _021E6536
	add r2, r6, #0
	lsl r2, r2, #0x10
	ldr r0, [sp]
	add r1, r5, #0
	lsr r2, r2, #0x10
	blx r3
_021E6536:
	mov r0, #0
	add r1, r5, #0
	add r2, r6, #0
	bl ov00_021E6638
_021E6540:
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E6544: .word _0221A680
_021E6548: .word 0x000010A8
_021E654C: .word 0x00000FA4
_021E6550: .word 0x00000FA8
	thumb_func_end ov00_021E6484

	thumb_func_start ov00_021E6554
ov00_021E6554: ; 0x021E6554
	push {r4, r5, r6, lr}
	ldr r5, _021E65C0 ; =_0221A680
	add r4, r3, #0
	ldr r3, [r5]
	ldr r2, _021E65C4 ; =0x00001078
	mov r1, #0
	str r1, [r3, r2]
	add r3, r2, #0
	ldr r6, [r5]
	add r3, #0x54
	str r1, [r6, r3]
	add r3, r2, #0
	add r3, #0x28
	ldr r6, [r5]
	cmp r0, #0
	str r1, [r6, r3]
	bne _021E65A8
	ldr r0, [r5]
	add r2, #0x6d
	ldrb r0, [r0, r2]
	cmp r0, #1
	bne _021E65A8
	bl DWC_GetNumConnectionHost
	cmp r0, #1
	bne _021E65A8
	add r0, r5, #0
	ldr r2, [r0]
	ldr r0, _021E65C8 ; =0x00001070
	ldr r1, [r2, r0]
	cmp r1, #6
	beq _021E6598
	mov r1, #0x10
	str r1, [r2, r0]
_021E6598:
	ldr r0, _021E65C0 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E65CC ; =0x00001090
	ldr r0, [r1, r0]
	cmp r0, #0
	beq _021E65A8
	bl ov00_021E6A4C
_021E65A8:
	ldr r0, _021E65C0 ; =_0221A680
	ldr r1, _021E65D0 ; =0x00000FAC
	ldr r3, [r0]
	ldr r2, [r3, r1]
	cmp r2, #0
	beq _021E65BC
	add r1, r1, #4
	ldr r1, [r3, r1]
	add r0, r4, #0
	blx r2
_021E65BC:
	pop {r4, r5, r6, pc}
	nop
_021E65C0: .word _0221A680
_021E65C4: .word 0x00001078
_021E65C8: .word 0x00001070
_021E65CC: .word 0x00001090
_021E65D0: .word 0x00000FAC
	thumb_func_end ov00_021E6554

	thumb_func_start ov00_021E65D4
ov00_021E65D4: ; 0x021E65D4
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	add r6, r2, #0
	bl OS_DisableInterrupts
	add r7, r0, #0
	ldr r0, _021E662C ; =_0221A680
	add r2, r6, #0
	ldr r1, [r0]
	ldr r0, _021E6630 ; =0x00000F94
	ldr r0, [r1, r0]
	add r1, r5, #0
	bl NNS_FndAllocFromExpHeapEx
	add r4, r0, #0
	bne _021E660E
	ldr r0, _021E662C ; =_0221A680
	ldr r1, _021E6634 ; =0x00000F98
	ldr r0, [r0]
	ldr r2, [r0, r1]
	cmp r2, #0
	beq _021E660E
	add r1, r1, #4
	ldr r0, [r0, r1]
	add r1, r5, #0
	add r2, r6, #0
	bl NNS_FndAllocFromExpHeapEx
	add r4, r0, #0
_021E660E:
	cmp r4, #0
	bne _021E6622
	mov r0, #1
	bl sub_02039AD8
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E6622:
	add r0, r7, #0
	bl OS_RestoreInterrupts
	add r0, r4, #0
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E662C: .word _0221A680
_021E6630: .word 0x00000F94
_021E6634: .word 0x00000F98
	thumb_func_end ov00_021E65D4

	thumb_func_start ov00_021E6638
ov00_021E6638: ; 0x021E6638
	push {r3, r4, r5, lr}
	add r5, r1, #0
	beq _021E6682
	bl OS_DisableInterrupts
	add r4, r0, #0
	add r0, r5, #0
	bl NNS_FndGetGroupIDForMBlockExpHeap
	cmp r0, #0x10
	bne _021E666E
	ldr r0, _021E6684 ; =_0221A680
	ldr r2, [r0]
	ldr r0, _021E6688 ; =0x00000F98
	ldr r1, [r2, r0]
	cmp r1, #0
	bne _021E6662
	mov r0, #1
	bl sub_02039AD8
	pop {r3, r4, r5, pc}
_021E6662:
	add r0, r0, #4
	ldr r0, [r2, r0]
	add r1, r5, #0
	bl NNS_FndFreeToExpHeap
	b _021E667C
_021E666E:
	ldr r0, _021E6684 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E668C ; =0x00000F94
	ldr r0, [r1, r0]
	add r1, r5, #0
	bl NNS_FndFreeToExpHeap
_021E667C:
	add r0, r4, #0
	bl OS_RestoreInterrupts
_021E6682:
	pop {r3, r4, r5, pc}
	.balign 4, 0
_021E6684: .word _0221A680
_021E6688: .word 0x00000F98
_021E668C: .word 0x00000F94
	thumb_func_end ov00_021E6638

	thumb_func_start ov00_021E6690
ov00_021E6690: ; 0x021E6690
	push {r3, r4, r5, lr}
	sub sp, #8
	add r0, sp, #4
	add r1, sp, #0
	mov r4, #0
	bl DWC_GetLastErrorEx
	add r5, r0, #0
	beq _021E6762
	ldr r4, [sp, #4]
	cmp r4, #0
	beq _021E66AE
	ldr r0, [sp]
	cmp r0, #1
	bne _021E66B0
_021E66AE:
	add r4, r5, #0
_021E66B0:
	ldr r0, [sp]
	cmp r0, #7
	bhi _021E6762
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E66C2: ; jump table
	.short _021E6762 - _021E66C2 - 2 ; case 0
	.short _021E66D2 - _021E66C2 - 2 ; case 1
	.short _021E66D8 - _021E66C2 - 2 ; case 2
	.short _021E66DE - _021E66C2 - 2 ; case 3
	.short _021E66DE - _021E66C2 - 2 ; case 4
	.short _021E66DE - _021E66C2 - 2 ; case 5
	.short _021E66DE - _021E66C2 - 2 ; case 6
	.short _021E6744 - _021E66C2 - 2 ; case 7
_021E66D2:
	bl DWC_ClearError
	b _021E6762
_021E66D8:
	bl DWC_ClearError
	b _021E6762
_021E66DE:
	ldr r0, _021E6784 ; =_0221A680
	ldr r1, [r0]
	cmp r1, #0
	beq _021E6734
	ldr r0, _021E6788 ; =0x00001070
	ldr r0, [r1, r0]
	cmp r0, #0x12
	bhi _021E6730
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_021E66FA: ; jump table
	.short _021E6724 - _021E66FA - 2 ; case 0
	.short _021E6724 - _021E66FA - 2 ; case 1
	.short _021E6724 - _021E66FA - 2 ; case 2
	.short _021E6720 - _021E66FA - 2 ; case 3
	.short _021E6720 - _021E66FA - 2 ; case 4
	.short _021E6720 - _021E66FA - 2 ; case 5
	.short _021E6720 - _021E66FA - 2 ; case 6
	.short _021E6720 - _021E66FA - 2 ; case 7
	.short _021E6720 - _021E66FA - 2 ; case 8
	.short _021E6720 - _021E66FA - 2 ; case 9
	.short _021E6730 - _021E66FA - 2 ; case 10
	.short _021E6730 - _021E66FA - 2 ; case 11
	.short _021E6720 - _021E66FA - 2 ; case 12
	.short _021E6730 - _021E66FA - 2 ; case 13
	.short _021E6730 - _021E66FA - 2 ; case 14
	.short _021E6730 - _021E66FA - 2 ; case 15
	.short _021E6720 - _021E66FA - 2 ; case 16
	.short _021E6720 - _021E66FA - 2 ; case 17
	.short _021E6720 - _021E66FA - 2 ; case 18
_021E6720:
	bl DWC_ShutdownFriendsMatch
_021E6724:
	bl sub_0203993C
	cmp r0, #0x21
	beq _021E6730
	bl DWC_CleanupInet
_021E6730:
	bl DWC_ClearError
_021E6734:
	ldr r0, _021E6784 ; =_0221A680
	ldr r2, [r0]
	cmp r2, #0
	beq _021E6762
	ldr r0, _021E6788 ; =0x00001070
	mov r1, #0xe
	str r1, [r2, r0]
	b _021E6762
_021E6744:
	ldr r1, _021E6784 ; =_0221A680
	ldr r3, [r1]
	cmp r3, #0
	beq _021E6762
	ldr r0, _021E6788 ; =0x00001070
	mov r2, #0xf
	str r2, [r3, r0]
	ldr r1, [r1]
	sub r0, #0xb0
	ldr r1, [r1, r0]
	cmp r1, #0
	beq _021E6762
	ldr r0, [sp, #4]
	neg r0, r0
	blx r1
_021E6762:
	ldr r0, _021E6784 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E678C ; =0x000010DE
	ldrb r0, [r1, r0]
	cmp r0, #0
	beq _021E6770
	mov r4, #0x1a
_021E6770:
	cmp r5, #0
	beq _021E677E
	ldr r0, [sp, #4]
	ldr r1, [sp]
	add r2, r5, #0
	bl sub_02038F74
_021E677E:
	add r0, r4, #0
	add sp, #8
	pop {r3, r4, r5, pc}
	.balign 4, 0
_021E6784: .word _0221A680
_021E6788: .word 0x00001070
_021E678C: .word 0x000010DE
	thumb_func_end ov00_021E6690

	thumb_func_start ov00_021E6790
ov00_021E6790: ; 0x021E6790
	push {r3, r4, r5, r6, r7, lr}
	ldr r6, _021E67D8 ; =_0221A680
	mov r5, #0
	ldr r1, [r6]
	ldr r0, _021E67DC ; =0x0000107C
	add r4, r5, #0
	ldr r0, [r1, r0]
	cmp r0, #0
	ble _021E67D4
	ldr r7, _021E67DC ; =0x0000107C
_021E67A4:
	bl DWC_GetMyAID
	cmp r4, r0
	beq _021E67CA
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	bl DWC_IsValidAID
	cmp r0, #0
	beq _021E67CA
	lsl r0, r4, #0x18
	lsr r0, r0, #0x18
	mov r5, #1
	bl DWC_IsSendableReliable
	cmp r0, #0
	bne _021E67CA
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_021E67CA:
	ldr r0, [r6]
	add r4, r4, #1
	ldr r0, [r0, r7]
	cmp r4, r0
	blt _021E67A4
_021E67D4:
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E67D8: .word _0221A680
_021E67DC: .word 0x0000107C
	thumb_func_end ov00_021E6790

	thumb_func_start ov00_021E67E0
ov00_021E67E0: ; 0x021E67E0
	push {r4, lr}
	add r4, r0, #0
	ldr r0, _021E6840 ; =_0221A680
	ldr r1, [r0]
	ldr r0, _021E6844 ; =0x00001078
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E683A
	bl ov00_021E6790
	cmp r0, #0
	beq _021E683A
	bl DWC_GetAIDBitmap
	ldr r1, _021E6848 ; =0x0000FFFE
	tst r0, r1
	beq _021E683A
	ldr r1, _021E6840 ; =_0221A680
	ldr r0, _021E6844 ; =0x00001078
	ldr r2, [r1]
	mov r3, #1
	str r3, [r2, r0]
	ldr r2, [r1]
	add r0, #0x5c
	ldrh r0, [r2, r0]
	lsl r1, r0, #8
	mov r0, #2
	orr r0, r1
	str r0, [r2]
	bl DWC_GetAIDBitmap
	ldr r1, _021E6840 ; =_0221A680
	mov r2, #4
	ldr r1, [r1]
	bl DWC_SendReliableBitmap
	ldr r0, _021E6840 ; =_0221A680
	mov r2, #0
	ldr r1, [r0]
	lsl r0, r4, #2
	add r1, r1, r0
	ldr r0, _021E684C ; =0x000010AC
	str r2, [r1, r0]
	mov r0, #1
	pop {r4, pc}
_021E683A:
	mov r0, #0
	pop {r4, pc}
	nop
_021E6840: .word _0221A680
_021E6844: .word 0x00001078
_021E6848: .word 0x0000FFFE
_021E684C: .word 0x000010AC
	thumb_func_end ov00_021E67E0

	thumb_func_start ov00_021E6850
ov00_021E6850: ; 0x021E6850
	push {r3, r4, r5, r6, r7, lr}
	bl DWC_ProcessFriendsMatch
	bl ov00_021E6CE8
	ldr r0, _021E694C ; =_0221A680
	ldr r1, _021E6950 ; =0x00001090
	ldr r2, [r0]
	ldr r0, [r2, r1]
	cmp r0, #0
	beq _021E68D8
	add r0, r1, #0
	add r0, #0x44
	ldrh r0, [r2, r0]
	cmp r0, #1
	bne _021E6888
	add r0, r1, #0
	add r0, #0x40
	ldr r0, [r2, r0]
	cmp r0, #1
	bne _021E6888
	add r1, #0x46
	ldrh r0, [r2, r1]
	cmp r0, #1
	bne _021E6888
	bl ov00_021E7AE0
	b _021E688C
_021E6888:
	bl ov00_021E7ACC
_021E688C:
	bl ov00_021E765C
	ldr r0, _021E694C ; =_0221A680
	ldr r4, [r0]
	bl DWC_GetAIDBitmap
	mov r1, #0x42
	lsl r1, r1, #6
	ldr r2, [r4, r1]
	cmp r2, r0
	beq _021E68D8
	add r0, r1, #0
	add r0, #0x5f
	ldrb r0, [r4, r0]
	cmp r0, #0
	bne _021E68D8
	add r1, #0x1c
	ldr r0, [r4, r1]
	cmp r0, #0
	beq _021E68D8
	bl DWC_GetAIDBitmap
	add r4, r0, #0
	bl DWC_GetMyAID
	add r1, r0, #0
	add r0, r4, #0
	bl ov00_021E7AF4
	cmp r0, #0
	beq _021E68D8
	bl DWC_GetAIDBitmap
	ldr r1, _021E694C ; =_0221A680
	ldr r2, [r1]
	mov r1, #0x42
	lsl r1, r1, #6
	str r0, [r2, r1]
_021E68D8:
	ldr r6, _021E694C ; =_0221A680
	ldr r1, _021E6954 ; =0x00001070
	ldr r0, [r6]
	ldr r2, [r0, r1]
	cmp r2, #0x12
	bne _021E68F0
	bl ov00_021E6690
	cmp r0, #0
	bne _021E694A
	mov r0, #0x17
	pop {r3, r4, r5, r6, r7, pc}
_021E68F0:
	cmp r2, #0x11
	bne _021E68F8
	mov r0, #0x18
	pop {r3, r4, r5, r6, r7, pc}
_021E68F8:
	sub r2, r2, #7
	cmp r2, #1
	bhi _021E6946
	add r1, #0xc
	ldr r1, [r0, r1]
	mov r4, #0
	cmp r1, #0
	ble _021E6946
	ldr r7, _021E6958 ; =0x000010AC
	add r5, r4, #0
_021E690C:
	ldr r2, _021E6958 ; =0x000010AC
	add r1, r0, r5
	ldr r0, _021E6958 ; =0x000010AC
	ldr r2, [r1, r2]
	ldr r0, [r1, r0]
	add r2, r2, #1
	str r2, [r1, r7]
	cmp r0, #0x78
	blt _021E6938
	ldr r1, [r6]
	ldr r0, _021E695C ; =0x00001078
	ldr r0, [r1, r0]
	cmp r0, #0
	bne _021E6938
	add r0, r4, #0
	bl ov00_021E67E0
	cmp r0, #0
	beq _021E6938
	bl ov00_021E62D8
	b _021E6946
_021E6938:
	ldr r0, [r6]
	ldr r1, _021E6960 ; =0x0000107C
	add r4, r4, #1
	ldr r1, [r0, r1]
	add r5, r5, #4
	cmp r4, r1
	blt _021E690C
_021E6946:
	bl ov00_021E6690
_021E694A:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_021E694C: .word _0221A680
_021E6950: .word 0x00001090
_021E6954: .word 0x00001070
_021E6958: .word 0x000010AC
_021E695C: .word 0x00001078
_021E6960: .word 0x0000107C
	thumb_func_end ov00_021E6850

	.rodata

_0221602C:
	.byte 0x01, 0x02, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.balign 4, 0
_02216034:
	.asciz "%s = '%s'"
	.balign 4, 0

	.data

	.balign 4, 0
_02216400:
	.asciz "pokemondpds"
	.balign 4, 0
_0221640C:
	.asciz "1vTlwb"
	.balign 4, 0
_02216414:
	.asciz "ppw_lobby"
	.balign 4, 0
