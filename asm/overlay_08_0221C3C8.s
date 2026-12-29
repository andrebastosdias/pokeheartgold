	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221C3C8
ov08_0221C3C8: ; 0x0221C3C8
	push {r4, lr}
	add r4, r0, #0
	bl ov08_0221D4F8
	cmp r0, #3
	bhi _0221C478
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0221C3E0: ; jump table
	.short _0221C3E8 - _0221C3E0 - 2 ; case 0
	.short _0221C416 - _0221C3E0 - 2 ; case 1
	.short _0221C442 - _0221C3E0 - 2 ; case 2
	.short _0221C45A - _0221C3E0 - 2 ; case 3
_0221C3E8:
	ldr r1, [r4]
	mov r2, #0
	ldrb r1, [r1, #0x11]
	add r0, r4, #0
	mvn r2, r2
	bl BattlePartyMenu_FindNextSlot
	cmp r0, #0xff
	beq _0221C478
	ldr r1, [r4]
	strb r0, [r1, #0x11]
	ldr r0, _0221C47C ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0xc
	bl ov08_022220AC
	ldr r0, _0221C480 ; =0x00002079
	mov r1, #0xe
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r4, pc}
_0221C416:
	ldr r1, [r4]
	add r0, r4, #0
	ldrb r1, [r1, #0x11]
	mov r2, #1
	bl BattlePartyMenu_FindNextSlot
	cmp r0, #0xff
	beq _0221C478
	ldr r1, [r4]
	strb r0, [r1, #0x11]
	ldr r0, _0221C47C ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0xd
	bl ov08_022220AC
	ldr r0, _0221C480 ; =0x00002079
	mov r1, #0xe
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r4, pc}
_0221C442:
	ldr r0, _0221C47C ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0xb
	bl ov08_022220AC
	ldr r0, _0221C480 ; =0x00002079
	mov r1, #9
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r4, pc}
_0221C45A:
	ldr r0, _0221C47C ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C484 ; =0x0000208C
	mov r1, #1
	strb r1, [r4, r0]
	mov r1, #7
	sub r0, #0x13
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r4, pc}
_0221C478:
	mov r0, #3
	pop {r4, pc}
	.balign 4, 0
_0221C47C: .word 0x000005DD
_0221C480: .word 0x00002079
_0221C484: .word 0x0000208C
	thumb_func_end ov08_0221C3C8

	thumb_func_start ov08_0221C488
ov08_0221C488: ; 0x0221C488
	push {r3, r4, r5, lr}
	add r4, r0, #0
	bl ov08_0221D540
	add r5, r0, #0
	cmp r5, #7
	bhi _0221C57A
	add r0, r5, r5
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0221C4A2: ; jump table
	.short _0221C4B2 - _0221C4A2 - 2 ; case 0
	.short _0221C4B2 - _0221C4A2 - 2 ; case 1
	.short _0221C4B2 - _0221C4A2 - 2 ; case 2
	.short _0221C4B2 - _0221C4A2 - 2 ; case 3
	.short _0221C4EA - _0221C4A2 - 2 ; case 4
	.short _0221C518 - _0221C4A2 - 2 ; case 5
	.short _0221C544 - _0221C4A2 - 2 ; case 6
	.short _0221C55C - _0221C4A2 - 2 ; case 7
