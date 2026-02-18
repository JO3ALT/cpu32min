; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff4    addi r15, r15, -12
bb.main.start:
  00000004: 31d00001    movi r13, 1
  00000008: 48dffff8    sw r13, [r15 + -8]
  0000000c: 31d00000    movi r13, 0
  00000010: 48dffffc    sw r13, [r15 + -4]
  00000014: 70000000    j bb.main.bb1
bb.main.bb1:
  00000018: 405ffff8    lw r5, [r15 + -8]
  0000001c: 1ad50000    mov r13, r5
  00000020: 510d0005    cmpi r13, 5
  00000024: 60700006    bcc.le, bb.main.bb2
  00000028: 70000000    j bb.main.bb3
bb.main.bb3:
  0000002c: 406ffffc    lw r6, [r15 + -4]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d000f    cmpi r13, 15
  00000038: 6000000f    bcc.eq, bb.main.bb4
  0000003c: 70000011    j bb.main.bb5
bb.main.bb2:
  00000040: 407ffff8    lw r7, [r15 + -8]
  00000044: 408ffffc    lw r8, [r15 + -4]
  00000048: 1ad80000    mov r13, r8
  0000004c: 1ae70000    mov r14, r7
  00000050: 109de000    add r9, r13, r14
  00000054: 1ad90000    mov r13, r9
  00000058: 48dffffc    sw r13, [r15 + -4]
  0000005c: 40affff8    lw r10, [r15 + -8]
  00000060: 1ada0000    mov r13, r10
  00000064: 31e00001    movi r14, 1
  00000068: 10bde000    add r11, r13, r14
  0000006c: 1adb0000    mov r13, r11
  00000070: 48dffff8    sw r13, [r15 + -8]
  00000074: 70ffffe8    j bb.main.bb1
bb.main.bb4:
  00000078: 31d00000    movi r13, 0
  0000007c: 48dffff4    sw r13, [r15 + -12]
  00000080: 70000003    j bb.main.bb6
bb.main.bb5:
  00000084: 31d00004    movi r13, 4
  00000088: 48dffff4    sw r13, [r15 + -12]
  0000008c: 70000000    j bb.main.bb6
bb.main.bb6:
  00000090: 40cffff4    lw r12, [r15 + -12]
  00000094: 1adc0000    mov r13, r12
  00000098: 1a1d0000    mov r1, r13
  0000009c: 20ff000c    addi r15, r15, 12
  000000a0: 72000000    ret
