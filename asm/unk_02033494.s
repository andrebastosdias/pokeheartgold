	.include "macros.inc"
	.include "unk_02032844.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_020335B4
sub_020335B4: ; 0x020335B4
	mov r0, #0x4e
	lsl r0, r0, #6
	bx lr
	.balign 4, 0
	thumb_func_end sub_020335B4

	thumb_func_start sub_020335BC
sub_020335BC: ; 0x020335BC
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #8
	bne _020335D0
	mov r0, #9
	bl sub_02032844
	mov r0, #0x19
	bl sub_02032858
_020335D0:
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_020335BC

	thumb_func_start sub_020335D4
sub_020335D4: ; 0x020335D4
	push {r4, lr}
	add r4, r0, #0
	mov r0, #3
	bl sub_02032844
	cmp r4, #1
	bne _020335F2
	ldr r0, _02033618 ; =_021D4124
	ldr r1, _0203361C ; =sub_02033620
	ldr r0, [r0, #4]
	mov r2, #2
	add r0, #0x40
	bl WM_Initialize
	b _02033602
_020335F2:
	ldr r0, _02033618 ; =_021D4124
	ldr r1, _0203361C ; =sub_02033620
	ldr r0, [r0, #4]
	mov r2, #2
	add r0, #0x40
	mov r3, #0
	bl WM_InitializeForListening
_02033602:
	cmp r0, #2
	beq _02033614
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #0
	pop {r4, pc}
_02033614:
	mov r0, #1
	pop {r4, pc}
	.balign 4, 0
_02033618: .word _021D4124
_0203361C: .word sub_02033620
	thumb_func_end sub_020335D4

	thumb_func_start sub_02033620
sub_02033620: ; 0x02033620
	push {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0203363A
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #5
	bl sub_02039AD8
	pop {r3, pc}
_0203363A:
	ldr r0, _02033660 ; =sub_020335BC
	bl WM_SetIndCallback
	cmp r0, #0
	beq _02033656
	bl sub_02032858
	mov r0, #0xa
	bl sub_02032844
	mov r0, #5
	bl sub_02039AD8
	pop {r3, pc}
_02033656:
	mov r0, #1
	bl sub_02032844
	pop {r3, pc}
	nop
_02033660: .word sub_020335BC
	thumb_func_end sub_02033620
