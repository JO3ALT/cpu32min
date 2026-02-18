; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffff0    addi r15, r15, -16
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d0000a    movi r13, 10
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00014    movi r13, 20
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 31d00000    movi r13, 0
  00000020: 48dffff0    sw r13, [r15 + -16]
  00000024: 405ffff8    lw r5, [r15 + -8]
  00000028: 406ffff4    lw r6, [r15 + -12]
  0000002c: 1ad50000    mov r13, r5
  00000030: 1ae60000    mov r14, r6
  00000034: 500de000    cmp r13, r14
  00000038: 60200001    bcc.lt, bb.main.%8
  0000003c: 7000000d    j bb.main.%15
bb.main.%8:
  00000040: 407ffff4    lw r7, [r15 + -12]
  00000044: 408ffff8    lw r8, [r15 + -8]
  00000048: 1ad70000    mov r13, r7
  0000004c: 1ae80000    mov r14, r8
  00000050: 119de000    sub r9, r13, r14
  00000054: 1ad90000    mov r13, r9
  00000058: 510d000a    cmpi r13, 10
  0000005c: 60000001    bcc.eq, bb.main.%13
  00000060: 70000003    j bb.main.%14
bb.main.%13:
  00000064: 31d00001    movi r13, 1
  00000068: 48dffff0    sw r13, [r15 + -16]
  0000006c: 70000000    j bb.main.%14
bb.main.%14:
  00000070: 70000000    j bb.main.%15
bb.main.%15:
  00000074: 40affff0    lw r10, [r15 + -16]
  00000078: 1ada0000    mov r13, r10
  0000007c: 510d0001    cmpi r13, 1
  00000080: 60000001    bcc.eq, bb.main.%18
  00000084: 70000003    j bb.main.%19
bb.main.%18:
  00000088: 31d00000    movi r13, 0
  0000008c: 48dffffc    sw r13, [r15 + -4]
  00000090: 70000003    j bb.main.%20
bb.main.%19:
  00000094: 31d00013    movi r13, 19
  00000098: 48dffffc    sw r13, [r15 + -4]
  0000009c: 70000000    j bb.main.%20
bb.main.%20:
  000000a0: 40bffffc    lw r11, [r15 + -4]
  000000a4: 1adb0000    mov r13, r11
  000000a8: 1a1d0000    mov r1, r13
  000000ac: 20ff0010    addi r15, r15, 16
  000000b0: 72000000    ret
