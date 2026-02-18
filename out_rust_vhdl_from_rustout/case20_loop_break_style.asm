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
  00000020: 510d000a    cmpi r13, 10
  00000024: 60200006    bcc.lt, bb.main.bb2
  00000028: 70000000    j bb.main.bb5
bb.main.bb5:
  0000002c: 406ffffc    lw r6, [r15 + -4]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d0015    cmpi r13, 21
  00000038: 60000006    bcc.eq, bb.main.bb6
  0000003c: 70000008    j bb.main.bb7
bb.main.bb2:
  00000040: 407ffff8    lw r7, [r15 + -8]
  00000044: 1ad70000    mov r13, r7
  00000048: 510d0007    cmpi r13, 7
  0000004c: 6000000c    bcc.eq, bb.main.bb3
  00000050: 7000000e    j bb.main.bb4
bb.main.bb6:
  00000054: 31d00000    movi r13, 0
  00000058: 48dffff4    sw r13, [r15 + -12]
  0000005c: 70000003    j bb.main.bb8
bb.main.bb7:
  00000060: 31d00014    movi r13, 20
  00000064: 48dffff4    sw r13, [r15 + -12]
  00000068: 70000000    j bb.main.bb8
bb.main.bb8:
  0000006c: 408ffff4    lw r8, [r15 + -12]
  00000070: 1ad80000    mov r13, r8
  00000074: 1a1d0000    mov r1, r13
  00000078: 20ff0010    addi r15, r15, 16
  0000007c: 72000000    ret
bb.main.bb3:
  00000080: 31d0000a    movi r13, 10
  00000084: 48dffff8    sw r13, [r15 + -8]
  00000088: 70ffffe3    j bb.main.bb1
bb.main.bb4:
  0000008c: 409ffff8    lw r9, [r15 + -8]
  00000090: 40affffc    lw r10, [r15 + -4]
  00000094: 1ada0000    mov r13, r10
  00000098: 1ae90000    mov r14, r9
  0000009c: 10bde000    add r11, r13, r14
  000000a0: 1adb0000    mov r13, r11
  000000a4: 48dffffc    sw r13, [r15 + -4]
  000000a8: 40cffff8    lw r12, [r15 + -8]
  000000ac: 1adc0000    mov r13, r12
  000000b0: 31e00001    movi r14, 1
  000000b4: 10dde000    add r13, r13, r14
  000000b8: 48dffff0    sw r13, [r15 + -16]
  000000bc: 40dffff0    lw r13, [r15 + -16]
  000000c0: 48dffff8    sw r13, [r15 + -8]
  000000c4: 70ffffd4    j bb.main.bb1
