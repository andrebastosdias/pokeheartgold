	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.bss

_021D4134:
	.space 0xC

	.text

	thumb_func_start sub_02034B0C
sub_02034B0C: ; 0x02034B0C
	push {r3, r4, r5, r6, r7, lr}
	add r4, r0, #0
	ldr r0, _02034BCC ; =_021D4134
	add r7, r1, #0
	ldr r0, [r0, #8]
	cmp r0, #0
	bne _02034BCA
	ldr r1, _02034BD0 ; =0x00000D98
	mov r0, #0xf
	bl Heap_Alloc
	ldr r1, _02034BCC ; =_021D4134
	ldr r2, _02034BD0 ; =0x00000D98
	str r0, [r1, #8]
	mov r1, #0
	bl MI_CpuFill8
	bl sub_020335B4
	add r1, r0, #0
	mov r0, #0xf
	bl Heap_Alloc
	ldr r1, _02034BCC ; =_021D4134
	ldr r2, [r1, #8]
	ldr r1, _02034BD4 ; =0x00000D64
	str r0, [r2, r1]
	bl sub_020335B4
	add r2, r0, #0
	ldr r0, _02034BCC ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02034BD4 ; =0x00000D64
	ldr r0, [r1, r0]
	mov r1, #0
	bl MI_CpuFill8
	bl LinkBattleRuleset_sizeof
	add r1, r0, #0
	mov r0, #0xf
	bl Heap_Alloc
	ldr r1, _02034BCC ; =_021D4134
	ldr r2, [r1, #8]
	ldr r1, _02034BD8 ; =0x00000D7C
	str r0, [r2, r1]
	bl LinkBattleRuleset_sizeof
	add r2, r0, #0
	ldr r0, _02034BCC ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02034BD8 ; =0x00000D7C
	ldr r0, [r1, r0]
	mov r1, #0
	bl MI_CpuFill8
	mov r0, #0xf
	mov r1, #0x90
	bl Heap_Alloc
	ldr r2, _02034BCC ; =_021D4134
	ldr r1, _02034BDC ; =0x00000D84
	ldr r3, [r2, #8]
	str r0, [r3, r1]
	ldr r6, [r2, #8]
	mov r0, #0x1f
	ldr r5, [r6, r1]
	add r3, r5, #0
	and r3, r0
	mov r0, #0x20
	sub r0, r0, r3
	add r3, r0, r5
	add r0, r1, #4
	str r3, [r6, r0]
	ldr r5, _02034BE0 ; =0x00000333
	ldr r3, [r2, #8]
	sub r0, r1, #4
	str r5, [r3, r0]
	add r0, r1, #0
	ldr r3, [r2, #8]
	sub r0, #0xc
	str r4, [r3, r0]
	ldr r0, [r2, #8]
	sub r1, #0x1c
	add r0, r0, r1
	bl MailMsg_Init
	add r0, r7, #0
	bl sub_02034DF0
	bl WM_GetNextTgid
	ldr r1, _02034BCC ; =_021D4134
	strh r0, [r1]
_02034BCA:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02034BCC: .word _021D4134
_02034BD0: .word 0x00000D98
_02034BD4: .word 0x00000D64
_02034BD8: .word 0x00000D7C
_02034BDC: .word 0x00000D84
_02034BE0: .word 0x00000333
	thumb_func_end sub_02034B0C

	thumb_func_start sub_02034BE4
sub_02034BE4: ; 0x02034BE4
	ldr r0, _02034BF4 ; =_021D4134
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02034BF0
	mov r0, #1
	bx lr
_02034BF0:
	mov r0, #0
	bx lr
	.balign 4, 0
_02034BF4: .word _021D4134
	thumb_func_end sub_02034BE4

	thumb_func_start sub_02034BF8
sub_02034BF8: ; 0x02034BF8
	push {r4, r5}
	mov r5, #0
	cmp r2, #0
	ble _02034C18
_02034C00:
	ldrb r4, [r0]
	ldrb r3, [r1]
	cmp r4, r3
	beq _02034C0E
	mov r0, #0
	pop {r4, r5}
	bx lr
_02034C0E:
	add r5, r5, #1
	add r0, r0, #1
	add r1, r1, #1
	cmp r5, r2
	blt _02034C00
_02034C18:
	mov r0, #1
	pop {r4, r5}
	bx lr
	.balign 4, 0
	thumb_func_end sub_02034BF8

	thumb_func_start sub_02034C20
sub_02034C20: ; 0x02034C20
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	bl sub_0203993C
	add r5, r0, #0
	bl sub_02039954
	add r4, r6, #0
	add r7, r0, #0
	add r4, #0x50
	cmp r5, #0xe
	beq _02034C62
	ldrb r0, [r4, #4]
	bl sub_0203401C
	cmp r0, #0
	beq _02034C4C
	add r0, r5, #0
	bl sub_0203401C
	cmp r0, #0
	bne _02034C62
_02034C4C:
	add r0, r4, #0
	add r0, #0x54
	ldrb r0, [r0]
	cmp r0, #0
	beq _02034C5C
	ldrb r0, [r4, #4]
	cmp r0, #0xa
	beq _02034C88
_02034C5C:
	ldrb r0, [r4, #4]
	cmp r0, r5
	bne _02034C88
_02034C62:
	cmp r5, #0xe
	beq _02034C6C
	ldrb r0, [r4, #5]
	cmp r0, r7
	bne _02034C88
_02034C6C:
	ldr r1, _02034C8C ; =_021D4134
	add r0, r6, #0
	ldr r1, [r1, #8]
	mov r2, #0xc0
	add r1, #0x54
	bl MI_CpuCopy8
	ldr r0, _02034C8C ; =_021D4134
	ldr r1, _02034C90 ; =0x00000D95
	ldr r3, [r0, #8]
	mov r0, #0x40
	ldrb r2, [r3, r1]
	orr r0, r2
	strb r0, [r3, r1]
_02034C88:
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02034C8C: .word _021D4134
_02034C90: .word 0x00000D95
	thumb_func_end sub_02034C20

	thumb_func_start sub_02034C94
sub_02034C94: ; 0x02034C94
	push {r3, r4, r5, r6, r7, lr}
	ldr r0, _02034D50 ; =_021D4134
	ldr r1, _02034D54 ; =0x00000D95
	ldr r3, [r0, #8]
	ldrb r2, [r3, r1]
	add r7, r3, #0
	add r7, #0x54
	lsl r0, r2, #0x19
	lsr r0, r0, #0x1f
	beq _02034D4E
	mov r0, #0x40
	mov r6, #0
	bic r2, r0
	strb r2, [r3, r1]
	add r4, r6, #0
	add r5, r6, #0
_02034CB4:
	ldr r0, _02034D50 ; =_021D4134
	ldr r1, _02034D58 ; =0x00000D44
	ldr r0, [r0, #8]
	add r2, r0, r4
	ldrh r1, [r2, r1]
	cmp r1, #0
	beq _02034CFC
	mov r1, #0x46
	lsl r1, r1, #2
	add r0, r0, r1
	add r0, r0, r5
	add r1, r7, #4
	mov r2, #6
	bl sub_02034BF8
	cmp r0, #0
	beq _02034CFC
	ldr r2, _02034D50 ; =_021D4134
	mov r1, #0x4b
	ldr r3, [r2, #8]
	lsl r0, r6, #1
	add r3, r3, r0
	ldr r0, _02034D58 ; =0x00000D44
	lsl r1, r1, #2
	strh r1, [r3, r0]
	ldr r2, [r2, #8]
	sub r1, #0x18
	add r3, r2, r1
	mov r2, #0xc0
	add r1, r6, #0
	mul r1, r2
	add r0, r7, #0
	add r1, r3, r1
	bl MI_CpuCopy8
	pop {r3, r4, r5, r6, r7, pc}
_02034CFC:
	add r6, r6, #1
	add r4, r4, #2
	add r5, #0xc0
	cmp r6, #0x10
	blt _02034CB4
	ldr r0, _02034D50 ; =_021D4134
	ldr r1, _02034D58 ; =0x00000D44
	ldr r0, [r0, #8]
	mov r3, #0
	add r4, r0, #0
_02034D10:
	ldrh r2, [r4, r1]
	cmp r2, #0
	beq _02034D1E
	add r3, r3, #1
	add r4, r4, #2
	cmp r3, #0x10
	blt _02034D10
_02034D1E:
	cmp r3, #0x10
	bge _02034D4E
	lsl r2, r3, #1
	mov r1, #0x4b
	add r2, r0, r2
	ldr r0, _02034D58 ; =0x00000D44
	lsl r1, r1, #2
	strh r1, [r2, r0]
	ldr r2, _02034D50 ; =_021D4134
	sub r1, #0x18
	ldr r2, [r2, #8]
	add r0, r7, #0
	add r4, r2, r1
	mov r2, #0xc0
	add r1, r3, #0
	mul r1, r2
	add r1, r4, r1
	bl MI_CpuCopy8
	ldr r0, _02034D50 ; =_021D4134
	mov r2, #1
	ldr r1, [r0, #8]
	ldr r0, _02034D5C ; =0x00000D74
	strb r2, [r1, r0]
_02034D4E:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02034D50: .word _021D4134
_02034D54: .word 0x00000D95
_02034D58: .word 0x00000D44
_02034D5C: .word 0x00000D74
	thumb_func_end sub_02034C94

	thumb_func_start sub_02034D60
sub_02034D60: ; 0x02034D60
	push {r3, lr}
	cmp r1, #0
	beq _02034D6A
	bl OS_Terminate
_02034D6A:
	ldr r0, _02034D74 ; =_021D4134
	mov r1, #2
	str r1, [r0, #4]
	pop {r3, pc}
	nop
_02034D74: .word _021D4134
	thumb_func_end sub_02034D60

	thumb_func_start sub_02034D78
sub_02034D78: ; 0x02034D78
	ldr r0, _02034D84 ; =_021D4134
	mov r1, #0
	str r1, [r0, #4]
	ldr r3, _02034D88 ; =Sys_ClearSleepDisableFlag
	mov r0, #4
	bx r3
	.balign 4, 0
_02034D84: .word _021D4134
_02034D88: .word Sys_ClearSleepDisableFlag
	thumb_func_end sub_02034D78

	thumb_func_start sub_02034D8C
sub_02034D8C: ; 0x02034D8C
	push {r3, lr}
	mov r0, #4
	bl Sys_SetSleepDisableFlag
	ldr r0, _02034DB0 ; =_021D4134
	mov r1, #1
	str r1, [r0, #4]
	ldr r1, _02034DB4 ; =sub_02034D60
	mov r0, #8
	mov r2, #0
	bl WVR_StartUpAsync
	cmp r0, #1
	beq _02034DAC
	bl OS_Terminate
_02034DAC:
	pop {r3, pc}
	nop
_02034DB0: .word _021D4134
_02034DB4: .word sub_02034D60
	thumb_func_end sub_02034D8C

	thumb_func_start sub_02034DB8
sub_02034DB8: ; 0x02034DB8
	ldr r0, _02034DC8 ; =_021D4134
	ldr r0, [r0, #4]
	cmp r0, #2
	bne _02034DC4
	mov r0, #1
	bx lr
_02034DC4:
	mov r0, #0
	bx lr
	.balign 4, 0
_02034DC8: .word _021D4134
	thumb_func_end sub_02034DB8

	thumb_func_start sub_02034DCC
sub_02034DCC: ; 0x02034DCC
	ldr r0, _02034DDC ; =_021D4134
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _02034DD8
	mov r0, #1
	bx lr
_02034DD8:
	mov r0, #0
	bx lr
	.balign 4, 0
_02034DDC: .word _021D4134
	thumb_func_end sub_02034DCC

	thumb_func_start sub_02034DE0
sub_02034DE0: ; 0x02034DE0
	ldr r3, _02034DE8 ; =WVR_TerminateAsync
	ldr r0, _02034DEC ; =sub_02034D78
	mov r1, #0
	bx r3
	.balign 4, 0
_02034DE8: .word WVR_TerminateAsync
_02034DEC: .word sub_02034D78
	thumb_func_end sub_02034DE0

	thumb_func_start sub_02034DF0
sub_02034DF0: ; 0x02034DF0
	push {r4, lr}
	ldr r2, _02034E28 ; =_021D4134
	add r1, r0, #0
	mov r0, #0xd7
	ldr r3, [r2, #8]
	mov r4, #0
	lsl r0, r0, #4
	str r4, [r3, r0]
	ldr r2, [r2, #8]
	sub r0, #0xc
	ldr r3, [r2, r0]
	mov r0, #0x1f
	add r2, r3, #0
	and r2, r0
	mov r0, #0x20
	sub r0, r0, r2
	add r0, r3, r0
	bl sub_02033528
	ldr r0, _02034E28 ; =_021D4134
	ldr r1, [r0, #8]
	mov r0, #0x36
	lsl r0, r0, #6
	ldr r0, [r1, r0]
	bl sub_02033234
	pop {r4, pc}
	nop
_02034E28: .word _021D4134
	thumb_func_end sub_02034DF0
