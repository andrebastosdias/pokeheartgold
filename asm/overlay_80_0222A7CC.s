	.include "macros.inc"
	.include "overlay_80_0222A7CC.inc"
	.include "global.inc"

	.text

	thumb_func_start ov80_0222A7CC
ov80_0222A7CC: ; 0x0222A7CC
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
	thumb_func_end ov80_0222A7CC

	thumb_func_start ov80_0222A7EC
ov80_0222A7EC: ; 0x0222A7EC
	push {r3, r4, r5, lr}
	add r5, r0, #0
	bl PlayerProfile_GetTrainerGender
	add r4, r0, #0
	add r0, r5, #0
	bl PlayerProfile_GetVersion
	cmp r0, #0
	bgt _0222A804
	beq _0222A822
	b _0222A816
_0222A804:
	cmp r0, #0xc
	bgt _0222A816
	cmp r0, #7
	blt _0222A816
	beq _0222A816
	cmp r0, #8
	beq _0222A816
	cmp r0, #0xc
	beq _0222A82E
_0222A816:
	cmp r4, #0
	bne _0222A81E
	mov r0, #0
	pop {r3, r4, r5, pc}
_0222A81E:
	mov r0, #0x61
	pop {r3, r4, r5, pc}
_0222A822:
	cmp r4, #0
	bne _0222A82A
	mov r0, #0xee
	pop {r3, r4, r5, pc}
_0222A82A:
	mov r0, #0xef
	pop {r3, r4, r5, pc}
_0222A82E:
	cmp r4, #0
	bne _0222A836
	ldr r0, _0222A83C ; =0x00000127
	pop {r3, r4, r5, pc}
_0222A836:
	mov r0, #0x4a
	lsl r0, r0, #2
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0222A83C: .word 0x00000127
	thumb_func_end ov80_0222A7EC

	thumb_func_start ov80_0222A840
ov80_0222A840: ; 0x0222A840
	push {r3, lr}
	bl Save_WiFiHistory_Get
	bl sub_02039F68
	pop {r3, pc}
	thumb_func_end ov80_0222A840
