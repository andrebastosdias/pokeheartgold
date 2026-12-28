	.include "macros.inc"
	.include "overlay_08.inc"
	.include "global.inc"

	.text

	thumb_func_start ov08_0221C930
ov08_0221C930: ; 0x0221C930
	push {r3, lr}
	mov r1, #2
	bl ov08_0221D840
	mov r0, #3
	pop {r3, pc}
	thumb_func_end ov08_0221C930

	thumb_func_start ov08_0221C93C
ov08_0221C93C: ; 0x0221C93C
	push {r3, lr}
	mov r1, #3
	bl ov08_0221D840
	mov r0, #4
	pop {r3, pc}
	thumb_func_end ov08_0221C93C

	thumb_func_start ov08_0221C948
ov08_0221C948: ; 0x0221C948
	push {r3, lr}
	mov r1, #4
	bl ov08_0221D840
	mov r0, #5
	pop {r3, pc}
	thumb_func_end ov08_0221C948

	thumb_func_start ov08_0221C954
ov08_0221C954: ; 0x0221C954
	push {r3, lr}
	ldr r1, _0221C974 ; =0x00002077
	ldrb r1, [r0, r1]
	lsl r1, r1, #0x1c
	lsr r1, r1, #0x1c
	bne _0221C968
	mov r1, #6
	bl ov08_0221D840
	b _0221C96E
_0221C968:
	mov r1, #8
	bl ov08_0221D840
_0221C96E:
	mov r0, #0x13
	pop {r3, pc}
	nop
_0221C974: .word 0x00002077
	thumb_func_end ov08_0221C954

	thumb_func_start ov08_0221C978
ov08_0221C978: ; 0x0221C978
	push {r4, lr}
	add r4, r0, #0
	bl ov08_022213C8
	ldr r0, _0221C9A0 ; =0x00002077
	ldrb r0, [r4, r0]
	lsl r0, r0, #0x1c
	lsr r0, r0, #0x1c
	bne _0221C994
	add r0, r4, #0
	mov r1, #7
	bl ov08_0221D840
	b _0221C99C
_0221C994:
	add r0, r4, #0
	mov r1, #9
	bl ov08_0221D840
_0221C99C:
	mov r0, #0x14
	pop {r4, pc}
	.balign 4, 0
_0221C9A0: .word 0x00002077
	thumb_func_end ov08_0221C978

	thumb_func_start ov08_0221C9A4
ov08_0221C9A4: ; 0x0221C9A4
	push {r4, lr}
	add r4, r0, #0
	mov r1, #5
	bl ov08_0221D840
	ldr r2, [r4]
	mov r1, #0x25
	ldrh r0, [r2, #0x22]
	ldr r2, [r2, #0xc]
	bl GetItemAttr
	cmp r0, #0
	beq _0221C9C2
	mov r0, #0x18
	pop {r4, pc}
_0221C9C2:
	mov r0, #0x15
	pop {r4, pc}
	.balign 4, 0
	thumb_func_end ov08_0221C9A4

	thumb_func_start ov08_0221C9C8
ov08_0221C9C8: ; 0x0221C9C8
	push {r4, lr}
	ldr r1, _0221CA04 ; =0x0000207A
	add r4, r0, #0
	ldrb r1, [r4, r1]
	bl ov08_02220C5C
	ldr r1, _0221CA04 ; =0x0000207A
	add r0, r4, #0
	ldrb r1, [r4, r1]
	bl ov08_0221DD70
	ldr r1, _0221CA04 ; =0x0000207A
	add r0, r4, #0
	ldrb r1, [r4, r1]
	bl ov08_022221CC
	ldr r1, _0221CA04 ; =0x0000207A
	add r0, r4, #0
	ldrb r1, [r4, r1]
	bl ov08_0221D6CC
	ldr r0, _0221CA04 ; =0x0000207A
	ldrb r0, [r4, r0]
	cmp r0, #2
	bne _0221C9FE
	mov r0, #3
	pop {r4, pc}
_0221C9FE:
	mov r0, #4
	pop {r4, pc}
	nop
_0221CA04: .word 0x0000207A
	thumb_func_end ov08_0221C9C8
