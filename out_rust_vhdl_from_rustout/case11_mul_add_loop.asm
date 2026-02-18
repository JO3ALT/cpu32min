; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 31d00006    movi r13, 6
  00000008: 1a1d0000    mov r1, r13
  0000000c: 31d00007    movi r13, 7
  00000010: 1a2d0000    mov r2, r13
  00000014: 71000010    call fn._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E
  00000018: 1a510000    mov r5, r1
  0000001c: 1ad50000    mov r13, r5
  00000020: 510d002a    cmpi r13, 42
  00000024: 60000001    bcc.eq, bb.main.bb2
  00000028: 70000003    j bb.main.bb3
bb.main.bb2:
  0000002c: 31d00000    movi r13, 0
  00000030: 48dffffc    sw r13, [r15 + -4]
  00000034: 70000003    j bb.main.bb4
bb.main.bb3:
  00000038: 31d0000b    movi r13, 11
  0000003c: 48dffffc    sw r13, [r15 + -4]
  00000040: 70000000    j bb.main.bb4
bb.main.bb4:
  00000044: 406ffffc    lw r6, [r15 + -4]
  00000048: 1ad60000    mov r13, r6
  0000004c: 1a1d0000    mov r1, r13
  00000050: 20ff0004    addi r15, r15, 4
  00000054: 72000000    ret
fn._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E:
  00000058: 20fffff8    addi r15, r15, -8
bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.start:
  0000005c: 31d00000    movi r13, 0
  00000060: 48dffff8    sw r13, [r15 + -8]
  00000064: 31d00000    movi r13, 0
  00000068: 48dffffc    sw r13, [r15 + -4]
  0000006c: 70000000    j bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb1
bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb1:
  00000070: 405ffffc    lw r5, [r15 + -4]
  00000074: 1ad50000    mov r13, r5
  00000078: 1ae20000    mov r14, r2
  0000007c: 500de000    cmp r13, r14
  00000080: 60200006    bcc.lt, bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb2
  00000084: 70000000    j bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb3
bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb3:
  00000088: 406ffff8    lw r6, [r15 + -8]
  0000008c: 1ad60000    mov r13, r6
  00000090: 1a1d0000    mov r1, r13
  00000094: 20ff0008    addi r15, r15, 8
  00000098: 72000000    ret
bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb2:
  0000009c: 407ffff8    lw r7, [r15 + -8]
  000000a0: 1ad70000    mov r13, r7
  000000a4: 1ae10000    mov r14, r1
  000000a8: 108de000    add r8, r13, r14
  000000ac: 1ad80000    mov r13, r8
  000000b0: 48dffff8    sw r13, [r15 + -8]
  000000b4: 409ffffc    lw r9, [r15 + -4]
  000000b8: 1ad90000    mov r13, r9
  000000bc: 31e00001    movi r14, 1
  000000c0: 10ade000    add r10, r13, r14
  000000c4: 1ada0000    mov r13, r10
  000000c8: 48dffffc    sw r13, [r15 + -4]
  000000cc: 70ffffe8    j bb._ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E.bb1
