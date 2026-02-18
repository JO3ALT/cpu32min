#!/usr/bin/env python3
import re
import sys
from pathlib import Path


def parse_vhdl(path: Path) -> dict[str, int]:
    out: dict[str, int] = {}
    pat = re.compile(r'constant\s+(OP_[A-Z0-9]+)\s*:\s*std_logic_vector\(7 downto 0\)\s*:=\s*x"([0-9A-Fa-f]{2})"')
    for line in path.read_text(encoding="utf-8").splitlines():
        m = pat.search(line)
        if m:
            out[m.group(1)] = int(m.group(2), 16)
    return out


def parse_rust(path: Path) -> dict[str, int]:
    out: dict[str, int] = {}
    pat = re.compile(r"pub const\s+(OP_[A-Z0-9]+)\s*:\s*u8\s*=\s*0x([0-9A-Fa-f]{2})")
    for line in path.read_text(encoding="utf-8").splitlines():
        m = pat.search(line)
        if m:
            out[m.group(1)] = int(m.group(2), 16)
    return out


def main() -> int:
    root = Path(__file__).resolve().parent
    vhdl_path = root / "cpu32min.vhd"
    rust_path = root.parent / "llvm2cpu32" / "src" / "main.rs"

    if not vhdl_path.exists() or not rust_path.exists():
        print("missing files for comparison")
        return 2

    vhdl = parse_vhdl(vhdl_path)
    rust = parse_rust(rust_path)

    common = sorted(set(vhdl) & set(rust))
    missing_in_rust = sorted(set(vhdl) - set(rust))
    missing_in_vhdl = sorted(set(rust) - set(vhdl))

    mismatches: list[str] = []
    for k in common:
        if vhdl[k] != rust[k]:
            mismatches.append(f"{k}: vhdl=0x{vhdl[k]:02X} rust=0x{rust[k]:02X}")

    if missing_in_rust:
        print("note: rust converter does not define all CPU opcodes:", ", ".join(missing_in_rust))
    if missing_in_vhdl:
        print("missing in vhdl:", ", ".join(missing_in_vhdl))
    if mismatches:
        print("opcode mismatches:")
        for m in mismatches:
            print("  ", m)

    # The converter intentionally supports an ISA subset. Treat only
    # rust-only opcodes or value mismatches as fatal.
    if missing_in_vhdl or mismatches:
        return 1

    print(f"OK: {len(common)} shared opcodes are aligned")
    return 0


if __name__ == "__main__":
    sys.exit(main())
