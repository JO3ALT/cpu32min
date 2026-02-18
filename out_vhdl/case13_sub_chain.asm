; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00064    movi r13, 100
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 405ffff8    lw r5, [r15 + -8]
  00000018: 1ad50000    mov r13, r5
  0000001c: 31e0001e    movi r14, 30
  00000020: 116de000    sub r6, r13, r14
  00000024: 1ad60000    mov r13, r6
  00000028: 48dffff8    sw r13, [r15 + -8]
  0000002c: 407ffff8    lw r7, [r15 + -8]
  00000030: 1ad70000    mov r13, r7
  00000034: 31e00014    movi r14, 20
  00000038: 118de000    sub r8, r13, r14
  0000003c: 1ad80000    mov r13, r8
  00000040: 48dffff8    sw r13, [r15 + -8]
  00000044: 409ffff8    lw r9, [r15 + -8]
  00000048: 1ad90000    mov r13, r9
  0000004c: 31e0000a    movi r14, 10
  00000050: 11ade000    sub r10, r13, r14
  00000054: 1ada0000    mov r13, r10
  00000058: 48dffff8    sw r13, [r15 + -8]
  0000005c: 40bffff8    lw r11, [r15 + -8]
  00000060: 1adb0000    mov r13, r11
  00000064: 510d0028    cmpi r13, 40
  00000068: 60000001    bcc.eq, bb.main.%11
  0000006c: 70000003    j bb.main.%12
bb.main.%11:
  00000070: 31d00000    movi r13, 0
  00000074: 48dffffc    sw r13, [r15 + -4]
  00000078: 70000003    j bb.main.%13
bb.main.%12:
  0000007c: 31d0000d    movi r13, 13
  00000080: 48dffffc    sw r13, [r15 + -4]
  00000084: 70000000    j bb.main.%13
bb.main.%13:
  00000088: 40cffffc    lw r12, [r15 + -4]
  0000008c: 1adc0000    mov r13, r12
  00000090: 1a1d0000    mov r1, r13
  00000094: 20ff0008    addi r15, r15, 8
  00000098: 72000000    ret
