	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02032E48
sub_02032E48: ; 0x02032E48
	push {r3, lr}
	ldr r0, _02032E60 ; =sub_02032E64
	bl WM_EndScan
	cmp r0, #2
	beq _02032E5C
	bl sub_02032858
	mov r0, #0
	pop {r3, pc}
_02032E5C:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_02032E60: .word sub_02032E64
	thumb_func_end sub_02032E48

	thumb_func_start sub_02032E64
sub_02032E64: ; 0x02032E64
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _02032E72
	bl sub_02032858
	pop {r3, pc}
_02032E72:
	mov r0, #1
	bl sub_02032844
	ldr r0, _02032E94 ; =_021D4124
	ldr r1, [r0, #4]
	ldr r0, _02032E98 ; =0x0000130E
	ldrh r0, [r1, r0]
	cmp r0, #0
	beq _02032E92
	bl sub_02032E9C
	cmp r0, #0
	bne _02032E92
	mov r0, #9
	bl sub_02032844
_02032E92:
	pop {r3, pc}
	.balign 4, 0
_02032E94: .word _021D4124
_02032E98: .word 0x0000130E
	thumb_func_end sub_02032E64
