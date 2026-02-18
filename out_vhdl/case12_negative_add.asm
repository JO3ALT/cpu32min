; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff0    addi r15, r15, -16
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31dffff6    movi r13, -10
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00003    movi r13, 3
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 405ffff8    lw r5, [r15 + -8]
  00000020: 406ffff4    lw r6, [r15 + -12]
  00000024: 1ad50000    mov r13, r5
  00000028: 1ae60000    mov r14, r6
  0000002c: 107de000    add r7, r13, r14
  00000030: 1ad70000    mov r13, r7
  00000034: 48dffff0    sw r13, [r15 + -16]
  00000038: 408ffff0    lw r8, [r15 + -16]
  0000003c: 1ad80000    mov r13, r8
  00000040: 510dfff9    cmpi r13, -7
  00000044: 60000001    bcc.eq, bb.main.%10
  00000048: 70000003    j bb.main.%11
bb.main.%10:
  0000004c: 31d00000    movi r13, 0
  00000050: 48dffffc    sw r13, [r15 + -4]
  00000054: 70000003    j bb.main.%12
bb.main.%11:
  00000058: 31d0000c    movi r13, 12
  0000005c: 48dffffc    sw r13, [r15 + -4]
  00000060: 70000000    j bb.main.%12
bb.main.%12:
  00000064: 409ffffc    lw r9, [r15 + -4]
  00000068: 1ad90000    mov r13, r9
  0000006c: 1a1d0000    mov r1, r13
  00000070: 20ff0010    addi r15, r15, 16
  00000074: 72000000    ret
