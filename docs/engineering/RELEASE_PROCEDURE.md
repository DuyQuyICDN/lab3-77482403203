# Release procedure on the target WSL host

1. Open Ubuntu/WSL in the repository root.
2. Confirm tools: `make check-tools`.
3. Run `make verify`.
4. Run `make lint`, `make sim`, and `make sim-icarus` manually if you want to inspect each transcript.
5. Run `bash scripts/finalize_release.sh`. The script verifies the expected Lab 3 timeout behavior and creates the annotated tag only if every gate passes.
6. Configure the real GitHub remote if not already configured:
   `git remote add origin git@github.com:<username>/lab3-<MSSV>.git`
7. Push `main` and the accepted tag:
   `git push -u origin main`
   `git push origin moc-lab3`

Do not run `git push --force` to resolve a rejected push. Inspect the remote history and merge deliberately.
