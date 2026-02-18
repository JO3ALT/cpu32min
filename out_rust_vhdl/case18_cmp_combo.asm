; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.start:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 70000000    j bb.main.bb1
bb.main.bb1:
  00000010: 405ffffc    lw r5, [r15 + -4]
  00000014: 1ad50000    mov r13, r5
  00000018: 31e00001    movi r14, 1
  0000001c: 106de000    add r6, r13, r14
  00000020: 1ad60000    mov r13, r6
  00000024: 48dffffc    sw r13, [r15 + -4]
  00000028: 70000000    j bb.main.bb2
bb.main.bb2:
  0000002c: 70000000    j bb.main.bb3
bb.main.bb3:
  00000030: 407ffffc    lw r7, [r15 + -4]
  00000034: 1ad70000    mov r13, r7
  00000038: 31e00002    movi r14, 2
  0000003c: 108de000    add r8, r13, r14
  00000040: 1ad80000    mov r13, r8
  00000044: 48dffffc    sw r13, [r15 + -4]
  00000048: 70000000    j bb.main.bb4
bb.main.bb4:
  0000004c: 409ffffc    lw r9, [r15 + -4]
  00000050: 1ad90000    mov r13, r9
  00000054: 510d0003    cmpi r13, 3
  00000058: 60000001    bcc.eq, bb.main.bb5
  0000005c: 70000003    j bb.main.bb6
bb.main.bb5:
  00000060: 31d00000    movi r13, 0
  00000064: 48dffff8    sw r13, [r15 + -8]
  00000068: 70000003    j bb.main.bb7
bb.main.bb6:
  0000006c: 31d00012    movi r13, 18
  00000070: 48dffff8    sw r13, [r15 + -8]
  00000074: 70000000    j bb.main.bb7
bb.main.bb7:
  00000078: 40affff8    lw r10, [r15 + -8]
  0000007c: 1ada0000    mov r13, r10
  00000080: 1a1d0000    mov r1, r13
  00000084: 20ff0008    addi r15, r15, 8
  00000088: 72000000    ret
