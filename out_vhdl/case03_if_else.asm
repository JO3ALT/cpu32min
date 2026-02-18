; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff4    addi r15, r15, -12
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00009    movi r13, 9
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 405ffff8    lw r5, [r15 + -8]
  00000018: 1ad50000    mov r13, r5
  0000001c: 510d000a    cmpi r13, 10
  00000020: 60600001    bcc.gt, bb.main.%6
  00000024: 70000003    j bb.main.%7
bb.main.%6:
  00000028: 31d00001    movi r13, 1
  0000002c: 48dffff4    sw r13, [r15 + -12]
  00000030: 70000003    j bb.main.%8
bb.main.%7:
  00000034: 31d00002    movi r13, 2
  00000038: 48dffff4    sw r13, [r15 + -12]
  0000003c: 70000000    j bb.main.%8
bb.main.%8:
  00000040: 406ffff4    lw r6, [r15 + -12]
  00000044: 1ad60000    mov r13, r6
  00000048: 510d0002    cmpi r13, 2
  0000004c: 60000001    bcc.eq, bb.main.%11
  00000050: 70000003    j bb.main.%12
bb.main.%11:
  00000054: 31d00000    movi r13, 0
  00000058: 48dffffc    sw r13, [r15 + -4]
  0000005c: 70000003    j bb.main.%13
bb.main.%12:
  00000060: 31d00003    movi r13, 3
  00000064: 48dffffc    sw r13, [r15 + -4]
  00000068: 70000000    j bb.main.%13
bb.main.%13:
  0000006c: 407ffffc    lw r7, [r15 + -4]
  00000070: 1ad70000    mov r13, r7
  00000074: 1a1d0000    mov r1, r13
  00000078: 20ff000c    addi r15, r15, 12
  0000007c: 72000000    ret
