	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033908
sub_02033908: ; 0x02033908
	ldr r1, _02033918 ; =_021D4124
	ldr r2, [r1, #4]
	cmp r2, #0
	beq _02033914
	ldr r1, _0203391C ; =0x00001334
	strb r0, [r2, r1]
_02033914:
	bx lr
	nop
_02033918: .word _021D4124
_0203391C: .word 0x00001334
	thumb_func_end sub_02033908
