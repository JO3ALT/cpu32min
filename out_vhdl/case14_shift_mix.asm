; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00001    movi r13, 1
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 405ffff8    lw r5, [r15 + -8]
  00000018: 1ad50000    mov r13, r5
  0000001c: 246d0005    shli r6, r13, 5
  00000020: 1ad60000    mov r13, r6
  00000024: 48dffff8    sw r13, [r15 + -8]
  00000028: 407ffff8    lw r7, [r15 + -8]
  0000002c: 1ad70000    mov r13, r7
  00000030: 268d0002    sari r8, r13, 2
  00000034: 1ad80000    mov r13, r8
  00000038: 48dffff8    sw r13, [r15 + -8]
  0000003c: 409ffff8    lw r9, [r15 + -8]
  00000040: 1ad90000    mov r13, r9
  00000044: 510d0008    cmpi r13, 8
  00000048: 60000001    bcc.eq, bb.main.%9
  0000004c: 70000003    j bb.main.%10
bb.main.%9:
  00000050: 31d00000    movi r13, 0
  00000054: 48dffffc    sw r13, [r15 + -4]
  00000058: 70000003    j bb.main.%11
bb.main.%10:
  0000005c: 31d0000e    movi r13, 14
  00000060: 48dffffc    sw r13, [r15 + -4]
  00000064: 70000000    j bb.main.%11
bb.main.%11:
  00000068: 40affffc    lw r10, [r15 + -4]
  0000006c: 1ada0000    mov r13, r10
  00000070: 1a1d0000    mov r1, r13
  00000074: 20ff0008    addi r15, r15, 8
  00000078: 72000000    ret
