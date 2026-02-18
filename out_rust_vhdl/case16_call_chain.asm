; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 31d00028    movi r13, 40
  00000008: 1a1d0000    mov r1, r13
  0000000c: 71000018    call fn._ZN17case16_call_chain4add217hf3bd9463fd1d56cbE
  00000010: 1a510000    mov r5, r1
  00000014: 1ad50000    mov r13, r5
  00000018: 510d002a    cmpi r13, 42
  0000001c: 60000001    bcc.eq, bb.main.bb2
  00000020: 70000003    j bb.main.bb3
bb.main.bb2:
  00000024: 31d00000    movi r13, 0
  00000028: 48dffffc    sw r13, [r15 + -4]
  0000002c: 70000003    j bb.main.bb4
bb.main.bb3:
  00000030: 31d00010    movi r13, 16
  00000034: 48dffffc    sw r13, [r15 + -4]
  00000038: 70000000    j bb.main.bb4
bb.main.bb4:
  0000003c: 406ffffc    lw r6, [r15 + -4]
  00000040: 1ad60000    mov r13, r6
  00000044: 1a1d0000    mov r1, r13
  00000048: 20ff0004    addi r15, r15, 4
  0000004c: 72000000    ret
fn._ZN17case16_call_chain3inc17h5f5b99867a397b6fE:
  00000050: 00000000    nop
bb._ZN17case16_call_chain3inc17h5f5b99867a397b6fE.start:
  00000054: 1ad10000    mov r13, r1
  00000058: 31e00001    movi r14, 1
  0000005c: 105de000    add r5, r13, r14
  00000060: 1ad50000    mov r13, r5
  00000064: 1a1d0000    mov r1, r13
  00000068: 00000000    nop
  0000006c: 72000000    ret
fn._ZN17case16_call_chain4add217hf3bd9463fd1d56cbE:
  00000070: 00000000    nop
bb._ZN17case16_call_chain4add217hf3bd9463fd1d56cbE.start:
  00000074: 1ad10000    mov r13, r1
  00000078: 1a1d0000    mov r1, r13
  0000007c: 71fffff4    call fn._ZN17case16_call_chain3inc17h5f5b99867a397b6fE
  00000080: 1a510000    mov r5, r1
  00000084: 1ad50000    mov r13, r5
  00000088: 1a1d0000    mov r1, r13
  0000008c: 71fffff0    call fn._ZN17case16_call_chain3inc17h5f5b99867a397b6fE
  00000090: 1a610000    mov r6, r1
  00000094: 1ad60000    mov r13, r6
  00000098: 1a1d0000    mov r1, r13
  0000009c: 00000000    nop
  000000a0: 72000000    ret
