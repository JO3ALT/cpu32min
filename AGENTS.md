# Repository Guidelines

## Project Structure & Module Organization
- `cpu32min.vhd`: CPU core (`cpu32_min_meminit`) with built-in HEX loader.
- `gen_prog_hex.py`: small sample program generator (`prog.hex`).
- `gen_allops_hex.py`: self-check program generator (`prog_allops.hex`) that exercises all opcodes.
- `tb_all_ops.vhd`: strict PASS/FAIL testbench for all-opcode validation.
- `tb_llvm_case.vhd`: testbench for running LLVM-converted case HEX files.
- `run_llvm_cases_vhdl.sh`: end-to-end runner for `../llvm2cpu32/tests/cases`.
- `run_rust_cases_vhdl.sh`: end-to-end runner for `../llvm2cpu32/tests/rust_out/case*.ll`.

## Source Of Truth
- Hardware behavior is authoritative in `cpu32min.vhd`.
- Opcode values/bit fields are authoritative in `cpu32min.vhd` constant and decode definitions.
- This file is a contributor guide; if it conflicts with RTL, update this file to match RTL.
- Converter-specific lowering rules are authoritative in `../llvm2cpu32/SPEC.md`.

## Build, Test, and Development Commands
- `python3 check_opcode_alignment.py`: verify shared opcode values between `cpu32min.vhd` and `../llvm2cpu32/src/main.rs`.
- `python3 gen_prog_hex.py`: regenerate `prog.hex`.
- `python3 gen_allops_hex.py`: regenerate `prog_allops.hex`.
- `ghdl -a --std=08 cpu32min.vhd tb_all_ops.vhd tb_llvm_case.vhd`: analyze design/testbenches.
- `ghdl -e --std=08 tb_all_ops && ghdl -r --std=08 tb_all_ops --stop-time=500us`: run full opcode self-check.
- `./run_llvm_cases_vhdl.sh`: compile LLVM C cases to HEX and verify on VHDL (uses `../llvm2cpu32/target/release/llvm2cpu32`).
- `./run_rust_cases_vhdl.sh`: convert Rust smoke `.ll` outputs and verify on VHDL.

## Coding Style & Naming Conventions
- VHDL: 2-space indent, `snake_case` signals/functions, `UPPER_SNAKE_CASE` opcodes/conds.
- Python: PEP 8 style, `snake_case`, deterministic outputs.
- Generate HEX with uppercase digits (`{w:08X}`) to avoid parser ambiguity.

## CPU Behavior Notes (Current)
- `R15` (SP) is initialized to `0x00001000` in reset.
- `mem_init` runs once after reset release and is handled in the CPU process (single driver for `mem8`).
- Added ISA extensions:
  - `MOV rd, rs` (`OP=0x1A`)
  - `CMOVcc rd, rs` (`OP=0x1B`)
  - `BRcc rs1, rs2, off12` (`OP=0x61`)
- `LOAD` and `POP` writeback is performed directly in `S_WB`.
- LLVM case outputs are written to `out_vhdl/` in this repository (sandbox-safe).

## Testing Guidelines
- Required before merging:
1. `python3 gen_allops_hex.py`
2. `ghdl -a --std=08 cpu32min.vhd tb_all_ops.vhd tb_llvm_case.vhd`
3. `ghdl -r --std=08 tb_all_ops --stop-time=500us` (must report `PASS`)
4. `./run_llvm_cases_vhdl.sh` (current baseline: `pass=20 fail=0`)
5. `../llvm2cpu32/tests/run_rust_cases.sh` (current baseline: `pass=20 fail=0`)
6. `./run_rust_cases_vhdl.sh` (current baseline: `pass=20 fail=0`)

## Release Smoke Sequence
Run this exact sequence for a reproducible teaching release:
1. `cd ../llvm2cpu32 && cargo build --release`
2. `cd ../llvm2cpu32 && tests/run_c_cases.sh`
3. `cd ../llvm2cpu32 && tests/run_rust_cases.sh`
4. `cd /home/kamitani/cpu32min && python3 check_opcode_alignment.py`
5. `cd /home/kamitani/cpu32min && ./ci_smoke.sh`
6. `cd /home/kamitani/cpu32min && ./run_rust_cases_vhdl.sh`

## Known Limitations
- Converter supports a subset ISA/IR path; some CPU opcodes are intentionally not emitted by `llvm2cpu32`.
- Rust `.ll` handling requires LLVM 19 tooling compatibility (`--llvm-as llvm-as-19` as needed).
- Rust smoke inputs assume `panic=abort` and `overflow-checks=off` in `../llvm2cpu32/tests/run_rust_cases.sh`.
- Result checking in VHDL harness patches `main` `ret` to `OUTB r1, 0x00A0` for automated pass/fail observation.

## Release Baseline
- Verified date: `2026-02-18`.
- Tool versions:
  - `GHDL 1.0.0`
  - `clang 14.0.0`
  - `rustc 1.84.0`
  - `llvm-as 19.1.7`
  - `Python 3.10.12`
- Recommended release tag format: `vX.Y-teaching` (example: `v1.0-teaching`).
- Tagging is performed in `../llvm2cpu32` after creating the first commit (`HEAD` required).
