	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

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
