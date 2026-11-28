# Engineering decisions

## D-001 — Preserve the Lab 3 RTL stub

**Decision:** Do not implement the multiplier FSM/datapath in Lab 3.

**Reason:** The instructor's acceptance procedure explicitly expects `make sim` and `make sim-icarus` to report a timeout after zero multiplications. The RTL implementation belongs to subsequent multiplier labs.

**Consequence:** A smoke-test timeout is expected at this stage. It must be described accurately and must not be reported as a functional PASS.

## D-002 — Preserve instructor-provided evidence

**Decision:** Keep `logs/run_01.log` through `logs/run_05.log` and `doc/dac-ta.md` unchanged.

**Reason:** They are the source evidence for the Tcl aggregation and the port contract.

## D-003 — Separate bug fixes into reviewable commits

**Decision:** Keep the 12 prescribed fixes in separate commits and use a dedicated `sua-tcl` branch.

**Reason:** Each commit should identify one root cause and remain individually inspectable with `git show`.

## D-004 — Gate the final tag

**Decision:** Do not create `moc-lab3` until Verilator and Icarus checks have run successfully on the target machine and repository hygiene is confirmed.

**Reason:** The current build sandbox does not contain Verilator or Icarus Verilog. Creating the submission tag before those checks would overstate verification.

## D-005 — Use neutral Git author metadata in this generated package

**Decision:** Local commits use `Lab 3 Engineering Workflow <lab3@localhost>`.

**Reason:** The student's verified GitHub commit email was not supplied. Before public submission, confirm whether to retain this explicit tooling identity or rewrite author metadata with the student's verified identity.
