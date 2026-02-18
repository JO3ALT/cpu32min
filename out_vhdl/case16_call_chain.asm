; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff8    addi r15, r15, -8
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00028    movi r13, 40
  00000010: 1a1d0000    mov r1, r13
  00000014: 71000013    call fn.add2
  00000018: 1a510000    mov r5, r1
  0000001c: 1ad50000    mov r13, r5
  00000020: 48dffff8    sw r13, [r15 + -8]
  00000024: 406ffff8    lw r6, [r15 + -8]
  00000028: 1ad60000    mov r13, r6
  0000002c: 510d002a    cmpi r13, 42
  00000030: 60000001    bcc.eq, bb.main.%6
  00000034: 70000003    j bb.main.%7
bb.main.%6:
  00000038: 31d00000    movi r13, 0
  0000003c: 48dffffc    sw r13, [r15 + -4]
  00000040: 70000003    j bb.main.%8
bb.main.%7:
  00000044: 31d00010    movi r13, 16
  00000048: 48dffffc    sw r13, [r15 + -4]
  0000004c: 70000000    j bb.main.%8
bb.main.%8:
  00000050: 407ffffc    lw r7, [r15 + -4]
  00000054: 1ad70000    mov r13, r7
  00000058: 1a1d0000    mov r1, r13
  0000005c: 20ff0008    addi r15, r15, 8
  00000060: 72000000    ret
fn.add2:
  00000064: 20fffffc    addi r15, r15, -4
bb.add2.%1:
  00000068: 1ad10000    mov r13, r1
  0000006c: 48dffffc    sw r13, [r15 + -4]
  00000070: 405ffffc    lw r5, [r15 + -4]
  00000074: 1ad50000    mov r13, r5
  00000078: 1a1d0000    mov r1, r13
  0000007c: 71000009    call fn.inc
  00000080: 1a610000    mov r6, r1
  00000084: 1ad60000    mov r13, r6
  00000088: 1a1d0000    mov r1, r13
  0000008c: 71000005    call fn.inc
  00000090: 1a710000    mov r7, r1
  00000094: 1ad70000    mov r13, r7
  00000098: 1a1d0000    mov r1, r13
  0000009c: 20ff0004    addi r15, r15, 4
  000000a0: 72000000    ret
fn.inc:
  000000a4: 20fffffc    addi r15, r15, -4
bb.inc.%1:
  000000a8: 1ad10000    mov r13, r1
  000000ac: 48dffffc    sw r13, [r15 + -4]
  000000b0: 405ffffc    lw r5, [r15 + -4]
  000000b4: 1ad50000    mov r13, r5
  000000b8: 31e00001    movi r14, 1
  000000bc: 106de000    add r6, r13, r14
  000000c0: 1ad60000    mov r13, r6
  000000c4: 1a1d0000    mov r1, r13
  000000c8: 20ff0004    addi r15, r15, 4
  000000cc: 72000000    ret
