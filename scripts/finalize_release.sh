#!/usr/bin/env bash
# Create the instructor-required moc-lab3 tag only after every gate passes.
set -euo pipefail

fail() { echo "RELEASE BLOCKED: $*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || fail "missing required tool: $1"; }

for tool in git make python3 tclsh verilator iverilog vvp; do need "$tool"; done

echo "[1/8] Static, Python and Tcl checks"
make verify

echo "[2/8] Verilator lint"
lint_output="$(make lint 2>&1)" || { printf '%s\n' "$lint_output"; fail "make lint returned non-zero"; }
printf '%s\n' "$lint_output"
if printf '%s\n' "$lint_output" | grep -q '%Error'; then
    fail "Verilator reported %Error"
fi

echo "[3/8] Verilator smoke simulation (timeout is expected for the Lab 3 stub)"
sim_output="$(make sim 2>&1)" || { printf '%s\n' "$sim_output"; fail "make sim returned non-zero"; }
printf '%s\n' "$sim_output"
printf '%s\n' "$sim_output" | grep -Fq "FAIL: het thoi gian sau 0 phep nhan" \
    || fail "Verilator smoke test did not show the expected 0-operation timeout"

echo "[4/8] Icarus smoke simulation (timeout is expected for the Lab 3 stub)"
icarus_output="$(make sim-icarus 2>&1)" || { printf '%s\n' "$icarus_output"; fail "make sim-icarus returned non-zero"; }
printf '%s\n' "$icarus_output"
printf '%s\n' "$icarus_output" | grep -Fq "FAIL: het thoi gian sau 0 phep nhan" \
    || fail "Icarus smoke test did not show the expected 0-operation timeout"

echo "[5/8] Required arithmetic trace"
trace_output="$(make trace A=13 B=11 W=4 2>&1)"
printf '%s\n' "$trace_output"
printf '%s\n' "$trace_output" | grep -Fq "143" || fail "13 x 11 trace mismatch"
printf '%s\n' "$trace_output" | grep -Fq "DUNG" || fail "reference model mismatch"
trace_edge_output="$(make trace A=3 B=0x8001 W=16 2>&1)"
printf '%s\n' "$trace_edge_output"
printf '%s\n' "$trace_edge_output" | grep -Fq "98307" || fail "3 x 0x8001 trace mismatch"
printf '%s\n' "$trace_edge_output" | grep -Fq "DUNG" || fail "edge-case reference model mismatch"

echo "[6/8] Required log summary"
logs_output="$(make logs 2>&1)"
printf '%s\n' "$logs_output"
printf '%s\n' "$logs_output" | grep -Fq "Tong so phep nhan sai: 191" || fail "log error total mismatch"
printf '%s\n' "$logs_output" | grep -Fq "So lan PASS: 2/5" || fail "PASS count mismatch"

echo "[7/8] Clean generated output and verify repository hygiene"
make clean
git diff --quiet || fail "working tree has unstaged changes"
git diff --cached --quiet || fail "index has staged changes"
[[ -z "$(git status --porcelain)" ]] || fail "working tree is not clean"
if git ls-files | grep -Eq '(^sim/|\.vvp$|\.vcd$|^clean$)'; then
    fail "generated files or stray clean file are tracked"
fi

echo "[8/8] Create annotated submission tag"
if git rev-parse -q --verify "refs/tags/moc-lab3" >/dev/null; then
    fail "tag moc-lab3 already exists; inspect before replacing"
fi
git tag -a moc-lab3 -m "Moc khoi dau cho lab bo nhan"
echo "RELEASE GATE: PASS"
echo "Next step after configuring the real GitHub remote: git push origin moc-lab3"
