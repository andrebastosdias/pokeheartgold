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

	thumb_func_start sub_02033AB8
sub_02033AB8: ; 0x02033AB8
	ldr r0, _02033AC4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033AC8 ; =0x00001342
	ldrb r0, [r1, r0]
	bx lr
	nop
_02033AC4: .word _021D4124
_02033AC8: .word 0x00001342
	thumb_func_end sub_02033AB8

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
