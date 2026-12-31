	.include "macros.inc"
	.include "overlay_83_02245210.inc"
	.include "global.inc"

	.text

	thumb_func_start ov83_02245210
ov83_02245210: ; 0x02245210
	ldr r2, _0224521C ; =0x00000564
	strh r1, [r0, r2]
	ldrb r3, [r0, #0xd]
	add r1, r2, #2
	strh r3, [r0, r1]
	bx lr
	.balign 4, 0
_0224521C: .word 0x00000564
	thumb_func_end ov83_02245210

	thumb_func_start ov83_02245220
ov83_02245220: ; 0x02245220
	push {r4, r5, r6, lr}
	add r5, r0, #0
	add r6, r2, #0
	add r4, r3, #0
	bl sub_0203769C
	cmp r5, r0
	beq _02245240
	ldrh r0, [r6, #2]
	ldr r1, _02245244 ; =0x000005B4
	mov r2, #1
	strb r0, [r4, r1]
	ldrb r1, [r4, r1]
	add r0, r4, #0
	bl ov83_02244D0C
_02245240:
	pop {r4, r5, r6, pc}
	nop
_02245244: .word 0x000005B4
	thumb_func_end ov83_02245220

	thumb_func_start ov83_02245248
ov83_02245248: ; 0x02245248
	ldr r1, _02245250 ; =0x00000564
	mov r2, #1
	strh r2, [r0, r1]
	bx lr
	.balign 4, 0
_02245250: .word 0x00000564
	thumb_func_end ov83_02245248

	thumb_func_start ov83_02245254
ov83_02245254: ; 0x02245254
	push {r4, r5, r6, lr}
	add r5, r0, #0
	add r4, r2, #0
	add r6, r3, #0
	bl sub_0203769C
	cmp r5, r0
	beq _0224526A
	ldrh r1, [r4]
	ldr r0, _0224526C ; =0x000005B6
	strb r1, [r6, r0]
_0224526A:
	pop {r4, r5, r6, pc}
	.balign 4, 0
_0224526C: .word 0x000005B6
	thumb_func_end ov83_02245254

	thumb_func_start ov83_02245270
ov83_02245270: ; 0x02245270
	push {r4, lr}
	add r4, r0, #0
	ldrb r0, [r4, #0x14]
	bl ov83_02247768
	ldr r1, _02245284 ; =0x00000554
	mov r2, #1
	ldr r1, [r4, r1]
	strb r2, [r1, r0]
	pop {r4, pc}
	.balign 4, 0
_02245284: .word 0x00000554
	thumb_func_end ov83_02245270

	thumb_func_start ov83_02245288
ov83_02245288: ; 0x02245288
	push {r3, r4, r5, lr}
	add r5, r0, #0
	mov r0, #0xae
	lsl r0, r0, #2
	ldr r0, [r5, r0]
	add r4, r1, #0
	bl Options_GetFrame
	add r1, r0, #0
	add r0, r5, #0
	add r0, #0xc0
	bl ov83_02247944
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	add r1, r0, #0
	ldr r0, _022452F8 ; =0x0000055C
	ldr r0, [r5, r0]
	bl Party_GetMonByIndex
	bl Mon_GetBoxMon
	add r2, r0, #0
	add r0, r5, #0
	mov r1, #0
	bl ov83_02244AB0
	add r0, r5, #0
	mov r1, #0x2f
	mov r2, #1
	bl ov83_022448AC
	strb r0, [r5, #0xa]
	add r0, r5, #0
	add r1, r4, #0
	bl ov83_02245270
	add r0, r5, #0
	bl ov83_02245C80
	ldrb r0, [r5, #0xd]
	cmp r0, r4
	bne _022452F0
	add r0, r5, #0
	bl ov83_02245D48
	add r0, r5, #0
	mov r1, #0
	bl ov83_02246114
_022452F0:
	ldr r0, _022452FC ; =0x00000623
	bl PlaySE
	pop {r3, r4, r5, pc}
	.balign 4, 0
_022452F8: .word 0x0000055C
_022452FC: .word 0x00000623
	thumb_func_end ov83_02245288

	thumb_func_start ov83_02245300
ov83_02245300: ; 0x02245300
	push {r4, lr}
	add r4, r0, #0
	ldrb r0, [r4, #0x14]
	bl ov83_02247768
	ldr r1, _02245314 ; =0x00000558
	mov r2, #1
	ldr r1, [r4, r1]
	strb r2, [r1, r0]
	pop {r4, pc}
	.balign 4, 0
_02245314: .word 0x00000558
	thumb_func_end ov83_02245300

	thumb_func_start ov83_02245318
ov83_02245318: ; 0x02245318
	push {r3, r4, r5, lr}
	add r5, r0, #0
	mov r0, #0xae
	lsl r0, r0, #2
	ldr r0, [r5, r0]
	add r4, r1, #0
	bl Options_GetFrame
	add r1, r0, #0
	add r0, r5, #0
	add r0, #0xc0
	bl ov83_02247944
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	add r1, r0, #0
	ldr r0, _02245388 ; =0x0000055C
	ldr r0, [r5, r0]
	bl Party_GetMonByIndex
	bl Mon_GetBoxMon
	add r2, r0, #0
	add r0, r5, #0
	mov r1, #0
	bl ov83_02244AB0
	add r0, r5, #0
	mov r1, #0x53
	mov r2, #1
	bl ov83_022448AC
	strb r0, [r5, #0xa]
	add r0, r5, #0
	add r1, r4, #0
	bl ov83_02245300
	add r0, r5, #0
	bl ov83_02245C80
	ldrb r0, [r5, #0xd]
	cmp r0, r4
	bne _02245380
	add r0, r5, #0
	bl ov83_02245D48
	add r0, r5, #0
	mov r1, #0
	bl ov83_02246114
_02245380:
	ldr r0, _0224538C ; =0x00000623
	bl PlaySE
	pop {r3, r4, r5, pc}
	.balign 4, 0
_02245388: .word 0x0000055C
_0224538C: .word 0x00000623
	thumb_func_end ov83_02245318

	thumb_func_start ov83_02245390
ov83_02245390: ; 0x02245390
	push {r4, lr}
	add r4, r0, #0
	ldrb r0, [r4, #0xf]
	lsl r0, r0, #0x1d
	lsr r0, r0, #0x1f
	cmp r0, #1
	bne _022453AC
	ldr r0, _022453B8 ; =0x000005F8
	ldr r0, [r4, r0]
	bl TouchscreenListMenu_DestroyButtons
	add r0, r4, #0
	bl ov83_02246C70
_022453AC:
	ldr r0, _022453BC ; =0x00000604
	add r0, r4, r0
	bl ov83_022478B4
	pop {r4, pc}
	nop
_022453B8: .word 0x000005F8
_022453BC: .word 0x00000604
	thumb_func_end ov83_02245390

	thumb_func_start ov83_022453C0
ov83_022453C0: ; 0x022453C0
	push {r4, lr}
	add r4, r0, #0
	mov r0, #0xae
	lsl r0, r0, #2
	ldr r0, [r4, r0]
	bl Options_GetFrame
	add r4, #0xc0
	add r1, r0, #0
	add r0, r4, #0
	bl ov83_02247944
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov83_022453C0

	thumb_func_start ov83_022453DC
ov83_022453DC: ; 0x022453DC
	push {r4, r5, r6, r7, lr}
	sub sp, #0x24
	add r4, r1, #0
	add r1, sp, #0x1c
	str r1, [sp]
	add r1, sp, #0x20
	add r3, sp, #0x1c
	add r5, r0, #0
	add r1, #2
	add r2, sp, #0x20
	add r3, #2
	bl ov83_02244DF4
	ldrb r0, [r5, #9]
	bl BattleCastle_MultiplayerCheck
	cmp r0, #0
	bne _02245472
	add r1, sp, #0x1c
	ldrh r0, [r1, #6]
	add r0, #0x48
	lsl r0, r0, #0x10
	lsr r7, r0, #0x10
	ldrh r0, [r1, #4]
	mov r1, #0
	add r2, r7, #0
	add r0, r0, #1
	lsl r0, r0, #0x10
	lsr r6, r0, #0x10
	mov r0, #0x30
	str r0, [sp]
	mov r0, #0x10
	str r0, [sp, #4]
	add r0, r4, #0
	add r3, r6, #0
	bl FillWindowPixelRect
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	str r0, [sp, #0x18]
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	ldr r0, [r5, #4]
	ldr r1, [sp, #0x18]
	bl FrontierSave_GetStat
	mov r1, #0
	add r2, r0, #0
	str r1, [sp]
	add r0, r5, #0
	mov r3, #4
	bl ov83_02244A98
	str r6, [sp]
	mov r0, #0xff
	str r0, [sp, #4]
	mov r0, #1
	str r0, [sp, #8]
	mov r2, #2
	str r2, [sp, #0xc]
	mov r0, #0
	str r0, [sp, #0x10]
	str r0, [sp, #0x14]
	add r0, r5, #0
	add r1, r4, #0
	add r3, r7, #0
	bl ov83_0224484C
	strb r0, [r5, #0xa]
	b _02245540
_02245472:
	mov r0, #0x30
	str r0, [sp]
	mov r0, #0x10
	mov r1, #0
	str r0, [sp, #4]
	add r0, r4, #0
	mov r2, #0x40
	add r3, r1, #0
	bl FillWindowPixelRect
	mov r0, #0x30
	str r0, [sp]
	mov r0, #0x10
	mov r1, #0
	str r0, [sp, #4]
	add r0, r4, #0
	mov r2, #0xc0
	add r3, r1, #0
	bl FillWindowPixelRect
	bl sub_0203769C
	cmp r0, #0
	bne _022454C6
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	add r6, r0, #0
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	ldr r0, [r5, #4]
	add r1, r6, #0
	bl FrontierSave_GetStat
	add r6, r0, #0
	ldr r0, _0224554C ; =0x000005BA
	ldrh r7, [r5, r0]
	b _022454E8
_022454C6:
	ldr r0, _0224554C ; =0x000005BA
	ldrh r6, [r5, r0]
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	add r7, r0, #0
	ldrb r0, [r5, #9]
	bl sub_0205C1F0
	bl sub_0205C268
	add r2, r0, #0
	ldr r0, [r5, #4]
	add r1, r7, #0
	bl FrontierSave_GetStat
	add r7, r0, #0
_022454E8:
	mov r1, #0
	add r0, r5, #0
	add r2, r6, #0
	mov r3, #4
	str r1, [sp]
	bl ov83_02244A98
	mov r0, #0x70
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	str r0, [sp, #8]
	ldr r0, _02245550 ; =0x00010200
	add r1, r4, #0
	str r0, [sp, #0xc]
	mov r0, #1
	str r0, [sp, #0x10]
	ldr r2, [r5, #0x20]
	add r0, r5, #0
	mov r3, #2
	bl ov83_02245D08
	mov r1, #0
	add r0, r5, #0
	add r2, r7, #0
	mov r3, #4
	str r1, [sp]
	bl ov83_02244A98
	mov r0, #0xf0
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	str r0, [sp, #8]
	ldr r0, _02245550 ; =0x00010200
	add r1, r4, #0
	str r0, [sp, #0xc]
	mov r0, #1
	str r0, [sp, #0x10]
	ldr r2, [r5, #0x20]
	add r0, r5, #0
	mov r3, #3
	bl ov83_02245D08
_02245540:
	add r0, r4, #0
	bl ScheduleWindowCopyToVram
	add sp, #0x24
	pop {r4, r5, r6, r7, pc}
	nop
_0224554C: .word 0x000005BA
_02245550: .word 0x00010200
	thumb_func_end ov83_022453DC

	thumb_func_start ov83_02245554
ov83_02245554: ; 0x02245554
	push {r3, r4, r5, lr}
	add r4, r1, #0
	add r5, r0, #0
	add r0, r4, #0
	bl ov83_02245068
	add r2, r0, #0
	mov r1, #0
	add r0, r5, #0
	mov r3, #4
	str r1, [sp]
	bl ov83_02244A98
	add r0, r5, #0
	mov r1, #0x19
	mov r2, #1
	bl ov83_022448AC
	strb r0, [r5, #0xa]
	add r0, r5, #0
	bl ov83_02244A74
	strb r4, [r5, #0xe]
	pop {r3, r4, r5, pc}
	thumb_func_end ov83_02245554

	thumb_func_start ov83_02245584
ov83_02245584: ; 0x02245584
	push {r4, r5, lr}
	sub sp, #0xc
	add r4, r1, #0
	add r1, sp, #4
	str r1, [sp]
	add r1, sp, #8
	add r3, sp, #4
	add r5, r0, #0
	add r1, #2
	add r2, sp, #8
	add r3, #2
	bl ov83_02244DF4
	ldrb r0, [r5, #9]
	bl BattleCastle_MultiplayerCheck
	cmp r0, #0
	bne _022455C8
	mov r0, #0
	str r0, [sp]
	add r3, sp, #4
	ldrh r2, [r3, #6]
	ldrh r3, [r3, #4]
	add r0, r5, #0
	add r2, r2, #4
	add r3, r3, #1
	lsl r2, r2, #0x10
	lsl r3, r3, #0x10
	add r1, r4, #0
	lsr r2, r2, #0x10
	lsr r3, r3, #0x10
	bl ov83_02244AD8
	b _02245630
_022455C8:
	bl sub_0203769C
	cmp r0, #0
	add r2, sp, #4
	bne _02245602
	ldrh r0, [r2, #4]
	add r1, r4, #0
	add r0, r0, #1
	lsl r0, r0, #0x10
	lsr r3, r0, #0x10
	mov r0, #0
	str r0, [sp]
	ldrh r2, [r2, #6]
	add r0, r5, #0
	bl ov83_02244AD8
	mov r0, #0
	str r0, [sp]
	add r3, sp, #4
	ldrh r2, [r3, #2]
	ldrh r3, [r3]
	add r0, r5, #0
	add r1, r4, #0
	add r3, r3, #1
	lsl r3, r3, #0x10
	lsr r3, r3, #0x10
	bl ov83_02244B40
	b _02245630
_02245602:
	ldrh r0, [r2, #4]
	add r1, r4, #0
	add r0, r0, #1
	lsl r0, r0, #0x10
	lsr r3, r0, #0x10
	mov r0, #0
	str r0, [sp]
	ldrh r2, [r2, #6]
	add r0, r5, #0
	bl ov83_02244B40
	mov r0, #0
	str r0, [sp]
	add r3, sp, #4
	ldrh r2, [r3, #2]
	ldrh r3, [r3]
	add r0, r5, #0
	add r1, r4, #0
	add r3, r3, #1
	lsl r3, r3, #0x10
	lsr r3, r3, #0x10
	bl ov83_02244AD8
_02245630:
	add r0, r4, #0
	bl ScheduleWindowCopyToVram
	add sp, #0xc
	pop {r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov83_02245584

	thumb_func_start ov83_0224563C
ov83_0224563C: ; 0x0224563C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r4, r0, #0
	ldr r0, _02245740 ; =0x000005E3
	add r7, r1, #0
	add r6, r2, #0
	bl PlaySE
	ldrb r0, [r4, #0x15]
	add r1, r7, #0
	str r0, [sp]
	bl BattleCastle_GetPartySlot
	str r0, [sp, #4]
	cmp r6, #4
	bhi _02245686
	add r0, r6, r6
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02245668: ; jump table
	.short _02245672 - _02245668 - 2 ; case 0
	.short _02245676 - _02245668 - 2 ; case 1
	.short _02245686 - _02245668 - 2 ; case 2
	.short _02245680 - _02245668 - 2 ; case 3
	.short _02245684 - _02245668 - 2 ; case 4
_02245672:
	mov r5, #1
	b _02245686
_02245676:
	ldrb r0, [r4, #0x12]
	bl ov83_02245068
	add r5, r0, #0
	b _02245686
_02245680:
	mov r5, #2
	b _02245686
_02245684:
	mov r5, #5
_02245686:
	bl sub_0203769C
	cmp r0, #0
	bne _022456BA
	ldr r0, [sp]
	cmp r7, r0
	bhs _022456A8
	add r0, r4, #0
	mov r1, #5
	bl ov83_02244ABC
	ldrb r1, [r4, #9]
	ldr r0, [r4, #4]
	add r2, r5, #0
	bl ov80_02237FA4
	b _022456E4
_022456A8:
	ldr r0, [r4, #0x24]
	mov r1, #5
	bl ov83_022477C4
	ldr r0, _02245744 ; =0x000005BA
	ldrh r1, [r4, r0]
	sub r1, r1, r5
	strh r1, [r4, r0]
	b _022456E4
_022456BA:
	ldr r0, [sp]
	cmp r7, r0
	bhs _022456D2
	ldr r0, [r4, #0x24]
	mov r1, #5
	bl ov83_022477C4
	ldr r0, _02245744 ; =0x000005BA
	ldrh r1, [r4, r0]
	sub r1, r1, r5
	strh r1, [r4, r0]
	b _022456E4
_022456D2:
	add r0, r4, #0
	mov r1, #5
	bl ov83_02244ABC
	ldrb r1, [r4, #9]
	ldr r0, [r4, #4]
	add r2, r5, #0
	bl ov80_02237FA4
_022456E4:
	add r1, r4, #0
	add r0, r4, #0
	add r1, #0x50
	bl ov83_022453DC
	add r0, r4, #0
	bl ov83_02245390
	cmp r6, #4
	bhi _0224573C
	add r0, r6, r6
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02245704: ; jump table
	.short _0224570E - _02245704 - 2 ; case 0
	.short _0224571A - _02245704 - 2 ; case 1
	.short _0224573C - _02245704 - 2 ; case 2
	.short _02245728 - _02245704 - 2 ; case 3
	.short _02245734 - _02245704 - 2 ; case 4
_0224570E:
	ldr r1, [sp, #4]
	add r0, r4, #0
	bl ov83_02245824
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
_0224571A:
	ldrb r2, [r4, #0x12]
	ldr r1, [sp, #4]
	add r0, r4, #0
	bl BattleCastle_ToggleOpponentLevel
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
_02245728:
	ldr r1, [sp, #4]
	add r0, r4, #0
	bl ov83_02245288
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
_02245734:
	ldr r1, [sp, #4]
	add r0, r4, #0
	bl ov83_02245318
_0224573C:
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02245740: .word 0x000005E3
_02245744: .word 0x000005BA
	thumb_func_end ov83_0224563C

	thumb_func_start ov83_02245748
ov83_02245748: ; 0x02245748
	push {r4, r5, r6, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x14]
	add r4, r1, #0
	bl ov83_02247768
	add r1, r0, #0
	ldr r0, _02245810 ; =0x0000055C
	ldr r0, [r5, r0]
	bl Party_GetMonByIndex
	add r6, r0, #0
	mov r0, #0xae
	lsl r0, r0, #2
	ldr r0, [r5, r0]
	bl Options_GetFrame
	add r1, r0, #0
	add r0, r5, #0
	add r0, #0xc0
	bl ov83_02247944
	add r0, r6, #0
	bl Mon_GetBoxMon
	add r2, r0, #0
	add r0, r5, #0
	mov r1, #0
	bl ov83_02244AB0
	add r0, r5, #0
	mov r1, #0x14
	mov r2, #1
	bl ov83_022448AC
	strb r0, [r5, #0xa]
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	ldr r1, _02245814 ; =0x0000054C
	mov r2, #1
	ldr r1, [r5, r1]
	strb r2, [r1, r0]
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	lsl r0, r0, #2
	add r1, r5, r0
	ldr r0, _02245818 ; =0x000004F4
	ldr r0, [r1, r0]
	mov r1, #0
	bl ov83_0224755C
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	lsl r0, r0, #2
	add r1, r5, r0
	ldr r0, _0224581C ; =0x000004E4
	ldr r0, [r1, r0]
	mov r1, #1
	bl ov83_0224755C
	add r1, r5, #0
	add r0, r5, #0
	add r1, #0x70
	bl ov83_022449D4
	ldrb r0, [r5, #0xd]
	cmp r0, r4
	bne _022457F0
	add r0, r5, #0
	bl ov83_02245D48
	add r0, r5, #0
	mov r1, #0
	bl ov83_02246114
	add r0, r5, #0
	bl ov83_02246988
_022457F0:
	ldrb r0, [r5, #0x14]
	add r1, r4, #0
	bl ov83_02247768
	lsl r0, r0, #2
	add r1, r5, r0
	mov r0, #0x51
	lsl r0, r0, #4
	ldr r0, [r1, r0]
	mov r1, #1
	bl ov83_0224755C
	ldr r0, _02245820 ; =0x00000623
	bl PlaySE
	pop {r4, r5, r6, pc}
	.balign 4, 0
_02245810: .word 0x0000055C
_02245814: .word 0x0000054C
_02245818: .word 0x000004F4
_0224581C: .word 0x000004E4
_02245820: .word 0x00000623
	thumb_func_end ov83_02245748

	thumb_func_start ov83_02245824
ov83_02245824: ; 0x02245824
	push {r4, lr}
	add r4, r0, #0
	bl ov83_02245748
	add r0, r4, #0
	add r4, #0x80
	add r1, r4, #0
	bl ov83_022448E4
	pop {r4, pc}
	thumb_func_end ov83_02245824
