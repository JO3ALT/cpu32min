; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 31d00007    movi r13, 7
  00000008: 1a1d0000    mov r1, r13
  0000000c: 31d00009    movi r13, 9
  00000010: 1a2d0000    mov r2, r13
  00000014: 31d00008    movi r13, 8
  00000018: 1a3d0000    mov r3, r13
  0000001c: 71000010    call fn._ZN20case09_compare_chain4max317hfd52d7a276cee42fE
  00000020: 1a510000    mov r5, r1
  00000024: 1ad50000    mov r13, r5
  00000028: 510d0009    cmpi r13, 9
  0000002c: 60000001    bcc.eq, bb.main.bb2
  00000030: 70000003    j bb.main.bb3
bb.main.bb2:
  00000034: 31d00000    movi r13, 0
  00000038: 48dffffc    sw r13, [r15 + -4]
  0000003c: 70000003    j bb.main.bb4
bb.main.bb3:
  00000040: 31d00009    movi r13, 9
  00000044: 48dffffc    sw r13, [r15 + -4]
  00000048: 70000000    j bb.main.bb4
bb.main.bb4:
  0000004c: 406ffffc    lw r6, [r15 + -4]
  00000050: 1ad60000    mov r13, r6
  00000054: 1a1d0000    mov r1, r13
  00000058: 20ff0004    addi r15, r15, 4
  0000005c: 72000000    ret
fn._ZN20case09_compare_chain4max317hfd52d7a276cee42fE:
  00000060: 20fffffc    addi r15, r15, -4
bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.start:
  00000064: 1ad10000    mov r13, r1
  00000068: 48dffffc    sw r13, [r15 + -4]
  0000006c: 405ffffc    lw r5, [r15 + -4]
  00000070: 1ad20000    mov r13, r2
  00000074: 1ae50000    mov r14, r5
  00000078: 500de000    cmp r13, r14
  0000007c: 60600007    bcc.gt, bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb1
  00000080: 70000000    j bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb2
bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb2:
  00000084: 406ffffc    lw r6, [r15 + -4]
  00000088: 1ad30000    mov r13, r3
  0000008c: 1ae60000    mov r14, r6
  00000090: 500de000    cmp r13, r14
  00000094: 60600009    bcc.gt, bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb3
  00000098: 70000003    j bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb4
bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb1:
  0000009c: 1ad20000    mov r13, r2
  000000a0: 48dffffc    sw r13, [r15 + -4]
  000000a4: 70fffff7    j bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb2
bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb4:
  000000a8: 407ffffc    lw r7, [r15 + -4]
  000000ac: 1ad70000    mov r13, r7
  000000b0: 1a1d0000    mov r1, r13
  000000b4: 20ff0004    addi r15, r15, 4
  000000b8: 72000000    ret
bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb3:
  000000bc: 1ad30000    mov r13, r3
  000000c0: 48dffffc    sw r13, [r15 + -4]
  000000c4: 70fffff8    j bb._ZN20case09_compare_chain4max317hfd52d7a276cee42fE.bb4
