	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020339F0
sub_020339F0: ; 0x020339F0
	ldrh r0, [r0, #2]
	cmp r0, #0
	bne _02033A00
	ldr r0, _02033A04 ; =_021D4124
	mov r2, #1
	ldr r1, [r0, #4]
	ldr r0, _02033A08 ; =0x00001344
	strb r2, [r1, r0]
_02033A00:
	bx lr
	nop
_02033A04: .word _021D4124
_02033A08: .word 0x00001344
	thumb_func_end sub_020339F0

	thumb_func_start sub_02033A0C
sub_02033A0C: ; 0x02033A0C
	push {r4, lr}
	ldr r2, _02033A38 ; =_021D4124
	add r1, r0, #0
	ldr r3, [r2, #4]
	ldr r0, _02033A3C ; =0x00001344
	mov r4, #0
	strb r4, [r3, r0]
	ldr r2, [r2, #4]
	sub r0, #0x34
	ldr r0, [r2, r0]
	cmp r0, #4
	bne _02033A32
	ldr r0, _02033A40 ; =sub_020339F0
	bl WM_SetEntry
	cmp r0, #2
	bne _02033A32
	mov r0, #1
	pop {r4, pc}
_02033A32:
	mov r0, #0
	pop {r4, pc}
	nop
_02033A38: .word _021D4124
_02033A3C: .word 0x00001344
_02033A40: .word sub_020339F0
	thumb_func_end sub_02033A0C

	thumb_func_start sub_02033A44
sub_02033A44: ; 0x02033A44
	ldr r0, _02033A60 ; =_021D4124
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _02033A5C
	ldr r0, _02033A64 ; =0x00001345
	ldrb r0, [r1, r0]
	cmp r0, #6
	blo _02033A58
	mov r0, #1
	bx lr
_02033A58:
	mov r0, #0
	bx lr
_02033A5C:
	mov r0, #0
	bx lr
	.balign 4, 0
_02033A60: .word _021D4124
_02033A64: .word 0x00001345
	thumb_func_end sub_02033A44
