#include "constants/pokemon.h"
#include "constants/sndseq.h"
	.include "macros.inc"
	.include "overlay_12_battle_controller_opponent.inc"
	.include "global.inc"

	.text

	thumb_func_start ov12_0225F8AC
ov12_0225F8AC: ; 0x0225F8AC
	push {r4, r5, r6, r7, lr}
	sub sp, #0xc
	add r5, r1, #0
	str r0, [sp]
	ldr r0, [r5]
	bl BattleSystem_GetBattleType
	mov r1, #0x10
	ldrb r6, [r5, #9]
	tst r1, r0
	bne _0225F8C8
	mov r1, #8
	tst r0, r1
	beq _0225F8CC
_0225F8C8:
	str r6, [sp, #4]
	b _0225F8D6
_0225F8CC:
	ldr r0, [r5]
	add r1, r6, #0
	bl BattleSystem_GetBattlerIdPartner
	str r0, [sp, #4]
_0225F8D6:
	ldr r0, [r5]
	add r1, r6, #0
	bl BattleAI_SwitchedSlot
	add r4, r0, #0
	cmp r4, #6
	bne _0225F93A
	ldr r0, [r5]
	add r1, r6, #0
	bl BattleAI_PostKOSwitchIn
	add r4, r0, #0
	cmp r4, #6
	bne _0225F93A
	ldrb r1, [r5, #9]
	ldr r0, [r5]
	bl BattleSystem_GetParty
	str r0, [sp, #8]
	mov r4, #0
	bl Party_GetCount
	cmp r0, #0
	ble _0225F93A
	ldr r0, [sp, #4]
	add r7, r5, r6
	add r6, r5, r0
_0225F90C:
	ldrb r1, [r5, #9]
	ldr r0, [r5]
	add r2, r4, #0
	bl BattleSystem_GetPartyMon
	mov r1, #0xa3
	mov r2, #0
	bl GetMonData
	cmp r0, #0
	beq _0225F92E
	ldrb r0, [r7, #0xc]
	cmp r4, r0
	beq _0225F92E
	ldrb r0, [r6, #0xc]
	cmp r4, r0
	bne _0225F93A
_0225F92E:
	ldr r0, [sp, #8]
	add r4, r4, #1
	bl Party_GetCount
	cmp r4, r0
	blt _0225F90C
_0225F93A:
	ldrb r1, [r5, #9]
	ldr r0, [r5]
	add r2, r4, #1
	bl BattleController_EmitPartyMenuResult
	ldrb r1, [r5, #9]
	ldrb r2, [r5, #8]
	ldr r0, [r5]
	bl BattleController_EmitClearCommand
	add r0, r5, #0
	bl Heap_Free
	ldr r0, [sp]
	bl SysTask_Destroy
	add sp, #0xc
	pop {r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end ov12_0225F8AC
