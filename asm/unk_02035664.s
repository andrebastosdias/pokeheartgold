	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_02035664
sub_02035664: ; 0x02035664
	push {r3, lr}
	ldr r0, _02035678 ; =_021D4134
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02035674
	bl sub_02033920
	pop {r3, pc}
_02035674:
	mov r0, #1
	pop {r3, pc}
	.balign 4, 0
_02035678: .word _021D4134
	thumb_func_end sub_02035664

	thumb_func_start sub_0203567C
sub_0203567C: ; 0x0203567C
	push {r3, lr}
	ldr r0, _02035694 ; =_021D4134
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02035690
	bl sub_02033250
	ldr r1, _02035698 ; =0x0000FFFE
	and r0, r1
	pop {r3, pc}
_02035690:
	mov r0, #0
	pop {r3, pc}
	.balign 4, 0
_02035694: .word _021D4134
_02035698: .word 0x0000FFFE
	thumb_func_end sub_0203567C

	thumb_func_start sub_0203569C
sub_0203569C: ; 0x0203569C
	ldr r0, _020356B8 ; =_021D4134
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _020356B2
	ldr r0, _020356BC ; =0x00000D95
	ldrb r0, [r1, r0]
	lsl r0, r0, #0x1f
	lsr r0, r0, #0x1f
	beq _020356B2
	mov r0, #1
	bx lr
_020356B2:
	mov r0, #0
	bx lr
	nop
_020356B8: .word _021D4134
_020356BC: .word 0x00000D95
	thumb_func_end sub_0203569C

	thumb_func_start sub_020356C0
