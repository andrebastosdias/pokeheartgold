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
