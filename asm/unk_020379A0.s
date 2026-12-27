	.include "macros.inc"
	.include "unk_020379A0.inc"
	.include "global.inc"

	.bss

_021D414C:
	.space 0x4

	.text

	thumb_func_start sub_02037B6C
sub_02037B6C: ; 0x02037B6C
	push {r3, r4}
	lsl r4, r0, #1
	ldr r0, _02037B84 ; =_021D414C
	ldrb r3, [r2]
	ldr r1, [r0]
	strb r3, [r1, r4]
	ldr r0, [r0]
	ldrb r1, [r2, #1]
	add r0, r0, r4
	strb r1, [r0, #1]
	pop {r3, r4}
	bx lr
	.balign 4, 0
_02037B84: .word _021D414C
	thumb_func_end sub_02037B6C

	thumb_func_start sub_02037B88
sub_02037B88: ; 0x02037B88
	mov r0, #2
	bx lr
	thumb_func_end sub_02037B88

	thumb_func_start sub_02037B8C
sub_02037B8C: ; 0x02037B8C
	push {r3, lr}
	add r2, sp, #0
	strb r0, [r2]
	strb r1, [r2, #1]
	mov r0, #0x13
	add r1, sp, #0
	bl sub_020376E0
	pop {r3, pc}
	.balign 4, 0
	thumb_func_end sub_02037B8C

	thumb_func_start sub_02037BA0
sub_02037BA0: ; 0x02037BA0
	ldr r2, _02037BC4 ; =_021D414C
	ldr r3, [r2]
	cmp r3, #0
	bne _02037BAE
	mov r0, #0
	mvn r0, r0
	bx lr
_02037BAE:
	lsl r2, r0, #1
	ldrb r0, [r3, r2]
	cmp r1, r0
	bne _02037BBC
	add r0, r3, r2
	ldrb r0, [r0, #1]
	bx lr
_02037BBC:
	mov r0, #0
	mvn r0, r0
	bx lr
	nop
_02037BC4: .word _021D414C
	thumb_func_end sub_02037BA0

	thumb_func_start sub_02037BC8
sub_02037BC8: ; 0x02037BC8
	push {r3, r4, r5, r6, r7, lr}
	mov r4, #0
	ldr r6, _02037BE8 ; =_021D414C
	add r5, r4, #0
	add r7, r4, #0
_02037BD2:
	ldr r0, [r6]
	add r1, r7, #0
	add r0, r0, r5
	mov r2, #2
	bl MI_CpuFill8
	add r4, r4, #1
	add r5, r5, #2
	cmp r4, #8
	blt _02037BD2
	pop {r3, r4, r5, r6, r7, pc}
	.balign 4, 0
_02037BE8: .word _021D414C
	thumb_func_end sub_02037BC8

	thumb_func_start sub_02037BEC
sub_02037BEC: ; 0x02037BEC
	push {r3, r4}
	mov r4, #0
	mov r0, #0x96
	ldr r1, _02037C08 ; =_021D414C
	add r3, r4, #0
	lsl r0, r0, #2
_02037BF8:
	ldr r2, [r1]
	add r2, r2, r4
	add r4, r4, #1
	strb r3, [r2, r0]
	cmp r4, #8
	blt _02037BF8
	pop {r3, r4}
	bx lr
	.balign 4, 0
_02037C08: .word _021D414C
	thumb_func_end sub_02037BEC

	thumb_func_start sub_02037C0C
sub_02037C0C: ; 0x02037C0C
	push {r4, lr}
	ldr r2, _02037C40 ; =_021D414C
	ldr r3, [r2]
	cmp r3, #0
	beq _02037C3A
	add r4, r0, #0
	mov r2, #0x48
	mul r4, r2
	add r3, #0x18
	add r0, r1, #0
	add r1, r3, r4
	mov r2, #0x46
	bl MI_CpuCopy8
	ldr r1, _02037C40 ; =_021D414C
	mov r0, #0x14
	ldr r1, [r1]
	add r1, #0x18
	add r1, r1, r4
	bl sub_020376E0
	mov r0, #1
	pop {r4, pc}
_02037C3A:
	mov r0, #0
	pop {r4, pc}
	nop
_02037C40: .word _021D414C
	thumb_func_end sub_02037C0C

	thumb_func_start sub_02037C44
sub_02037C44: ; 0x02037C44
	ldr r1, _02037C64 ; =_021D414C
	ldr r3, [r1]
	mov r1, #0x96
	add r2, r3, r0
	lsl r1, r1, #2
	ldrb r1, [r2, r1]
	cmp r1, #0
	beq _02037C5E
	mov r1, #0x48
	add r3, #0x18
	mul r1, r0
	add r0, r3, r1
	bx lr
_02037C5E:
	mov r0, #0
	bx lr
	nop
_02037C64: .word _021D414C
	thumb_func_end sub_02037C44

	thumb_func_start sub_02037C68
sub_02037C68: ; 0x02037C68
	push {r3, r4, r5, lr}
	ldr r3, _02037C90 ; =_021D414C
	add r1, r0, #0
	ldr r0, [r3]
	mov r5, #1
	add r4, r0, r1
	mov r0, #0x96
	lsl r0, r0, #2
	strb r5, [r4, r0]
	ldr r3, [r3]
	add r0, r2, #0
	mov r2, #0x48
	add r3, #0x18
	mul r2, r1
	add r1, r3, r2
	mov r2, #0x46
	bl MI_CpuCopy8
	pop {r3, r4, r5, pc}
	nop
_02037C90: .word _021D414C
	thumb_func_end sub_02037C68
