	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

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
