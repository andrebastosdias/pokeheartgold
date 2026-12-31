	.include "macros.inc"
	.include "overlay_83_0224777C.inc"
	.include "global.inc"

	.text

	thumb_func_start ov83_0224777C
ov83_0224777C: ; 0x0224777C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	add r4, r2, #0
	bl Save_Frontier_GetStatic
	add r6, r0, #0
	add r0, r5, #0
	add r1, r4, #0
	bl sub_0205C174
	add r7, r0, #0
	add r0, r5, #0
	add r1, r4, #0
	bl sub_0205C174
	bl sub_0205C268
	add r2, r0, #0
	add r0, r6, #0
	add r1, r7, #0
	bl FrontierSave_GetStat
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov83_0224777C

	thumb_func_start ov83_022477B0
ov83_022477B0: ; 0x022477B0
	push {r3, lr}
	mov r2, #0
	mvn r2, r2
	cmp r0, r2
	beq _022477C0
	add r0, r1, #0
	bl PlaySE
_022477C0:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov83_022477B0

	thumb_func_start ov83_022477C4
ov83_022477C4: ; 0x022477C4
	push {r3, r4, r5, lr}
	add r5, r0, #0
	add r4, r1, #0
	bl sub_0203769C
	mov r1, #1
	eor r0, r1
	bl sub_02034818
	add r2, r0, #0
	add r0, r5, #0
	add r1, r4, #0
	bl BufferPlayersName
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov83_022477C4

	thumb_func_start ov83_022477E4
ov83_022477E4: ; 0x022477E4
	mov r1, #0
	str r1, [r0]
	bx lr
	.balign 4, 0
	thumb_func_end ov83_022477E4

	thumb_func_start ov83_022477EC
ov83_022477EC: ; 0x022477EC
	push {r4, r5}
	lsl r5, r0, #2
	add r0, r1, #1
	add r4, r0, #0
	mov r0, #0xf
	add r1, r0, #0
	lsl r1, r5
	sub r0, #0x10
	ldr r3, [r2]
	eor r0, r1
	lsl r4, r5
	and r0, r3
	orr r0, r4
	str r0, [r2]
	pop {r4, r5}
	bx lr
	thumb_func_end ov83_022477EC

	thumb_func_start ov83_0224780C
ov83_0224780C: ; 0x0224780C
	push {r4, r5, r6, lr}
	add r5, r0, #0
	mov r4, #0
	mov r6, #0xf
_02247814:
	ldr r1, [r5]
	lsl r0, r4, #2
	lsr r1, r0
	add r0, r1, #0
	and r0, r6
	lsl r0, r0, #0x10
	lsr r1, r0, #0x10
	beq _02247832
	sub r1, r1, #1
	lsl r0, r4, #0x18
	lsl r1, r1, #0x18
	lsr r0, r0, #0x18
	lsr r1, r1, #0x18
	bl ToggleBgLayer
_02247832:
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, #7
	bls _02247814
	add r0, r5, #0
	bl ov83_022477E4
	pop {r4, r5, r6, pc}
	thumb_func_end ov83_0224780C

	thumb_func_start ov83_02247844
