	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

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
