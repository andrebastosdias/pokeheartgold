	.include "macros.inc"
	.include "unk_02033AE0.inc"
	.include "global.inc"

	.bss

_021D412C:
	.space 0x4

	.rodata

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
