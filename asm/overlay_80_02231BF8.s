	.include "macros.inc"
	.include "overlay_80_02231BF8.inc"
	.include "global.inc"

	.text

	thumb_func_start FrtCmd_151
FrtCmd_151: ; 0x02231BF8
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x18
	add r5, r0, #0
	bl FrontierScript_ReadVar
	str r0, [sp, #0xc]
	add r0, r5, #0
	bl FrontierScript_ReadVar
	add r4, r0, #0
	add r0, r5, #0
	bl FrontierScript_ReadVar
	str r0, [sp, #0x10]
	add r0, r5, #0
	bl FrontierScript_ReadVar
	add r6, r0, #0
	add r0, r5, #0
	bl FrontierScript_ReadVar
	add r7, r0, #0
	add r0, r5, #0
	bl FrontierScript_ReadVarPtr
	str r0, [sp, #0x14]
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetLaunchArgs
	str r6, [sp]
	lsl r2, r4, #0x18
	ldr r1, [sp, #0x14]
	str r7, [sp, #4]
	str r1, [sp, #8]
	ldr r0, [r0, #8]
	ldr r1, [sp, #0xc]
	ldr r3, [sp, #0x10]
	lsr r2, r2, #0x18
	bl BattleCastleData_Alloc
	add r1, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_SetData
	mov r0, #0
	add sp, #0x18
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
	thumb_func_end FrtCmd_151

	thumb_func_start FrtCmd_152
FrtCmd_152: ; 0x02231C5C
	push {r3, r4, r5, lr}
	add r5, r0, #0
	bl FrontierScript_ReadVar
	add r4, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetData
	add r1, r4, #0
	bl ov80_02232824
	mov r0, #0
	pop {r3, r4, r5, pc}
	thumb_func_end FrtCmd_152

	thumb_func_start FrtCmd_153
FrtCmd_153: ; 0x02231C78
	push {r3, lr}
	ldr r0, [r0]
	ldr r0, [r0]
	bl Frontier_GetData
	bl ov80_02232ABC
	mov r0, #0
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end FrtCmd_153

	thumb_func_start FrtCmd_154
FrtCmd_154: ; 0x02231C8C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetLaunchArgs
	add r6, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetData
	add r7, r0, #0
	mov r0, #0xb
	mov r1, #0x30
	bl Heap_Alloc
	mov r1, #0
	mov r2, #0x30
	add r4, r0, #0
	bl MI_CpuFill8
	ldr r0, [r6, #8]
	add r1, r7, #0
	str r0, [r4]
	add r0, r4, #0
	bl ov80_02231E4C
	ldr r0, _02231CD8 ; =ov80_02231E94
	ldr r1, _02231CDC ; =ov80_0223BE34
	str r0, [sp]
	ldr r0, [r5]
	add r2, r4, #0
	ldr r0, [r0]
	mov r3, #0
	bl Frontier_LaunchApplication
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02231CD8: .word ov80_02231E94
_02231CDC: .word ov80_0223BE34
	thumb_func_end FrtCmd_154

	thumb_func_start FrtCmd_164
FrtCmd_164: ; 0x02231CE0
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetLaunchArgs
	add r6, r0, #0
	ldr r0, [r5]
	ldr r0, [r0]
	bl Frontier_GetData
	add r7, r0, #0
	mov r0, #0xb
	mov r1, #0x30
	bl Heap_Alloc
	mov r1, #0
	mov r2, #0x30
	add r4, r0, #0
	bl MI_CpuFill8
	ldr r0, [r6, #8]
	add r1, r7, #0
	str r0, [r4]
	add r0, r4, #0
	bl ov80_02231E4C
	ldr r0, _02231D2C ; =ov80_02231E94
	ldr r1, _02231D30 ; =ov80_0223BE24
	str r0, [sp]
	ldr r0, [r5]
	add r2, r4, #0
	ldr r0, [r0]
	mov r3, #0
	bl Frontier_LaunchApplication
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02231D2C: .word ov80_02231E94
_02231D30: .word ov80_0223BE24
	thumb_func_end FrtCmd_164
