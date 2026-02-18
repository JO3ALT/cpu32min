; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff0    addi r15, r15, -16
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00000    movi r13, 0
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00000    movi r13, 0
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 70000000    j bb.main.%4
bb.main.%4:
  00000020: 405ffff8    lw r5, [r15 + -8]
  00000024: 1ad50000    mov r13, r5
  00000028: 510d000a    cmpi r13, 10
  0000002c: 60200001    bcc.lt, bb.main.%7
  00000030: 70000017    j bb.main.%18
bb.main.%7:
  00000034: 406ffff8    lw r6, [r15 + -8]
  00000038: 1ad60000    mov r13, r6
  0000003c: 510d0007    cmpi r13, 7
  00000040: 60000001    bcc.eq, bb.main.%10
  00000044: 70000003    j bb.main.%11
bb.main.%10:
  00000048: 31d0000a    movi r13, 10
  0000004c: 48dffff8    sw r13, [r15 + -8]
  00000050: 7000000e    j bb.main.%17
bb.main.%11:
  00000054: 407ffff4    lw r7, [r15 + -12]
  00000058: 408ffff8    lw r8, [r15 + -8]
  0000005c: 1ad70000    mov r13, r7
  00000060: 1ae80000    mov r14, r8
  00000064: 109de000    add r9, r13, r14
  00000068: 1ad90000    mov r13, r9
  0000006c: 48dffff4    sw r13, [r15 + -12]
  00000070: 40affff8    lw r10, [r15 + -8]
  00000074: 1ada0000    mov r13, r10
  00000078: 31e00001    movi r14, 1
  0000007c: 10bde000    add r11, r13, r14
  00000080: 1adb0000    mov r13, r11
  00000084: 48dffff8    sw r13, [r15 + -8]
  00000088: 70000000    j bb.main.%17
bb.main.%17:
  0000008c: 70ffffe4    j bb.main.%4
bb.main.%18:
  00000090: 40cffff4    lw r12, [r15 + -12]
  00000094: 1adc0000    mov r13, r12
  00000098: 510d0015    cmpi r13, 21
  0000009c: 60000001    bcc.eq, bb.main.%21
  000000a0: 70000003    j bb.main.%22
bb.main.%21:
  000000a4: 31d00000    movi r13, 0
  000000a8: 48dffffc    sw r13, [r15 + -4]
  000000ac: 70000003    j bb.main.%23
bb.main.%22:
  000000b0: 31d00014    movi r13, 20
  000000b4: 48dffffc    sw r13, [r15 + -4]
  000000b8: 70000000    j bb.main.%23
bb.main.%23:
  000000bc: 40dffffc    lw r13, [r15 + -4]
  000000c0: 48dffff0    sw r13, [r15 + -16]
  000000c4: 40dffff0    lw r13, [r15 + -16]
  000000c8: 1a1d0000    mov r1, r13
  000000cc: 20ff0010    addi r15, r15, 16
  000000d0: 72000000    ret
