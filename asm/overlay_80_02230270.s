	.include "macros.inc"
	.include "overlay_80_02230270.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_02230270
ov80_02230270: ; 0x02230270
	push {r4, r5, r6, r7, lr}
	sub sp, #0x19c
	add r5, r0, #0
	ldrb r0, [r5, #4]
	bl BattleFactory_GetMonCount
	ldr r7, _0223040C ; =0x000004F4
	mov r4, #0
	add r6, r5, #0
_02230282:
	lsl r2, r4, #0x18
	ldr r0, [r5, r7]
	mov r1, #3
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	strh r0, [r6, #0x18]
	add r4, r4, #1
	add r6, r6, #2
	cmp r4, #0xe
	blt _02230282
	add r0, sp, #0x28
	mov r4, #0
	add r6, sp, #0x40
	str r0, [sp, #0x14]
	add r7, sp, #0x20
	str r5, [sp, #0x10]
_022302A6:
	ldr r0, _0223040C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #4
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	strh r0, [r6]
	ldr r0, _0223040C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #6
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	ldr r1, [sp, #0x14]
	lsl r2, r4, #0x18
	str r0, [r1]
	ldr r0, _0223040C ; =0x000004F4
	mov r1, #5
	ldr r0, [r5, r0]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	strb r0, [r7]
	ldrh r2, [r6]
	ldr r1, [sp, #0x10]
	ldr r0, _02230410 ; =0x000004E8
	add r4, r4, #1
	strh r2, [r1, r0]
	ldr r0, [sp, #0x14]
	add r6, r6, #2
	add r0, r0, #4
	str r0, [sp, #0x14]
	add r0, r1, #0
	add r0, r0, #2
	add r7, r7, #1
	str r0, [sp, #0x10]
	cmp r4, #4
	blt _022302A6
	mov r0, #0
	str r0, [sp]
	mov r0, #4
	str r0, [sp, #4]
	mov r0, #0xb
	str r0, [sp, #8]
	mov r0, #0xcd
	str r0, [sp, #0xc]
	add r0, sp, #0x4c
	add r1, sp, #0x40
	add r2, sp, #0x20
	add r3, sp, #0x28
	bl FrontierMon_InitTeam
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	mov r7, #0
	add r4, sp, #0x4c
_02230324:
	add r0, r5, #0
	bl BattleFactory_GetLevel
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r0, _02230414 ; =0x000004F8
	ldr r1, _02230418 ; =0x000004D4
	ldr r0, [r5, r0]
	ldr r1, [r5, r1]
	add r2, r6, #0
	bl ov80_0222A3BC
	add r7, r7, #1
	add r4, #0x38
	cmp r7, #4
	blt _02230324
	add r0, r6, #0
	bl Heap_Free
	add r0, sp, #0x28
	mov r4, #0
	add r6, sp, #0x40
	str r0, [sp, #0x1c]
	add r7, sp, #0x20
	str r5, [sp, #0x18]
_0223035C:
	ldr r0, _0223040C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #7
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	strh r0, [r6]
	ldr r0, _0223040C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #9
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	ldr r1, [sp, #0x1c]
	lsl r2, r4, #0x18
	str r0, [r1]
	ldr r0, _0223040C ; =0x000004F4
	mov r1, #8
	ldr r0, [r5, r0]
	lsr r2, r2, #0x18
	mov r3, #0
	bl sub_02030A24
	strb r0, [r7]
	ldrh r2, [r6]
	ldr r1, [sp, #0x18]
	ldr r0, _0223041C ; =0x000003D2
	add r4, r4, #1
	strh r2, [r1, r0]
	ldr r0, [sp, #0x1c]
	add r6, r6, #2
	add r0, r0, #4
	str r0, [sp, #0x1c]
	add r0, r1, #0
	add r0, r0, #2
	add r7, r7, #1
	str r0, [sp, #0x18]
	cmp r4, #4
	blt _0223035C
	mov r0, #0
	str r0, [sp]
	mov r0, #4
	str r0, [sp, #4]
	mov r0, #0xb
	str r0, [sp, #8]
	mov r0, #0xcd
	str r0, [sp, #0xc]
	add r0, sp, #0x4c
	add r1, sp, #0x40
	add r2, sp, #0x20
	add r3, sp, #0x28
	bl FrontierMon_InitTeam
	mov r0, #0xb
	bl AllocMonZeroed
	add r6, r0, #0
	mov r7, #0
	add r4, sp, #0x4c
_022303DA:
	add r0, r5, #0
	bl BattleFactory_GetLevel
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierMon_CopyToPokemon
	ldr r0, _02230414 ; =0x000004F8
	ldr r1, _02230420 ; =0x000004D8
	ldr r0, [r5, r0]
	ldr r1, [r5, r1]
	add r2, r6, #0
	bl ov80_0222A3BC
	add r7, r7, #1
	add r4, #0x38
	cmp r7, #4
	blt _022303DA
	add r0, r6, #0
	bl Heap_Free
	add sp, #0x19c
	pop {r4, r5, r6, r7, pc}
	nop
_0223040C: .word 0x000004F4
_02230410: .word 0x000004E8
_02230414: .word 0x000004F8
_02230418: .word 0x000004D4
_0223041C: .word 0x000003D2
_02230420: .word 0x000004D8
	thumb_func_end ov80_02230270

	thumb_func_start ov80_02230424
ov80_02230424: ; 0x02230424
	push {r4, lr}
	add r4, r0, #0
	beq _02230452
	ldr r0, _02230454 ; =0x000004D4
	ldr r0, [r4, r0]
	cmp r0, #0
	beq _02230436
	bl Heap_Free
_02230436:
	ldr r0, _02230458 ; =0x000004D8
	ldr r0, [r4, r0]
	cmp r0, #0
	beq _02230442
	bl Heap_Free
_02230442:
	ldr r2, _0223045C ; =0x00000708
	add r0, r4, #0
	mov r1, #0
	bl MI_CpuFill8
	add r0, r4, #0
	bl Heap_Free
_02230452:
	pop {r4, pc}
	.balign 4, 0
_02230454: .word 0x000004D4
_02230458: .word 0x000004D8
_0223045C: .word 0x00000708
	thumb_func_end ov80_02230424

	thumb_func_start ov80_02230460
ov80_02230460: ; 0x02230460
	push {r3, r4, r5, r6, r7, lr}
	ldr r7, _02230480 ; =0x000004DC
	add r5, r0, #0
	add r6, r1, #0
	mov r4, #0
_0223046A:
	lsl r1, r4, #0x18
	add r0, r6, #0
	lsr r1, r1, #0x18
	bl ov80_02230484
	strh r0, [r5, r7]
	add r4, r4, #1
	add r5, r5, #2
	cmp r4, #6
	blt _0223046A
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02230480: .word 0x000004DC
	thumb_func_end ov80_02230460

	thumb_func_start ov80_02230484
ov80_02230484: ; 0x02230484
	push {r3, lr}
	cmp r1, #6
	blo _02230492
	bl GF_AssertFail
	mov r0, #0
	pop {r3, pc}
_02230492:
	lsl r1, r1, #1
	add r0, r0, r1
	ldrh r0, [r0, #0x10]
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02230484

	thumb_func_start ov80_0223049C
ov80_0223049C: ; 0x0223049C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x20
	add r5, r0, #0
	ldr r0, _02230768 ; =0x000004F8
	add r6, r1, #0
	ldr r0, [r5, r0]
	bl sub_02030AE8
	str r0, [sp]
	ldr r0, _02230768 ; =0x000004F8
	ldr r0, [r5, r0]
	bl Save_Frontier_GetStatic
	add r4, r0, #0
	ldrb r0, [r5, #4]
	bl BattleFactory_GetMonCount
	ldrb r0, [r5, #4]
	mov r1, #1
	bl BattleFactory_GetOpponentMonCount
	ldrb r1, [r5, #5]
	add r0, sp, #4
	add r3, sp, #0xc
	strb r1, [r0, #8]
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #0
	ldr r0, [r5, r0]
	add r2, r1, #0
	bl sub_02030978
	ldrb r1, [r5, #4]
	add r0, sp, #4
	mov r2, #0
	strb r1, [r0, #8]
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #1
	ldr r0, [r5, r0]
	add r3, sp, #0xc
	bl sub_02030978
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #1
	ldr r0, [r5, r0]
	bl sub_02030964
	ldrb r1, [r5, #6]
	add r0, sp, #4
	mov r2, #0
	strb r1, [r0, #8]
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #2
	ldr r0, [r5, r0]
	add r3, sp, #0xc
	bl sub_02030978
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C048
	add r7, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C048
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #8]
	add r0, r4, #0
	add r1, r7, #0
	bl sub_02031108
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205BFF0
	add r7, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205BFF0
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0xc]
	add r0, r4, #0
	add r1, r7, #0
	bl sub_02031108
	cmp r6, #2
	beq _02230648
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	add r6, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	bl sub_0205C268
	add r2, r0, #0
	add r0, r4, #0
	add r1, r6, #0
	bl FrontierSave_GetStat
	add r6, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	add r7, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #0xc]
	add r0, r4, #0
	add r1, r7, #0
	bl sub_0203126C
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	add r7, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C01C
	bl sub_0205C268
	add r2, r0, #0
	add r0, r4, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	ldrh r1, [r5, #0xc]
	cmp r1, r6
	bne _022305E2
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C074
	add r6, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C074
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #8]
	add r0, r4, #0
	add r1, r6, #0
	bl sub_0203126C
	b _02230608
_022305E2:
	cmp r6, r0
	bhs _02230608
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C074
	add r6, r0, #0
	ldrb r0, [r5, #5]
	ldrb r1, [r5, #4]
	bl sub_0205C074
	bl sub_0205C268
	add r2, r0, #0
	ldrh r3, [r5, #8]
	add r0, r4, #0
	add r1, r6, #0
	bl sub_02031108
_02230608:
	ldrb r1, [r5, #0xa]
	add r0, sp, #4
	strb r1, [r0, #8]
	ldrb r2, [r5, #5]
	ldrb r3, [r5, #4]
	ldr r0, [sp]
	lsl r2, r2, #2
	add r2, r3, r2
	lsl r2, r2, #0x18
	mov r1, #0xa
	lsr r2, r2, #0x18
	add r3, sp, #0xc
	bl sub_02030AA4
	ldrb r0, [r5, #4]
	cmp r0, #3
	bne _02230648
	ldrb r0, [r5, #5]
	cmp r0, #0
	bne _02230634
	mov r6, #0x66
	b _02230636
_02230634:
	mov r6, #0x68
_02230636:
	add r0, r6, #0
	bl sub_0205C268
	add r2, r0, #0
	ldrb r3, [r5, #0xa]
	add r0, r4, #0
	add r1, r6, #0
	bl sub_02031108
_02230648:
	ldr r7, _0223076C ; =0x000004F4
	mov r4, #0
	add r6, sp, #4
_0223064E:
	lsl r0, r4, #1
	add r0, r5, r0
	ldrh r0, [r0, #0x18]
	lsl r2, r4, #0x18
	mov r1, #3
	strh r0, [r6]
	ldr r0, [r5, r7]
	lsr r2, r2, #0x18
	add r3, sp, #4
	bl sub_02030978
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #0xe
	blo _0223064E
	ldr r0, _02230770 ; =0x000004D4
	ldr r0, [r5, r0]
	bl Party_GetCount
	add r7, r0, #0
	ldr r4, _02230774 ; =0x00000000
	beq _022306E8
_0223067C:
	ldr r0, _02230770 ; =0x000004D4
	add r1, r4, #0
	ldr r0, [r5, r0]
	bl Party_GetMonByIndex
	add r6, r0, #0
	lsl r0, r4, #1
	add r1, r5, r0
	ldr r0, _02230778 ; =0x000004E8
	lsl r2, r4, #0x18
	ldrh r1, [r1, r0]
	add r0, sp, #4
	lsr r2, r2, #0x18
	strh r1, [r0]
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #4
	ldr r0, [r5, r0]
	add r3, sp, #4
	bl sub_02030978
	add r0, r6, #0
	mov r1, #0x47
	mov r2, #0
	bl GetMonData
	add r1, sp, #4
	strb r0, [r1, #8]
	ldr r0, _0223076C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #5
	lsr r2, r2, #0x18
	add r3, sp, #0xc
	bl sub_02030978
	mov r1, #0
	add r0, r6, #0
	add r2, r1, #0
	bl GetMonData
	str r0, [sp, #0x10]
	ldr r0, _0223076C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #6
	lsr r2, r2, #0x18
	add r3, sp, #0x10
	bl sub_02030978
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r7
	blo _0223067C
_022306E8:
	ldr r0, _0223077C ; =0x000004D8
	ldr r0, [r5, r0]
	bl Party_GetCount
	add r7, r0, #0
	ldr r4, _02230774 ; =0x00000000
	beq _02230762
_022306F6:
	ldr r0, _0223077C ; =0x000004D8
	add r1, r4, #0
	ldr r0, [r5, r0]
	bl Party_GetMonByIndex
	add r6, r0, #0
	lsl r0, r4, #1
	add r1, r5, r0
	ldr r0, _02230780 ; =0x000003D2
	lsl r2, r4, #0x18
	ldrh r1, [r1, r0]
	add r0, sp, #4
	lsr r2, r2, #0x18
	strh r1, [r0]
	ldr r0, _0223076C ; =0x000004F4
	mov r1, #7
	ldr r0, [r5, r0]
	add r3, sp, #4
	bl sub_02030978
	add r0, r6, #0
	mov r1, #0x47
	mov r2, #0
	bl GetMonData
	add r1, sp, #4
	strb r0, [r1, #8]
	ldr r0, _0223076C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #8
	lsr r2, r2, #0x18
	add r3, sp, #0xc
	bl sub_02030978
	mov r1, #0
	add r0, r6, #0
	add r2, r1, #0
	bl GetMonData
	str r0, [sp, #0x10]
	ldr r0, _0223076C ; =0x000004F4
	lsl r2, r4, #0x18
	ldr r0, [r5, r0]
	mov r1, #9
	lsr r2, r2, #0x18
	add r3, sp, #0x10
	bl sub_02030978
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r7
	blo _022306F6
_02230762:
	add sp, #0x20
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02230768: .word 0x000004F8
_0223076C: .word 0x000004F4
_02230770: .word 0x000004D4
_02230774: .word 0x00000000
_02230778: .word 0x000004E8
_0223077C: .word 0x000004D8
_02230780: .word 0x000003D2
	thumb_func_end ov80_0223049C

	thumb_func_start ov80_02230784
ov80_02230784: ; 0x02230784
	ldrb r1, [r0, #6]
	add r1, r1, #1
	strb r1, [r0, #6]
	ldrb r0, [r0, #6]
	bx lr
	.balign 4, 0
	thumb_func_end ov80_02230784

	thumb_func_start ov80_02230790
ov80_02230790: ; 0x02230790
	ldrb r0, [r0, #6]
	bx lr
	thumb_func_end ov80_02230790

	thumb_func_start ov80_02230794
ov80_02230794: ; 0x02230794
	push {r4, lr}
	sub sp, #0x30
	add r2, r0, #0
	ldrb r4, [r2, #6]
	mov r3, #7
	mul r3, r1
	add r1, r4, r3
	lsl r1, r1, #0x18
	lsr r1, r1, #0x17
	add r1, r2, r1
	ldrh r1, [r1, #0x18]
	add r0, sp, #0
	mov r2, #0xb
	mov r3, #0xcc
	bl ov80_02229F04
	bl Heap_Free
	add r0, sp, #0
	ldrh r0, [r0, #4]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	bl ov80_0222A30C
	add sp, #0x30
	pop {r4, pc}
	thumb_func_end ov80_02230794

	thumb_func_start ov80_022307C8
ov80_022307C8: ; 0x022307C8
	ldr r3, _022307D0 ; =ov80_0223049C
	mov r1, #1
	bx r3
	nop
_022307D0: .word ov80_0223049C
	thumb_func_end ov80_022307C8

	thumb_func_start ov80_022307D4
ov80_022307D4: ; 0x022307D4
	mov r1, #1
	strb r1, [r0, #0xa]
	ldrh r1, [r0, #0xe]
	cmp r1, #8
	bhs _022307E2
	add r1, r1, #1
	strh r1, [r0, #0xe]
_022307E2:
	ldr r3, _022307EC ; =ov80_0223049C
	mov r1, #0
	strb r1, [r0, #6]
	bx r3
	nop
_022307EC: .word ov80_0223049C
	thumb_func_end ov80_022307D4
