	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02032B30
sub_02032B30: ; 0x02032B30
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _02032B42
	bl sub_02032858
	bl sub_02033830
	pop {r3, pc}
_02032B42:
	bl sub_02032B50
	cmp r0, #0
	bne _02032B4E
	bl sub_02033830
_02032B4E:
	pop {r3, pc}
	thumb_func_end sub_02032B30

	thumb_func_start sub_02032B50
sub_02032B50: ; 0x02032B50
	push {r3, lr}
	ldr r0, _02032B68 ; =sub_02032B6C
	bl WM_EndParent
	cmp r0, #2
	beq _02032B64
	bl sub_02032858
	mov r0, #0
	pop {r3, pc}
_02032B64:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_02032B68: .word sub_02032B6C
	thumb_func_end sub_02032B50

	thumb_func_start sub_02032B6C
sub_02032B6C: ; 0x02032B6C
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _02032B7A
	bl sub_02032858
	pop {r3, pc}
_02032B7A:
	mov r0, #1
	bl sub_02032844
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02032B6C
