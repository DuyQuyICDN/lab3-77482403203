# Lab 3 — Engineering workflow for the mul16 RTL repository.
# Run commands from the repository root. "make" prints the command index.

.DEFAULT_GOAL := help
SHELL := /bin/sh

TOP       := mul16
TB_TOP    := tb_mul16_smoke
RTL       := $(wildcard rtl/*.sv)
TB        := $(wildcard tb/*.sv)
PYTHON    ?= python3
TCLSH     ?= tclsh
VERILATOR ?= verilator
IVERILOG  ?= iverilog
VVP       ?= vvp

# Example: make trace A=200 B=7 W=8
A ?= 13
B ?= 11
W ?= 4

.PHONY: help check-tools lint sim sim-icarus wave trace logs logs-check count clean \
        test-model audit verify

help:
	@echo "Lab 3 — Engineering command index"
	@echo "make check-tools  verify required tool availability"
	@echo "make lint         lint RTL with Verilator"
	@echo "make sim          build and run smoke test with Verilator"
	@echo "make sim-icarus   build and run smoke test with Icarus Verilog"
	@echo "make wave         open sim/dump.vcd with GTKWave"
	@echo "make trace        print shift-add model trace (A=$(A) B=$(B) W=$(W))"
	@echo "make logs         aggregate the five supplied simulation logs"
	@echo "make logs-check   verify the expected log totals"
	@echo "make test-model   run Python unit tests for the reference model"
	@echo "make audit        run repository and source consistency checks"
	@echo "make verify       run audit, model tests and log checks"
	@echo "make count        count SystemVerilog source lines"
	@echo "make clean        remove generated simulation files"

check-tools:
	@missing=0; \
	for tool in $(PYTHON) $(TCLSH) $(VERILATOR) $(IVERILOG) $(VVP); do \
		if command -v $$tool >/dev/null 2>&1; then \
			printf "FOUND   %s\n" "$$tool"; \
		else \
			printf "MISSING %s\n" "$$tool"; missing=1; \
		fi; \
	done; \
	test $$missing -eq 0

lint:
	$(VERILATOR) --lint-only -Wall -Wno-fatal --top-module $(TOP) $(RTL)

sim:
	@mkdir -p sim
	$(VERILATOR) --binary --timing --trace -Wno-fatal -j 0 --top-module $(TB_TOP) -Mdir sim/obj $(RTL) $(TB)
	./sim/obj/V$(TB_TOP)

sim/$(TB_TOP).vvp: $(RTL) $(TB)
	@mkdir -p sim
	$(IVERILOG) -g2012 -s $(TB_TOP) -o $@ $^

sim-icarus: sim/$(TB_TOP).vvp
	$(VVP) -n $<

wave:
	gtkwave sim/dump.vcd &

trace:
	$(PYTHON) sw/model/mul_model.py $(A) $(B) --w $(W)

logs:
	$(TCLSH) sw/scripts/tong_hop_log.tcl logs

logs-check:
	@output="$$($(TCLSH) sw/scripts/tong_hop_log.tcl logs)"; \
	printf '%s\n' "$$output"; \
	printf '%s\n' "$$output" | grep -Fq "Tong so phep nhan sai: 191"; \
	printf '%s\n' "$$output" | grep -Fq "So lan PASS: 2/5"; \
	echo "LOG AUDIT: PASS"

test-model:
	$(PYTHON) -m unittest discover -s tests -v

audit:
	$(PYTHON) scripts/audit_repo.py

verify: audit test-model logs-check

count:
	wc -l $(RTL) $(TB)

clean:
	rm -rf sim
