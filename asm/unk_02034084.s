	.include "macros.inc"
	.include "unk_02033AE0.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02034084
sub_02034084: ; 0x02034084
	cmp r0, #0x1d
	beq _02034090
	cmp r0, #0x21
	beq _02034090
	cmp r0, #0x23
	bne _02034094
_02034090:
	mov r0, #1
	bx lr
_02034094:
	mov r0, #0
	bx lr
	thumb_func_end sub_02034084

	thumb_func_start sub_02034098
sub_02034098: ; 0x02034098
	cmp r0, #0x17
	bgt _020340B8
	add r1, r0, #0
	sub r1, #0x13
	bmi _020340C0
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_020340AE: ; jump table
	.short _020340BC - _020340AE - 2 ; case 0
	.short _020340BC - _020340AE - 2 ; case 1
	.short _020340BC - _020340AE - 2 ; case 2
	.short _020340BC - _020340AE - 2 ; case 3
	.short _020340BC - _020340AE - 2 ; case 4
_020340B8:
	cmp r0, #0x22
	bne _020340C0
_020340BC:
	mov r0, #1
	bx lr
_020340C0:
	mov r0, #0
	bx lr
	thumb_func_end sub_02034098

	thumb_func_start sub_020340C4
sub_020340C4: ; 0x020340C4
	cmp r0, #0x26
	bgt _020340F6
	bge _02034102
	cmp r0, #8
	bgt _020340F0
	cmp r0, #0
	blt _02034106
	add r1, r0, r0
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_020340DE: ; jump table
	.short _02034106 - _020340DE - 2 ; case 0
	.short _02034102 - _020340DE - 2 ; case 1
	.short _02034102 - _020340DE - 2 ; case 2
	.short _02034102 - _020340DE - 2 ; case 3
	.short _02034102 - _020340DE - 2 ; case 4
	.short _02034102 - _020340DE - 2 ; case 5
	.short _02034106 - _020340DE - 2 ; case 6
	.short _02034106 - _020340DE - 2 ; case 7
	.short _02034102 - _020340DE - 2 ; case 8
_020340F0:
	cmp r0, #0x25
	beq _02034102
	b _02034106
_020340F6:
	cmp r0, #0x27
	bgt _020340FE
	beq _02034102
	b _02034106
_020340FE:
	cmp r0, #0x28
	bne _02034106
_02034102:
	mov r0, #1
	bx lr
_02034106:
	mov r0, #0
	bx lr
	.balign 4, 0
	thumb_func_end sub_020340C4
