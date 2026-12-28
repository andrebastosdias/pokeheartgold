	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02033908
sub_02033908: ; 0x02033908
	ldr r1, _02033918 ; =_021D4124
	ldr r2, [r1, #4]
	cmp r2, #0
	beq _02033914
	ldr r1, _0203391C ; =0x00001334
	strb r0, [r2, r1]
_02033914:
	bx lr
	nop
_02033918: .word _021D4124
_0203391C: .word 0x00001334
	thumb_func_end sub_02033908

	thumb_func_start sub_02033920
sub_02033920: ; 0x02033920
	ldr r0, _02033934 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033938 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #1
	bne _02033930
	mov r0, #1
	bx lr
_02033930:
	mov r0, #0
	bx lr
	.balign 4, 0
_02033934: .word _021D4124
_02033938: .word 0x00001310
	thumb_func_end sub_02033920

	thumb_func_start sub_0203393C
sub_0203393C: ; 0x0203393C
	ldr r0, _02033950 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033954 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #3
	bne _0203394C
	mov r0, #1
	bx lr
_0203394C:
	mov r0, #0
	bx lr
	.balign 4, 0
_02033950: .word _021D4124
_02033954: .word 0x00001310
	thumb_func_end sub_0203393C

	thumb_func_start sub_02033958
sub_02033958: ; 0x02033958
	ldr r0, _0203396C ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02033970 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #9
	bne _02033968
	mov r0, #1
	bx lr
_02033968:
	mov r0, #0
	bx lr
	.balign 4, 0
_0203396C: .word _021D4124
_02033970: .word 0x00001310
	thumb_func_end sub_02033958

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

	thumb_func_start sub_02033990
sub_02033990: ; 0x02033990
	ldr r0, _020339AC ; =_021D4124
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _020339A8
	ldr r0, _020339B0 ; =0x00001310
	ldr r0, [r1, r0]
	cmp r0, #2
	bne _020339A4
	mov r0, #1
	bx lr
_020339A4:
	mov r0, #0
	bx lr
_020339A8:
	mov r0, #0
	bx lr
	.balign 4, 0
_020339AC: .word _021D4124
_020339B0: .word 0x00001310
	thumb_func_end sub_02033990

	thumb_func_start sub_020339B4
sub_020339B4: ; 0x020339B4
	push {r4, r5, r6, lr}
	sub sp, #8
	add r6, r0, #0
	ldr r0, _020339E8 ; =_021D4124
	add r5, r1, #0
	ldr r1, [r0, #4]
	ldr r0, _020339EC ; =0x00001310
	add r4, r2, #0
	ldr r0, [r1, r0]
	cmp r0, #4
	bne _020339E2
	lsl r0, r3, #0x10
	lsr r0, r0, #0x10
	str r0, [sp]
	mov r0, #1
	lsl r2, r5, #0x10
	str r0, [sp, #4]
	mov r0, #0
	add r1, r6, #0
	lsr r2, r2, #0x10
	add r3, r4, #0
	bl WM_SetGameInfo
_020339E2:
	add sp, #8
	pop {r4, r5, r6, pc}
	nop
_020339E8: .word _021D4124
_020339EC: .word 0x00001310
	thumb_func_end sub_020339B4

	thumb_func_start sub_020339F0
sub_020339F0: ; 0x020339F0
	ldrh r0, [r0, #2]
	cmp r0, #0
	bne _02033A00
	ldr r0, _02033A04 ; =_021D4124
	mov r2, #1
	ldr r1, [r0, #4]
	ldr r0, _02033A08 ; =0x00001344
	strb r2, [r1, r0]
_02033A00:
	bx lr
	nop
_02033A04: .word _021D4124
_02033A08: .word 0x00001344
	thumb_func_end sub_020339F0

	thumb_func_start sub_02033A0C
sub_02033A0C: ; 0x02033A0C
	push {r4, lr}
	ldr r2, _02033A38 ; =_021D4124
	add r1, r0, #0
	ldr r3, [r2, #4]
	ldr r0, _02033A3C ; =0x00001344
	mov r4, #0
	strb r4, [r3, r0]
	ldr r2, [r2, #4]
	sub r0, #0x34
	ldr r0, [r2, r0]
	cmp r0, #4
	bne _02033A32
	ldr r0, _02033A40 ; =sub_020339F0
	bl WM_SetEntry
	cmp r0, #2
	bne _02033A32
	mov r0, #1
	pop {r4, pc}
_02033A32:
	mov r0, #0
	pop {r4, pc}
	nop
_02033A38: .word _021D4124
_02033A3C: .word 0x00001344
_02033A40: .word sub_020339F0
	thumb_func_end sub_02033A0C

	thumb_func_start sub_02033A44
sub_02033A44: ; 0x02033A44
	ldr r0, _02033A60 ; =_021D4124
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _02033A5C
	ldr r0, _02033A64 ; =0x00001345
	ldrb r0, [r1, r0]
	cmp r0, #6
	blo _02033A58
	mov r0, #1
	bx lr
_02033A58:
	mov r0, #0
	bx lr
_02033A5C:
	mov r0, #0
	bx lr
	.balign 4, 0
_02033A60: .word _021D4124
_02033A64: .word 0x00001345
	thumb_func_end sub_02033A44

	thumb_func_start sub_02033A68
sub_02033A68: ; 0x02033A68
	ldr r0, _02033A74 ; =_021D4124
	mov r2, #0
	ldr r1, [r0, #4]
	ldr r0, _02033A78 ; =0x00001345
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_02033A74: .word _021D4124
_02033A78: .word 0x00001345
	thumb_func_end sub_02033A68

	thumb_func_start sub_02033A7C
sub_02033A7C: ; 0x02033A7C
	ldr r1, _02033A88 ; =_021D4124
	ldr r2, [r1, #4]
	ldr r1, _02033A8C ; =0x00001320
	str r0, [r2, r1]
	bx lr
	nop
_02033A88: .word _021D4124
_02033A8C: .word 0x00001320
	thumb_func_end sub_02033A7C

	thumb_func_start sub_02033A90
sub_02033A90: ; 0x02033A90
	ldr r1, _02033A9C ; =_021D4124
	ldr r2, [r1, #4]
	ldr r1, _02033AA0 ; =0x00001328
	str r0, [r2, r1]
	bx lr
	nop
_02033A9C: .word _021D4124
_02033AA0: .word 0x00001328
	thumb_func_end sub_02033A90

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
