	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033264
sub_02033264: ; 0x02033264
	push {r3, r4}
	ldr r0, _02033290 ; =_021D4124
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r0, _02033294 ; =0x0000132E
	add r3, r2, #0
	ldrh r4, [r1, r0]
	mov r1, #1
_02033274:
	add r0, r4, #0
	tst r0, r1
	beq _0203327C
	add r2, r2, #1
_0203327C:
	lsl r0, r4, #0xf
	add r3, r3, #1
	lsr r4, r0, #0x10
	cmp r3, #0x10
	blt _02033274
	lsl r0, r2, #0x10
	lsr r0, r0, #0x10
	pop {r3, r4}
	bx lr
	nop
_02033290: .word _021D4124
_02033294: .word 0x0000132E
	thumb_func_end sub_02033264
