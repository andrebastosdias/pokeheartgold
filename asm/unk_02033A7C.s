	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033A7C
sub_02033A7C: ; 0x02033A7C
	ldr r1, _02033A88 ; =_021D4124
	ldr r2, [r1, #4]
	ldr r1, _02033A8C ; =0x00001320
	str r0, [r2, r1]
	bx lr
	nop
_02033A88: .word _021D4124
_02033A8C: .word 0x00001320
	thumb_func_end sub_02033A7C
