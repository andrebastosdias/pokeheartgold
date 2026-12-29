	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020356C0
sub_020356C0: ; 0x020356C0
	push {r3, r4}
	ldr r1, _020356E4 ; =_021D4134
	ldr r2, [r1, #8]
	cmp r2, #0
	beq _020356DE
	ldr r4, _020356E8 ; =0x00000D95
	lsl r0, r0, #0x18
	ldrb r1, [r2, r4]
	lsr r0, r0, #0x18
	mov r3, #4
	lsl r0, r0, #0x1f
	bic r1, r3
	lsr r0, r0, #0x1d
	orr r0, r1
	strb r0, [r2, r4]
_020356DE:
	pop {r3, r4}
	bx lr
	nop
_020356E4: .word _021D4134
_020356E8: .word 0x00000D95
	thumb_func_end sub_020356C0

	thumb_func_start sub_020356EC
sub_020356EC: ; 0x020356EC
	push {r4, r5}
	ldr r5, _02035718 ; =_021D4134
	ldr r2, [r5, #8]
	cmp r2, #0
	beq _02035712
	ldr r4, _0203571C ; =0x00000D95
	lsl r0, r0, #0x18
	ldrb r1, [r2, r4]
	lsr r0, r0, #0x18
	mov r3, #2
	lsl r0, r0, #0x1f
	bic r1, r3
	lsr r0, r0, #0x1e
	orr r0, r1
	strb r0, [r2, r4]
	ldr r2, _02035720 ; =0x0000FFFF
	ldr r1, [r5, #8]
	sub r0, r4, #7
	strh r2, [r1, r0]
_02035712:
	pop {r4, r5}
	bx lr
	nop
_02035718: .word _021D4134
_0203571C: .word 0x00000D95
_02035720: .word 0x0000FFFF
	thumb_func_end sub_020356EC
