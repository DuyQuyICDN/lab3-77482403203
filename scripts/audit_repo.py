#!/usr/bin/env python3
"""Static and data-integrity audit for the Lab 3 repository."""
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def read(path):
    return (ROOT / path).read_text(encoding="utf-8")


def require(condition, message):
    if not condition:
        raise SystemExit(f"FAIL: {message}")
    print(f"PASS: {message}")


def main():
    required = [
        "Makefile", "README.md", ".gitignore", "rtl/mul16.sv",
        "tb/tb_mul16_smoke.sv", "sw/model/mul_model.py",
        "sw/scripts/tong_hop_log.tcl", "doc/dac-ta.md",
        "logs/run_01.log", "logs/run_02.log", "logs/run_03.log",
        "logs/run_04.log", "logs/run_05.log",
        "tests/test_mul_model.py", "scripts/finalize_release.sh",
    ]
    for item in required:
        require((ROOT / item).is_file(), f"required file exists: {item}")

    mk = read("Makefile")
    require("rtl/*.sv" in mk and "rtl/*.v" not in mk,
            "Makefile discovers SystemVerilog source files")
    require("V$(TB_TOP)" in mk and "V$(TOP)" not in mk,
            "simulation target executes the testbench binary")
    phony = next((line for line in mk.splitlines() if line.startswith(".PHONY:")), "")
    require("clean" in phony.split(), "clean is declared phony")
    first_help_recipe = mk.split("help:", 1)[1].splitlines()[1]
    require(first_help_recipe.startswith("\t"), "Makefile help recipe begins with TAB")
    require(not (ROOT / "clean").exists(), "stray file named clean has been removed")

    rtl = read("rtl/mul16.sv")
    for port in ("clk", "rst", "req_valid", "req_ready", "a", "b",
                 "resp_valid", "resp_ready", "p"):
        require(re.search(rf"\b{port}\b", rtl) is not None, f"RTL contains specified port {port}")
    require(re.search(r"input\s+logic\s+\[W-1:0\]\s+a", rtl) is not None,
            "operand a is W bits")
    require(re.search(r"output\s+logic\s+\[2\*W-1:0\]\s+p", rtl) is not None,
            "product p is 2W bits")
    require(re.search(r"\b(reset|prod)\b", rtl) is None,
            "legacy port names reset/prod are absent")
    require(re.search(r"\b(wire|reg)\b", rtl) is None,
            "all RTL ports use logic as required by the specification")

    tcl = read("sw/scripts/tong_hop_log.tcl")
    require("$thu_muc/*.log" in tcl, "Tcl parser searches .log files")
    require("incr tong $sai" in tcl, "Tcl uses incr for numeric accumulation")
    require('puts "So lan PASS:' in tcl, "Tcl interpolates final PASS summary")
    require(r"([0-9]+)/[0-9]+ phep nhan sai" in tcl,
            "Tcl regex parses FAIL numerator and denominator")

    log_run = subprocess.run(
        ["tclsh", "sw/scripts/tong_hop_log.tcl", "logs"],
        cwd=ROOT, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT
    )
    require(log_run.returncode == 0, "Tcl log aggregation exits successfully")
    require("Tong so phep nhan sai: 191" in log_run.stdout,
            "log aggregate equals 191 failing multiplications")
    require("So lan PASS: 2/5" in log_run.stdout,
            "log aggregate equals 2 PASS runs out of 5")

    model_run = subprocess.run(
        [sys.executable, "sw/model/mul_model.py", "13", "11", "--w", "4"],
        cwd=ROOT, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT
    )
    require(model_run.returncode == 0 and "143" in model_run.stdout and "DUNG" in model_run.stdout,
            "reference model returns 13 x 11 = 143")

    tracked = subprocess.run(
        ["git", "ls-files"], cwd=ROOT, text=True, stdout=subprocess.PIPE, check=True
    ).stdout.splitlines()
    forbidden = [p for p in tracked if p.startswith("sim/") or p.endswith((".vcd", ".vvp")) or p == "clean"]
    require(not forbidden, "generated simulation artifacts and stray clean file are not tracked")

    subjects = subprocess.run(
        ["git", "log", "--format=%s"], cwd=ROOT, text=True,
        stdout=subprocess.PIPE, check=True
    ).stdout
    expected_fixes = [
        "Makefile: thay 4 dau cach bang Tab o recipe help",
        "Makefile: wildcard RTL phai tim tep .sv",
        "RTL: them dau phay sau cong b de hoan tat port list",
        "RTL: doi reset thanh rst va prod thanh p theo dac ta",
        "RTL: sua a thanh W bit va p thanh 2W bit",
        "RTL: chuan hoa kieu cong sang logic theo dac ta",
        "Makefile: chay binary V$(TB_TOP) cua testbench",
        "Makefile: them clean vao PHONY va xoa file clean thua",
        "Tcl: tim tep log co duoi .log",
        "Tcl: dung incr de cong so phep nhan sai",
        "Tcl: dung ngoac kep de noi suy dong tong ket PASS",
        "Tcl: sua regexp doc so loi dang FAIL n tren tong",
    ]
    for subject in expected_fixes:
        require(subject in subjects, f"Git history contains isolated fix: {subject}")

    merge_count = subprocess.run(
        ["git", "rev-list", "--count", "--merges", "HEAD"],
        cwd=ROOT, text=True, stdout=subprocess.PIPE, check=True
    ).stdout.strip()
    require(int(merge_count) >= 2, "Git history contains both planned merge commits")

    print("\nAUDIT RESULT: PASS (static/source/data checks only)")
    print("HDL lint/simulation require Verilator and Icarus Verilog on the target WSL host.")


if __name__ == "__main__":
    main()
