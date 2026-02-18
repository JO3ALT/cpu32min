; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20ffffe8    addi r15, r15, -24
bb.main.%0:
  00000004: 31d00000    movi r13, 0
  00000008: 48dffffc    sw r13, [r15 + -4]
  0000000c: 31d00005    movi r13, 5
  00000010: 48dffff8    sw r13, [r15 + -8]
  00000014: 31d00009    movi r13, 9
  00000018: 48dffff4    sw r13, [r15 + -12]
  0000001c: 31d00000    movi r13, 0
  00000020: 48dffff0    sw r13, [r15 + -16]
  00000024: 405ffff8    lw r5, [r15 + -8]
  00000028: 406ffff4    lw r6, [r15 + -12]
  0000002c: 1ad50000    mov r13, r5
  00000030: 1ae60000    mov r14, r6
  00000034: 500de000    cmp r13, r14
  00000038: 60200001    bcc.lt, bb.main.%8
  0000003c: 70000007    j bb.main.%11
bb.main.%8:
  00000040: 407ffff0    lw r7, [r15 + -16]
  00000044: 1ad70000    mov r13, r7
  00000048: 31e00001    movi r14, 1
  0000004c: 108de000    add r8, r13, r14
  00000050: 1ad80000    mov r13, r8
  00000054: 48dffff0    sw r13, [r15 + -16]
  00000058: 70000000    j bb.main.%11
bb.main.%11:
  0000005c: 409ffff4    lw r9, [r15 + -12]
  00000060: 40affff8    lw r10, [r15 + -8]
  00000064: 1ad90000    mov r13, r9
  00000068: 1aea0000    mov r14, r10
  0000006c: 500de000    cmp r13, r14
  00000070: 60300001    bcc.ge, bb.main.%15
  00000074: 70000007    j bb.main.%18
bb.main.%15:
  00000078: 40bffff0    lw r11, [r15 + -16]
  0000007c: 1adb0000    mov r13, r11
  00000080: 31e00002    movi r14, 2
  00000084: 10cde000    add r12, r13, r14
  00000088: 1adc0000    mov r13, r12
  0000008c: 48dffff0    sw r13, [r15 + -16]
  00000090: 70000000    j bb.main.%18
bb.main.%18:
  00000094: 40dffff0    lw r13, [r15 + -16]
  00000098: 48dfffec    sw r13, [r15 + -20]
  0000009c: 40dfffec    lw r13, [r15 + -20]
  000000a0: 510d0003    cmpi r13, 3
  000000a4: 60000001    bcc.eq, bb.main.%21
  000000a8: 70000003    j bb.main.%22
bb.main.%21:
  000000ac: 31d00000    movi r13, 0
  000000b0: 48dffffc    sw r13, [r15 + -4]
  000000b4: 70000003    j bb.main.%23
bb.main.%22:
  000000b8: 31d00012    movi r13, 18
  000000bc: 48dffffc    sw r13, [r15 + -4]
  000000c0: 70000000    j bb.main.%23
bb.main.%23:
  000000c4: 40dffffc    lw r13, [r15 + -4]
  000000c8: 48dfffe8    sw r13, [r15 + -24]
  000000cc: 40dfffe8    lw r13, [r15 + -24]
  000000d0: 1a1d0000    mov r1, r13
  000000d4: 20ff0018    addi r15, r15, 24
  000000d8: 72000000    ret
