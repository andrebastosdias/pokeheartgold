	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033ACC
sub_02033ACC: ; 0x02033ACC
	ldr r1, _02033AD8 ; =_021D4124
	ldr r2, [r1, #4]
	ldr r1, _02033ADC ; =0x00001343
	strb r0, [r2, r1]
	bx lr
	nop
_02033AD8: .word _021D4124
_02033ADC: .word 0x00001343
	thumb_func_end sub_02033ACC
