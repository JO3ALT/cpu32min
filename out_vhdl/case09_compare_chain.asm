; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00007    movi r13, 7
  00000010: 1a1d0000    mov r1, r13
  00000014: 31d00009    movi r13, 9
  00000018: 1a2d0000    mov r2, r13
  0000001c: 31d00008    movi r13, 8
  00000020: 1a3d0000    mov r3, r13
  00000024: 71000013    call fn.max3
  00000028: 1a510000    mov r5, r1
  0000002c: 1ad50000    mov r13, r5
  00000030: 48dffff8    sw r13, [r15 + -8]
  00000034: 406ffff8    lw r6, [r15 + -8]
  00000038: 1ad60000    mov r13, r6
  0000003c: 510d0009    cmpi r13, 9
  00000040: 60000001    bcc.eq, bb.main.%6
  00000044: 70000003    j bb.main.%7
bb.main.%6:
  00000048: 31d00000    movi r13, 0
  0000004c: 48dffffc    sw r13, [r15 + -4]
  00000050: 70000003    j bb.main.%8
bb.main.%7:
  00000054: 31d00009    movi r13, 9
  00000058: 48dffffc    sw r13, [r15 + -4]
  0000005c: 70000000    j bb.main.%8
bb.main.%8:
  00000060: 407ffffc    lw r7, [r15 + -4]
  00000064: 1ad70000    mov r13, r7
  00000068: 1a1d0000    mov r1, r13
  0000006c: 20ff0008    addi r15, r15, 8
  00000070: 72000000    ret
fn.max3:
  00000074: 20fffff0    addi r15, r15, -16
bb.max3.%3:
  00000078: 1ad10000    mov r13, r1
  0000007c: 48dffffc    sw r13, [r15 + -4]
  00000080: 1ad20000    mov r13, r2
  00000084: 48dffff8    sw r13, [r15 + -8]
  00000088: 1ad30000    mov r13, r3
  0000008c: 48dffff4    sw r13, [r15 + -12]
  00000090: 405ffffc    lw r5, [r15 + -4]
  00000094: 1ad50000    mov r13, r5
  00000098: 48dffff0    sw r13, [r15 + -16]
  0000009c: 406ffff8    lw r6, [r15 + -8]
  000000a0: 407ffff0    lw r7, [r15 + -16]
  000000a4: 1ad60000    mov r13, r6
  000000a8: 1ae70000    mov r14, r7
  000000ac: 500de000    cmp r13, r14
  000000b0: 60600001    bcc.gt, bb.max3.%12
  000000b4: 70000004    j bb.max3.%14
bb.max3.%12:
  000000b8: 408ffff8    lw r8, [r15 + -8]
  000000bc: 1ad80000    mov r13, r8
  000000c0: 48dffff0    sw r13, [r15 + -16]
  000000c4: 70000000    j bb.max3.%14
bb.max3.%14:
  000000c8: 409ffff4    lw r9, [r15 + -12]
  000000cc: 40affff0    lw r10, [r15 + -16]
  000000d0: 1ad90000    mov r13, r9
  000000d4: 1aea0000    mov r14, r10
  000000d8: 500de000    cmp r13, r14
  000000dc: 60600001    bcc.gt, bb.max3.%18
  000000e0: 70000004    j bb.max3.%20
bb.max3.%18:
  000000e4: 40bffff4    lw r11, [r15 + -12]
  000000e8: 1adb0000    mov r13, r11
  000000ec: 48dffff0    sw r13, [r15 + -16]
  000000f0: 70000000    j bb.max3.%20
bb.max3.%20:
  000000f4: 40cffff0    lw r12, [r15 + -16]
  000000f8: 1adc0000    mov r13, r12
  000000fc: 1a1d0000    mov r1, r13
  00000100: 20ff0010    addi r15, r15, 16
  00000104: 72000000    ret
