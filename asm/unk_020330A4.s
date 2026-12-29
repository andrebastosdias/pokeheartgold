	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020330A4
sub_020330A4: ; 0x020330A4
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _020330B6
	bl sub_02032858
	bl sub_02033858
	pop {r3, pc}
_020330B6:
	bl sub_020330C8
	cmp r0, #0
	bne _020330C4
	mov r0, #9
	bl sub_02032844
_020330C4:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_020330A4

	thumb_func_start sub_020330C8
sub_020330C8: ; 0x020330C8
	push {r3, lr}
	mov r0, #3
	bl sub_02032844
	ldr r0, _020330EC ; =sub_020330F0
	mov r1, #0
	bl WM_Disconnect
	cmp r0, #2
	beq _020330E8
	bl sub_02032858
	bl sub_02033830
	mov r0, #0
	pop {r3, pc}
_020330E8:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_020330EC: .word sub_020330F0
	thumb_func_end sub_020330C8

	thumb_func_start sub_020330F0
sub_020330F0: ; 0x020330F0
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _020330FE
	bl sub_02032858
	pop {r3, pc}
_020330FE:
	mov r0, #1
	bl sub_02032844
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_020330F0

	thumb_func_start sub_02033108
sub_02033108: ; 0x02033108
	push {r3, lr}
	mov r0, #3
	bl sub_02032844
	ldr r0, _02033128 ; =sub_0203312C
	bl WM_Reset
	cmp r0, #2
	beq _02033122
	bl sub_02032858
	mov r0, #0
	pop {r3, pc}
_02033122:
	mov r0, #1
	pop {r3, pc}
	nop
_02033128: .word sub_0203312C
	thumb_func_end sub_02033108

	thumb_func_start sub_0203312C
sub_0203312C: ; 0x0203312C
	push {r4, lr}
	add r4, r0, #0
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _02033144
	mov r0, #9
	bl sub_02032844
	ldrh r0, [r4, #2]
	bl sub_02032858
	pop {r4, pc}
_02033144:
	mov r0, #1
	bl sub_02032844
	pop {r4, pc}
	thumb_func_end sub_0203312C
