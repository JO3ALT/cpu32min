#!/usr/bin/env python3

from dataclasses import dataclass


def u(n: int, bits: int) -> int:
    return n & ((1 << bits) - 1)


def enc_r3(opc: int, rd: int, rs1: int, rs2: int) -> int:
    opd = (u(rd, 4) << 20) | (u(rs1, 4) << 16) | (u(rs2, 4) << 12)
    return (u(opc, 8) << 24) | u(opd, 24)


def enc_ri(opc: int, rd: int, rs1: int, imm16: int) -> int:
    opd = (u(rd, 4) << 20) | (u(rs1, 4) << 16) | u(imm16, 16)
    return (u(opc, 8) << 24) | u(opd, 24)


def enc_u(opc: int, rd: int, imm20: int) -> int:
    opd = (u(rd, 4) << 20) | u(imm20, 20)
    return (u(opc, 8) << 24) | u(opd, 24)


def enc_br(opc: int, cond: int, off20: int) -> int:
    opd = (u(cond, 4) << 20) | u(off20, 20)
    return (u(opc, 8) << 24) | u(opd, 24)


def enc_brcc(opc: int, cond: int, rs1: int, rs2: int, off12: int) -> int:
    opd = (u(cond, 4) << 20) | (u(rs1, 4) << 16) | (u(rs2, 4) << 12) | u(off12, 12)
    return (u(opc, 8) << 24) | u(opd, 24)


def enc_j(opc: int, off24: int) -> int:
    return (u(opc, 8) << 24) | u(off24, 24)


OP_NOP = 0x00
OP_ADD = 0x10
OP_SUB = 0x11
OP_AND = 0x12
OP_OR = 0x13
OP_XOR = 0x14
OP_SHL = 0x15
OP_SHR = 0x16
OP_SAR = 0x17
OP_SLT = 0x18
OP_SLTU = 0x19
OP_MOV = 0x1A
OP_CMOV = 0x1B

OP_ADDI = 0x20
OP_ANDI = 0x21
OP_ORI = 0x22
OP_XORI = 0x23
OP_SHLI = 0x24
OP_SHRI = 0x25
OP_SARI = 0x26
OP_SLTI = 0x27
OP_SLTIU = 0x28

OP_LUI = 0x30
OP_MOVI = 0x31
OP_ORI20 = 0x32

OP_LW = 0x40
OP_LH = 0x41
OP_LHU = 0x42
OP_LB = 0x43
OP_LBU = 0x44
OP_SW = 0x48
OP_SH = 0x49
OP_SB = 0x4A

OP_CMP = 0x50
OP_CMPI = 0x51
OP_BCC = 0x60
OP_BRCC = 0x61

OP_J = 0x70
OP_CALL = 0x71
OP_RET = 0x72
OP_JR = 0x73
OP_CALLR = 0x74
OP_PUSH = 0x75
OP_POP = 0x76

OP_INB = 0x80
OP_OUTB = 0x81

C_EQ = 0x0
C_NE = 0x1
C_LT = 0x2
C_GT = 0x6


@dataclass
class Fixup:
    kind: str
    index: int
    label: str
    extra0: int = 0
    extra1: int = 0
    extra2: int = 0


