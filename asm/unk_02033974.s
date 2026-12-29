	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033974
sub_02033974: ; 0x02033974
	ldr r0, _02033988 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _0203398C ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #0xa
	bne _02033984
	mov r0, #1
	bx lr
_02033984:
	mov r0, #0
	bx lr
	.balign 4, 0
_02033988: .word _021D4124
_0203398C: .word 0x00001310
	thumb_func_end sub_02033974
