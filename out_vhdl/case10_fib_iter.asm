; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffdc    addi r15, r15, -36
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00008    movi r13, 8
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00000    movi r13, 0
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 31d00001    movi r13, 1
  00000020: 48dffff0    sw r13, [r15 + -16]
  00000024: 31d00000    movi r13, 0
  00000028: 48dfffec    sw r13, [r15 + -20]
  0000002c: 70000000    j bb.main.%7
bb.main.%7:
  00000030: 405fffec    lw r5, [r15 + -20]
  00000034: 406ffff8    lw r6, [r15 + -8]
  00000038: 1ad50000    mov r13, r5
  0000003c: 1ae60000    mov r14, r6
  00000040: 500de000    cmp r13, r14
  00000044: 60200001    bcc.lt, bb.main.%11
  00000048: 70000015    j bb.main.%19
bb.main.%11:
  0000004c: 407ffff4    lw r7, [r15 + -12]
  00000050: 408ffff0    lw r8, [r15 + -16]
  00000054: 1ad70000    mov r13, r7
  00000058: 1ae80000    mov r14, r8
  0000005c: 109de000    add r9, r13, r14
  00000060: 1ad90000    mov r13, r9
  00000064: 48dfffe8    sw r13, [r15 + -24]
  00000068: 40affff0    lw r10, [r15 + -16]
  0000006c: 1ada0000    mov r13, r10
  00000070: 48dffff4    sw r13, [r15 + -12]
  00000074: 40bfffe8    lw r11, [r15 + -24]
  00000078: 1adb0000    mov r13, r11
  0000007c: 48dffff0    sw r13, [r15 + -16]
  00000080: 40cfffec    lw r12, [r15 + -20]
  00000084: 1adc0000    mov r13, r12
  00000088: 31e00001    movi r14, 1
  0000008c: 10dde000    add r13, r13, r14
  00000090: 48dfffe4    sw r13, [r15 + -28]
  00000094: 40dfffe4    lw r13, [r15 + -28]
  00000098: 48dfffec    sw r13, [r15 + -20]
  0000009c: 70ffffe4    j bb.main.%7
bb.main.%19:
  000000a0: 40dffff4    lw r13, [r15 + -12]
  000000a4: 48dfffe0    sw r13, [r15 + -32]
  000000a8: 40dfffe0    lw r13, [r15 + -32]
  000000ac: 510d0015    cmpi r13, 21
  000000b0: 60000001    bcc.eq, bb.main.%22
  000000b4: 70000003    j bb.main.%23
bb.main.%22:
  000000b8: 31d00000    movi r13, 0
  000000bc: 48dffffc    sw r13, [r15 + -4]
  000000c0: 70000003    j bb.main.%24
bb.main.%23:
  000000c4: 31d0000a    movi r13, 10
  000000c8: 48dffffc    sw r13, [r15 + -4]
  000000cc: 70000000    j bb.main.%24
bb.main.%24:
  000000d0: 40dffffc    lw r13, [r15 + -4]
  000000d4: 48dfffdc    sw r13, [r15 + -36]
  000000d8: 40dfffdc    lw r13, [r15 + -36]
  000000dc: 1a1d0000    mov r1, r13
  000000e0: 20ff0024    addi r15, r15, 36
  000000e4: 72000000    ret
