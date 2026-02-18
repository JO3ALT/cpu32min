; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 31d00009    movi r13, 9
  00000008: 1a1d0000    mov r1, r13
  0000000c: 31d00004    movi r13, 4
  00000010: 1a2d0000    mov r2, r13
  00000014: 71000010    call fn._ZN18case17_select_max24max217h43c8e605b8781bd7E
  00000018: 1a510000    mov r5, r1
  0000001c: 1ad50000    mov r13, r5
  00000020: 510d0009    cmpi r13, 9
  00000024: 60000001    bcc.eq, bb.main.bb2
  00000028: 70000003    j bb.main.bb3
bb.main.bb2:
  0000002c: 31d00000    movi r13, 0
  00000030: 48dffffc    sw r13, [r15 + -4]
  00000034: 70000003    j bb.main.bb4
bb.main.bb3:
  00000038: 31d00011    movi r13, 17
  0000003c: 48dffffc    sw r13, [r15 + -4]
  00000040: 70000000    j bb.main.bb4
bb.main.bb4:
  00000044: 406ffffc    lw r6, [r15 + -4]
  00000048: 1ad60000    mov r13, r6
  0000004c: 1a1d0000    mov r1, r13
  00000050: 20ff0004    addi r15, r15, 4
  00000054: 72000000    ret
fn._ZN18case17_select_max24max217h43c8e605b8781bd7E:
  00000058: 20fffffc    addi r15, r15, -4
bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.start:
  0000005c: 1ad10000    mov r13, r1
  00000060: 1ae20000    mov r14, r2
  00000064: 500de000    cmp r13, r14
  00000068: 60600004    bcc.gt, bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb1
  0000006c: 70000000    j bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb2
bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb2:
  00000070: 1ad20000    mov r13, r2
  00000074: 48dffffc    sw r13, [r15 + -4]
  00000078: 70000003    j bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb3
bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb1:
  0000007c: 1ad10000    mov r13, r1
  00000080: 48dffffc    sw r13, [r15 + -4]
  00000084: 70000000    j bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb3
bb._ZN18case17_select_max24max217h43c8e605b8781bd7E.bb3:
  00000088: 405ffffc    lw r5, [r15 + -4]
  0000008c: 1ad50000    mov r13, r5
  00000090: 1a1d0000    mov r1, r13
  00000094: 20ff0004    addi r15, r15, 4
  00000098: 72000000    ret
