#include "config.h"
#include "constants/pokemon.h"
#include "constants/sndseq.h"
	.include "macros.inc"
	.include "overlay_12_022378C0.inc"
	.include "global.inc"

	.text

	thumb_func_start ov12_0223A7A0
ov12_0223A7A0: ; 0x0223A7A0
	push {r3, lr}
	bl sub_0203A880
	bl sub_02039998
	cmp r0, #0
	beq _0223A7BC
	bl DWC_GetLinkLevel
	mov r1, #3
	sub r0, r1, r0
	bl sub_0203A930
	pop {r3, pc}
_0223A7BC:
	bl sub_02035650
	cmp r0, #0
	beq _0223A7D0
	bl WM_GetLinkLevel
	mov r1, #3
	sub r0, r1, r0
	bl sub_0203A930
_0223A7D0:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end ov12_0223A7A0
