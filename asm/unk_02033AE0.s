	.include "macros.inc"
	.include "unk_02033AE0.inc"
	.include "global.inc"

	.bss

_021D412C:
	.space 0x4

	.rodata

_020F692C:
	.byte 0x01, 0x01, 0x01, 0x01
	.byte 0x03, 0x03, 0x03, 0x04, 0x03, 0x04, 0x07, 0x03, 0x07, 0x04, 0x01, 0x04, 0x01, 0x01, 0x04, 0x01
	.byte 0x01, 0x01, 0x01, 0x03, 0x00, 0x00, 0x04, 0x01, 0x01, 0x02, 0x01, 0x01, 0x01, 0x03, 0x01, 0x03
	.byte 0x00, 0x01, 0x01, 0x01, 0x03
_020F6955:
	.byte 0x01, 0x01, 0x01, 0x01, 0x03, 0x03, 0x01, 0x01, 0x01, 0x01, 0x01
	.byte 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x00, 0x00, 0x01
	.byte 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x00, 0x01, 0x01, 0x01, 0x01, 0x00, 0x00
_020F6980:
	.word 0, sub_020342C0, 0
	.word 0, sub_020342C0, 0
	.word sub_0203776C, sub_020342C0, 0
	.word sub_020345D0, sub_02034520, 0
	.word sub_0203453C, sub_02034520, 0
	.word sub_02034524, sub_020342C0, 0
	.word sub_02038B3C, sub_02038C18, 0
	.word sub_02038B9C, sub_02038C18, 0
	.word 0, 0, 0
	.word 0, 0, 0
	.word sub_02037618, sub_020342C4, 0
	.word sub_02037640, sub_020342C4, 0
	.word sub_02037668, sub_020342C4, 0
	.word sub_020342CC, sub_020342C0, 0
	.word sub_02034310, sub_020342C0, 0
	.word sub_02034338, sub_020342C0, 0
	.word sub_02037A24, sub_020342C4, 0
	.word sub_02037AAC, sub_020342C4, 0
	.word sub_02037A98, sub_020342C8, 0
	.word sub_02037B6C, sub_02037B88, 0
	.word sub_02037C68, sub_02037C94, 0
	.word sub_02039220, sub_020342C0, 0

	.text

	thumb_func_start sub_02033FC4
sub_02033FC4: ; 0x02033FC4
	push {r3, r4, lr}
	sub sp, #0x2c
	ldr r3, _02033FEC ; =_020F692C
	add r4, r0, #0
	add r2, sp, #0
	mov r1, #0x29
_02033FD0:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02033FD0
	cmp r4, #0x29
	blo _02033FE4
	bl GF_AssertFail
_02033FE4:
	add r0, sp, #0
	ldrb r0, [r0, r4]
	add sp, #0x2c
	pop {r3, r4, pc}
	.balign 4, 0
_02033FEC: .word _020F692C
	thumb_func_end sub_02033FC4

	thumb_func_start sub_02033FF0
sub_02033FF0: ; 0x02033FF0
	push {r3, r4, lr}
	sub sp, #0x2c
	ldr r3, _02034018 ; =_020F6955
	add r4, r0, #0
	add r2, sp, #0
	mov r1, #0x29
_02033FFC:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02033FFC
	cmp r4, #0x29
	blo _02034010
	bl GF_AssertFail
_02034010:
	add r0, sp, #0
	ldrb r0, [r0, r4]
	add sp, #0x2c
	pop {r3, r4, pc}
	.balign 4, 0
_02034018: .word _020F6955
	thumb_func_end sub_02033FF0

	thumb_func_start sub_0203401C
sub_0203401C: ; 0x0203401C
	cmp r0, #0x12
	bgt _02034036
	bge _0203403A
	cmp r0, #0xd
	bgt _0203403E
	cmp r0, #7
	blt _0203403E
	beq _0203403A
	cmp r0, #9
	beq _0203403A
	cmp r0, #0xd
	beq _0203403A
	b _0203403E
_02034036:
	cmp r0, #0x1a
	bne _0203403E
_0203403A:
	mov r0, #1
	bx lr
_0203403E:
	mov r0, #0
	bx lr
	.balign 4, 0
	thumb_func_end sub_0203401C

	thumb_func_start sub_02034044
sub_02034044: ; 0x02034044
	sub r0, #0x13
	cmp r0, #0x11
	bhi _0203407E
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02034056: ; jump table
	.short _0203407A - _02034056 - 2 ; case 0
	.short _0203407A - _02034056 - 2 ; case 1
	.short _0203407A - _02034056 - 2 ; case 2
	.short _0203407A - _02034056 - 2 ; case 3
	.short _0203407A - _02034056 - 2 ; case 4
	.short _0203407A - _02034056 - 2 ; case 5
	.short _0203407A - _02034056 - 2 ; case 6
	.short _0203407E - _02034056 - 2 ; case 7
	.short _0203407E - _02034056 - 2 ; case 8
	.short _0203407E - _02034056 - 2 ; case 9
	.short _0203407A - _02034056 - 2 ; case 10
	.short _0203407E - _02034056 - 2 ; case 11
	.short _0203407E - _02034056 - 2 ; case 12
	.short _0203407E - _02034056 - 2 ; case 13
	.short _0203407A - _02034056 - 2 ; case 14
	.short _0203407A - _02034056 - 2 ; case 15
	.short _0203407A - _02034056 - 2 ; case 16
	.short _0203407A - _02034056 - 2 ; case 17
_0203407A:
	mov r0, #1
	bx lr
_0203407E:
	mov r0, #0
	bx lr
	.balign 4, 0
	thumb_func_end sub_02034044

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
