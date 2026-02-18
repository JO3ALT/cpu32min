; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00006    movi r13, 6
  00000010: 1a1d0000    mov r1, r13
  00000014: 31d00007    movi r13, 7
  00000018: 1a2d0000    mov r2, r13
  0000001c: 71000013    call fn.mul_add
  00000020: 1a510000    mov r5, r1
  00000024: 1ad50000    mov r13, r5
  00000028: 48dffff8    sw r13, [r15 + -8]
  0000002c: 406ffff8    lw r6, [r15 + -8]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d002a    cmpi r13, 42
  00000038: 60000001    bcc.eq, bb.main.%6
  0000003c: 70000003    j bb.main.%7
bb.main.%6:
  00000040: 31d00000    movi r13, 0
  00000044: 48dffffc    sw r13, [r15 + -4]
  00000048: 70000003    j bb.main.%8
bb.main.%7:
  0000004c: 31d0000b    movi r13, 11
  00000050: 48dffffc    sw r13, [r15 + -4]
  00000054: 70000000    j bb.main.%8
bb.main.%8:
  00000058: 407ffffc    lw r7, [r15 + -4]
  0000005c: 1ad70000    mov r13, r7
  00000060: 1a1d0000    mov r1, r13
  00000064: 20ff0008    addi r15, r15, 8
  00000068: 72000000    ret
fn.mul_add:
  0000006c: 20fffff0    addi r15, r15, -16
bb.mul_add.%2:
  00000070: 1ad10000    mov r13, r1
  00000074: 48dffffc    sw r13, [r15 + -4]
  00000078: 1ad20000    mov r13, r2
  0000007c: 48dffff8    sw r13, [r15 + -8]
  00000080: 31d00000    movi r13, 0
  00000084: 48dffff4    sw r13, [r15 + -12]
  00000088: 31d00000    movi r13, 0
  0000008c: 48dffff0    sw r13, [r15 + -16]
  00000090: 70000000    j bb.mul_add.%7
bb.mul_add.%7:
  00000094: 405ffff0    lw r5, [r15 + -16]
  00000098: 406ffff8    lw r6, [r15 + -8]
  0000009c: 1ad50000    mov r13, r5
  000000a0: 1ae60000    mov r14, r6
  000000a4: 500de000    cmp r13, r14
  000000a8: 60200001    bcc.lt, bb.mul_add.%11
  000000ac: 7000000e    j bb.mul_add.%17
bb.mul_add.%11:
  000000b0: 407ffff4    lw r7, [r15 + -12]
  000000b4: 408ffffc    lw r8, [r15 + -4]
  000000b8: 1ad70000    mov r13, r7
  000000bc: 1ae80000    mov r14, r8
  000000c0: 109de000    add r9, r13, r14
  000000c4: 1ad90000    mov r13, r9
  000000c8: 48dffff4    sw r13, [r15 + -12]
  000000cc: 40affff0    lw r10, [r15 + -16]
  000000d0: 1ada0000    mov r13, r10
  000000d4: 31e00001    movi r14, 1
  000000d8: 10bde000    add r11, r13, r14
  000000dc: 1adb0000    mov r13, r11
  000000e0: 48dffff0    sw r13, [r15 + -16]
  000000e4: 70ffffeb    j bb.mul_add.%7
bb.mul_add.%17:
  000000e8: 40cffff4    lw r12, [r15 + -12]
  000000ec: 1adc0000    mov r13, r12
  000000f0: 1a1d0000    mov r1, r13
  000000f4: 20ff0010    addi r15, r15, 16
  000000f8: 72000000    ret
