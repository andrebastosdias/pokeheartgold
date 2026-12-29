	.include "macros.inc"
	.include "unk_02034B0C.inc"
	.include "global.inc"

	.text

	thumb_func_start sub_0203511C
sub_0203511C: ; 0x0203511C
	push {r4, lr}
	bl sub_02037474
	cmp r0, #0
	bne _0203512A
	mov r0, #0
	pop {r4, pc}
_0203512A:
	ldr r1, _02035148 ; =_021D4134
	mov r0, #0
	ldr r4, [r1, #8]
	ldr r1, _0203514C ; =0x00000D44
	add r3, r0, #0
_02035134:
	ldrh r2, [r4, r1]
	cmp r2, #0
	beq _0203513C
	add r0, r0, #1
_0203513C:
	add r3, r3, #1
	add r4, r4, #2
	cmp r3, #0x10
	blt _02035134
	pop {r4, pc}
	nop
_02035148: .word _021D4134
_0203514C: .word 0x00000D44
	thumb_func_end sub_0203511C

	thumb_func_start sub_02035150
sub_02035150: ; 0x02035150
	push {r3, r4, r5, lr}
	ldr r1, _0203517C ; =_021D4134
	mov r4, #0
	ldr r5, [r1, #8]
	ldr r1, _02035180 ; =0x00000D44
	add r3, r4, #0
_0203515C:
	ldrh r2, [r5, r1]
	cmp r2, #0
	beq _0203516C
	cmp r4, r0
	bne _0203516A
	add r0, r3, #0
	pop {r3, r4, r5, pc}
_0203516A:
	add r4, r4, #1
_0203516C:
	add r3, r3, #1
	add r5, r5, #2
	cmp r3, #0x10
	blt _0203515C
	bl GF_AssertFail
	mov r0, #0
	pop {r3, r4, r5, pc}
	.balign 4, 0
_0203517C: .word _021D4134
_02035180: .word 0x00000D44
	thumb_func_end sub_02035150

	thumb_func_start sub_02035184
sub_02035184: ; 0x02035184
	ldr r0, _02035190 ; =_021D4134
	ldr r1, [r0, #8]
	ldr r0, _02035194 ; =0x00000D74
	ldrb r0, [r1, r0]
	bx lr
	nop
_02035190: .word _021D4134
_02035194: .word 0x00000D74
	thumb_func_end sub_02035184

	thumb_func_start sub_02035198
sub_02035198: ; 0x02035198
	ldr r0, _020351A4 ; =_021D4134
	mov r2, #0
	ldr r1, [r0, #8]
	ldr r0, _020351A8 ; =0x00000D74
	strb r2, [r1, r0]
	bx lr
	.balign 4, 0
_020351A4: .word _021D4134
_020351A8: .word 0x00000D74
	thumb_func_end sub_02035198

	thumb_func_start sub_020351AC
sub_020351AC: ; 0x020351AC
	ldr r1, _020351D4 ; =_021D4134
	ldr r3, [r1, #8]
	lsl r1, r0, #1
	add r2, r3, r1
	ldr r1, _020351D8 ; =0x00000D44
	ldrh r1, [r2, r1]
	cmp r1, #0
	beq _020351D0
	mov r1, #0xc0
	add r2, r0, #0
	mul r2, r1
	add r0, r3, r2
	add r1, #0xaa
	ldrb r0, [r0, r1]
	cmp r0, #0
	bne _020351D2
	mov r0, #1
	bx lr
_020351D0:
	mov r0, #0
_020351D2:
	bx lr
	.balign 4, 0
_020351D4: .word _021D4134
_020351D8: .word 0x00000D44
	thumb_func_end sub_020351AC

	thumb_func_start sub_020351DC
sub_020351DC: ; 0x020351DC
	push {r4, r5, r6, lr}
	add r4, r1, #0
	ldr r1, _02035210 ; =_021D4134
	mov r5, #0
	ldr r6, [r1, #8]
	ldr r1, _02035214 ; =0x00000D44
	add r3, r5, #0
_020351EA:
	ldrh r2, [r6, r1]
	cmp r2, #0
	beq _02035204
	cmp r0, r5
	bne _02035202
	add r0, r3, #0
	bl sub_02035798
	add r1, r4, #0
	bl PlayerProfile_Copy
	pop {r4, r5, r6, pc}
_02035202:
	add r5, r5, #1
_02035204:
	add r3, r3, #1
	add r6, r6, #2
	cmp r3, #0x10
	blt _020351EA
	pop {r4, r5, r6, pc}
	nop
_02035210: .word _021D4134
_02035214: .word 0x00000D44
	thumb_func_end sub_020351DC
