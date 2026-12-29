	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02035838
sub_02035838: ; 0x02035838
	ldr r1, _02035848 ; =_021D4134
	ldr r3, _0203584C ; =MI_CpuCopy8
	ldr r2, [r1, #8]
	ldr r1, _02035850 ; =0x00000D68
	add r1, r2, r1
	mov r2, #8
	bx r3
	nop
_02035848: .word _021D4134
_0203584C: .word MI_CpuCopy8
_02035850: .word 0x00000D68
	thumb_func_end sub_02035838

	thumb_func_start sub_02035854
sub_02035854: ; 0x02035854
	push {r4, lr}
	add r4, r0, #0
	bl LinkBattleRuleset_sizeof
	ldr r1, _02035870 ; =_021D4134
	add r2, r0, #0
	ldr r3, [r1, #8]
	ldr r1, _02035874 ; =0x00000D7C
	add r0, r4, #0
	ldr r1, [r3, r1]
	bl MI_CpuCopy8
	pop {r4, pc}
	nop
_02035870: .word _021D4134
_02035874: .word 0x00000D7C
	thumb_func_end sub_02035854

	thumb_func_start sub_02035878
sub_02035878: ; 0x02035878
	ldr r0, _02035884 ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02035888 ; =0x00000D7C
	ldr r0, [r1, r0]
	bx lr
	nop
_02035884: .word _021D4134
_02035888: .word 0x00000D7C
	thumb_func_end sub_02035878

	thumb_func_start sub_0203588C
sub_0203588C: ; 0x0203588C
	push {r4, lr}
	bl sub_020352D8
	ldr r3, _020358A8 ; =_021D4134
	ldr r2, _020358AC ; =0x00000D88
	ldr r4, [r3, #8]
	ldrh r3, [r3]
	ldr r0, [r4, r2]
	sub r2, #8
	ldr r2, [r4, r2]
	mov r1, #0x5c
	bl sub_020339B4
	pop {r4, pc}
	.balign 4, 0
_020358A8: .word _021D4134
_020358AC: .word 0x00000D88
	thumb_func_end sub_0203588C

	thumb_func_start sub_020358B0
sub_020358B0: ; 0x020358B0
	ldr r3, _020358B4 ; =sub_02033A44
	bx r3
	.balign 4, 0
_020358B4: .word sub_02033A44
	thumb_func_end sub_020358B0

	thumb_func_start sub_020358B8
sub_020358B8: ; 0x020358B8
	push {r3, lr}
	ldr r1, _020358CC ; =_021D4134
	mov r2, #0x54
	ldr r1, [r1, #8]
	bl MI_CpuCopy8
	bl sub_0203588C
	pop {r3, pc}
	nop
_020358CC: .word _021D4134
	thumb_func_end sub_020358B8

	thumb_func_start sub_020358D0
sub_020358D0: ; 0x020358D0
	ldr r1, _020358F8 ; =_021D4134
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _020358F4
	lsl r1, r0, #1
	add r2, r3, r1
	ldr r1, _020358FC ; =0x00000D44
	ldrh r1, [r2, r1]
	cmp r1, #0
	beq _020358F4
	mov r1, #0x59
	lsl r1, r1, #2
	add r2, r3, r1
	mov r1, #0xc0
	mul r1, r0
	add r0, r2, r1
	add r0, #8
	bx lr
_020358F4:
	mov r0, #0
	bx lr
	.balign 4, 0
_020358F8: .word _021D4134
_020358FC: .word 0x00000D44
	thumb_func_end sub_020358D0
