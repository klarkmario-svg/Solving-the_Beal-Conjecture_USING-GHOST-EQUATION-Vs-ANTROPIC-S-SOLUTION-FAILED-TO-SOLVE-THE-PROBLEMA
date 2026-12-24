# VERIFY — pzf_beal (one command)

```bash
./run_verify.sh
```

Exits 0 only if all seven checks pass:

1. release integrity — `sha256sum -c MANIFEST.sha256` over all theory and test files;
2. fresh build — `lake build` under the locked toolchain `leanprover/lean4:v4.15.0`
   (the `lean-toolchain` file pins it; `lake` fetches it automatically through elan);
3. source guard — no `sorry`, no `admit`, no own `axiom`, no `native_decide`
   anywhere in the `.lean` sources;
4. axiom audit — `#print axioms` over the 34 re-checked declarations:
   every one is axiom-free or uses only `[propext, Classical.choice, Quot.sound]`;
   zero `sorryAx`; any other axiom fails the run;
5. batteries — the audit output is diffed byte-for-byte against
   `verify/expected_batteries.txt`;
6. harness footprints — the axiom-free / standard-only counts are re-printed;
7. sha256 before/after — the test does not alter the package.

Logs are saved with `PHI_SAVE_DIR=<dir>`. The package must be tested in a
fresh folder containing exactly the zip's files. Toolchain: Lean v4.15.0
core only — no Mathlib, no external dependency, no network needed after the
toolchain is cached by elan.