class Asm:
    def __init__(self) -> None:
        self.code: list[int] = []
        self.labels: dict[str, int] = {}
        self.fixups: list[Fixup] = []
        self._uid = 0

    def pc_word(self) -> int:
        return len(self.code)

    def emit(self, w: int) -> None:
        self.code.append(u(w, 32))

    def label(self, name: str) -> None:
        self.labels[name] = self.pc_word()

    def uniq(self, prefix: str) -> str:
        self._uid += 1
        return f"{prefix}_{self._uid}"

    def j(self, opc: int, label: str) -> None:
        idx = self.pc_word()
        self.emit(enc_j(opc, 0))
        self.fixups.append(Fixup("j", idx, label, opc))

    def bcc(self, cond: int, label: str) -> None:
        idx = self.pc_word()
        self.emit(enc_br(OP_BCC, cond, 0))
        self.fixups.append(Fixup("bcc", idx, label, cond))

    def brcc(self, cond: int, rs1: int, rs2: int, label: str) -> None:
        idx = self.pc_word()
        self.emit(enc_brcc(OP_BRCC, cond, rs1, rs2, 0))
        self.fixups.append(Fixup("brcc", idx, label, cond, rs1, rs2))

    def movi_label(self, rd: int, label: str) -> None:
        idx = self.pc_word()
        self.emit(enc_u(OP_MOVI, rd, 0))
        self.fixups.append(Fixup("movi_abs", idx, label, rd))

    def patch(self) -> None:
        for f in self.fixups:
            src = f.index
            if f.label not in self.labels:
                raise ValueError(f"undefined label: {f.label}")
            dst = self.labels[f.label]
            off = dst - (src + 1)

            if f.kind == "j":
                if not (-(1 << 23) <= off < (1 << 23)):
                    raise ValueError(f"J off24 overflow: {off}")
                self.code[f.index] = enc_j(f.extra0, off)
            elif f.kind == "bcc":
                if not (-(1 << 19) <= off < (1 << 19)):
                    raise ValueError(f"BCC off20 overflow: {off}")
                self.code[f.index] = enc_br(OP_BCC, f.extra0, off)
            elif f.kind == "brcc":
                if not (-(1 << 11) <= off < (1 << 11)):
                    raise ValueError(f"BRCC off12 overflow: {off}")
                self.code[f.index] = enc_brcc(OP_BRCC, f.extra0, f.extra1, f.extra2, off)
            elif f.kind == "movi_abs":
                abs_addr = dst * 4
                if not (-(1 << 19) <= abs_addr < (1 << 19)):
                    raise ValueError(f"MOVI abs20 overflow: {abs_addr}")
                self.code[f.index] = enc_u(OP_MOVI, f.extra0, abs_addr)
            else:
                raise ValueError(f"unknown fixup kind: {f.kind}")


def li(a: Asm, rd: int, imm: int) -> None:
    if -(1 << 19) <= imm < (1 << 19):
        a.emit(enc_u(OP_MOVI, rd, imm))
    else:
        hi20 = (imm >> 12) & 0xFFFFF
        lo12 = imm & 0xFFF
        a.emit(enc_u(OP_LUI, rd, hi20))
        a.emit(enc_u(OP_ORI20, rd, lo12))


def check_reg_imm(a: Asm, reg: int, imm: int) -> None:
    ok = a.uniq("ok")
    li(a, 14, imm)
    a.emit(enc_r3(OP_CMP, 0, reg, 14))
    a.bcc(C_EQ, ok)
    a.j(OP_J, "fail")
    a.label(ok)


def check_reg_reg(a: Asm, r1: int, r2: int) -> None:
    ok = a.uniq("ok")
    a.emit(enc_r3(OP_CMP, 0, r1, r2))
    a.bcc(C_EQ, ok)
    a.j(OP_J, "fail")
    a.label(ok)


def mark(a: Asm, code: int) -> None:
    li(a, 11, code)
    a.emit(enc_ri(OP_OUTB, 11, 0, 0x00F0))


