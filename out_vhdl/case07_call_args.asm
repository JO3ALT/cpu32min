; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00001    movi r13, 1
  00000010: 1a1d0000    mov r1, r13
  00000014: 31d00002    movi r13, 2
  00000018: 1a2d0000    mov r2, r13
  0000001c: 31d00003    movi r13, 3
  00000020: 1a3d0000    mov r3, r13
  00000024: 31d00004    movi r13, 4
  00000028: 1a4d0000    mov r4, r13
  0000002c: 71000013    call fn.add4
  00000030: 1a510000    mov r5, r1
  00000034: 1ad50000    mov r13, r5
  00000038: 48dffff8    sw r13, [r15 + -8]
  0000003c: 406ffff8    lw r6, [r15 + -8]
  00000040: 1ad60000    mov r13, r6
  00000044: 510d000a    cmpi r13, 10
  00000048: 60000001    bcc.eq, bb.main.%6
  0000004c: 70000003    j bb.main.%7
bb.main.%6:
  00000050: 31d00000    movi r13, 0
  00000054: 48dffffc    sw r13, [r15 + -4]
  00000058: 70000003    j bb.main.%8
bb.main.%7:
  0000005c: 31d00007    movi r13, 7
  00000060: 48dffffc    sw r13, [r15 + -4]
  00000064: 70000000    j bb.main.%8
bb.main.%8:
  00000068: 407ffffc    lw r7, [r15 + -4]
  0000006c: 1ad70000    mov r13, r7
  00000070: 1a1d0000    mov r1, r13
  00000074: 20ff0008    addi r15, r15, 8
  00000078: 72000000    ret
fn.add4:
  0000007c: 20fffff0    addi r15, r15, -16
bb.add4.%4:
  00000080: 1ad10000    mov r13, r1
  00000084: 48dffffc    sw r13, [r15 + -4]
  00000088: 1ad20000    mov r13, r2
  0000008c: 48dffff8    sw r13, [r15 + -8]
  00000090: 1ad30000    mov r13, r3
  00000094: 48dffff4    sw r13, [r15 + -12]
  00000098: 1ad40000    mov r13, r4
  0000009c: 48dffff0    sw r13, [r15 + -16]
  000000a0: 405ffffc    lw r5, [r15 + -4]
  000000a4: 406ffff8    lw r6, [r15 + -8]
  000000a8: 1ad50000    mov r13, r5
  000000ac: 1ae60000    mov r14, r6
  000000b0: 107de000    add r7, r13, r14
  000000b4: 408ffff4    lw r8, [r15 + -12]
  000000b8: 1ad70000    mov r13, r7
  000000bc: 1ae80000    mov r14, r8
  000000c0: 109de000    add r9, r13, r14
  000000c4: 40affff0    lw r10, [r15 + -16]
  000000c8: 1ad90000    mov r13, r9
  000000cc: 1aea0000    mov r14, r10
  000000d0: 10bde000    add r11, r13, r14
  000000d4: 1adb0000    mov r13, r11
  000000d8: 1a1d0000    mov r1, r13
  000000dc: 20ff0010    addi r15, r15, 16
  000000e0: 72000000    ret
