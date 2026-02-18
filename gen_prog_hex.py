#!/usr/bin/env python3
# gen_prog_hex.py : ISA用プログラムを prog.hex（8桁HEX/行）として出力

def u(n, bits): return n & ((1<<bits)-1)

def enc_r3(opc, rd, rs1, rs2):
    opd = (u(rd,4)<<20) | (u(rs1,4)<<16) | (u(rs2,4)<<12)
    return (u(opc,8)<<24) | u(opd,24)

def enc_ri(opc, rd, rs1, imm16):
    opd = (u(rd,4)<<20) | (u(rs1,4)<<16) | u(imm16,16)
    return (u(opc,8)<<24) | u(opd,24)

def enc_j(opc, off24):
    return (u(opc,8)<<24) | u(off24,24)

def enc_mov(opc, rd, rs):
    opd = (u(rd,4)<<20) | (u(rs,4)<<16)
    return (u(opc,8)<<24) | u(opd,24)

def enc_cmov(opc, cond, rd, rs):
    opd = (u(cond,4)<<20) | (u(rd,4)<<16) | (u(rs,4)<<12)
    return (u(opc,8)<<24) | u(opd,24)

def enc_brcc(opc, cond, rs1, rs2, off12):
    opd = (u(cond,4)<<20) | (u(rs1,4)<<16) | (u(rs2,4)<<12) | u(off12,12)
    return (u(opc,8)<<24) | u(opd,24)

# opcode（必要分だけ）
OP_ADDI = 0x20
OP_ADD  = 0x10
OP_MOV  = 0x1A
OP_CMOV = 0x1B
OP_BRCC = 0x61
OP_CALL = 0x71
OP_OUTB = 0x81
OP_J    = 0x70
OP_RET  = 0x72

C_EQ = 0x0
C_AL = 0xE

def main():
    prog = []
    prog += [enc_ri(OP_ADDI, 15, 0, 0x1000)]
    prog += [enc_ri(OP_ADDI, 15, 15, 0xFFC0)]
    prog += [enc_ri(OP_ADDI, 1, 0, 5)]
    prog += [enc_ri(OP_ADDI, 2, 0, 7)]
    prog += [enc_mov(OP_MOV, 4, 1)]              # r4 = r1
    prog += [enc_r3(OP_ADD, 3, 4, 2)]            # r3 = 12
    prog += [enc_cmov(OP_CMOV, C_AL, 5, 3)]      # r5 = r3 (always)
    prog += [enc_brcc(OP_BRCC, C_EQ, 5, 3, 1)]   # if r5==r3 skip next
    prog += [enc_ri(OP_ADDI, 3, 3, 1)]           # skipped
    prog += [enc_ri(OP_OUTB, 3, 0, 1)]           # port=1, data=12
    prog += [enc_j(OP_J, (1<<24)-1)]             # -1 word loop

    with open("prog.hex","w",encoding="ascii") as f:
        f.write("# 1 word(32b) per line, hex, addr=0.. sequential\n")
        for w in prog:
            f.write(f"{w:08X}\n")

    print("wrote prog.hex with", len(prog), "words")

if __name__ == "__main__":
    main()
