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
  00000028: 510d0010    cmpi r13, 16
  0000002c: 60200001    bcc.lt, bb.main.%7
  00000030: 70000011    j bb.main.%14
bb.main.%7:
  00000034: 406ffff4    lw r6, [r15 + -12]
  00000038: 407ffff8    lw r7, [r15 + -8]
  0000003c: 1ad70000    mov r13, r7
  00000040: 31e00003    movi r14, 3
  00000044: 128de000    and r8, r13, r14
  00000048: 1ad60000    mov r13, r6
  0000004c: 1ae80000    mov r14, r8
  00000050: 109de000    add r9, r13, r14
  00000054: 1ad90000    mov r13, r9
  00000058: 48dffff4    sw r13, [r15 + -12]
  0000005c: 40affff8    lw r10, [r15 + -8]
  00000060: 1ada0000    mov r13, r10
  00000064: 31e00001    movi r14, 1
  00000068: 10bde000    add r11, r13, r14
  0000006c: 1adb0000    mov r13, r11
  00000070: 48dffff8    sw r13, [r15 + -8]
  00000074: 70ffffea    j bb.main.%4
bb.main.%14:
  00000078: 40cffff4    lw r12, [r15 + -12]
  0000007c: 1adc0000    mov r13, r12
  00000080: 510d0018    cmpi r13, 24
  00000084: 60000001    bcc.eq, bb.main.%17
  00000088: 70000003    j bb.main.%18
bb.main.%17:
  0000008c: 31d00000    movi r13, 0
  00000090: 48dffffc    sw r13, [r15 + -4]
  00000094: 70000003    j bb.main.%19
bb.main.%18:
  00000098: 31d0000f    movi r13, 15
  0000009c: 48dffffc    sw r13, [r15 + -4]
  000000a0: 70000000    j bb.main.%19
bb.main.%19:
  000000a4: 40dffffc    lw r13, [r15 + -4]
  000000a8: 48dffff0    sw r13, [r15 + -16]
  000000ac: 40dffff0    lw r13, [r15 + -16]
  000000b0: 1a1d0000    mov r1, r13
  000000b4: 20ff0010    addi r15, r15, 16
  000000b8: 72000000    ret
