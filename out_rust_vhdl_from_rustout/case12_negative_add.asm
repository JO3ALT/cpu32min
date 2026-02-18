; CPU32 assembly listing (decoded from generated machine code)
fn.main:
  00000000: 20fffffc    addi r15, r15, -4
bb.main.start:
  00000004: 70000000    j bb.main.bb1
bb.main.bb1:
  00000008: 31d00000    movi r13, 0
  0000000c: 48dffffc    sw r13, [r15 + -4]
  00000010: 70000000    j bb.main.bb3
bb.main.bb3:
  00000014: 405ffffc    lw r5, [r15 + -4]
  00000018: 1ad50000    mov r13, r5
  0000001c: 1a1d0000    mov r1, r13
  00000020: 20ff0004    addi r15, r15, 4
  00000024: 72000000    ret
bb.main.bb2:
  00000028: 31d0000c    movi r13, 12
  0000002c: 48dffffc    sw r13, [r15 + -4]
  00000030: 70fffff8    j bb.main.bb3