def main() -> None:
    a = Asm()

    li(a, 15, 0x1000)
    a.emit(enc_j(OP_NOP, 0))
    mark(a, 0x01)

    li(a, 1, 5)
    li(a, 2, 7)
    a.emit(enc_r3(OP_ADD, 3, 1, 2))
    check_reg_imm(a, 3, 12)
    a.emit(enc_r3(OP_SUB, 3, 2, 1))
    check_reg_imm(a, 3, 2)

    li(a, 1, 0x6C)
    li(a, 2, 0x3A)
    a.emit(enc_r3(OP_AND, 3, 1, 2))
    check_reg_imm(a, 3, 0x28)
    a.emit(enc_r3(OP_OR, 3, 1, 2))
    check_reg_imm(a, 3, 0x7E)
    a.emit(enc_r3(OP_XOR, 3, 1, 2))
    check_reg_imm(a, 3, 0x56)

    li(a, 1, 3)
    li(a, 2, 4)
    a.emit(enc_r3(OP_SHL, 3, 1, 2))
    check_reg_imm(a, 3, 48)

    li(a, 1, 0x80)
    li(a, 2, 3)
    a.emit(enc_r3(OP_SHR, 3, 1, 2))
    check_reg_imm(a, 3, 0x10)

    li(a, 1, -16)
    li(a, 2, 2)
    a.emit(enc_r3(OP_SAR, 3, 1, 2))
    check_reg_imm(a, 3, -4)

    li(a, 1, -1)
    li(a, 2, 1)
    a.emit(enc_r3(OP_SLT, 3, 1, 2))
    check_reg_imm(a, 3, 1)
    a.emit(enc_r3(OP_SLTU, 3, 1, 2))
    check_reg_imm(a, 3, 0)
    a.emit(enc_r3(OP_MOV, 4, 2, 0))
    check_reg_imm(a, 4, 1)
    mark(a, 0x02)

    a.emit(enc_ri(OP_ADDI, 5, 0, 10))
    check_reg_imm(a, 5, 10)
    a.emit(enc_ri(OP_ANDI, 5, 5, 6))
    check_reg_imm(a, 5, 2)
    a.emit(enc_ri(OP_ORI, 5, 5, 8))
    check_reg_imm(a, 5, 10)
    a.emit(enc_ri(OP_XORI, 5, 5, 3))
    check_reg_imm(a, 5, 9)
    a.emit(enc_ri(OP_SHLI, 5, 5, 1))
    check_reg_imm(a, 5, 18)
    a.emit(enc_ri(OP_SHRI, 5, 5, 1))
    check_reg_imm(a, 5, 9)
    a.emit(enc_ri(OP_SARI, 5, 5, 1))
    check_reg_imm(a, 5, 4)
    a.emit(enc_ri(OP_SLTI, 6, 5, 5))
    check_reg_imm(a, 6, 1)
    a.emit(enc_ri(OP_SLTIU, 6, 5, 4))
    check_reg_imm(a, 6, 0)
    mark(a, 0x03)

    a.emit(enc_u(OP_LUI, 7, 0x12345))
    check_reg_imm(a, 7, 0x12345000)
    a.emit(enc_u(OP_MOVI, 8, -12345))
    check_reg_imm(a, 8, -12345)
    a.emit(enc_u(OP_ORI20, 7, 0x678))
    check_reg_imm(a, 7, 0x12345678)
    mark(a, 0x04)

    li(a, 1, 10)
    li(a, 2, 10)
    a.emit(enc_r3(OP_CMP, 0, 1, 2))
    ok_cmp = a.uniq("ok_cmp")
    a.bcc(C_EQ, ok_cmp)
    a.j(OP_J, "fail")
    a.label(ok_cmp)
    a.emit(enc_ri(OP_CMPI, 0, 1, 9))
    ok_cmpi = a.uniq("ok_cmpi")
    a.bcc(C_GT, ok_cmpi)
    a.j(OP_J, "fail")
    a.label(ok_cmpi)

    li(a, 9, 0)
    a.emit(enc_r3(OP_CMP, 0, 1, 2))
    a.emit(enc_br(OP_CMOV, C_EQ, (9 << 16) | (2 << 12)))
    check_reg_imm(a, 9, 10)
    a.emit(enc_r3(OP_CMP, 0, 1, 2))
    a.emit(enc_br(OP_CMOV, C_NE, (9 << 16) | (5 << 12)))
    check_reg_imm(a, 9, 10)
    mark(a, 0x05)

    li(a, 1, 3)
    li(a, 2, 3)
    a.brcc(C_EQ, 1, 2, "brcc_eq_ok")
    a.j(OP_J, "fail")
    a.label("brcc_eq_ok")
    li(a, 1, -2)
    li(a, 2, 1)
    a.brcc(C_LT, 1, 2, "brcc_lt_ok")
    a.j(OP_J, "fail")
    a.label("brcc_lt_ok")
    mark(a, 0x06)

    a.j(OP_J, "j_ok")
    a.j(OP_J, "fail")
    a.label("j_ok")

    a.movi_label(13, "jr_target")
    a.emit(enc_ri(OP_JR, 0, 13, 0))
    a.j(OP_J, "fail")
    a.label("jr_target")
    mark(a, 0x07)

    li(a, 10, 41)
    a.j(OP_CALL, "sub_call")
    check_reg_imm(a, 10, 42)

    a.movi_label(13, "sub_callr")
    a.emit(enc_ri(OP_CALLR, 0, 13, 0))
    check_reg_imm(a, 10, 44)
    mark(a, 0x08)

    li(a, 11, 0xABCD)
    a.emit(enc_ri(OP_PUSH, 0, 11, 0))
    li(a, 11, 0)
    a.emit(enc_ri(OP_POP, 12, 0, 0))
    check_reg_imm(a, 12, 0xABCD)
    mark(a, 0x09)

    li(a, 1, 0x2000)
    li(a, 2, 0x80FF)
    a.emit(enc_ri(OP_SW, 2, 1, 0))
    a.emit(enc_ri(OP_LW, 3, 1, 0))
    check_reg_imm(a, 3, 0x80FF)
    a.emit(enc_ri(OP_LH, 4, 1, 0))
    check_reg_imm(a, 4, -32513)
    a.emit(enc_ri(OP_LHU, 5, 1, 0))
    check_reg_imm(a, 5, 0x80FF)
    a.emit(enc_ri(OP_LB, 6, 1, 0))
    check_reg_imm(a, 6, -1)
    a.emit(enc_ri(OP_LBU, 7, 1, 0))
    check_reg_imm(a, 7, 0xFF)

    li(a, 8, 0x1234)
    a.emit(enc_ri(OP_SH, 8, 1, 4))
    a.emit(enc_ri(OP_LH, 9, 1, 4))
    check_reg_imm(a, 9, 0x1234)
    a.emit(enc_ri(OP_LHU, 9, 1, 4))
    check_reg_imm(a, 9, 0x1234)

    li(a, 8, 0x80)
    a.emit(enc_ri(OP_SB, 8, 1, 6))
    a.emit(enc_ri(OP_LB, 9, 1, 6))
    check_reg_imm(a, 9, -128)
    a.emit(enc_ri(OP_LBU, 9, 1, 6))
    check_reg_imm(a, 9, 0x80)
    mark(a, 0x0A)

    a.emit(enc_ri(OP_INB, 10, 0, 2))
    check_reg_imm(a, 10, 0xA5)
    mark(a, 0x0B)

    li(a, 11, 0x55)
    a.emit(enc_ri(OP_OUTB, 11, 0, 0x00AA))
    a.label("pass_loop")
    a.j(OP_J, "pass_loop")

    a.label("sub_call")
    a.emit(enc_ri(OP_ADDI, 10, 10, 1))
    a.emit((OP_RET << 24))

    a.label("sub_callr")
    a.emit(enc_ri(OP_ADDI, 10, 10, 2))
    a.emit((OP_RET << 24))

    a.label("fail")
    li(a, 11, 0xEE)
    a.emit(enc_ri(OP_OUTB, 11, 0, 0x00FE))
    a.label("fail_loop")
    a.j(OP_J, "fail_loop")

    a.patch()

    with open("prog_allops.hex", "w", encoding="ascii") as f:
        f.write("# all-opcode self-check program\n")
        for w in a.code:
            f.write(f"{w:08X}\n")

    print("wrote prog_allops.hex with", len(a.code), "words")


if __name__ == "__main__":
    main()