_0221C4B2:
	ldr r0, [r4]
	ldrb r1, [r0, #0x11]
	mov r0, #0x50
	mul r0, r1
	add r1, r4, r0
	lsl r0, r5, #3
	add r0, r1, r0
	ldrh r0, [r0, #0x34]
	cmp r0, #0
	beq _0221C57A
	ldr r0, _0221C580 ; =0x000005DD
	bl PlaySE
	add r1, r5, #0
	add r1, #0xe
	lsl r1, r1, #0x18
	add r0, r4, #0
	lsr r1, r1, #0x18
	bl ov08_022220AC
	ldr r0, [r4]
	mov r1, #0xa
	add r0, #0x34
	strb r5, [r0]
	ldr r0, _0221C584 ; =0x00002079
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C4EA:
	ldr r1, [r4]
	mov r2, #0
	ldrb r1, [r1, #0x11]
	add r0, r4, #0
	mvn r2, r2
	bl BattlePartyMenu_FindNextSlot
	cmp r0, #0xff
	beq _0221C57A
	ldr r1, [r4]
	strb r0, [r1, #0x11]
	ldr r0, _0221C580 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0xc
	bl ov08_022220AC
	ldr r0, _0221C584 ; =0x00002079
	mov r1, #0xe
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C518:
	ldr r1, [r4]
	add r0, r4, #0
	ldrb r1, [r1, #0x11]
	mov r2, #1
	bl BattlePartyMenu_FindNextSlot
	cmp r0, #0xff
	beq _0221C57A
	ldr r1, [r4]
	strb r0, [r1, #0x11]
	ldr r0, _0221C580 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0xd
	bl ov08_022220AC
	ldr r0, _0221C584 ; =0x00002079
	mov r1, #0xe
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C544:
	ldr r0, _0221C580 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #9
	bl ov08_022220AC
	ldr r0, _0221C584 ; =0x00002079
	mov r1, #8
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C55C:
	ldr r0, _0221C580 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C588 ; =0x0000208C
	mov r1, #2
	strb r1, [r4, r0]
	mov r1, #7
	sub r0, #0x13
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C57A:
	mov r0, #4
	pop {r3, r4, r5, pc}
	nop
_0221C580: .word 0x000005DD
_0221C584: .word 0x00002079
_0221C588: .word 0x0000208C
	thumb_func_end ov08_0221C488

	thumb_func_start ov08_0221C58C
ov08_0221C58C: ; 0x0221C58C
	push {r3, r4, r5, lr}
	add r4, r0, #0
	bl ov08_0221D588
	add r5, r0, #0
	cmp r5, #4
	bhi _0221C5F6
	add r0, r5, r5
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0221C5A6: ; jump table
	.short _0221C5B0 - _0221C5A6 - 2 ; case 0
	.short _0221C5B0 - _0221C5A6 - 2 ; case 1
	.short _0221C5B0 - _0221C5A6 - 2 ; case 2
	.short _0221C5B0 - _0221C5A6 - 2 ; case 3
	.short _0221C5DE - _0221C5A6 - 2 ; case 4
_0221C5B0:
	ldr r1, [r4]
	add r0, r1, #0
	add r0, #0x34
	ldrb r0, [r0]
	cmp r0, r5
	beq _0221C5CE
	ldrb r1, [r1, #0x11]
	mov r0, #0x50
	mul r0, r1
	add r1, r4, r0
	lsl r0, r5, #3
	add r0, r1, r0
	ldrh r0, [r0, #0x34]
	cmp r0, #0
	beq _0221C5F6
_0221C5CE:
	ldr r0, _0221C5FC ; =0x000005DD
	bl PlaySE
	ldr r0, [r4]
	add r0, #0x34
	strb r5, [r0]
	mov r0, #0xa
	pop {r3, r4, r5, pc}
_0221C5DE:
	ldr r0, _0221C5FC ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C600 ; =0x00002079
	mov r1, #9
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C5F6:
	mov r0, #5
	pop {r3, r4, r5, pc}
	nop
_0221C5FC: .word 0x000005DD
_0221C600: .word 0x00002079
	thumb_func_end ov08_0221C58C

	thumb_func_start ov08_0221C604
ov08_0221C604: ; 0x0221C604
	push {r3, r4, r5, lr}
	ldr r1, _0221C6E0 ; =ov08_02224F3C
	add r4, r0, #0
	bl BattlePartyMenu_FindTouch
	add r5, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r5, r0
	bne _0221C62E
	ldr r0, _0221C6E4 ; =0x00002088
	ldr r0, [r4, r0]
	bl BattlePartyMenuInput_ReadButtons
	add r5, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r5, r0
	bne _0221C634
	mov r5, #6
	b _0221C634
_0221C62E:
	add r0, r4, #0
	bl ov08_022217C8
_0221C634:
	cmp r5, #6
	bhi _0221C6DC
	add r0, r5, r5
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0221C644: ; jump table
	.short _0221C652 - _0221C644 - 2 ; case 0
	.short _0221C652 - _0221C644 - 2 ; case 1
	.short _0221C652 - _0221C644 - 2 ; case 2
	.short _0221C652 - _0221C644 - 2 ; case 3
	.short _0221C652 - _0221C644 - 2 ; case 4
	.short _0221C67C - _0221C644 - 2 ; case 5
	.short _0221C6BC - _0221C644 - 2 ; case 6
_0221C652:
	lsl r0, r5, #0x18
	lsr r1, r0, #0x18
	ldr r0, [r4]
	add r0, #0x34
	strb r1, [r0]
	ldr r0, _0221C6E8 ; =0x0000208D
	strb r1, [r4, r0]
	ldr r0, _0221C6EC ; =0x000005DD
	bl PlaySE
	add r5, #0x17
	lsl r1, r5, #0x18
	add r0, r4, #0
	lsr r1, r1, #0x18
	bl ov08_022220AC
	ldr r0, _0221C6F0 ; =0x00002079
	mov r1, #0xc
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C67C:
	ldr r0, _0221C6F4 ; =0x00002077
	ldrb r3, [r4, r0]
	lsl r1, r3, #0x18
	lsr r1, r1, #0x1c
	beq _0221C6DC
	mov r2, #0xf
	add r1, r3, #0
	bic r1, r2
	lsl r2, r3, #0x1c
	lsr r3, r2, #0x1c
	mov r2, #1
	eor r2, r3
	lsl r2, r2, #0x18
	lsr r3, r2, #0x18
	mov r2, #0xf
	and r2, r3
	orr r1, r2
	strb r1, [r4, r0]
	add r0, #0x16
	strb r5, [r4, r0]
	ldr r0, _0221C6EC ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #0x12
	bl ov08_022220AC
	ldr r0, _0221C6F0 ; =0x00002079
	mov r1, #0xb
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C6BC:
	ldr r0, [r4]
	mov r1, #4
	add r0, #0x34
	strb r1, [r0]
	ldr r0, _0221C6EC ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C6F0 ; =0x00002079
	mov r1, #0x19
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C6DC:
	mov r0, #0x13
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0221C6E0: .word ov08_02224F3C
_0221C6E4: .word 0x00002088
_0221C6E8: .word 0x0000208D
_0221C6EC: .word 0x000005DD
_0221C6F0: .word 0x00002079
_0221C6F4: .word 0x00002077
	thumb_func_end ov08_0221C604

	thumb_func_start ov08_0221C6F8
ov08_0221C6F8: ; 0x0221C6F8
	push {r3, r4, r5, lr}
	ldr r1, _0221C7FC ; =ov08_02224E44
	add r5, r0, #0
	bl BattlePartyMenu_FindTouch
	add r4, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r4, r0
	bne _0221C722
	ldr r0, _0221C800 ; =0x00002088
	ldr r0, [r5, r0]
	bl BattlePartyMenuInput_ReadButtons
	add r4, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r4, r0
	bne _0221C728
	mov r4, #2
	b _0221C728
_0221C722:
	add r0, r5, #0
	bl ov08_022217C8
_0221C728:
	cmp r4, #0
	beq _0221C736
	cmp r4, #1
	beq _0221C792
	cmp r4, #2
	beq _0221C7D8
	b _0221C7F6
_0221C736:
	ldr r0, _0221C804 ; =0x000005DD
	bl PlaySE
	ldr r0, _0221C808 ; =0x00002077
	ldrb r0, [r5, r0]
	lsl r0, r0, #0x1c
	lsr r0, r0, #0x1c
	bne _0221C750
	add r0, r5, #0
	mov r1, #0x1c
	bl ov08_022220AC
	b _0221C758
_0221C750:
	add r0, r5, #0
	mov r1, #0x1d
	bl ov08_022220AC
_0221C758:
	add r0, r5, #0
	bl ov08_0221DB54
	cmp r0, #1
	bne _0221C788
	add r0, r5, #0
	bl ov08_0221F220
	ldr r0, _0221C808 ; =0x00002077
	ldrb r0, [r5, r0]
	lsl r0, r0, #0x1c
	lsr r0, r0, #0x1c
	bne _0221C77A
	add r0, r5, #0
	bl ov08_0221DB7C
	b _0221C780
_0221C77A:
	add r0, r5, #0
	bl ov08_0221DBB4
_0221C780:
	ldr r0, _0221C80C ; =0x00002079
	mov r1, #0x14
	strb r1, [r5, r0]
	b _0221C78E
_0221C788:
	ldr r0, _0221C80C ; =0x00002079
	mov r1, #0x19
	strb r1, [r5, r0]
_0221C78E:
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C792:
	ldr r0, _0221C808 ; =0x00002077
	ldrb r0, [r5, r0]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x1c
	beq _0221C7F6
	ldr r0, _0221C804 ; =0x000005DD
	bl PlaySE
	add r0, r5, #0
	mov r1, #0x12
	bl ov08_022220AC
	ldr r2, _0221C808 ; =0x00002077
	mov r1, #0xf
	ldrb r3, [r5, r2]
	add r0, r3, #0
	bic r0, r1
	lsl r1, r3, #0x1c
	lsr r3, r1, #0x1c
	mov r1, #1
	eor r1, r3
	lsl r1, r1, #0x18
	lsr r3, r1, #0x18
	mov r1, #0xf
	and r1, r3
	orr r0, r1
	strb r0, [r5, r2]
	add r0, r2, #0
	add r0, #0x17
	strb r4, [r5, r0]
	mov r1, #0xc
	add r0, r2, #2
	strb r1, [r5, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C7D8:
	ldr r0, _0221C804 ; =0x000005DD
	bl PlaySE
	add r0, r5, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C810 ; =0x0000208E
	mov r1, #0
	strb r1, [r5, r0]
	mov r1, #0xb
	sub r0, #0x15
	strb r1, [r5, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C7F6:
	mov r0, #0x14
	pop {r3, r4, r5, pc}
	nop
_0221C7FC: .word ov08_02224E44
_0221C800: .word 0x00002088
_0221C804: .word 0x000005DD
_0221C808: .word 0x00002077
_0221C80C: .word 0x00002079
_0221C810: .word 0x0000208E
	thumb_func_end ov08_0221C6F8

	thumb_func_start ov08_0221C814
ov08_0221C814: ; 0x0221C814
	push {r3, r4, r5, r6, lr}
	sub sp, #4
	ldr r1, _0221C900 ; =ov08_02224E94
	add r4, r0, #0
	ldr r6, [r4]
	bl BattlePartyMenu_FindTouch
	add r5, r0, #0
	mov r0, #0
	mvn r0, r0
	cmp r5, r0
	bne _0221C842
	ldr r0, _0221C904 ; =0x00002088
	ldr r0, [r4, r0]
	bl BattlePartyMenuInput_ReadButtons
	add r5, r0, #0
	mov r0, #1
	mvn r0, r0
	cmp r5, r0
	bne _0221C848
	mov r5, #4
	b _0221C848
_0221C842:
	add r0, r4, #0
	bl ov08_022217C8
_0221C848:
	cmp r5, #4
	bhi _0221C8FA
	add r0, r5, r5
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0221C858: ; jump table
	.short _0221C862 - _0221C858 - 2 ; case 0
	.short _0221C862 - _0221C858 - 2 ; case 1
	.short _0221C862 - _0221C858 - 2 ; case 2
	.short _0221C862 - _0221C858 - 2 ; case 3
	.short _0221C8E0 - _0221C858 - 2 ; case 4
_0221C862:
	ldrb r1, [r6, #0x11]
	mov r0, #0x50
	mul r0, r1
	add r1, r4, r0
	lsl r0, r5, #3
	add r0, r1, r0
	ldrh r0, [r0, #0x34]
	cmp r0, #0
	beq _0221C8FA
	ldr r0, [r4]
	add r0, #0x34
	strb r5, [r0]
	ldr r0, _0221C908 ; =0x000005DD
	bl PlaySE
	add r1, r5, #0
	add r1, #0x13
	lsl r1, r1, #0x18
	add r0, r4, #0
	lsr r1, r1, #0x18
	bl ov08_022220AC
	ldrh r0, [r6, #0x22]
	add r3, r5, #0
	str r0, [sp]
	ldrb r2, [r6, #0x11]
	ldr r0, [r6, #8]
	ldr r1, [r6, #0x28]
	add r2, r6, r2
	add r2, #0x2c
	ldrb r2, [r2]
	bl BattleSystem_RecoverStatus
	cmp r0, #1
	bne _0221C8BA
	ldr r0, _0221C90C ; =0x0000207C
	mov r1, #0
	strb r1, [r4, r0]
	mov r1, #0x17
	sub r0, r0, #3
	strb r1, [r4, r0]
	add sp, #4
	mov r0, #0x16
	pop {r3, r4, r5, r6, pc}
_0221C8BA:
	ldr r2, _0221C910 ; =0x00001FA8
	mov r1, #0x51
	ldr r0, [r4, r2]
	add r2, #8
	ldr r2, [r4, r2]
	bl ReadMsgDataIntoString
	add r0, r4, #0
	bl ov08_022201C0
	ldr r0, [r4]
	mov r1, #6
	strb r1, [r0, #0x11]
	ldr r0, _0221C914 ; =0x00002079
	mov r1, #0x19
	strb r1, [r4, r0]
	add sp, #4
	mov r0, #0x11
	pop {r3, r4, r5, r6, pc}
_0221C8E0:
	ldr r0, _0221C908 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	ldr r0, _0221C914 ; =0x00002079
	mov r1, #6
	strb r1, [r4, r0]
	add sp, #4
	mov r0, #0x16
	pop {r3, r4, r5, r6, pc}
_0221C8FA:
	mov r0, #0x15
	add sp, #4
	pop {r3, r4, r5, r6, pc}
	.balign 4, 0
_0221C900: .word ov08_02224E94
_0221C904: .word 0x00002088
_0221C908: .word 0x000005DD
_0221C90C: .word 0x0000207C
_0221C910: .word 0x00001FA8
_0221C914: .word 0x00002079
	thumb_func_end ov08_0221C814
