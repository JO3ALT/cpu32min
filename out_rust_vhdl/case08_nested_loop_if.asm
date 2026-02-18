; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffe4    addi r15, r15, -28
bb.main.start:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffff8    sw r13, [r15 + -8]
  0000000c: 31d00000    movi r13, 0
  00000010: 48dffffc    sw r13, [r15 + -4]
  00000014: 70000000    j bb.main.bb1
bb.main.bb1:
  00000018: 405ffff8    lw r5, [r15 + -8]
  0000001c: 1ad50000    mov r13, r5
  00000020: 510d0008    cmpi r13, 8
  00000024: 60200006    bcc.lt, bb.main.bb2
  00000028: 70000000    j bb.main.bb6
bb.main.bb6:
  0000002c: 406ffffc    lw r6, [r15 + -4]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d0008    cmpi r13, 8
  00000038: 60000009    bcc.eq, bb.main.bb7
  0000003c: 7000000b    j bb.main.bb8
bb.main.bb2:
  00000040: 407ffff8    lw r7, [r15 + -8]
  00000044: 1ad70000    mov r13, r7
  00000048: 31e00001    movi r14, 1
  0000004c: 128de000    and r8, r13, r14
  00000050: 1ad80000    mov r13, r8
  00000054: 510d0000    cmpi r13, 0
  00000058: 6000000c    bcc.eq, bb.main.bb3
  0000005c: 70000013    j bb.main.bb4
bb.main.bb7:
  00000060: 31d00000    movi r13, 0
  00000064: 48dffff4    sw r13, [r15 + -12]
  00000068: 70000003    j bb.main.bb9
bb.main.bb8:
  0000006c: 31d00008    movi r13, 8
  00000070: 48dffff4    sw r13, [r15 + -12]
  00000074: 70000000    j bb.main.bb9
bb.main.bb9:
  00000078: 409ffff4    lw r9, [r15 + -12]
  0000007c: 1ad90000    mov r13, r9
  00000080: 1a1d0000    mov r1, r13
  00000084: 20ff001c    addi r15, r15, 28
  00000088: 72000000    ret
bb.main.bb3:
  0000008c: 40affff8    lw r10, [r15 + -8]
  00000090: 40bffffc    lw r11, [r15 + -4]
  00000094: 1adb0000    mov r13, r11
  00000098: 1aea0000    mov r14, r10
  0000009c: 10cde000    add r12, r13, r14
  000000a0: 1adc0000    mov r13, r12
  000000a4: 48dffffc    sw r13, [r15 + -4]
  000000a8: 70000009    j bb.main.bb5
bb.main.bb4:
  000000ac: 40dffffc    lw r13, [r15 + -4]
  000000b0: 48dffff0    sw r13, [r15 + -16]
  000000b4: 40dffff0    lw r13, [r15 + -16]
  000000b8: 31e00001    movi r14, 1
  000000bc: 11dde000    sub r13, r13, r14
  000000c0: 48dfffec    sw r13, [r15 + -20]
  000000c4: 40dfffec    lw r13, [r15 + -20]
  000000c8: 48dffffc    sw r13, [r15 + -4]
  000000cc: 70000000    j bb.main.bb5
bb.main.bb5:
  000000d0: 40dffff8    lw r13, [r15 + -8]
  000000d4: 48dfffe8    sw r13, [r15 + -24]
  000000d8: 40dfffe8    lw r13, [r15 + -24]
  000000dc: 31e00001    movi r14, 1
  000000e0: 10dde000    add r13, r13, r14
  000000e4: 48dfffe4    sw r13, [r15 + -28]
  000000e8: 40dfffe4    lw r13, [r15 + -28]
  000000ec: 48dffff8    sw r13, [r15 + -8]
  000000f0: 70ffffc9    j bb.main.bb1
