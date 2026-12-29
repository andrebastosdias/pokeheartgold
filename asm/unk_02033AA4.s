	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033AA4
sub_02033AA4: ; 0x02033AA4
	ldr r1, _02033AB0 ; =_021D4124
	ldr r2, [r1, #4]
	ldr r1, _02033AB4 ; =0x00001342
	strb r0, [r2, r1]
	bx lr
	nop
_02033AB0: .word _021D4124
_02033AB4: .word 0x00001342
	thumb_func_end sub_02033AA4
