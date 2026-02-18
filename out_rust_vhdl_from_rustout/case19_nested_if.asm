; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.start:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 70000000    j bb.main.bb1
bb.main.bb1:
  00000010: 70000000    j bb.main.bb2
bb.main.bb2:
  00000014: 31d00001    movi r13, 1
  00000018: 48dffffc    sw r13, [r15 + -4]
  0000001c: 70000000    j bb.main.bb3
bb.main.bb3:
  00000020: 405ffffc    lw r5, [r15 + -4]
  00000024: 1ad50000    mov r13, r5
  00000028: 510d0001    cmpi r13, 1
  0000002c: 60000001    bcc.eq, bb.main.bb4
  00000030: 70000003    j bb.main.bb5
bb.main.bb4:
  00000034: 31d00000    movi r13, 0
  00000038: 48dffff8    sw r13, [r15 + -8]
  0000003c: 70000003    j bb.main.bb6
bb.main.bb5:
  00000040: 31d00013    movi r13, 19
  00000044: 48dffff8    sw r13, [r15 + -8]
  00000048: 70000000    j bb.main.bb6
bb.main.bb6:
  0000004c: 406ffff8    lw r6, [r15 + -8]
  00000050: 1ad60000    mov r13, r6
  00000054: 1a1d0000    mov r1, r13
  00000058: 20ff0008    addi r15, r15, 8
  0000005c: 72000000    ret
