; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00009    movi r13, 9
  00000010: 1a1d0000    mov r1, r13
  00000014: 31d00004    movi r13, 4
  00000018: 1a2d0000    mov r2, r13
  0000001c: 71000013    call fn.max2
  00000020: 1a510000    mov r5, r1
  00000024: 1ad50000    mov r13, r5
  00000028: 48dffff8    sw r13, [r15 + -8]
  0000002c: 406ffff8    lw r6, [r15 + -8]
  00000030: 1ad60000    mov r13, r6
  00000034: 510d0009    cmpi r13, 9
  00000038: 60000001    bcc.eq, bb.main.%6
  0000003c: 70000003    j bb.main.%7
bb.main.%6:
  00000040: 31d00000    movi r13, 0
  00000044: 48dffffc    sw r13, [r15 + -4]
  00000048: 70000003    j bb.main.%8
bb.main.%7:
  0000004c: 31d00011    movi r13, 17
  00000050: 48dffffc    sw r13, [r15 + -4]
  00000054: 70000000    j bb.main.%8
bb.main.%8:
  00000058: 407ffffc    lw r7, [r15 + -4]
  0000005c: 1ad70000    mov r13, r7
  00000060: 1a1d0000    mov r1, r13
  00000064: 20ff0008    addi r15, r15, 8
  00000068: 72000000    ret
fn.max2:
  0000006c: 20fffff4    addi r15, r15, -12
bb.max2.%2:
  00000070: 1ad10000    mov r13, r1
  00000074: 48dffff8    sw r13, [r15 + -8]
  00000078: 1ad20000    mov r13, r2
  0000007c: 48dffff4    sw r13, [r15 + -12]
  00000080: 405ffff8    lw r5, [r15 + -8]
  00000084: 406ffff4    lw r6, [r15 + -12]
  00000088: 1ad50000    mov r13, r5
  0000008c: 1ae60000    mov r14, r6
  00000090: 500de000    cmp r13, r14
  00000094: 60600001    bcc.gt, bb.max2.%9
  00000098: 70000004    j bb.max2.%11
bb.max2.%9:
  0000009c: 407ffff8    lw r7, [r15 + -8]
  000000a0: 1ad70000    mov r13, r7
  000000a4: 48dffffc    sw r13, [r15 + -4]
  000000a8: 70000004    j bb.max2.%13
bb.max2.%11:
  000000ac: 408ffff4    lw r8, [r15 + -12]
  000000b0: 1ad80000    mov r13, r8
  000000b4: 48dffffc    sw r13, [r15 + -4]
  000000b8: 70000000    j bb.max2.%13
bb.max2.%13:
  000000bc: 409ffffc    lw r9, [r15 + -4]
  000000c0: 1ad90000    mov r13, r9
  000000c4: 1a1d0000    mov r1, r13
  000000c8: 20ff000c    addi r15, r15, 12
  000000cc: 72000000    ret
