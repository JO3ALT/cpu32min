#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
rm -f "$ROOT_DIR/work-obj08.cf"

echo "[1/3] Build and run all-opcode self-check"
python3 "$ROOT_DIR/gen_allops_hex.py"
ghdl -a --std=08 "$ROOT_DIR/cpu32min.vhd" "$ROOT_DIR/tb_all_ops.vhd" "$ROOT_DIR/tb_llvm_case.vhd"
ghdl -e --std=08 tb_all_ops
ghdl -r --std=08 tb_all_ops --stop-time=500us

echo "[2/3] Build and run sample program smoke"
python3 "$ROOT_DIR/gen_prog_hex.py"
ghdl -a --std=08 "$ROOT_DIR/tb_cpu32min.vhd"
ghdl -e --std=08 tb_cpu32min
ghdl -r --std=08 tb_cpu32min --stop-time=20us

echo "[3/3] LLVM end-to-end case tests"
if [ -x /home/kamitani/llvm2cpu32/target/release/llvm2cpu32 ] && [ -d /home/kamitani/llvm2cpu32/tests/cases ]; then
  "$ROOT_DIR/run_llvm_cases_vhdl.sh"
else
  echo "skip: llvm2cpu32 binary/cases not found on this runner"
fi
