	.include "macros.inc"
	.include "overlay_83_022414CC.inc"
	.include "global.inc"

	.text

	thumb_func_start ov83_022414CC
ov83_022414CC: ; 0x022414CC
	ldr r2, _022414D8 ; =0x000007AC
	strh r1, [r0, r2]
	ldrb r3, [r0, #0xd]
	add r1, r2, #2
	strh r3, [r0, r1]
	bx lr
	.balign 4, 0
_022414D8: .word 0x000007AC
	thumb_func_end ov83_022414CC

	thumb_func_start ov83_022414DC
ov83_022414DC: ; 0x022414DC
	push {r4, r5, r6, lr}
	add r5, r0, #0
	add r6, r2, #0
	add r4, r3, #0
	bl sub_0203769C
	cmp r5, r0
	beq _022414FC
	ldrh r0, [r6, #2]
	ldr r1, _02241500 ; =0x000007FC
	mov r2, #1
	strb r0, [r4, r1]
	ldrb r1, [r4, r1]
	add r0, r4, #0
	bl ov83_02240DE0
_022414FC:
	pop {r4, r5, r6, pc}
	nop
_02241500: .word 0x000007FC
	thumb_func_end ov83_022414DC

	thumb_func_start ov83_02241504
ov83_02241504: ; 0x02241504
	ldr r1, _0224150C ; =0x000007AC
	mov r2, #1
	strh r2, [r0, r1]
	bx lr
	.balign 4, 0
_0224150C: .word 0x000007AC
	thumb_func_end ov83_02241504

	thumb_func_start ov83_02241510
ov83_02241510: ; 0x02241510
	push {r4, r5, r6, lr}
	add r5, r0, #0
	add r4, r2, #0
	add r6, r3, #0
	bl sub_0203769C
	cmp r5, r0
	beq _02241526
	ldrh r1, [r4]
	ldr r0, _02241528 ; =0x000007FE
	strb r1, [r6, r0]
_02241526:
	pop {r4, r5, r6, pc}
	.balign 4, 0
_02241528: .word 0x000007FE
	thumb_func_end ov83_02241510
