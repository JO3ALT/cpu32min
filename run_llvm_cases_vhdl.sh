#!/usr/bin/env bash
set -euo pipefail

CPU_DIR="$(cd "$(dirname "$0")" && pwd)"
LLVM_DIR="/home/kamitani/llvm2cpu32"
BIN="$LLVM_DIR/target/release/llvm2cpu32"
CASES_DIR="$LLVM_DIR/tests/cases"
OUT_DIR="$CPU_DIR/out_vhdl"

mkdir -p "$OUT_DIR"

if ! command -v clang >/dev/null 2>&1; then
  echo "clang not found" >&2
  exit 1
fi
if ! command -v ghdl >/dev/null 2>&1; then
  echo "ghdl not found" >&2
  exit 1
fi
if [ ! -x "$BIN" ]; then
  echo "converter binary not found: $BIN" >&2
  exit 1
fi

# Avoid duplicate-library warnings when rerunning locally.
rm -f "$CPU_DIR/work-obj08.cf"
ghdl -a --std=08 "$CPU_DIR/cpu32min.vhd" "$CPU_DIR/tb_llvm_case.vhd"
ghdl -e --std=08 tb_llvm_case

pass=0
fail=0

for cfile in "$CASES_DIR"/*.c; do
  base="$(basename "$cfile" .c)"
  ll="$OUT_DIR/$base.ll"
  asm="$OUT_DIR/$base.asm"
  hex="$OUT_DIR/$base.hex"
  hex_tb="$OUT_DIR/$base.tb.hex"
  log="$OUT_DIR/$base.sim.log"

  echo "== $base =="

  clang -O0 -S -emit-llvm "$cfile" -o "$ll"
  "$BIN" "$ll" -o "$hex" --asm-output "$asm" >/dev/null

  python3 - "$asm" "$hex" "$hex_tb" <<'PY'
import re
import sys
from pathlib import Path

asm = Path(sys.argv[1]).read_text().splitlines()
hex_lines = Path(sys.argv[2]).read_text().splitlines()
out_path = Path(sys.argv[3])

in_main = False
ret_addr = None

for line in asm:
    if line.startswith("fn.main:"):
        in_main = True
        continue
    if in_main and line.startswith("fn.") and not line.startswith("fn.main:"):
        break
    if not in_main:
        continue
    m = re.search(r'^\s*([0-9a-fA-F]{8}):\s+[0-9a-fA-F]{8}\s+ret\b', line)
    if m:
        ret_addr = int(m.group(1), 16)

if ret_addr is None:
    print("no ret found in fn.main", file=sys.stderr)
    sys.exit(2)

words = []
for line in hex_lines:
    s = line.strip()
    if not s or s.startswith("#"):
        continue
    words.append(int(s, 16))

idx = ret_addr // 4
if idx < 0 or idx >= len(words):
    print(f"ret index out of range: {idx}", file=sys.stderr)
    sys.exit(3)

# OUTB r1, port 0x00A0
words[idx] = 0x811000A0

with out_path.open("w", encoding="ascii") as f:
    f.write("# patched: main ret -> outb r1,0x00A0\n")
    for w in words:
        f.write(f"{w:08X}\n")
PY

  if ghdl -r --std=08 tb_llvm_case -gG_MEM_FILE="$hex_tb" --stop-time=500us >"$log" 2>&1; then
    echo "vhdl: pass"
    pass=$((pass + 1))
  else
    echo "vhdl: fail (see $log)"
    fail=$((fail + 1))
  fi
done

echo ""
echo "summary: pass=$pass fail=$fail"
if [ "$fail" -ne 0 ]; then
  exit 1
fi
