	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033214
sub_02033214: ; 0x02033214
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _02033224
	mov r0, #0xa
	bl sub_02032844
	pop {r3, pc}
_02033224:
	mov r0, #0
	add r1, r0, #0
	bl WVR_TerminateAsync
	mov r0, #0
	bl sub_02032844
	pop {r3, pc}
	thumb_func_end sub_02033214

	thumb_func_start sub_02033234
sub_02033234: ; 0x02033234
	ldr r1, _0203323C ; =_021D4124
	ldr r1, [r1, #4]
	str r0, [r1, #8]
	bx lr
	.balign 4, 0
_0203323C: .word _021D4124
	thumb_func_end sub_02033234

	thumb_func_start sub_02033240
sub_02033240: ; 0x02033240
	ldr r2, _0203324C ; =_021D4124
	ldr r3, [r2, #4]
	str r0, [r3]
	ldr r0, [r2, #4]
	strh r1, [r0, #4]
	bx lr
	.balign 4, 0
_0203324C: .word _021D4124
	thumb_func_end sub_02033240
