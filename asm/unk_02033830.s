	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033830
sub_02033830: ; 0x02033830
	push {r3, lr}
	ldr r0, _02033850 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033854 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #2
	bne _02033840
_0203383E:
	b _0203383E
_02033840:
	bl sub_02033108
	cmp r0, #0
	bne _0203384E
	mov r0, #0xa
	bl sub_02032844
_0203384E:
	pop {r3, pc}
	.balign 4, 0
_02033850: .word _021D4124
_02033854: .word 0x00001310
	thumb_func_end sub_02033830
