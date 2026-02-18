; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffec    addi r15, r15, -20
bb.main.start:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffff4    sw r13, [r15 + -12]
  0000000c: 31d00001    movi r13, 1
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00000    movi r13, 0
  00000018: 48dffffc    sw r13, [r15 + -4]
  0000001c: 70000000    j bb.main.bb1
bb.main.bb1:
  00000020: 405ffffc    lw r5, [r15 + -4]
  00000024: 1ad50000    mov r13, r5
  00000028: 510d0008    cmpi r13, 8
  0000002c: 60200006    bcc.lt, bb.main.bb2
  00000030: 70000000    j bb.main.bb3
bb.main.bb3:
  00000034: 406ffff4    lw r6, [r15 + -12]
  00000038: 1ad60000    mov r13, r6
  0000003c: 510d0015    cmpi r13, 21
  00000040: 60000012    bcc.eq, bb.main.bb4
  00000044: 70000014    j bb.main.bb5
bb.main.bb2:
  00000048: 407ffff4    lw r7, [r15 + -12]
  0000004c: 408ffff8    lw r8, [r15 + -8]
  00000050: 1ad70000    mov r13, r7
  00000054: 1ae80000    mov r14, r8
  00000058: 109de000    add r9, r13, r14
  0000005c: 40affff8    lw r10, [r15 + -8]
  00000060: 1ada0000    mov r13, r10
  00000064: 48dffff4    sw r13, [r15 + -12]
  00000068: 1ad90000    mov r13, r9
  0000006c: 48dffff8    sw r13, [r15 + -8]
  00000070: 40bffffc    lw r11, [r15 + -4]
  00000074: 1adb0000    mov r13, r11
  00000078: 31e00001    movi r14, 1
  0000007c: 10cde000    add r12, r13, r14
  00000080: 1adc0000    mov r13, r12
  00000084: 48dffffc    sw r13, [r15 + -4]
  00000088: 70ffffe5    j bb.main.bb1
bb.main.bb4:
  0000008c: 31d00000    movi r13, 0
  00000090: 48dffff0    sw r13, [r15 + -16]
  00000094: 70000003    j bb.main.bb6
bb.main.bb5:
  00000098: 31d0000a    movi r13, 10
  0000009c: 48dffff0    sw r13, [r15 + -16]
  000000a0: 70000000    j bb.main.bb6
bb.main.bb6:
  000000a4: 40dffff0    lw r13, [r15 + -16]
  000000a8: 48dfffec    sw r13, [r15 + -20]
  000000ac: 40dfffec    lw r13, [r15 + -20]
  000000b0: 1a1d0000    mov r1, r13
  000000b4: 20ff0014    addi r15, r15, 20
  000000b8: 72000000    ret
