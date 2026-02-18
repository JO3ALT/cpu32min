; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff0    addi r15, r15, -16
bb.main.start:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffff8    sw r13, [r15 + -8]
  0000000c: 31d00000    movi r13, 0
  00000010: 48dffffc    sw r13, [r15 + -4]
  00000014: 70000000    j bb.main.bb1
bb.main.bb1:
  00000018: 405ffff8    lw r5, [r15 + -8]
  0000001c: 1ad50000    mov r13, r5
  00000020: 510d0010    cmpi r13, 16
  00000024: 60200006    bcc.lt, bb.main.bb2
  00000028: 70000000    j bb.main.bb3
bb.main.bb3:
  0000002c: 406ffffc    lw r6, [r15 + -4]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d0018    cmpi r13, 24
  00000038: 60000012    bcc.eq, bb.main.bb4
  0000003c: 70000014    j bb.main.bb5
bb.main.bb2:
  00000040: 407ffff8    lw r7, [r15 + -8]
  00000044: 1ad70000    mov r13, r7
  00000048: 31e00003    movi r14, 3
  0000004c: 128de000    and r8, r13, r14
  00000050: 409ffffc    lw r9, [r15 + -4]
  00000054: 1ad90000    mov r13, r9
  00000058: 1ae80000    mov r14, r8
  0000005c: 10ade000    add r10, r13, r14
  00000060: 1ada0000    mov r13, r10
  00000064: 48dffffc    sw r13, [r15 + -4]
  00000068: 40bffff8    lw r11, [r15 + -8]
  0000006c: 1adb0000    mov r13, r11
  00000070: 31e00001    movi r14, 1
  00000074: 10cde000    add r12, r13, r14
  00000078: 1adc0000    mov r13, r12
  0000007c: 48dffff8    sw r13, [r15 + -8]
  00000080: 70ffffe5    j bb.main.bb1
bb.main.bb4:
  00000084: 31d00000    movi r13, 0
  00000088: 48dffff4    sw r13, [r15 + -12]
  0000008c: 70000003    j bb.main.bb6
bb.main.bb5:
  00000090: 31d0000f    movi r13, 15
  00000094: 48dffff4    sw r13, [r15 + -12]
  00000098: 70000000    j bb.main.bb6
bb.main.bb6:
  0000009c: 40dffff4    lw r13, [r15 + -12]
  000000a0: 48dffff0    sw r13, [r15 + -16]
  000000a4: 40dffff0    lw r13, [r15 + -16]
  000000a8: 1a1d0000    mov r1, r13
  000000ac: 20ff0010    addi r15, r15, 16
  000000b0: 72000000    ret
