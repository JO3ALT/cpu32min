; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffe4    addi r15, r15, -28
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
  00000028: 510d0008    cmpi r13, 8
  0000002c: 60200001    bcc.lt, bb.main.%7
  00000030: 70000020    j bb.main.%21
bb.main.%7:
  00000034: 406ffff8    lw r6, [r15 + -8]
  00000038: 1ad60000    mov r13, r6
  0000003c: 31e00001    movi r14, 1
  00000040: 127de000    and r7, r13, r14
  00000044: 1ad70000    mov r13, r7
  00000048: 510d0000    cmpi r13, 0
  0000004c: 60000001    bcc.eq, bb.main.%11
  00000050: 70000008    j bb.main.%15
bb.main.%11:
  00000054: 408ffff4    lw r8, [r15 + -12]
  00000058: 409ffff8    lw r9, [r15 + -8]
  0000005c: 1ad80000    mov r13, r8
  00000060: 1ae90000    mov r14, r9
  00000064: 10ade000    add r10, r13, r14
  00000068: 1ada0000    mov r13, r10
  0000006c: 48dffff4    sw r13, [r15 + -12]
  00000070: 70000007    j bb.main.%18
bb.main.%15:
  00000074: 40bffff4    lw r11, [r15 + -12]
  00000078: 1adb0000    mov r13, r11
  0000007c: 31e00001    movi r14, 1
  00000080: 11cde000    sub r12, r13, r14
  00000084: 1adc0000    mov r13, r12
  00000088: 48dffff4    sw r13, [r15 + -12]
  0000008c: 70000000    j bb.main.%18
bb.main.%18:
  00000090: 40dffff8    lw r13, [r15 + -8]
  00000094: 48dffff0    sw r13, [r15 + -16]
  00000098: 40dffff0    lw r13, [r15 + -16]
  0000009c: 31e00001    movi r14, 1
  000000a0: 10dde000    add r13, r13, r14
  000000a4: 48dfffec    sw r13, [r15 + -20]
  000000a8: 40dfffec    lw r13, [r15 + -20]
  000000ac: 48dffff8    sw r13, [r15 + -8]
  000000b0: 70ffffdb    j bb.main.%4
bb.main.%21:
  000000b4: 40dffff4    lw r13, [r15 + -12]
  000000b8: 48dfffe8    sw r13, [r15 + -24]
  000000bc: 40dfffe8    lw r13, [r15 + -24]
  000000c0: 510d0008    cmpi r13, 8
  000000c4: 60000001    bcc.eq, bb.main.%24
  000000c8: 70000003    j bb.main.%25
bb.main.%24:
  000000cc: 31d00000    movi r13, 0
  000000d0: 48dffffc    sw r13, [r15 + -4]
  000000d4: 70000003    j bb.main.%26
bb.main.%25:
  000000d8: 31d00008    movi r13, 8
  000000dc: 48dffffc    sw r13, [r15 + -4]
  000000e0: 70000000    j bb.main.%26
bb.main.%26:
  000000e4: 40dffffc    lw r13, [r15 + -4]
  000000e8: 48dfffe4    sw r13, [r15 + -28]
  000000ec: 40dfffe4    lw r13, [r15 + -28]
  000000f0: 1a1d0000    mov r1, r13
  000000f4: 20ff001c    addi r15, r15, 28
  000000f8: 72000000    ret