ov83_02247844: ; 0x02247844
	push {r4, lr}
	add r4, r0, #0
	mov r0, #0x6b
	bl YesNoPrompt_Create
	str r0, [r4]
	mov r0, #0
	str r0, [r4, #4]
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov83_02247844

	thumb_func_start ov83_02247858
ov83_02247858: ; 0x02247858
	ldr r3, _02247860 ; =YesNoPrompt_Destroy
	ldr r0, [r0]
	bx r3
	nop
_02247860: .word YesNoPrompt_Destroy
	thumb_func_end ov83_02247858

	thumb_func_start ov83_02247864
ov83_02247864: ; 0x02247864
	push {r3, r4, r5, lr}
	sub sp, #0x18
	add r4, r0, #0
	add r5, r1, #0
	add r0, sp, #0
	add r0, #2
	add r1, sp, #0
	str r5, [r4, #8]
	bl ov83_02247988
	mov r0, #0
	str r5, [sp, #4]
	str r0, [sp, #8]
	add r2, sp, #0
	ldrh r1, [r2, #2]
	str r1, [sp, #0xc]
	mov r1, #0xb
	str r1, [sp, #0x10]
	mov r1, #0x19
	strb r1, [r2, #0x14]
	mov r1, #0xa
	strb r1, [r2, #0x15]
	ldrb r3, [r2, #0x16]
	mov r1, #0xf
	bic r3, r1
	strb r3, [r2, #0x16]
	ldrb r3, [r2, #0x16]
	mov r1, #0xf0
	bic r3, r1
	strb r3, [r2, #0x16]
	strb r0, [r2, #0x17]
	ldr r0, [r4]
	add r1, sp, #4
	bl YesNoPrompt_InitFromTemplate
	mov r0, #1
	str r0, [r4, #4]
	add sp, #0x18
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov83_02247864

	thumb_func_start ov83_022478B4
ov83_022478B4: ; 0x022478B4
	push {r4, lr}
	add r4, r0, #0
	ldr r0, [r4, #4]
	cmp r0, #0
	beq _022478D0
	ldr r0, [r4]
	bl YesNoPrompt_Reset
	ldr r0, [r4, #8]
	mov r1, #0
	bl BgCommitTilemapBufferToVram
	mov r0, #0
	str r0, [r4, #4]
_022478D0:
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov83_022478B4

	thumb_func_start ov83_022478D4
ov83_022478D4: ; 0x022478D4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	str r0, [sp]
	add r5, r1, #0
	ldr r0, _02247914 ; =ov83_0224819C
	lsl r1, r2, #3
	ldr r0, [r0, r1]
	mov r4, #0
	str r0, [sp, #4]
	ldr r0, _02247918 ; =ov83_0224819C + 4
	ldr r7, [r0, r1]
	cmp r7, #0
	bls _02247910
_022478EE:
	ldr r2, [sp, #4]
	lsl r6, r4, #4
	lsl r3, r4, #3
	ldr r0, [sp]
	add r1, r5, r6
	add r2, r2, r3
	bl AddWindow
	add r0, r5, r6
	mov r1, #0
	bl FillWindowPixelBuffer
	add r0, r4, #1
	lsl r0, r0, #0x18
	lsr r4, r0, #0x18
	cmp r4, r7
	blo _022478EE
_02247910:
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02247914: .word ov83_0224819C
_02247918: .word ov83_0224819C + 4
	thumb_func_end ov83_022478D4

	thumb_func_start ov83_0224791C
ov83_0224791C: ; 0x0224791C
	push {r4, r5, r6, lr}
	add r6, r0, #0
	ldr r0, _02247940 ; =ov83_0224819C + 4
	lsl r1, r1, #3
	ldr r5, [r0, r1]
	mov r4, #0
	cmp r5, #0
	bls _0224793E
_0224792C:
	lsl r0, r4, #4
	add r0, r6, r0
	bl RemoveWindow
	add r0, r4, #1
	lsl r0, r0, #0x10
	lsr r4, r0, #0x10
	cmp r4, r5
	blo _0224792C
_0224793E:
	pop {r4, r5, r6, pc}
	.balign 4, 0
_02247940: .word ov83_0224819C + 4
	thumb_func_end ov83_0224791C

	thumb_func_start ov83_02247944
ov83_02247944: ; 0x02247944
	push {r3, r4, r5, lr}
	sub sp, #8
	add r5, r1, #0
	add r4, r0, #0
	bl GetWindowBgId
	add r1, r0, #0
	lsl r0, r5, #0x18
	lsr r0, r0, #0x18
	str r0, [sp]
	mov r0, #0x6b
	str r0, [sp, #4]
	ldr r0, [r4]
	ldr r2, _02247984 ; =0x000003D9
	mov r3, #0xa
	bl LoadUserFrameGfx2
	add r0, r4, #0
	mov r1, #0xf
	bl FillWindowPixelBuffer
	ldr r2, _02247984 ; =0x000003D9
	add r0, r4, #0
	mov r1, #1
	mov r3, #0xa
	bl Window_DrawMessageBoxWithScrollCursor
	add r0, r4, #0
	bl ScheduleWindowCopyToVram
	add sp, #8
	pop {r3, r4, r5, pc}
	.balign 4, 0
_02247984: .word 0x000003D9
	thumb_func_end ov83_02247944

	thumb_func_start ov83_02247988
ov83_02247988: ; 0x02247988
	mov r2, #0xf0
	strh r2, [r1]
	ldr r1, _02247994 ; =0x000002E9
	strh r1, [r0]
	bx lr
	nop
_02247994: .word 0x000002E9
	thumb_func_end ov83_02247988

	thumb_func_start ov83_02247998
ov83_02247998: ; 0x02247998
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r6, r0, #0
	ldr r0, [sp, #0x30]
	add r7, r1, #0
	add r5, r2, #0
	add r4, r3, #0
	cmp r0, #1
	bne _022479B6
	ldr r0, [sp, #0x28]
	mov r2, #0
	bl FontID_String_GetWidth
	sub r5, r5, r0
	b _022479C6
_022479B6:
	cmp r0, #2
	bne _022479C6
	ldr r0, [sp, #0x28]
	mov r2, #0
	bl FontID_String_GetWidth
	lsr r0, r0, #1
	sub r5, r5, r0
_022479C6:
	str r4, [sp]
	mov r0, #0xff
	str r0, [sp, #4]
	ldr r0, [sp, #0x2c]
	ldr r1, [sp, #0x28]
	str r0, [sp, #8]
	mov r0, #0
	str r0, [sp, #0xc]
	add r0, r6, #0
	add r2, r7, #0
	add r3, r5, #0
	bl AddTextPrinterParameterizedWithColor
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov83_02247998

	thumb_func_start ov83_022479E4
ov83_022479E4: ; 0x022479E4
	push {r3, r4, r5, r6, lr}
	sub sp, #0xc
	add r5, r0, #0
	add r0, r1, #0
	add r1, r2, #0
	add r6, r3, #0
	bl NewString_ReadMsgData
	add r4, r0, #0
	ldr r0, [sp, #0x24]
	ldr r3, [sp, #0x20]
	str r0, [sp]
	ldr r0, [sp, #0x28]
	add r1, r4, #0
	str r0, [sp, #4]
	ldr r0, [sp, #0x2c]
	add r2, r6, #0
	str r0, [sp, #8]
	add r0, r5, #0
	bl ov83_02247998
	add r0, r4, #0
	bl String_Delete
	add sp, #0xc
	pop {r3, r4, r5, r6, pc}
	thumb_func_end ov83_022479E4

	thumb_func_start ov83_02247A18
ov83_02247A18: ; 0x02247A18
	ldr r3, _02247A1C ; =GridInputHandler_Free
	bx r3
	.balign 4, 0
_02247A1C: .word GridInputHandler_Free
	thumb_func_end ov83_02247A18

	thumb_func_start ov83_02247A20
ov83_02247A20: ; 0x02247A20
	bx lr
	.balign 4, 0
	thumb_func_end ov83_02247A20

	thumb_func_start ov83_02247A24
ov83_02247A24: ; 0x02247A24
	push {lr}
	sub sp, #0xc
	add r3, r0, #0
	cmp r2, #3
	bne _02247A4A
	mov r0, #1
	str r0, [sp]
	lsl r0, r1, #0x18
	lsr r0, r0, #0x18
	str r0, [sp, #4]
	mov r0, #0x6b
	str r0, [sp, #8]
	ldr r0, _02247A68 ; =ov83_02248530
	ldr r1, _02247A6C ; =ov83_022485A8
	ldr r2, _02247A70 ; =ov83_02248500
	bl GridInputHandler_Create
	add sp, #0xc
	pop {pc}
_02247A4A:
	mov r0, #1
	str r0, [sp]
	lsl r0, r1, #0x18
	lsr r0, r0, #0x18
	str r0, [sp, #4]
	mov r0, #0x6b
	str r0, [sp, #8]
	ldr r0, _02247A74 ; =ov83_02248558
	ldr r1, _02247A78 ; =ov83_022485E8
	ldr r2, _02247A70 ; =ov83_02248500
	bl GridInputHandler_Create
	add sp, #0xc
	pop {pc}
	nop
_02247A68: .word ov83_02248530
_02247A6C: .word ov83_022485A8
_02247A70: .word ov83_02248500
_02247A74: .word ov83_02248558
_02247A78: .word ov83_022485E8
	thumb_func_end ov83_02247A24

	thumb_func_start ov83_02247A7C
ov83_02247A7C: ; 0x02247A7C
	push {lr}
	sub sp, #0xc
	add r3, r0, #0
	cmp r2, #3
	bne _02247AA2
	mov r0, #1
	str r0, [sp]
	lsl r0, r1, #0x18
	lsr r0, r0, #0x18
	str r0, [sp, #4]
	mov r0, #0x6b
	str r0, [sp, #8]
	ldr r0, _02247AC0 ; =ov83_02248530
	ldr r1, _02247AC4 ; =ov83_022485A8
	ldr r2, _02247AC8 ; =ov83_02248510
	bl GridInputHandler_Create
	add sp, #0xc
	pop {pc}
_02247AA2:
	mov r0, #1
	str r0, [sp]
	lsl r0, r1, #0x18
	lsr r0, r0, #0x18
	str r0, [sp, #4]
	mov r0, #0x6b
	str r0, [sp, #8]
	ldr r0, _02247ACC ; =ov83_02248558
	ldr r1, _02247AD0 ; =ov83_022485E8
	ldr r2, _02247AC8 ; =ov83_02248510
	bl GridInputHandler_Create
	add sp, #0xc
	pop {pc}
	nop
_02247AC0: .word ov83_02248530
_02247AC4: .word ov83_022485A8
_02247AC8: .word ov83_02248510
_02247ACC: .word ov83_02248558
_02247AD0: .word ov83_022485E8
	thumb_func_end ov83_02247A7C

	thumb_func_start ov83_02247AD4
ov83_02247AD4: ; 0x02247AD4
	push {r3, lr}
	bl GridInputHandler_HandleInput_NoHold
	add r1, r0, #4
	cmp r1, #3
	bhi _02247AF6
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02247AEC: ; jump table
	.short _02247AF4 - _02247AEC - 2 ; case 0
	.short _02247AF4 - _02247AEC - 2 ; case 1
	.short _02247AF4 - _02247AEC - 2 ; case 2
	.short _02247AF4 - _02247AEC - 2 ; case 3
_02247AF4:
	pop {r3, pc}
_02247AF6:
	lsl r1, r0, #2
	ldr r0, _02247B00 ; =ov83_02248544
	ldr r0, [r0, r1]
	pop {r3, pc}
	nop
_02247B00: .word ov83_02248544
	thumb_func_end ov83_02247AD4

	thumb_func_start ov83_02247B04
ov83_02247B04: ; 0x02247B04
	push {r4, lr}
	add r4, r0, #0
	bl GridInputHandler_GetNextInput
	add r2, r0, #0
	add r0, r4, #0
	mov r1, #0
	add r3, r2, #0
	bl GridInputHandler_SetNextLastUnk0FInputs
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov83_02247B04

	thumb_func_start ov83_02247B1C
ov83_02247B1C: ; 0x02247B1C
	ldr r3, _02247B2C ; =ov83_02248544
	lsl r1, r1, #2
	lsl r2, r2, #2
	ldr r1, [r3, r1]
	ldr r2, [r3, r2]
	ldr r3, _02247B30 ; =ov83_02242AB4
	bx r3
	nop
_02247B2C: .word ov83_02248544
_02247B30: .word ov83_02242AB4
	thumb_func_end ov83_02247B1C

	thumb_func_start ov83_02247B34
ov83_02247B34: ; 0x02247B34
	ldr r3, _02247B44 ; =ov83_02248544
	lsl r1, r1, #2
	lsl r2, r2, #2
	ldr r1, [r3, r1]
	ldr r2, [r3, r2]
	ldr r3, _02247B48 ; =ov83_02242AB4
	bx r3
	nop
_02247B44: .word ov83_02248544
_02247B48: .word ov83_02242AB4
	thumb_func_end ov83_02247B34

	thumb_func_start ov83_02247B4C
ov83_02247B4C: ; 0x02247B4C
	ldr r3, _02247B5C ; =ov83_02248544
	lsl r1, r1, #2
	lsl r2, r2, #2
	ldr r1, [r3, r1]
	ldr r2, [r3, r2]
	ldr r3, _02247B60 ; =ov83_022469D8
	bx r3
	nop
_02247B5C: .word ov83_02248544
_02247B60: .word ov83_022469D8
	thumb_func_end ov83_02247B4C

	thumb_func_start ov83_02247B64
ov83_02247B64: ; 0x02247B64
	ldr r3, _02247B74 ; =ov83_02248544
	lsl r1, r1, #2
	lsl r2, r2, #2
	ldr r1, [r3, r1]
	ldr r2, [r3, r2]
	ldr r3, _02247B78 ; =ov83_022469D8
	bx r3
	nop
_02247B74: .word ov83_02248544
_02247B78: .word ov83_022469D8
	thumb_func_end ov83_02247B64

	thumb_func_start ov83_02247B7C
ov83_02247B7C: ; 0x02247B7C
	push {r4, r5, lr}
	sub sp, #0xc
	add r4, r0, #0
	mov r0, #1
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	mov r0, #0x6b
	str r0, [sp, #8]
	ldr r0, _02247BB8 ; =ov83_022485C8
	ldr r1, _02247BBC ; =ov83_02248610
	ldr r2, _02247BC0 ; =ov83_02248520
	add r3, r4, #0
	bl GridInputHandler_Create
	add r5, r0, #0
	add r0, r4, #0
	mov r1, #0x40
	mov r2, #0x34
	mov r3, #3
	bl ov83_02242AC0
	add r0, r4, #0
	mov r1, #0
	bl ov83_02242AE0
	add r0, r5, #0
	add sp, #0xc
	pop {r4, r5, pc}
	nop
_02247BB8: .word ov83_022485C8
_02247BBC: .word ov83_02248610
_02247BC0: .word ov83_02248520
	thumb_func_end ov83_02247B7C

	thumb_func_start ov83_02247BC4
ov83_02247BC4: ; 0x02247BC4
	push {r4, lr}
	add r4, r0, #0
	bl GridInputHandler_HandleInput_NoHold
	add r1, r0, #4
	cmp r1, #3
	bhi _02247C28
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02247BDE: ; jump table
	.short _02247BE6 - _02247BDE - 2 ; case 0
	.short _02247BE6 - _02247BDE - 2 ; case 1
	.short _02247BE6 - _02247BDE - 2 ; case 2
	.short _02247BE8 - _02247BDE - 2 ; case 3
_02247BE6:
	pop {r4, pc}
_02247BE8:
	ldr r0, _02247C4C ; =gSystem
	ldr r1, [r0, #0x48]
	mov r0, #0x20
	tst r0, r1
	beq _02247C08
	add r0, r4, #0
	bl GridInputHandler_GetNextInput
	cmp r0, #0
	beq _02247C04
	cmp r0, #2
	beq _02247C04
	cmp r0, #4
	bne _02247C08
_02247C04:
	mov r0, #6
	pop {r4, pc}
_02247C08:
	ldr r0, _02247C4C ; =gSystem
	ldr r1, [r0, #0x48]
	mov r0, #0x10
	tst r0, r1
	beq _02247C30
	add r0, r4, #0
	bl GridInputHandler_GetNextInput
	cmp r0, #1
	beq _02247C24
	cmp r0, #3
	beq _02247C24
	cmp r0, #5
	bne _02247C30
_02247C24:
	mov r0, #7
	pop {r4, pc}
_02247C28:
	lsl r1, r0, #2
	ldr r0, _02247C50 ; =ov83_0224858C
	ldr r0, [r0, r1]
	pop {r4, pc}
_02247C30:
	ldr r0, _02247C54 ; =ov83_022484F4
	bl TouchscreenHitbox_FindRectAtTouchNew
	cmp r0, #0
	bne _02247C3E
	mov r0, #6
	pop {r4, pc}
_02247C3E:
	cmp r0, #1
	bne _02247C46
	mov r0, #7
	pop {r4, pc}
_02247C46:
	mov r0, #0
	mvn r0, r0
	pop {r4, pc}
	.balign 4, 0
_02247C4C: .word gSystem
_02247C50: .word ov83_0224858C
_02247C54: .word ov83_022484F4
	thumb_func_end ov83_02247BC4

	thumb_func_start ov83_02247C58
ov83_02247C58: ; 0x02247C58
	push {r4, r5, r6, lr}
	add r4, r1, #0
	ldr r1, _02247C7C ; =ov83_02248610
	lsl r3, r4, #3
	ldr r2, _02247C80 ; =ov83_02248611
	ldrb r1, [r1, r3]
	ldrb r2, [r2, r3]
	ldr r3, _02247C84 ; =ov83_02248570
	lsl r6, r4, #2
	ldr r3, [r3, r6]
	add r5, r0, #0
	bl ov83_02242AC0
	add r0, r5, #0
	add r1, r4, #0
	bl ov83_02242AE0
	pop {r4, r5, r6, pc}
	.balign 4, 0
_02247C7C: .word ov83_02248610
_02247C80: .word ov83_02248611
_02247C84: .word ov83_02248570
	thumb_func_end ov83_02247C58

	thumb_func_start ov83_02247C88
ov83_02247C88: ; 0x02247C88
	push {r4, r5, r6, lr}
	add r4, r1, #0
	ldr r1, _02247CAC ; =ov83_02248610
	lsl r3, r4, #3
	ldr r2, _02247CB0 ; =ov83_02248611
	ldrb r1, [r1, r3]
	ldrb r2, [r2, r3]
	ldr r3, _02247CB4 ; =ov83_02248570
	lsl r6, r4, #2
	ldr r3, [r3, r6]
	add r5, r0, #0
	bl ov83_02242AC0
	add r0, r5, #0
	add r1, r4, #0
	bl ov83_02242AE0
	pop {r4, r5, r6, pc}
	.balign 4, 0
_02247CAC: .word ov83_02248610
_02247CB0: .word ov83_02248611
_02247CB4: .word ov83_02248570
	thumb_func_end ov83_02247C88

	thumb_func_start ov83_02247CB8
ov83_02247CB8: ; 0x02247CB8
	ldr r3, _02247CC0 ; =TouchscreenListMenuSpawner_Create
	mov r0, #0x6b
	bx r3
	nop
_02247CC0: .word TouchscreenListMenuSpawner_Create
	thumb_func_end ov83_02247CB8

	thumb_func_start ov83_02247CC4
ov83_02247CC4: ; 0x02247CC4
	ldr r3, _02247CC8 ; =TouchscreenListMenuSpawner_Destroy
	bx r3
	.balign 4, 0
_02247CC8: .word TouchscreenListMenuSpawner_Destroy
	thumb_func_end ov83_02247CC4

	thumb_func_start ov83_02247CCC
ov83_02247CCC: ; 0x02247CCC
	push {r3, r4, lr}
	sub sp, #0xc
	add r4, r2, #0
	str r3, [sp]
	add r2, sp, #8
	ldrb r2, [r2, #0x10]
	add r3, r4, #0
	str r2, [sp, #4]
	mov r2, #0
	str r2, [sp, #8]
	bl TouchscreenListMenu_Create
	add sp, #0xc
	pop {r3, r4, pc}
	thumb_func_end ov83_02247CCC

	thumb_func_start ov83_02247CE8
ov83_02247CE8: ; 0x02247CE8
	ldr r3, _02247CEC ; =TouchscreenListMenu_Destroy
	bx r3
	.balign 4, 0
_02247CEC: .word TouchscreenListMenu_Destroy
	thumb_func_end ov83_02247CE8

	thumb_func_start ov83_02247CF0
ov83_02247CF0: ; 0x02247CF0
	push {r3, lr}
	ldr r0, _02247D08 ; =gSystem
	ldr r1, [r0, #0x48]
	mov r0, #3
	tst r0, r1
	beq _02247D00
	mov r0, #1
	pop {r3, pc}
_02247D00:
	bl System_GetTouchNew
	pop {r3, pc}
	nop
_02247D08: .word gSystem
	thumb_func_end ov83_02247CF0

	.rodata

gBattleCastleRecoveryMessages:
	.byte 0x22, 0x00, 0x23, 0x00
	.byte 0x24, 0x00

ov83_02247D12: ; 0x02247D12
	.byte 0x08, 0x00, 0x08, 0x00, 0x20, 0x00

ov83_02247D18: ; 0x02247D18
	.byte 0x0A, 0x00, 0x08, 0x00, 0x0C, 0x00

ov83_02247D1E: ; 0x02247D1E
	.byte 0x0E, 0x00
	.byte 0x0F, 0x00, 0x12, 0x00

ov83_02247D24: ; 0x02247D24
	.byte 0x0C, 0x00, 0x0C, 0x00, 0x1B, 0x00, 0x03, 0x00, 0x00, 0x0B, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247D38: ; 0x02247D38
	.byte 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247D48: ; 0x02247D48
	.byte 0x00, 0x00, 0x64, 0x00, 0x64, 0x00

ov83_02247D4E: ; 0x02247D4E
	.byte 0x00, 0x00
	.byte 0x64, 0x00, 0x96, 0x00, 0x00, 0x00, 0x32, 0x00, 0x32, 0x00

ov83_02247D5A: ; 0x02247D5A
	.byte 0x00, 0x00, 0x2A, 0x00, 0x2B, 0x00
	.byte 0x00, 0x00, 0x44, 0x00, 0x45, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247D6C: ; 0x02247D6C
	.byte 0x09, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x0A, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0x0D, 0x00, 0x00, 0x00
	.byte 0xFE, 0xFF, 0xFF, 0xFF

ov83_02247D84: ; 0x02247D84
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1D, 0x01, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247DA0: ; 0x02247DA0
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x01, 0x00, 0x1F, 0x04, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247DBC: ; 0x02247DBC
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1E, 0x06
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247DD8: ; 0x02247DD8
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1C, 0x06, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00

ov83_02247DF4: ; 0x02247DF4
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1D, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247E10: ; 0x02247E10
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x01, 0x00, 0x1C, 0x02, 0x00, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247E2C: ; 0x02247E2C
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1F, 0x00
	.byte 0x00, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00

ov83_02247E48: ; 0x02247E48
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x1E, 0x04, 0x00, 0x02, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00

ov83_02247E64: ; 0x02247E64
	.byte 0x00, 0x04, 0x10, 0x05, 0x10, 0x04, 0x10, 0x05, 0x00, 0x09, 0x10, 0x05
	.byte 0x10, 0x09, 0x10, 0x05, 0x00, 0x0E, 0x10, 0x05, 0x10, 0x0E, 0x10, 0x05, 0x00, 0x14, 0x04, 0x04
	.byte 0x06, 0x14, 0x04, 0x04, 0x19, 0x14, 0x07, 0x04

ov83_02247E88: ; 0x02247E88
	.byte 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x60, 0x00, 0x00, 0x00

ov83_02247EB0: ; 0x02247EB0
	.byte 0x01, 0x00, 0x00, 0x00, 0x2C, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
	.byte 0x2D, 0x00, 0x00, 0x00, 0x07, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x2E, 0x00, 0x00, 0x00
	.byte 0x08, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x2F, 0x00, 0x00, 0x00, 0xFE, 0xFF, 0xFF, 0xFF
