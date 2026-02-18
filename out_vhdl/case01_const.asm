; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d0002a    movi r13, 42
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 405ffff8    lw r5, [r15 + -8]
  00000018: 1ad50000    mov r13, r5
  0000001c: 510d002a    cmpi r13, 42
  00000020: 60000001    bcc.eq, bb.main.%5
  00000024: 70000003    j bb.main.%6
bb.main.%5:
  00000028: 31d00000    movi r13, 0
  0000002c: 48dffffc    sw r13, [r15 + -4]
  00000030: 70000003    j bb.main.%7
bb.main.%6:
  00000034: 31d00001    movi r13, 1
  00000038: 48dffffc    sw r13, [r15 + -4]
  0000003c: 70000000    j bb.main.%7
bb.main.%7:
  00000040: 406ffffc    lw r6, [r15 + -4]
  00000044: 1ad60000    mov r13, r6
  00000048: 1a1d0000    mov r1, r13
  0000004c: 20ff0008    addi r15, r15, 8
  00000050: 72000000    ret
