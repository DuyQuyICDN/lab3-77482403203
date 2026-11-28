# Lab 3 — Oral defense notes

Use these as explanation prompts, not as a script to memorize. Be ready to reproduce each diagnosis in Vim and the terminal.

## Makefile

**1. Why does `make` report `missing separator`?**  
GNU Make expects every recipe command to begin with a literal TAB. Spaces are not equivalent. `:set list` in Vim makes the difference visible (`^I` for TAB).

**2. Why did Verilator receive no RTL source file?**  
The Makefile searched `rtl/*.v`, but the design file is `rtl/mul16.sv`. `$(wildcard ...)` returns an empty string when no file matches, so the expanded command omitted the source path.

**3. Why execute `V$(TB_TOP)` rather than `V$(TOP)`?**  
The Verilator binary name follows the selected top module. The simulation top is `tb_mul16_smoke`; `mul16` is the DUT instantiated by the testbench.

**4. Why add `clean` to `.PHONY`?**  
Without `.PHONY`, Make treats `clean` as a file target. A real file named `clean` can make the recipe appear up to date and prevent cleanup.

## SystemVerilog ports

**5. Why is `[W:0]` wrong for an operand of width W?**  
The range is inclusive and contains W+1 bits. The correct range is `[W-1:0]`, which contains exactly W bits.

**6. Why is the product port `[2*W-1:0]`?**  
The product of two unsigned W-bit operands requires up to 2W bits.

**7. Why did `make lint` not detect a wrong port name?**  
Linting the RTL alone does not compare its port names against the testbench instance. Compiling the testbench exposes missing named pins.

**8. Why use `logic` for the ports?**  
The supplied specification explicitly requires every port to use `logic`. A tool may accept other legal SystemVerilog data types, so this is also a specification-conformance check, not only a syntax fix.

## Tcl and evidence

**9. Why did the parser find no logs?**  
The files end in `.log`, but the glob pattern searched for `.txt`.

**10. Why use `incr` instead of `set total $total + $value`?**  
Tcl's `set` assigns a value; it does not evaluate infix arithmetic. `incr total $value` performs integer accumulation.

**11. Why use double quotes for the PASS summary?**  
Tcl performs variable and command substitution inside double quotes. Braces preserve the contents literally.

**12. Why must the FAIL regular expression include `/206`?**  
The log format is `FAIL: 103/206 phep nhan sai`. A pattern that expects the count immediately before the text does not match the actual line.

## Git governance

**13. Why use a branch for Tcl work?**  
It isolates a related change set and keeps `main` stable until the branch is reviewed and merged.

**14. Why use `--no-ff`?**  
It records an explicit merge commit, preserving the fact that the Tcl work was integrated as a branch.

**15. What does a README merge conflict mean?**  
Both local and remote histories changed overlapping content. Git cannot safely choose one version; the engineer inspects conflict markers, edits the intended final content, stages it and commits the merge.

**16. What is the purpose of `moc-lab3`?**  
It is an annotated, stable reference to the accepted Lab 3 commit. It should only be created after the release gate passes.
