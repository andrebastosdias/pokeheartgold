#include "constants/pokemon.h"
#include "constants/sndseq.h"
	.include "macros.inc"
	.include "overlay_12_battle_controller_opponent.inc"
	.include "global.inc"

	.text

	thumb_func_start ov12_02261270
ov12_02261270: ; 0x02261270
	ldr r1, [r0, #0x20]
	cmp r1, #0
	bne _02261278
	ldr r1, [r0, #0x1c]
_02261278:
	add r0, r1, #0
	bx lr
	thumb_func_end ov12_02261270

	thumb_func_start OpponentData_GetHpBar
OpponentData_GetHpBar: ; 0x0226127C
	add r0, #0x28
	bx lr
	thumb_func_end OpponentData_GetHpBar