sub_020356C0: ; 0x020356C0
	push {r3, r4}
	ldr r1, _020356E4 ; =_021D4134
	ldr r2, [r1, #8]
	cmp r2, #0
	beq _020356DE
	ldr r4, _020356E8 ; =0x00000D95
	lsl r0, r0, #0x18
	ldrb r1, [r2, r4]
	lsr r0, r0, #0x18
	mov r3, #4
	lsl r0, r0, #0x1f
	bic r1, r3
	lsr r0, r0, #0x1d
	orr r0, r1
	strb r0, [r2, r4]
_020356DE:
	pop {r3, r4}
	bx lr
	nop
_020356E4: .word _021D4134
_020356E8: .word 0x00000D95
	thumb_func_end sub_020356C0

	thumb_func_start sub_020356EC
sub_020356EC: ; 0x020356EC
	push {r4, r5}
	ldr r5, _02035718 ; =_021D4134
	ldr r2, [r5, #8]
	cmp r2, #0
	beq _02035712
	ldr r4, _0203571C ; =0x00000D95
	lsl r0, r0, #0x18
	ldrb r1, [r2, r4]
	lsr r0, r0, #0x18
	mov r3, #2
	lsl r0, r0, #0x1f
	bic r1, r3
	lsr r0, r0, #0x1e
	orr r0, r1
	strb r0, [r2, r4]
	ldr r2, _02035720 ; =0x0000FFFF
	ldr r1, [r5, #8]
	sub r0, r4, #7
	strh r2, [r1, r0]
_02035712:
	pop {r4, r5}
	bx lr
	nop
_02035718: .word _021D4134
_0203571C: .word 0x00000D95
_02035720: .word 0x0000FFFF
	thumb_func_end sub_020356EC

	thumb_func_start sub_02035724
sub_02035724: ; 0x02035724
	push {r3, r4, r5, lr}
	add r5, r0, #0
	bl WM_GetDispersionBeaconPeriod
	add r4, r0, #0
	cmp r5, #0x29
	blo _02035736
	bl GF_AssertFail
_02035736:
	cmp r5, #0xa
	bne _02035740
	lsl r0, r4, #0xe
	lsr r0, r0, #0x10
	pop {r3, r4, r5, pc}
_02035740:
	cmp r5, #9
	beq _02035748
	cmp r5, #0xd
	bne _0203574E
_02035748:
	lsl r0, r4, #0xe
	lsr r0, r0, #0x10
	pop {r3, r4, r5, pc}
_0203574E:
	add r0, r4, #0
	pop {r3, r4, r5, pc}
	.balign 4, 0
	thumb_func_end sub_02035724

	thumb_func_start sub_02035754
sub_02035754: ; 0x02035754
	ldr r1, _0203577C ; =_021D4134
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _02035776
	lsl r1, r0, #1
	add r2, r3, r1
	ldr r1, _02035780 ; =0x00000D44
	ldrh r1, [r2, r1]
	cmp r1, #0
	beq _02035776
	mov r1, #0x45
	lsl r1, r1, #2
	add r2, r3, r1
	mov r1, #0xc0
	mul r1, r0
	add r0, r2, r1
	bx lr
_02035776:
	mov r0, #0
	bx lr
	nop
_0203577C: .word _021D4134
_02035780: .word 0x00000D44
	thumb_func_end sub_02035754

	thumb_func_start sub_02035784
sub_02035784: ; 0x02035784
	ldr r0, _02035790 ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02035794 ; =0x00000D78
	ldr r0, [r1, r0]
	bx lr
	nop
_02035790: .word _021D4134
_02035794: .word 0x00000D78
	thumb_func_end sub_02035784

	thumb_func_start sub_02035798
sub_02035798: ; 0x02035798
	ldr r1, _020357BC ; =_021D4134
	ldr r3, [r1, #8]
	lsl r1, r0, #1
	add r2, r3, r1
	ldr r1, _020357C0 ; =0x00000D44
	ldrh r1, [r2, r1]
	cmp r1, #0
	bne _020357AC
	mov r0, #0
	bx lr
_020357AC:
	mov r1, #0x59
	lsl r1, r1, #2
	add r2, r3, r1
	mov r1, #0xc0
	mul r1, r0
	add r0, r2, r1
	add r0, #0x10
	bx lr
	.balign 4, 0
_020357BC: .word _021D4134
_020357C0: .word 0x00000D44
	thumb_func_end sub_02035798

	thumb_func_start sub_020357C4
sub_020357C4: ; 0x020357C4
	push {r3, r4, r5, lr}
	add r5, r0, #0
	ldr r0, _020357F4 ; =_021D4134
	add r4, r1, #0
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _020357F0
	cmp r4, #8
	blt _020357DA
	bl GF_AssertFail
_020357DA:
	ldr r1, _020357F4 ; =_021D4134
	add r0, r5, #0
	ldr r2, [r1, #8]
	ldr r1, _020357F8 ; =0x00000D14
	add r3, r2, r1
	mov r2, #6
	add r1, r4, #0
	mul r1, r2
	add r1, r3, r1
	bl MI_CpuCopy8
_020357F0:
	pop {r3, r4, r5, pc}
	nop
_020357F4: .word _021D4134
_020357F8: .word 0x00000D14
	thumb_func_end sub_020357C4

	thumb_func_start sub_020357FC
sub_020357FC: ; 0x020357FC
	ldr r0, _02035814 ; =_021D4134
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _0203580E
	ldr r0, _02035818 ; =0x00000D95
	ldrb r0, [r1, r0]
	lsl r0, r0, #0x1b
	lsr r0, r0, #0x1f
	bx lr
_0203580E:
	mov r0, #0
	bx lr
	nop
_02035814: .word _021D4134
_02035818: .word 0x00000D95
	thumb_func_end sub_020357FC

	thumb_func_start sub_0203581C
sub_0203581C: ; 0x0203581C
	ldr r0, _02035830 ; =_021D4134
	ldr r3, [r0, #8]
	cmp r3, #0
	beq _0203582E
	ldr r1, _02035834 ; =0x00000D95
	mov r0, #0x10
	ldrb r2, [r3, r1]
	orr r0, r2
	strb r0, [r3, r1]
_0203582E:
	bx lr
	.balign 4, 0
_02035830: .word _021D4134
_02035834: .word 0x00000D95
	thumb_func_end sub_0203581C

	thumb_func_start sub_02035838
sub_02035838: ; 0x02035838
	ldr r1, _02035848 ; =_021D4134
	ldr r3, _0203584C ; =MI_CpuCopy8
	ldr r2, [r1, #8]
	ldr r1, _02035850 ; =0x00000D68
	add r1, r2, r1
	mov r2, #8
	bx r3
	nop
_02035848: .word _021D4134
_0203584C: .word MI_CpuCopy8
_02035850: .word 0x00000D68
	thumb_func_end sub_02035838

	thumb_func_start sub_02035854
sub_02035854: ; 0x02035854
	push {r4, lr}
	add r4, r0, #0
	bl LinkBattleRuleset_sizeof
	ldr r1, _02035870 ; =_021D4134
	add r2, r0, #0
	ldr r3, [r1, #8]
	ldr r1, _02035874 ; =0x00000D7C
	add r0, r4, #0
	ldr r1, [r3, r1]
	bl MI_CpuCopy8
	pop {r4, pc}
	nop
_02035870: .word _021D4134
_02035874: .word 0x00000D7C
	thumb_func_end sub_02035854

	thumb_func_start sub_02035878
sub_02035878: ; 0x02035878
	ldr r0, _02035884 ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02035888 ; =0x00000D7C
	ldr r0, [r1, r0]
	bx lr
	nop
_02035884: .word _021D4134
_02035888: .word 0x00000D7C
	thumb_func_end sub_02035878

	thumb_func_start sub_0203588C
sub_0203588C: ; 0x0203588C
	push {r4, lr}
	bl sub_020352D8
	ldr r3, _020358A8 ; =_021D4134
	ldr r2, _020358AC ; =0x00000D88
	ldr r4, [r3, #8]
	ldrh r3, [r3]
	ldr r0, [r4, r2]
	sub r2, #8
	ldr r2, [r4, r2]
	mov r1, #0x5c
	bl sub_020339B4
	pop {r4, pc}
	.balign 4, 0
_020358A8: .word _021D4134
_020358AC: .word 0x00000D88
	thumb_func_end sub_0203588C

	thumb_func_start sub_020358B0
sub_020358B0: ; 0x020358B0
	ldr r3, _020358B4 ; =sub_02033A44
	bx r3
	.balign 4, 0
_020358B4: .word sub_02033A44
	thumb_func_end sub_020358B0

	thumb_func_start sub_020358B8
sub_020358B8: ; 0x020358B8
	push {r3, lr}
	ldr r1, _020358CC ; =_021D4134
	mov r2, #0x54
	ldr r1, [r1, #8]
	bl MI_CpuCopy8
	bl sub_0203588C
	pop {r3, pc}
	nop
_020358CC: .word _021D4134
	thumb_func_end sub_020358B8

	thumb_func_start sub_020358D0
sub_020358D0: ; 0x020358D0
	ldr r1, _020358F8 ; =_021D4134
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _020358F4
	lsl r1, r0, #1
	add r2, r3, r1
	ldr r1, _020358FC ; =0x00000D44
	ldrh r1, [r2, r1]
	cmp r1, #0
	beq _020358F4
	mov r1, #0x59
	lsl r1, r1, #2
	add r2, r3, r1
	mov r1, #0xc0
	mul r1, r0
	add r0, r2, r1
	add r0, #8
	bx lr
_020358F4:
	mov r0, #0
	bx lr
	.balign 4, 0
_020358F8: .word _021D4134
_020358FC: .word 0x00000D44
	thumb_func_end sub_020358D0
