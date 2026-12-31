	.include "macros.inc"
	.include "overlay_80_02234848.inc"
	.include "global.inc"

	.text

	thumb_func_start BattleArcade_GetWonBattlePoints
BattleArcade_GetWonBattlePoints: ; 0x02234848
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	ldrb r0, [r6, #0x10]
	mov r4, #0
	add r7, r1, #0
	str r2, [sp]
	add r1, r4, #0
	add r5, r3, #0
	bl BattleArcade_GetMonCount
	add r3, r0, #0
	ldr r2, [sp]
	add r0, r6, #0
	add r1, r7, #0
	bl ov80_02234894
	ldr r2, _0223488C ; =ov80_0223BE9E
	add r4, r4, r0
	mov r1, #0
_0223486E:
	ldrb r0, [r2]
	cmp r5, r0
	bge _0223487E
	ldr r0, _02234890 ; =ov80_0223BE9F
	lsl r1, r1, #1
	ldrb r0, [r0, r1]
	add r4, r4, r0
	b _02234886
_0223487E:
	add r1, r1, #1
	add r2, r2, #2
	cmp r1, #5
	blt _0223486E
_02234886:
	add r0, r4, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0223488C: .word ov80_0223BE9E
_02234890: .word ov80_0223BE9F
	thumb_func_end BattleArcade_GetWonBattlePoints

	thumb_func_start ov80_02234894
ov80_02234894: ; 0x02234894
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	str r3, [sp, #0xc]
	str r0, [sp]
	mov r4, #0
	ldr r0, [sp, #0xc]
	str r1, [sp, #4]
	str r2, [sp, #8]
	add r5, r4, #0
	add r6, r4, #0
	cmp r0, #0
	ble _022348F2
_022348AC:
	ldr r0, [sp, #4]
	add r1, r6, #0
	bl Party_GetMonByIndex
	mov r1, #0xac
	mov r2, #0
	add r7, r0, #0
	bl GetMonData
	cmp r0, #0
	beq _022348EA
	add r0, r7, #0
	mov r1, #0xa3
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	bne _022348D6
	add r0, r4, #1
	lsl r0, r0, #0x18
	lsr r4, r0, #0x18
_022348D6:
	add r0, r7, #0
	mov r1, #0xa0
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	beq _022348EA
	add r0, r5, #1
	lsl r0, r0, #0x18
	lsr r5, r0, #0x18
_022348EA:
	ldr r0, [sp, #0xc]
	add r6, r6, #1
	cmp r6, r0
	blt _022348AC
_022348F2:
	ldr r0, [sp]
	ldrb r0, [r0, #0x10]
	bl BattleArcade_MultiplayerCheck
	cmp r0, #1
	bne _0223494C
	ldr r0, [sp, #0xc]
	mov r6, #0
	cmp r0, #0
	ble _0223494C
_02234906:
	ldr r0, [sp, #8]
	add r1, r6, #0
	bl Party_GetMonByIndex
	mov r1, #0xac
	mov r2, #0
	add r7, r0, #0
	bl GetMonData
	cmp r0, #0
	beq _02234944
	add r0, r7, #0
	mov r1, #0xa3
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	bne _02234930
	add r0, r4, #1
	lsl r0, r0, #0x18
	lsr r4, r0, #0x18
_02234930:
	add r0, r7, #0
	mov r1, #0xa0
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	beq _02234944
	add r0, r5, #1
	lsl r0, r0, #0x18
	lsr r5, r0, #0x18
_02234944:
	ldr r0, [sp, #0xc]
	add r6, r6, #1
	cmp r6, r0
	blt _02234906
_0223494C:
	ldr r0, _02234960 ; =ov80_0223BE90
	ldrb r1, [r0, r5]
	mov r0, #0
	add r1, r0, r1
	ldr r0, _02234964 ; =ov80_0223BE88
	ldrb r0, [r0, r4]
	add r0, r1, r0
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02234960: .word ov80_0223BE90
_02234964: .word ov80_0223BE88
	thumb_func_end ov80_02234894

	thumb_func_start ov80_02234968
ov80_02234968: ; 0x02234968
	push {r3, r4, r5, r6, lr}
	sub sp, #0x14
	add r5, r0, #0
	ldrb r0, [r5, #0x13]
	add r4, r1, #0
	cmp r0, #0x20
	beq _02234A1E
	mov r0, #0xb7
	mov r1, #0x65
	bl NARC_New
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	mov r1, #1
	str r1, [sp, #8]
	mov r1, #0x65
	str r1, [sp, #0xc]
	ldrb r2, [r5, #0x13]
	mov r1, #6
	add r6, r0, #0
	add r3, r2, #0
	mul r3, r1
	ldr r1, _02234A2C ; =ov80_0223BF5A
	ldr r2, [r4]
	ldrh r1, [r1, r3]
	mov r3, #2
	bl GfGfxLoader_LoadCharDataFromOpenNarc
	mov r0, #0
	str r0, [sp]
	str r0, [sp, #4]
	mov r0, #1
	str r0, [sp, #8]
	mov r0, #0x65
	str r0, [sp, #0xc]
	ldrb r2, [r5, #0x13]
	mov r1, #6
	add r0, r6, #0
	add r3, r2, #0
	mul r3, r1
	ldr r1, _02234A30 ; =ov80_0223BF5C
	ldr r2, [r4]
	ldrh r1, [r1, r3]
	mov r3, #2
	bl GfGfxLoader_LoadScrnDataFromOpenNarc
	ldrb r2, [r5, #0x13]
	mov r1, #6
	add r0, r6, #0
	add r3, r2, #0
	mul r3, r1
	ldr r1, _02234A34 ; =ov80_0223BF5E
	add r2, sp, #0x10
	ldrh r1, [r1, r3]
	mov r3, #0x65
	bl GfGfxLoader_GetPlttDataFromOpenNarc
	ldr r1, [sp, #0x10]
	add r5, r0, #0
	ldr r0, [r1, #0xc]
	ldr r1, [r1, #8]
	bl DC_FlushRange
	bl GX_BeginLoadBGExtPltt
	ldr r0, [sp, #0x10]
	mov r1, #1
	lsl r1, r1, #0xe
	ldr r0, [r0, #0xc]
	lsr r2, r1, #1
	bl GX_LoadBGExtPltt
	bl GX_EndLoadBGExtPltt
	add r0, r5, #0
	bl Heap_Free
	mov r0, #4
	mov r1, #1
	bl GfGfx_EngineATogglePlanes
	ldr r0, [r4]
	mov r1, #2
	bl ScheduleBgTilemapBufferTransfer
	add r0, r6, #0
	bl NARC_Delete
	add sp, #0x14
	pop {r3, r4, r5, r6, pc}
_02234A1E:
	mov r0, #4
	mov r1, #0
	bl GfGfx_EngineATogglePlanes
	add sp, #0x14
	pop {r3, r4, r5, r6, pc}
	nop
_02234A2C: .word ov80_0223BF5A
_02234A30: .word ov80_0223BF5C
_02234A34: .word ov80_0223BF5E
	thumb_func_end ov80_02234968

	thumb_func_start ov80_02234A38
ov80_02234A38: ; 0x02234A38
	push {r3, r4, r5, lr}
	sub sp, #0x10
	add r5, r1, #0
	mov r0, #0xb7
	mov r1, #0x65
	bl NARC_New
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	mov r1, #1
	str r1, [sp, #8]
	mov r1, #0x65
	str r1, [sp, #0xc]
	ldr r2, [r5]
	mov r1, #0x39
	mov r3, #3
	add r4, r0, #0
	bl GfGfxLoader_LoadScrnDataFromOpenNarc
	ldr r0, [r5]
	mov r1, #3
	bl ScheduleBgTilemapBufferTransfer
	add r0, r4, #0
	bl NARC_Delete
	add sp, #0x10
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end ov80_02234A38

	thumb_func_start ov80_02234A74
ov80_02234A74: ; 0x02234A74
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	str r0, [sp, #4]
	ldrb r0, [r0, #0x10]
	str r1, [sp, #8]
	mov r1, #1
	add r4, r2, #0
	bl BattleArcade_GetMonCount
	add r7, r0, #0
	ldr r0, [sp, #4]
	mov r1, #1
	ldrb r0, [r0, #0x10]
	bl BattleArcade_GetOpponentMonCount
	str r0, [sp, #0xc]
	cmp r4, #0
	bne _02234AD8
	mov r4, #0
	cmp r7, #0
	ble _02234B18
	ldr r5, _02234B1C ; =ov80_0223BEB8
	ldr r6, [sp, #4]
_02234AA2:
	ldr r0, [sp, #4]
	add r1, r4, #0
	ldr r0, [r0, #0x70]
	bl Party_GetMonByIndex
	add r1, r0, #0
	mov r0, #2
	ldrsh r0, [r5, r0]
	mov r3, #0
	add r2, r4, #0
	str r0, [sp]
	ldrsh r3, [r5, r3]
	ldr r0, [sp, #8]
	bl ov80_0222F29C
	str r0, [r6, #0x30]
	ldr r0, [r0]
	mov r1, #0
	bl Sprite_SetAnimActiveFlag
	add r4, r4, #1
	add r5, r5, #4
	add r6, r6, #4
	cmp r4, r7
	blt _02234AA2
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
_02234AD8:
	mov r6, #0
	cmp r0, #0
	ble _02234B18
	ldr r4, _02234B20 ; =ov80_0223BEC8
	ldr r5, [sp, #4]
_02234AE2:
	ldr r0, [sp, #4]
	add r1, r6, #0
	ldr r0, [r0, #0x74]
	bl Party_GetMonByIndex
	add r1, r0, #0
	mov r0, #2
	ldrsh r0, [r4, r0]
	mov r3, #0
	add r2, r7, #0
	str r0, [sp]
	ldrsh r3, [r4, r3]
	ldr r0, [sp, #8]
	bl ov80_0222F29C
	str r0, [r5, #0x40]
	ldr r0, [r0]
	mov r1, #0
	bl Sprite_SetAnimActiveFlag
	ldr r0, [sp, #0xc]
	add r6, r6, #1
	add r4, r4, #4
	add r7, r7, #1
	add r5, r5, #4
	cmp r6, r0
	blt _02234AE2
_02234B18:
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02234B1C: .word ov80_0223BEB8
_02234B20: .word ov80_0223BEC8
	thumb_func_end ov80_02234A74

	thumb_func_start ov80_02234B24
ov80_02234B24: ; 0x02234B24
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	add r7, r1, #0
	mov r1, #1
	add r6, r2, #0
	bl BattleArcade_GetMonCount
	add r4, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	str r0, [sp]
	cmp r6, #0
	bne _02234B5E
	mov r6, #0
	cmp r4, #0
	ble _02234B7A
_02234B4A:
	ldr r1, [r5, #0x30]
	add r0, r7, #0
	add r2, r6, #0
	bl ov80_0222F324
	add r6, r6, #1
	add r5, r5, #4
	cmp r6, r4
	blt _02234B4A
	pop {r3, r4, r5, r6, r7, pc}
_02234B5E:
	mov r6, #0
	cmp r0, #0
	ble _02234B7A
_02234B64:
	ldr r1, [r5, #0x40]
	add r0, r7, #0
	add r2, r4, #0
	bl ov80_0222F324
	ldr r0, [sp]
	add r6, r6, #1
	add r4, r4, #1
	add r5, r5, #4
	cmp r6, r0
	blt _02234B64
_02234B7A:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02234B24

	thumb_func_start ov80_02234B7C
ov80_02234B7C: ; 0x02234B7C
	push {r4, r5, r6, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	add r6, r2, #0
	add r4, r3, #0
	bl BattleArcade_GetMonCount
	cmp r4, r0
	bge _02234BB2
	cmp r6, #1
	bne _02234BA4
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x30]
	mov r1, #1
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r4, r5, r6, pc}
_02234BA4:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x30]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
_02234BB2:
	pop {r4, r5, r6, pc}
	thumb_func_end ov80_02234B7C

	thumb_func_start ov80_02234BB4
ov80_02234BB4: ; 0x02234BB4
	push {r4, r5, r6, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	add r6, r2, #0
	add r4, r3, #0
	bl BattleArcade_GetOpponentMonCount
	cmp r4, r0
	bge _02234BEA
	cmp r6, #1
	bne _02234BDC
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x40]
	mov r1, #1
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r4, r5, r6, pc}
_02234BDC:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x40]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
_02234BEA:
	pop {r4, r5, r6, pc}
	thumb_func_end ov80_02234BB4

	thumb_func_start ov80_02234BEC
ov80_02234BEC: ; 0x02234BEC
	push {r4, r5, r6, r7, lr}
	sub sp, #0xc
	add r7, r0, #0
	ldrb r0, [r7, #0x10]
	str r1, [sp]
	mov r1, #1
	add r4, r2, #0
	bl BattleArcade_GetMonCount
	str r0, [sp, #8]
	ldrb r0, [r7, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	str r0, [sp, #4]
	cmp r4, #0
	bne _02234C5C
	ldr r0, [sp, #8]
	mov r6, #0
	cmp r0, #0
	ble _02234CA4
	ldr r4, _02234CA8 ; =ov80_0223BEB8
	add r5, r7, #0
_02234C1A:
	mov r1, #0
	mov r2, #2
	ldrsh r1, [r4, r1]
	ldrsh r2, [r4, r2]
	ldr r0, [sp]
	add r1, #8
	add r2, r2, #4
	bl ov80_0222F3FC
	str r0, [r5, #0x50]
	ldr r0, [r7, #0x70]
	add r1, r6, #0
	bl Party_GetMonByIndex
	mov r1, #6
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	bne _02234C4C
	ldr r0, [r5, #0x50]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
_02234C4C:
	ldr r0, [sp, #8]
	add r6, r6, #1
	add r4, r4, #4
	add r5, r5, #4
	cmp r6, r0
	blt _02234C1A
	add sp, #0xc
	pop {r4, r5, r6, r7, pc}
_02234C5C:
	mov r6, #0
	cmp r0, #0
	ble _02234CA4
	ldr r4, _02234CAC ; =ov80_0223BEC8
	add r5, r7, #0
_02234C66:
	mov r1, #0
	mov r2, #2
	ldrsh r1, [r4, r1]
	ldrsh r2, [r4, r2]
	ldr r0, [sp]
	add r1, #8
	add r2, r2, #4
	bl ov80_0222F3FC
	str r0, [r5, #0x60]
	ldr r0, [r7, #0x74]
	add r1, r6, #0
	bl Party_GetMonByIndex
	mov r1, #6
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	bne _02234C98
	ldr r0, [r5, #0x60]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
_02234C98:
	ldr r0, [sp, #4]
	add r6, r6, #1
	add r4, r4, #4
	add r5, r5, #4
	cmp r6, r0
	blt _02234C66
_02234CA4:
	add sp, #0xc
	pop {r4, r5, r6, r7, pc}
	.balign 4, 0
_02234CA8: .word ov80_0223BEB8
_02234CAC: .word ov80_0223BEC8
	thumb_func_end ov80_02234BEC

	thumb_func_start ov80_02234CB0
ov80_02234CB0: ; 0x02234CB0
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	add r4, r1, #0
	mov r1, #1
	add r6, r2, #0
	bl BattleArcade_GetMonCount
	str r0, [sp]
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	add r7, r0, #0
	cmp r6, #0
	bne _02234CEC
	ldr r0, [sp]
	mov r6, #0
	cmp r0, #0
	ble _02234D02
_02234CD8:
	ldr r1, [r5, #0x50]
	add r0, r4, #0
	bl ov80_0222F440
	ldr r0, [sp]
	add r6, r6, #1
	add r5, r5, #4
	cmp r6, r0
	blt _02234CD8
	pop {r3, r4, r5, r6, r7, pc}
_02234CEC:
	mov r6, #0
	cmp r7, #0
	ble _02234D02
_02234CF2:
	ldr r1, [r5, #0x60]
	add r0, r4, #0
	bl ov80_0222F440
	add r6, r6, #1
	add r5, r5, #4
	cmp r6, r7
	blt _02234CF2
_02234D02:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end ov80_02234CB0

	thumb_func_start ov80_02234D04
ov80_02234D04: ; 0x02234D04
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	add r6, r2, #0
	add r4, r3, #0
	bl BattleArcade_GetMonCount
	add r7, r0, #0
	ldrb r0, [r5, #0x10]
	mov r1, #1
	bl BattleArcade_GetOpponentMonCount
	cmp r6, #0
	bne _02234D72
	cmp r4, r7
	bge _02234DC0
	ldr r0, [r5, #0x70]
	add r1, r4, #0
	bl Party_GetMonByIndex
	mov r1, #6
	mov r2, #0
	bl GetMonData
	add r1, sp, #8
	ldrh r1, [r1, #0x10]
	cmp r1, #1
	bne _02234D62
	cmp r0, #0
	bne _02234D52
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x50]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r3, r4, r5, r6, r7, pc}
_02234D52:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x50]
	mov r1, #1
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r3, r4, r5, r6, r7, pc}
_02234D62:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x50]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r3, r4, r5, r6, r7, pc}
_02234D72:
	cmp r4, r0
	bge _02234DC0
	ldr r0, [r5, #0x74]
	add r1, r4, #0
	bl Party_GetMonByIndex
	mov r1, #6
	mov r2, #0
	bl GetMonData
	add r1, sp, #8
	ldrh r1, [r1, #0x10]
	cmp r1, #1
	bne _02234DB2
	cmp r0, #0
	bne _02234DA2
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x60]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r3, r4, r5, r6, r7, pc}
_02234DA2:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x60]
	mov r1, #1
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
	pop {r3, r4, r5, r6, r7, pc}
_02234DB2:
	lsl r0, r4, #2
	add r0, r5, r0
	ldr r0, [r0, #0x60]
	mov r1, #0
	ldr r0, [r0]
	bl Sprite_SetDrawFlag
_02234DC0:
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov80_02234D04

	thumb_func_start ov80_02234DC4
ov80_02234DC4: ; 0x02234DC4
	push {r4, r5, r6, r7, lr}
	sub sp, #0xc
	add r7, r0, #0
	cmp r1, #0
	bne _02234DD6
	mov r5, #0x1e
	mov r6, #0xa2
	lsl r5, r5, #4
	b _02234DDC
_02234DD6:
	mov r6, #0xa1
	add r5, r6, #0
	add r5, #0x7f
_02234DDC:
	mov r1, #2
	mov r0, #0x65
	lsl r1, r1, #0xc
	bl Heap_Alloc
	mov r2, #2
	mov r1, #0
	lsl r2, r2, #0xc
	add r4, r0, #0
	bl memset
	mov r0, #0xb7
	mov r1, #0x65
	bl NARC_New
	add r1, r6, #0
	add r2, sp, #8
	mov r3, #0x65
	str r0, [sp, #4]
	bl GfGfxLoader_GetPlttDataFromOpenNarc
	add r6, r0, #0
	mov r0, #0
	str r0, [sp]
	ldr r0, [sp, #8]
	mov r2, #1
	ldr r0, [r0, #0xc]
	add r1, r4, #0
	lsl r2, r2, #0xc
	add r3, r7, #0
	bl BlendPalette
	mov r1, #2
	add r0, r4, #0
	lsl r1, r1, #0xc
	bl DC_FlushRange
	bl GX_BeginLoadBGExtPltt
	mov r1, #6
	add r0, r4, #0
	lsl r1, r1, #0xc
	add r2, r5, #0
	bl GX_LoadBGExtPltt
	bl GX_EndLoadBGExtPltt
	ldr r0, [sp, #4]
	bl NARC_Delete
	add r0, r4, #0
	bl Heap_Free
	add r0, r6, #0
	bl Heap_Free
	add sp, #0xc
	pop {r4, r5, r6, r7, pc}
	thumb_func_end ov80_02234DC4

	thumb_func_start ov80_02234E50
ov80_02234E50: ; 0x02234E50
	push {r3, lr}
	cmp r1, #5
	bhi _02234E94
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02234E62: ; jump table
	.short _02234E6E - _02234E62 - 2 ; case 0
	.short _02234E74 - _02234E62 - 2 ; case 1
	.short _02234E7A - _02234E62 - 2 ; case 2
	.short _02234E80 - _02234E62 - 2 ; case 3
	.short _02234E88 - _02234E62 - 2 ; case 4
	.short _02234E90 - _02234E62 - 2 ; case 5
_02234E6E:
	bl ov80_0222BA7C
	pop {r3, pc}
_02234E74:
	bl ov80_0222BAE0
	pop {r3, pc}
_02234E7A:
	bl ov80_0222BB54
	pop {r3, pc}
_02234E80:
	add r1, r2, #0
	bl ov80_0222BC48
	pop {r3, pc}
_02234E88:
	add r1, r2, #0
	bl ov80_0222BC94
	pop {r3, pc}
_02234E90:
	bl ov80_0222BCE0
_02234E94:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov80_02234E50
