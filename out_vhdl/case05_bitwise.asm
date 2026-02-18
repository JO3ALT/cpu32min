; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffec    addi r15, r15, -20
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00055    movi r13, 85
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d0000f    movi r13, 15
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 405ffff8    lw r5, [r15 + -8]
  00000020: 406ffff4    lw r6, [r15 + -12]
  00000024: 1ad50000    mov r13, r5
  00000028: 1ae60000    mov r14, r6
  0000002c: 127de000    and r7, r13, r14
  00000030: 408ffff8    lw r8, [r15 + -8]
  00000034: 409ffff4    lw r9, [r15 + -12]
  00000038: 1ad80000    mov r13, r8
  0000003c: 1ae90000    mov r14, r9
  00000040: 14ade000    xor r10, r13, r14
  00000044: 1ad70000    mov r13, r7
  00000048: 1aea0000    mov r14, r10
  0000004c: 13bde000    or r11, r13, r14
  00000050: 1adb0000    mov r13, r11
  00000054: 48dffff0    sw r13, [r15 + -16]
  00000058: 40cffff0    lw r12, [r15 + -16]
  0000005c: 1adc0000    mov r13, r12
  00000060: 510d005f    cmpi r13, 95
  00000064: 60000001    bcc.eq, bb.main.%14
  00000068: 70000003    j bb.main.%15
bb.main.%14:
  0000006c: 31d00000    movi r13, 0
  00000070: 48dffffc    sw r13, [r15 + -4]
  00000074: 70000003    j bb.main.%16
bb.main.%15:
  00000078: 31d00005    movi r13, 5
  0000007c: 48dffffc    sw r13, [r15 + -4]
  00000080: 70000000    j bb.main.%16
bb.main.%16:
  00000084: 40dffffc    lw r13, [r15 + -4]
  00000088: 48dfffec    sw r13, [r15 + -20]
  0000008c: 40dfffec    lw r13, [r15 + -20]
  00000090: 1a1d0000    mov r1, r13
  00000094: 20ff0014    addi r15, r15, 20
  00000098: 72000000    ret
