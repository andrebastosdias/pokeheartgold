	.include "macros.inc"
	.include "unk_02035900.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02036010
sub_02036010: ; 0x02036010
	push {r3, lr}
	bl sub_02035FF0
	cmp r0, #1
	bne _0203601E
	mov r0, #1
	pop {r3, pc}
_0203601E:
	mov r0, #0
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02036010

	thumb_func_start sub_02036024
sub_02036024: ; 0x02036024
	push {r4, lr}
	ldr r0, _020360D0 ; =_021D4140
	mov r4, #0
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _0203604E
	bl sub_0203993C
	bl sub_02034044
	cmp r0, #0
	beq _02036044
	bl ov00_021E6CB8
	mov r4, #1
	b _0203604E
_02036044:
	bl sub_0203507C
	cmp r0, #0
	beq _0203604E
	mov r4, #1
_0203604E:
	cmp r4, #0
	beq _020360CE
	bl sub_020379F8
	bl sub_020343E4
	ldr r0, _020360D0 ; =_021D4140
	mov r1, #0
	strb r1, [r0, #1]
	ldr r1, [r0, #8]
	ldr r0, _020360D4 ; =0x0000057C
	ldr r0, [r1, r0]
	bl SysTask_Destroy
	ldr r1, _020360D0 ; =_021D4140
	ldr r0, _020360D4 ; =0x0000057C
	ldr r2, [r1, #8]
	mov r3, #0
	str r3, [r2, r0]
	ldr r1, [r1, #8]
	sub r0, #0xec
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _020360D0 ; =_021D4140
	ldr r1, [r0, #8]
	ldr r0, _020360D8 ; =0x00000494
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _020360D0 ; =_021D4140
	ldr r1, [r0, #8]
	ldr r0, _020360DC ; =0x0000048C
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _020360D0 ; =_021D4140
	ldr r1, [r0, #8]
	ldr r0, _020360E0 ; =0x00000488
	ldr r0, [r1, r0]
	bl Heap_Free
	ldr r0, _020360D0 ; =_021D4140
	ldr r1, [r0, #8]
	mov r0, #0x5a
	lsl r0, r0, #4
	add r0, r1, r0
	bl sub_02033F90
	ldr r0, _020360D0 ; =_021D4140
	ldr r1, [r0, #8]
	mov r0, #0x16
	lsl r0, r0, #6
	add r0, r1, r0
	bl sub_02033F90
	ldr r0, _020360D0 ; =_021D4140
	ldr r0, [r0, #4]
	bl Heap_Free
	ldr r0, _020360D0 ; =_021D4140
	mov r1, #0
	str r1, [r0, #8]
	str r1, [r0, #4]
_020360CE:
	pop {r4, pc}
	.balign 4, 0
_020360D0: .word _021D4140
_020360D4: .word 0x0000057C
_020360D8: .word 0x00000494
_020360DC: .word 0x0000048C
_020360E0: .word 0x00000488
	thumb_func_end sub_02036024

	thumb_func_start sub_020360E4
sub_020360E4: ; 0x020360E4
	ldr r3, _020360E8 ; =sub_02035218
	bx r3
	.balign 4, 0
_020360E8: .word sub_02035218
	thumb_func_end sub_020360E4

	thumb_func_start sub_020360EC
sub_020360EC: ; 0x020360EC
	push {r3, lr}
	ldr r0, _02036118 ; =_021D4140
	ldrb r0, [r0, #1]
	cmp r0, #0
	beq _02036116
	bl sub_02036AD8
	bl sub_0203769C
	cmp r0, #0
	bne _02036110
	mov r0, #0
	bl sub_020373B4
	cmp r0, #0
	beq _02036110
	bl sub_02036508
_02036110:
	ldr r0, _02036118 ; =_021D4140
	mov r1, #0
	strb r1, [r0, #1]
_02036116:
	pop {r3, pc}
	.balign 4, 0
_02036118: .word _021D4140
	thumb_func_end sub_020360EC

	thumb_func_start sub_0203611C
sub_0203611C: ; 0x0203611C
	push {r3, lr}
	bl sub_020357FC
	cmp r0, #0
	beq _02036140
	bl sub_0203769C
	cmp r0, #0
	bne _0203613C
	bl sub_0203567C
	cmp r0, #0
	bne _02036140
	bl sub_02036024
	pop {r3, pc}
_0203613C:
	bl sub_02036024
_02036140:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_0203611C

	thumb_func_start sub_02036144
sub_02036144: ; 0x02036144
	push {r4, lr}
	bl sub_0203817C
	ldr r3, _02036214 ; =_021D4140
	ldr r0, [r3, #8]
	cmp r0, #0
	beq _020361FE
	ldr r2, _02036218 ; =0x000006B9
	ldrb r1, [r0, r2]
	cmp r1, #0
	bne _020361E0
	add r1, r2, #3
	ldrb r1, [r0, r1]
	add r4, r1, #1
	add r1, r2, #3
	strb r4, [r0, r1]
	mov r0, #0
	strb r0, [r3, #1]
	bl sub_02035F4C
	ldr r0, _02036214 ; =_021D4140
	ldr r1, _0203621C ; =gSystem
	ldr r0, [r0, #8]
	ldr r2, _02036220 ; =0x0000065C
	ldr r3, [r1, #0x44]
	ldr r1, _02036224 ; =0x00007FFF
	ldrh r4, [r0, r2]
	and r1, r3
	orr r1, r4
	strh r1, [r0, r2]
	bl sub_02036BE4
	bl sub_02036298
	ldr r0, _02036214 ; =_021D4140
	ldr r1, _02036220 ; =0x0000065C
	ldr r3, [r0, #8]
	mov r0, #2
	ldrh r2, [r3, r1]
	lsl r0, r0, #0xe
	and r0, r2
	strh r0, [r3, r1]
	bl sub_02035FF0
	cmp r0, #0
	bne _020361A4
	bl sub_020372E4
_020361A4:
	bl sub_0203769C
	cmp r0, #0
	bne _020361C6
	mov r0, #0
	bl sub_020373B4
	cmp r0, #0
	beq _020361C6
	bl sub_0203993C
	bl sub_02034084
	cmp r0, #0
	bne _020361C6
	bl sub_0203667C
_020361C6:
	bl sub_0203769C
	cmp r0, #0
	beq _020361D6
	bl sub_02035FF0
	cmp r0, #1
	bne _020361DA
_020361D6:
	bl sub_02037334
_020361DA:
	ldr r0, _02036214 ; =_021D4140
	mov r1, #1
	strb r1, [r0, #1]
_020361E0:
	ldr r0, _02036214 ; =_021D4140
	ldr r1, [r0, #8]
	ldr r0, _02036228 ; =0x00000694
	ldrh r0, [r1, r0]
	bl sub_020355C8
	bl sub_0203769C
	cmp r0, #0
	bne _020361F8
	bl sub_02035E9C
_020361F8:
	bl sub_0203611C
	b _02036204
_020361FE:
	mov r0, #0
	bl sub_020355C8
_02036204:
	mov r0, #0
	bl sub_02039A00
	bl sub_02037ADC
	mov r0, #1
	pop {r4, pc}
	nop
_02036214: .word _021D4140
_02036218: .word 0x000006B9
_0203621C: .word gSystem
_02036220: .word 0x0000065C
_02036224: .word 0x00007FFF
_02036228: .word 0x00000694
	thumb_func_end sub_02036144

	thumb_func_start sub_0203622C
sub_0203622C: ; 0x0203622C
	push {r4, lr}
	ldr r0, _02036248 ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02036240
	bl sub_02035DA4
_02036240:
	ldr r0, _02036248 ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	nop
_02036248: .word _021D4140
	thumb_func_end sub_0203622C

	thumb_func_start sub_0203624C
sub_0203624C: ; 0x0203624C
	push {r4, lr}
	ldr r0, _0203626C ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _02036266
	ldr r0, _02036270 ; =0x000006AD
	mov r1, #1
	strb r1, [r2, r0]
	bl sub_02035DA4
_02036266:
	ldr r0, _0203626C ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	.balign 4, 0
_0203626C: .word _021D4140
_02036270: .word 0x000006AD
	thumb_func_end sub_0203624C

	thumb_func_start sub_02036274
sub_02036274: ; 0x02036274
	push {r4, lr}
	ldr r0, _02036294 ; =_021D4140
	mov r1, #0
	ldrb r4, [r0, #1]
	strb r1, [r0, #1]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _0203628C
	bl sub_02035DA4
	bl sub_02034E2C
_0203628C:
	ldr r0, _02036294 ; =_021D4140
	strb r4, [r0, #1]
	pop {r4, pc}
	nop
_02036294: .word _021D4140
	thumb_func_end sub_02036274
