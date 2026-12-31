	.include "macros.inc"
	.include "overlay_80_02232908.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_02232908
ov80_02232908: ; 0x02232908
	push {r4, r5, r6, r7, lr}
	sub sp, #0x18c
	add r5, r0, #0
	bl ov80_022329B4
	mov r4, #0
	add r6, r5, #0
	add r7, r4, #0
_02232918:
	str r7, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #6
	lsr r2, r2, #0x18
	add r3, r7, #0
	bl sub_02030D84
	strh r0, [r6, #0x30]
	add r4, r4, #1
	add r6, r6, #2
	cmp r4, #0xe
	blt _02232918
	mov r6, #0
	add r4, sp, #0x30
	add r7, r5, #0
_02232938:
	mov r0, #0
	str r0, [sp]
	lsl r2, r6, #0x18
	ldr r0, [r5, #8]
	mov r1, #8
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030D84
	strh r0, [r4]
	ldrh r1, [r4]
	mov r0, #0x9b
	lsl r0, r0, #2
	strh r1, [r7, r0]
	add r6, r6, #1
	add r4, r4, #2
	add r7, r7, #2
	cmp r6, #4
	blt _02232938
	add r0, sp, #0x18
	str r0, [sp]
	mov r0, #4
	str r0, [sp, #4]
	mov r0, #0xb
	str r0, [sp, #8]
	mov r0, #0xcd
	str r0, [sp, #0xc]
	add r0, sp, #0x3c
	add r1, sp, #0x30
	add r2, sp, #0x10
	mov r3, #0
	bl FrontierMon_InitTeam
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	mov r7, #0
	add r4, sp, #0x3c
_02232986:
	add r0, r5, #0
	bl BattleCastle_GetLevel
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r1, [r5, #0x2c]
	add r0, r5, #0
	add r2, r6, #0
	bl ov80_02237E18
	add r7, r7, #1
	add r4, #0x38
	cmp r7, #4
	blt _02232986
	add r0, r6, #0
	bl Heap_Free
	add sp, #0x18c
	pop {r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02232908

	thumb_func_start ov80_022329B4
ov80_022329B4: ; 0x022329B4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r0, #0
	ldr r0, [r5, #0x28]
	bl Party_GetCount
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	mov r4, #0
	str r0, [sp, #4]
	cmp r0, #0
	ble _02232AB6
	add r7, sp, #8
_022329CE:
	ldr r0, [r5, #0x28]
	add r1, r4, #0
	bl Party_GetMonByIndex
	add r6, r0, #0
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #2
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030D84
	add r2, sp, #8
	strh r0, [r7, #2]
	add r0, r6, #0
	mov r1, #0xa3
	add r2, #2
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030D84
	strb r0, [r7]
	add r0, r6, #0
	mov r1, #0x3a
	add r2, sp, #8
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #1
	bl sub_02030D84
	strb r0, [r7]
	add r0, r6, #0
	mov r1, #0x3b
	add r2, sp, #8
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #2
	bl sub_02030D84
	strb r0, [r7]
	add r0, r6, #0
	mov r1, #0x3c
	add r2, sp, #8
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	mov r1, #3
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	add r3, r1, #0
	bl sub_02030D84
	strb r0, [r7]
	add r0, r6, #0
	mov r1, #0x3d
	add r2, sp, #8
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #4
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030D84
	str r0, [sp, #0xc]
	add r0, r6, #0
	mov r1, #0xa0
	add r2, sp, #0xc
	bl SetMonData
	mov r0, #0
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #5
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030D84
	add r2, sp, #8
	strh r0, [r7, #2]
	add r0, r6, #0
	mov r1, #6
	add r2, #2
	bl SetMonData
	ldr r0, [sp, #4]
	add r4, r4, #1
	cmp r4, r0
	blt _022329CE
_02232AB6:
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_022329B4

	thumb_func_start ov80_02232ABC
ov80_02232ABC: ; 0x02232ABC
	push {r4, lr}
	add r4, r0, #0
	beq _02232AE6
	ldr r0, [r4, #0x28]
	cmp r0, #0
	beq _02232ACC
	bl Heap_Free
_02232ACC:
	ldr r0, [r4, #0x2c]
	cmp r0, #0
	beq _02232AD6
	bl Heap_Free
_02232AD6:
	ldr r2, _02232AE8 ; =0x00000A28
	add r0, r4, #0
	mov r1, #0
	bl MI_CpuFill8
	add r0, r4, #0
	bl Heap_Free
_02232AE6:
	pop {r4, pc}
	.balign 4, 0
_02232AE8: .word 0x00000A28
	thumb_func_end ov80_02232ABC

	thumb_func_start ov80_02232AEC
ov80_02232AEC: ; 0x02232AEC
	push {r3, r4, r5, r6, r7, lr}
	add r7, r0, #0
	add r6, r1, #0
	mov r4, #0
	add r5, r7, #0
_02232AF6:
	lsl r1, r4, #0x18
	add r0, r6, #0
	lsr r1, r1, #0x18
	bl ov80_02232B44
	mov r1, #0xe
	lsl r1, r1, #6
	strh r0, [r5, r1]
	add r4, r4, #1
	add r5, r5, #2
	cmp r4, #6
	blt _02232AF6
	mov r3, #0
	sub r0, r1, #4
_02232B12:
	add r2, r6, r3
	ldrb r5, [r2, #8]
	mov r4, #0x37
	add r1, r7, r3
	lsl r4, r4, #4
	strb r5, [r1, r4]
	ldrb r5, [r2, #0xc]
	add r4, r4, #4
	add r3, r3, #1
	strb r5, [r1, r4]
	mov r4, #0xde
	lsl r4, r4, #2
	ldrb r5, [r2, #0x10]
	cmp r3, #4
	strb r5, [r1, r4]
	ldrb r2, [r2, #0x14]
	strb r2, [r1, r0]
	blt _02232B12
	ldrh r1, [r6, #0x28]
	ldr r0, _02232B40 ; =0x00000A1C
	strh r1, [r7, r0]
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02232B40: .word 0x00000A1C
	thumb_func_end ov80_02232AEC

	thumb_func_start ov80_02232B44
ov80_02232B44: ; 0x02232B44
	push {r3, lr}
	cmp r1, #6
	blo _02232B52
	bl GF_AssertFail
	mov r0, #0
	pop {r3, pc}
_02232B52:
	ldrh r0, [r0, #0x20]
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02232B44

	thumb_func_start ov80_02232B58
ov80_02232B58: ; 0x02232B58
	push {r4, r5, r6, r7, lr}
	sub sp, #0x2c
	add r5, r0, #0
	ldr r0, [r5, #4]
	add r6, r1, #0
	bl sub_02030E08
	str r0, [sp, #4]
	ldr r0, [r5, #4]
	bl Save_Frontier_GetStatic
	add r4, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleCastle_GetOpponentMonCount
	ldrb r1, [r5, #0x10]
	add r0, sp, #0x10
	strb r1, [r0, #8]
	mov r1, #0
	add r0, sp, #0x18
	str r0, [sp]
	ldr r0, [r5, #8]
	add r2, r1, #0
	add r3, r1, #0
	bl sub_02030CF4
	ldr r0, [r5, #8]
	mov r1, #1
	bl sub_02030CE0
	mov r2, #0
	ldrb r1, [r5, #0x11]
	add r0, sp, #0x10
	add r3, r2, #0
	strb r1, [r0, #8]
	add r0, sp, #0x18
	str r0, [sp]
	ldr r0, [r5, #8]
	mov r1, #1
	bl sub_02030CF4
	ldrb r0, [r5, #0x10]
	bl sub_0205C1A0
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1A0
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0x14]
	add r0, r4, #0
	add r1, r7, #0
	bl sub_02031108
	cmp r6, #2
	beq _02232CCA
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	bl sub_0205C268
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierSave_GetStat
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0x14]
	add r0, r4, #0
	add r1, r7, #0
	bl sub_0203126C
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1C8
	bl sub_0205C268
	add r2, r0, #0
	add r0, r4, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	str r0, [sp, #0xc]
	ldrb r0, [r5, #0x10]
	bl sub_0205C1F0
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	add r0, r4, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	add r7, r0, #0
	ldrh r0, [r5, #0x14]
	cmp r0, r6
	bne _02232C6E
	ldrb r0, [r5, #0x10]
	bl sub_0205C240
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C240
	bl sub_0205C268
	lsl r3, r7, #0x10
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	lsr r3, r3, #0x10
	bl sub_0203126C
	b _02232C94
_02232C6E:
	ldr r0, [sp, #0xc]
	cmp r6, r0
	bhs _02232C94
	ldrb r0, [r5, #0x10]
	bl sub_0205C240
	add r6, r0, #0
	ldrb r0, [r5, #0x10]
	bl sub_0205C240
	bl sub_0205C268
	lsl r3, r7, #0x10
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	lsr r3, r3, #0x10
	bl sub_02031108
_02232C94:
	add r0, r5, #0
	add r0, #0x27
	ldrb r1, [r0]
	add r0, sp, #0x10
	mov r3, #0
	strb r1, [r0, #8]
	add r0, sp, #0x18
	str r0, [sp]
	ldrb r2, [r5, #0x10]
	ldr r0, [sp, #4]
	mov r1, #9
	bl sub_02030E18
	ldrb r0, [r5, #0x10]
	cmp r0, #3
	bne _02232CCA
	mov r0, #0x6c
	bl sub_0205C268
	add r3, r5, #0
	add r3, #0x27
	add r2, r0, #0
	ldrb r3, [r3]
	add r0, r4, #0
	mov r1, #0x6c
	bl sub_02031108
_02232CCA:
	mov r4, #0
	add r6, sp, #0x10
	add r7, sp, #0x10
_02232CD0:
	lsl r0, r4, #1
	add r0, r5, r0
	ldrh r0, [r0, #0x30]
	lsl r2, r4, #0x18
	mov r1, #6
	strh r0, [r7]
	str r6, [sp]
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #0xe
	blo _02232CD0
	mov r4, #0
	add r6, sp, #0x18
	add r7, sp, #0x10
_02232CF8:
	add r0, r5, r4
	add r0, #0x24
	ldrb r0, [r0]
	lsl r2, r4, #0x18
	mov r1, #7
	strb r0, [r7, #8]
	str r6, [sp]
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #3
	blo _02232CF8
	ldr r0, [r5, #0x28]
	bl Party_GetCount
	mov r4, #0
	str r0, [sp, #8]
	cmp r0, #0
	bls _02232E10
	add r7, sp, #0x10
_02232D2A:
	ldr r0, [r5, #0x28]
	add r1, r4, #0
	bl Party_GetMonByIndex
	mov r1, #0xa3
	mov r2, #0
	add r6, r0, #0
	bl GetMonData
	strh r0, [r7]
	add r0, sp, #0x10
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #2
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #0x3a
	mov r2, #0
	bl GetMonData
	strb r0, [r7, #8]
	add r0, sp, #0x18
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #0x3b
	mov r2, #0
	bl GetMonData
	strb r0, [r7, #8]
	add r0, sp, #0x18
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #1
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #0x3c
	mov r2, #0
	bl GetMonData
	strb r0, [r7, #8]
	add r0, sp, #0x18
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #2
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #0x3d
	mov r2, #0
	bl GetMonData
	strb r0, [r7, #8]
	add r0, sp, #0x18
	str r0, [sp]
	mov r1, #3
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	lsr r2, r2, #0x18
	add r3, r1, #0
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #0xa0
	mov r2, #0
	bl GetMonData
	str r0, [sp, #0x1c]
	add r0, sp, #0x1c
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #4
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r6, #0
	mov r1, #6
	mov r2, #0
	bl GetMonData
	strh r0, [r7]
	add r0, sp, #0x10
	str r0, [sp]
	lsl r2, r4, #0x18
	ldr r0, [r5, #8]
	mov r1, #5
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	ldr r0, [sp, #8]
	cmp r4, r0
	blo _02232D2A
_02232E10:
	ldr r0, [r5, #0x2c]
	bl Party_GetCount
	add r6, r0, #0
	ldr r4, _02232E54 ; =0x00000000
	beq _02232E4E
	add r7, sp, #0x10
_02232E1E:
	ldr r0, [r5, #0x2c]
	add r1, r4, #0
	bl Party_GetMonByIndex
	lsl r0, r4, #1
	add r1, r5, r0
	mov r0, #0x9b
	lsl r0, r0, #2
	ldrh r1, [r1, r0]
	add r0, sp, #0x10
	lsl r2, r4, #0x18
	strh r1, [r0]
	str r7, [sp]
	ldr r0, [r5, #8]
	mov r1, #8
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030CF4
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r6
	blo _02232E1E
_02232E4E:
	add sp, #0x2c
	pop {r4, r5, r6, r7, pc}
	nop
_02232E54: .word 0x00000000
	thumb_func_end ov80_02232B58

	thumb_func_start ov80_02232E58
ov80_02232E58: ; 0x02232E58
	ldrb r1, [r0, #0x11]
	add r1, r1, #1
	strb r1, [r0, #0x11]
	ldrb r0, [r0, #0x11]
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02232E58

	thumb_func_start ov80_02232E64
ov80_02232E64: ; 0x02232E64
	ldrb r0, [r0, #0x11]
	bx lr
	thumb_func_end ov80_02232E64

	thumb_func_start ov80_02232E68
ov80_02232E68: ; 0x02232E68
	push {r4, lr}
	sub sp, #0x30
	add r2, r0, #0
	ldrb r4, [r2, #0x11]
	mov r3, #7
	mul r3, r1
	add r1, r4, r3
	lsl r1, r1, #0x18
	lsr r1, r1, #0x17
	add r1, r2, r1
	ldrh r1, [r1, #0x30]
	add r0, sp, #0
	mov r2, #0xb
	mov r3, #0xcc
	bl ov80_02229F04
	bl Heap_Free
	add r0, sp, #0
	ldrh r0, [r0, #4]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	bl ov80_0222A30C
	add sp, #0x30
	pop {r4, pc}
	thumb_func_end ov80_02232E68

	thumb_func_start ov80_02232E9C
ov80_02232E9C: ; 0x02232E9C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	mov r4, #0
_02232EA2:
	ldr r0, [r5, #4]
	bl Save_Frontier_GetStatic
	add r6, r0, #0
	lsl r1, r4, #0x18
	ldrb r0, [r5, #0x10]
	lsr r1, r1, #0x18
	bl sub_0205C174
	add r7, r0, #0
	lsl r1, r4, #0x18
	ldrb r0, [r5, #0x10]
	lsr r1, r1, #0x18
	bl sub_0205C174
	bl sub_0205C268
	add r2, r0, #0
	add r0, r6, #0
	add r1, r7, #0
	mov r3, #1
	bl sub_02031108
	add r4, r4, #1
	cmp r4, #3
	blt _02232EA2
	add r0, r5, #0
	mov r1, #1
	bl ov80_02232B58
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02232E9C

	thumb_func_start ov80_02232EE0
ov80_02232EE0: ; 0x02232EE0
	add r1, r0, #0
	mov r2, #1
	add r1, #0x27
	strb r2, [r1]
	ldrh r1, [r0, #0x16]
	cmp r1, #8
	bhs _02232EF2
	add r1, r1, #1
	strh r1, [r0, #0x16]
_02232EF2:
	ldr r3, _02232EFC ; =ov80_02232B58
	mov r1, #0
	strb r1, [r0, #0x11]
	bx r3
	nop
_02232EFC: .word ov80_02232B58
	thumb_func_end ov80_02232EE0

	thumb_func_start ov80_02232F00
ov80_02232F00: ; 0x02232F00
	ldr r3, _02232F04 ; =BattleCastle_BuildOpponentParty
	bx r3
	.balign 4, 0
_02232F04: .word BattleCastle_BuildOpponentParty
	thumb_func_end ov80_02232F00
