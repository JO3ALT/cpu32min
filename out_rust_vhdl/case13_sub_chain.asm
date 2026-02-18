; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.start:
  00000004: 31d00064    movi r13, 100
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 405ffffc    lw r5, [r15 + -4]
  00000010: 1ad50000    mov r13, r5
  00000014: 31e0001e    movi r14, 30
  00000018: 116de000    sub r6, r13, r14
  0000001c: 1ad60000    mov r13, r6
  00000020: 48dffffc    sw r13, [r15 + -4]
  00000024: 407ffffc    lw r7, [r15 + -4]
  00000028: 1ad70000    mov r13, r7
  0000002c: 31e00014    movi r14, 20
  00000030: 118de000    sub r8, r13, r14
  00000034: 1ad80000    mov r13, r8
  00000038: 48dffffc    sw r13, [r15 + -4]
  0000003c: 409ffffc    lw r9, [r15 + -4]
  00000040: 1ad90000    mov r13, r9
  00000044: 31e0000a    movi r14, 10
  00000048: 11ade000    sub r10, r13, r14
  0000004c: 1ada0000    mov r13, r10
  00000050: 48dffffc    sw r13, [r15 + -4]
  00000054: 40bffffc    lw r11, [r15 + -4]
  00000058: 1adb0000    mov r13, r11
  0000005c: 510d0028    cmpi r13, 40
  00000060: 60000001    bcc.eq, bb.main.bb1
  00000064: 70000003    j bb.main.bb2
bb.main.bb1:
  00000068: 31d00000    movi r13, 0
  0000006c: 48dffff8    sw r13, [r15 + -8]
  00000070: 70000003    j bb.main.bb3
bb.main.bb2:
  00000074: 31d0000d    movi r13, 13
  00000078: 48dffff8    sw r13, [r15 + -8]
  0000007c: 70000000    j bb.main.bb3
bb.main.bb3:
  00000080: 40cffff8    lw r12, [r15 + -8]
  00000084: 1adc0000    mov r13, r12
  00000088: 1a1d0000    mov r1, r13
  0000008c: 20ff0008    addi r15, r15, 8
  00000090: 72000000    ret
