#include "constants/pokemon.h"
#include "constants/sndseq.h"
	.include "macros.inc"
	.include "overlay_12_battle_controller_opponent.inc"
	.include "global.inc"

	.text

	thumb_func_start ov12_02261EB8
ov12_02261EB8: ; 0x02261EB8
	push {r4, lr}
	add r4, r0, #0
	mov r1, #1
	bl ov12_0223BFFC
	add r0, r4, #0
	bl BattleSystem_GetBattleContext
	add r1, r0, #0
	add r0, r4, #0
	bl BattleController_TryEmitExitRecording
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov12_02261EB8

	thumb_func_start ov12_02261ED4
ov12_02261ED4: ; 0x02261ED4
	push {r4, lr}
	add r4, r0, #0
	mov r1, #2
	bl ov12_0223BFFC
	add r0, r4, #0
	bl BattleSystem_GetBattleContext
	add r1, r0, #0
	add r0, r4, #0
	bl BattleController_TryEmitExitRecording
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov12_02261ED4
