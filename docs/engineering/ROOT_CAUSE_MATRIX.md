# Root-cause matrix — Lab 3

| Stage | Symptom / evidence | Root cause | Corrective action | Verification |
|---|---|---|---|---|
| 1 | `Makefile:17: missing separator` | Recipe begins with spaces | Replace four spaces with a literal TAB | `make` parses and prints help |
| 2 | Verilator receives no RTL file | `wildcard` searches `rtl/*.v`; source is `.sv` | Change pattern to `rtl/*.sv` | `make -p -n lint`; inspect expanded command |
| 3a | Verilator syntax error at next port | Missing comma after port `b` | Add comma to complete ANSI port list | `make lint` on target host |
| 3b | `PINNOTFOUND` for `rst` and `p` | RTL uses legacy names `reset` and `prod` | Rename ports to `rst` and `p` | Compile testbench with `make sim` |
| 3c | WIDTH warnings for `a` and `p` | Inclusive range `[W:0]` is W+1 bits; product only W bits | Use `[W-1:0]` for `a`, `[2*W-1:0]` for `p` | Check width warnings and port table |
| 3d | Type mismatch against written specification | Ports use `wire` / `reg` | Use `logic` for all ports | Static audit and target-host lint |
| 4 | `No such file or directory` for `Vmul16` | Verilator built the testbench top, but Makefile ran DUT top | Execute `V$(TB_TOP)` | Binary path matches `tb_mul16_smoke` |
| 5 | `make clean` says target is up to date | `clean` is not phony and a file named `clean` exists | Add `clean` to `.PHONY`; remove stray file | `make clean`; check `sim/` absent |
| 6a | Tcl reports no log files | Glob searches `*.txt`, files are `*.log` | Change glob to `*.log` | Tcl enumerates five logs |
| 6b | Tcl `wrong # args` from `set` | Tcl `set` assigns; it does not evaluate infix arithmetic | Use `incr tong $sai` | Aggregate proceeds without Tcl error |
| 6c | Summary prints `$so_pass/[llength $files]` literally | Braces suppress substitution | Use double quotes | Summary shows `2/5` |
| 6d | FAIL rows show unknown and total remains zero | Regex omits `/206` denominator from actual line | Match `FAIL: n/total phep nhan sai` | Exact total is 191 |

## Scope note

The table documents the instructor's twelve isolated corrections. The RTL remains a stub in this lab; a timeout after zero completed multiplications is expected and is not counted as a functional multiplier pass.
