# Engineering history

## Commit policy

The starter was committed first. Each of the 12 prescribed corrections has its own commit. Tcl work is isolated on `sua-tcl` and merged with `--no-ff`. The README conflict exercise contains a remote-side commit, a local-side commit and a merge-resolution commit.

## Twelve isolated fixes — chronological order

| Commit | Change |
|---|---|
| `2d4ab93` | Makefile: thay 4 dau cach bang Tab o recipe help |
| `f22558d` | Makefile: wildcard RTL phai tim tep .sv |
| `8fe7e6e` | RTL: them dau phay sau cong b de hoan tat port list |
| `2ba7c89` | RTL: doi reset thanh rst va prod thanh p theo dac ta |
| `38cda36` | Tcl: tim tep log co duoi .log |
| `3d5e3e1` | RTL: sua a thanh W bit va p thanh 2W bit |
| `37c7595` | Tcl: dung incr de cong so phep nhan sai |
| `62a2df0` | RTL: chuan hoa kieu cong sang logic theo dac ta |
| `08f5375` | Tcl: dung ngoac kep de noi suy dong tong ket PASS |
| `52e4abe` | Makefile: chay binary V$(TB_TOP) cua testbench |
| `4faea80` | Tcl: sua regexp doc so loi dang FAIL n tren tong |
| `bc3943f` | Makefile: them clean vao PHONY va xoa file clean thua |

## Merge and integration events

- `sua-tcl` was merged into `main` with `--no-ff` after the four Tcl commits.
- The README conflict was reproduced with a temporary local bare Git remote. The remote-side edit, local edit and resolution merge are all retained in the commit graph.
- The temporary remote was removed from `.git/config`; no real GitHub repository was created or pushed by this build.

## Release tag

`moc-lab3` is intentionally **not created yet**. Run `bash scripts/finalize_release.sh` on the target WSL/Linux machine after Verilator and Icarus Verilog are installed and all release gates pass.

## Commit author metadata

Generated commits use `Lab 3 Engineering Workflow <lab3@localhost>`. This neutral identity avoids inventing the student's GitHub email. Before public submission, confirm whether to retain it or rewrite author metadata with the student's verified Git identity.
