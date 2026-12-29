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

	thumb_func_start sub_02033858
sub_02033858: ; 0x02033858
	push {r3, lr}
	ldr r0, _020338C4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020338C8 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #1
	beq _020338C2
	cmp r0, #6
	beq _0203387E
	cmp r0, #5
	beq _0203387E
	cmp r0, #4
	beq _0203387E
	mov r0, #3
	bl sub_02032844
	bl sub_02033830
	pop {r3, pc}
_0203387E:
	mov r0, #3
	bl sub_02032844
	ldr r0, _020338C4 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _020338CC ; =0x00001314
	ldr r0, [r1, r0]
	cmp r0, #5
	bhi _020338C2
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0203389C: ; jump table
	.short _020338B6 - _0203389C - 2 ; case 0
	.short _020338A8 - _0203389C - 2 ; case 1
	.short _020338C2 - _0203389C - 2 ; case 2
	.short _020338C2 - _0203389C - 2 ; case 3
	.short _020338B6 - _0203389C - 2 ; case 4
	.short _020338A8 - _0203389C - 2 ; case 5
_020338A8:
	bl sub_02033080
	cmp r0, #0
	bne _020338C2
	bl sub_02033830
	pop {r3, pc}
_020338B6:
	bl sub_02032B0C
	cmp r0, #0
	bne _020338C2
	bl sub_02033830
_020338C2:
	pop {r3, pc}
	.balign 4, 0
_020338C4: .word _021D4124
_020338C8: .word 0x00001310
_020338CC: .word 0x00001314
	thumb_func_end sub_02033858

	thumb_func_start sub_020338D0
sub_020338D0: ; 0x020338D0
	push {r3, lr}
	mov r0, #3
	bl sub_02032844
	ldr r0, _020338F0 ; =sub_02033214
	bl WM_End
	cmp r0, #2
	beq _020338EC
	mov r0, #9
	bl sub_02032844
	mov r0, #0
	pop {r3, pc}
_020338EC:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_020338F0: .word sub_02033214
	thumb_func_end sub_020338D0
