# Verification report — Lab 3 engineering baseline

**Audit date:** 2026-11-28  
**Scope:** supplied Lab 3 starter, source fixes, Python reference model, Tcl log aggregation and Git history.

## 1. Environment used for this review

| Tool | Version / availability |
|---|---|
| Git | 2.47.3 |
| GNU Make | 4.4.1 |
| Python | 3.13.5 |
| Tclsh | 8.6.16 |
| Verilator | Not installed in review sandbox |
| Icarus Verilog / vvp | Not installed in review sandbox |
| GTKWave | Not checked / not required for static review |

## 2. Checks actually executed

| Check | Result | Evidence |
|---|---|---|
| Reconstructed source tree | PASS | Required source files and all five logs present |
| `make` help | PASS | Makefile parses and prints command index |
| `make test-model` | PASS | 4 Python unit tests, including deterministic vectors across W=1,2,4,8,16 |
| `make trace A=13 B=11 W=4` | PASS | Product 143, model says `DUNG` |
| `make trace A=3 B=0x8001 W=16` | PASS | Product 98307 (`0x18003`), model says `DUNG` |
| `make logs` | PASS | 191 failing multiplications; 2 PASS runs out of 5 |
| `make audit` | PASS | Static RTL/Makefile/Tcl/repository checks |
| Git fix history | PASS | 12 isolated fix commits |
| Git integration history | PASS | `sua-tcl` non-fast-forward merge and README conflict-resolution merge |
| Tracked build artifacts | PASS | No `sim/`, `.vcd`, `.vvp` or stray `clean` tracked |

## 3. Checks blocked by this review environment

| Check | Status | Reason |
|---|---|---|
| `make lint` | NOT RUN | Verilator is not installed in this sandbox |
| `make sim` | NOT RUN | Verilator is not installed |
| `make sim-icarus` | NOT RUN | Icarus Verilog and `vvp` are not installed |
| GTKWave waveform inspection | NOT RUN | No HDL simulation binary was available to generate a VCD |

These are not reported as PASS. Run them on the target Ubuntu/WSL toolchain before creating the submission tag.

## 4. Important functional boundary

The supplied RTL is intentionally a stub. Its `req_ready` and `resp_valid` outputs remain low, so the testbench is expected to print:

`FAIL: het thoi gian sau 0 phep nhan ...`

This matches the instructor's Lab 3 acceptance procedure. The actual multiplier FSM/datapath belongs to the subsequent multiplier lab. This review does not claim the multiplier is functionally implemented.

## 5. Expected Tcl aggregation

The five supplied logs must produce:

```text
run_01.log  a1f3c09  TREO  -
run_02.log  5be2d14  FAIL  103
run_03.log  5be2d14  FAIL  88
run_04.log  c7e90aa  PASS  0
run_05.log  c7e90aa  PASS  0
Tong so phep nhan sai: 191
So lan PASS: 2/5
```

## 6. Release decision

**NOT RELEASED**

The source/data/Git checks pass, but the HDL toolchain gates remain unverified in this sandbox. The repository includes `scripts/finalize_release.sh`; it refuses to create `moc-lab3` until all required tool checks pass on the target host and the working tree is clean.

## Actual WSL Verification - 2026-11-28

| Check | Observed result |
|---|---|
| Platform | Ubuntu 24.04 WSL2 |
| Verilator | 5.055 development |
| Icarus Verilog | 14.0 development |
| Python | 3.12.3 |
| Repository audit | PASS |
| Python unit tests | 4/4 PASS |
| Verilator lint | No errors; unused-signal warnings |
| Verilator simulation | Expected timeout |
| Icarus simulation | Expected timeout |
| Python trace 13 x 11 | 143 |
| Python trace 3 x 0x8001 | 98307 |
| Supplied log aggregation | 191 errors; 2/5 PASS |
| Git working tree | Clean |
| Git integrity | No corruption reported |
| Tracked simulation artifacts | None |

The RTL multiplier remains a stub.
The expected timeout does not establish functional correctness.
