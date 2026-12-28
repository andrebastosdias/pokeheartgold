	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221C14C
ov08_0221C14C: ; 0x0221C14C
	push {r4, lr}
	add r4, r0, #0
	mov r0, #0x7a
	lsl r0, r0, #2
	ldr r0, [r4, r0]
	bl PaletteData_GetSelectedBuffersBitmask
	cmp r0, #0
	beq _0221C162
	mov r0, #1
	pop {r4, pc}
_0221C162:
	add r0, r4, #0
	bl ov08_0221D438
	cmp r0, #1
	bne _0221C1BA
	ldr r1, [r4]
	ldrb r0, [r1, #0x11]
	cmp r0, #6
	bne _0221C18E
	add r1, #0x35
	ldrb r0, [r1]
	cmp r0, #1
	beq _0221C1BA
	ldr r0, _0221C1C0 ; =0x000005DD
	bl PlaySE
	add r0, r4, #0
	mov r1, #6
	bl ov08_022220AC
	mov r0, #0x19
	pop {r4, pc}
_0221C18E:
	ldr r0, _0221C1C0 ; =0x000005DD
	bl PlaySE
	ldr r1, [r4]
	add r0, r4, #0
	ldrb r1, [r1, #0x11]
	bl ov08_022220AC
	ldr r0, [r4]
	add r0, #0x35
	ldrb r0, [r0]
	cmp r0, #2
	bne _0221C1B0
	add r0, r4, #0
	bl ov08_0221C1C8
	pop {r4, pc}
_0221C1B0:
	ldr r0, _0221C1C4 ; =0x00002079
	mov r1, #7
	strb r1, [r4, r0]
	mov r0, #0x16
	pop {r4, pc}
_0221C1BA:
	mov r0, #1
	pop {r4, pc}
	nop
_0221C1C0: .word 0x000005DD
_0221C1C4: .word 0x00002079
	thumb_func_end ov08_0221C14C

	thumb_func_start ov08_0221C1C8
ov08_0221C1C8: ; 0x0221C1C8
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldr r4, [r5]
	ldrb r1, [r4, #0x11]
	cmp r1, #0
	bne _0221C1DA
	ldr r0, [r4, #0x18]
	cmp r0, #0
	bne _0221C1E4
_0221C1DA:
	cmp r1, #1
	bne _0221C200
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	beq _0221C200
_0221C1E4:
	add r0, r5, #0
	bl ov08_0222057C
	add r0, r5, #0
	bl ov08_022201C0
	ldr r0, [r5]
	mov r1, #6
	strb r1, [r0, #0x11]
	ldr r0, _0221C30C ; =0x00002079
	mov r1, #0x19
	strb r1, [r5, r0]
	mov r0, #0x11
	pop {r3, r4, r5, pc}
_0221C200:
	ldrh r0, [r4, #0x22]
	ldr r2, [r4, #0xc]
	mov r1, #0x24
	bl GetItemAttr
	cmp r0, #0
	beq _0221C236
	ldrh r0, [r4, #0x22]
	ldr r2, [r4, #0xc]
	mov r1, #0x25
	bl GetItemAttr
	cmp r0, #0
	bne _0221C236
	ldrb r1, [r4, #0x11]
	mov r0, #0x50
	mul r0, r1
	add r0, r5, r0
	ldrb r0, [r0, #0x1b]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x1f
	bne _0221C236
	ldr r0, _0221C30C ; =0x00002079
	mov r1, #0xd
	strb r1, [r5, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C236:
	ldrh r0, [r4, #0x22]
	mov r3, #0
	str r0, [sp]
	ldrb r2, [r4, #0x11]
	ldr r0, [r4, #8]
	ldr r1, [r4, #0x28]
	add r2, r4, r2
	add r2, #0x2c
	ldrb r2, [r2]
	bl BattleSystem_RecoverStatus
	cmp r0, #1
	bne _0221C2E6
	ldrh r0, [r4, #0x22]
	ldr r2, [r4, #0xc]
	mov r1, #0x25
	bl GetItemAttr
	cmp r0, #0
	beq _0221C266
	ldr r0, _0221C30C ; =0x00002079
	mov r1, #0xd
	strb r1, [r5, r0]
	b _0221C2DC
_0221C266:
	ldrb r1, [r4, #0x11]
	add r0, r5, #0
	bl BattlePartyMenu_GetSlotType
	cmp r0, #1
	bne _0221C2D6
	ldrh r0, [r4, #0x22]
	ldr r2, [r4, #0xc]
	mov r1, #0x17
	bl GetItemAttr
	cmp r0, #0
	bne _0221C2D6
	add r2, r4, #0
	add r2, #0x33
	ldrh r1, [r4, #0x22]
	ldrb r2, [r2]
	ldr r0, [r4, #8]
	ldr r3, [r4, #0xc]
	bl ov08_0221DBCC
	ldrb r2, [r4, #0x11]
	ldr r0, [r4, #8]
	ldr r1, [r4, #0x28]
	add r2, r4, r2
	add r2, #0x2c
	ldrb r2, [r2]
	bl BattleSystem_GetPartyMon
	ldrb r2, [r4, #0x11]
	mov r1, #0x50
	add r3, r2, #0
	mul r3, r1
	add r2, r5, r3
	str r0, [r2, #4]
	ldrb r0, [r4, #0x11]
	mov r2, #0
	mul r1, r0
	add r0, r5, r1
	ldr r0, [r0, #4]
	mov r1, #0xa3
	bl GetMonData
	strh r0, [r4, #0x20]
	ldrb r1, [r4, #0x11]
	mov r0, #0x50
	ldrh r2, [r4, #0x20]
	mul r0, r1
	add r0, r5, r0
	ldrh r0, [r0, #0x14]
	mov r1, #0x19
	sub r0, r2, r0
	strh r0, [r4, #0x20]
	ldr r0, _0221C30C ; =0x00002079
	strb r1, [r5, r0]
	b _0221C2DC
_0221C2D6:
	ldr r0, _0221C30C ; =0x00002079
	mov r1, #0x17
	strb r1, [r5, r0]
_0221C2DC:
	ldr r0, _0221C310 ; =0x0000207C
	mov r1, #0
	strb r1, [r5, r0]
	mov r0, #0x16
	pop {r3, r4, r5, pc}
_0221C2E6:
	ldr r2, _0221C314 ; =0x00001FA8
	mov r1, #0x51
	ldr r0, [r5, r2]
	add r2, #8
	ldr r2, [r5, r2]
	bl ReadMsgDataIntoString
	add r0, r5, #0
	bl ov08_022201C0
	ldr r0, [r5]
	mov r1, #6
	strb r1, [r0, #0x11]
	ldr r0, _0221C30C ; =0x00002079
	mov r1, #0x19
	strb r1, [r5, r0]
	mov r0, #0x11
	pop {r3, r4, r5, pc}
	nop
_0221C30C: .word 0x00002079
_0221C310: .word 0x0000207C
_0221C314: .word 0x00001FA8
	thumb_func_end ov08_0221C1C8
