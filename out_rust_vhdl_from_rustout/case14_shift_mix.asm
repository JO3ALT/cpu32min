; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.start:
  00000004: 31d00001    movi r13, 1
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 405ffffc    lw r5, [r15 + -4]
  00000010: 1ad50000    mov r13, r5
  00000014: 246d0005    shli r6, r13, 5
  00000018: 1ad60000    mov r13, r6
  0000001c: 48dffffc    sw r13, [r15 + -4]
  00000020: 407ffffc    lw r7, [r15 + -4]
  00000024: 1ad70000    mov r13, r7
  00000028: 268d0002    sari r8, r13, 2
  0000002c: 1ad80000    mov r13, r8
  00000030: 48dffffc    sw r13, [r15 + -4]
  00000034: 409ffffc    lw r9, [r15 + -4]
  00000038: 1ad90000    mov r13, r9
  0000003c: 510d0008    cmpi r13, 8
  00000040: 60000001    bcc.eq, bb.main.bb1
  00000044: 70000003    j bb.main.bb2
bb.main.bb1:
  00000048: 31d00000    movi r13, 0
  0000004c: 48dffff8    sw r13, [r15 + -8]
  00000050: 70000003    j bb.main.bb3
bb.main.bb2:
  00000054: 31d0000e    movi r13, 14
  00000058: 48dffff8    sw r13, [r15 + -8]
  0000005c: 70000000    j bb.main.bb3
bb.main.bb3:
  00000060: 40affff8    lw r10, [r15 + -8]
  00000064: 1ada0000    mov r13, r10
  00000068: 1a1d0000    mov r1, r13
  0000006c: 20ff0008    addi r15, r15, 8
  00000070: 72000000    ret
