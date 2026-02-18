; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 31d00001    movi r13, 1
  00000008: 1a1d0000    mov r1, r13
  0000000c: 31d00002    movi r13, 2
  00000010: 1a2d0000    mov r2, r13
  00000014: 31d00003    movi r13, 3
  00000018: 1a3d0000    mov r3, r13
  0000001c: 31d00004    movi r13, 4
  00000020: 1a4d0000    mov r4, r13
  00000024: 71000010    call fn._ZN16case07_call_args4add417hb97cea88a0c40d96E
  00000028: 1a510000    mov r5, r1
  0000002c: 1ad50000    mov r13, r5
  00000030: 510d000a    cmpi r13, 10
  00000034: 60000001    bcc.eq, bb.main.bb2
  00000038: 70000003    j bb.main.bb3
bb.main.bb2:
  0000003c: 31d00000    movi r13, 0
  00000040: 48dffffc    sw r13, [r15 + -4]
  00000044: 70000003    j bb.main.bb4
bb.main.bb3:
  00000048: 31d00007    movi r13, 7
  0000004c: 48dffffc    sw r13, [r15 + -4]
  00000050: 70000000    j bb.main.bb4
bb.main.bb4:
  00000054: 406ffffc    lw r6, [r15 + -4]
  00000058: 1ad60000    mov r13, r6
  0000005c: 1a1d0000    mov r1, r13
  00000060: 20ff0004    addi r15, r15, 4
  00000064: 72000000    ret
fn._ZN16case07_call_args4add417hb97cea88a0c40d96E:
  00000068: 00000000    nop
bb._ZN16case07_call_args4add417hb97cea88a0c40d96E.start:
  0000006c: 1ad10000    mov r13, r1
  00000070: 1ae20000    mov r14, r2
  00000074: 105de000    add r5, r13, r14
  00000078: 1ad50000    mov r13, r5
  0000007c: 1ae30000    mov r14, r3
  00000080: 106de000    add r6, r13, r14
  00000084: 1ad60000    mov r13, r6
  00000088: 1ae40000    mov r14, r4
  0000008c: 107de000    add r7, r13, r14
  00000090: 1ad70000    mov r13, r7
  00000094: 1a1d0000    mov r1, r13
  00000098: 00000000    nop
  0000009c: 72000000    ret
