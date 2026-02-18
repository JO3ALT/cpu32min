; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff4    addi r15, r15, -12
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00001    movi r13, 1
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00000    movi r13, 0
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 70000000    j bb.main.%4
bb.main.%4:
  00000020: 405ffff8    lw r5, [r15 + -8]
  00000024: 1ad50000    mov r13, r5
  00000028: 510d0005    cmpi r13, 5
  0000002c: 60700001    bcc.le, bb.main.%7
  00000030: 7000000e    j bb.main.%13
bb.main.%7:
  00000034: 406ffff4    lw r6, [r15 + -12]
  00000038: 407ffff8    lw r7, [r15 + -8]
  0000003c: 1ad60000    mov r13, r6
  00000040: 1ae70000    mov r14, r7
  00000044: 108de000    add r8, r13, r14
  00000048: 1ad80000    mov r13, r8
  0000004c: 48dffff4    sw r13, [r15 + -12]
  00000050: 409ffff8    lw r9, [r15 + -8]
  00000054: 1ad90000    mov r13, r9
  00000058: 31e00001    movi r14, 1
  0000005c: 10ade000    add r10, r13, r14
  00000060: 1ada0000    mov r13, r10
  00000064: 48dffff8    sw r13, [r15 + -8]
  00000068: 70ffffed    j bb.main.%4
bb.main.%13:
  0000006c: 40bffff4    lw r11, [r15 + -12]
  00000070: 1adb0000    mov r13, r11
  00000074: 510d000f    cmpi r13, 15
  00000078: 60000001    bcc.eq, bb.main.%16
  0000007c: 70000003    j bb.main.%17
bb.main.%16:
  00000080: 31d00000    movi r13, 0
  00000084: 48dffffc    sw r13, [r15 + -4]
  00000088: 70000003    j bb.main.%18
bb.main.%17:
  0000008c: 31d00004    movi r13, 4
  00000090: 48dffffc    sw r13, [r15 + -4]
  00000094: 70000000    j bb.main.%18
bb.main.%18:
  00000098: 40cffffc    lw r12, [r15 + -4]
  0000009c: 1adc0000    mov r13, r12
  000000a0: 1a1d0000    mov r1, r13
  000000a4: 20ff000c    addi r15, r15, 12
  000000a8: 72000000    ret
