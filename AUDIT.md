# AUDIT — pzf_beal (fresh build, this folder, Lean 4.15.0 core)

- toolchain: leanprover/lean4:v4.15.0 (locked by `lean-toolchain`); **no Mathlib**
- modules built: 4 — `Build completed successfully`; zero warnings, zero `sorry`
- axiom audit: **21 declarations axiom-free / 13 standard-only**
  (`[propext, Classical.choice, Quot.sound]`) — zero `sorryAx`
- batteries: the audit output is diffed byte-for-byte by `run_verify.sh`
  against `verify/expected_batteries.txt`
- release integrity: `MANIFEST.sha256` over all theory/test files
- source guard: no `sorry`, no `admit`, no own `axiom`, no `native_decide`

## Verbatim axiom listing (the fresh build log)

```
'GhostRing.golden' does not depend on any axioms
'GhostRing.mul_comm' depends on axioms: [propext]
'GhostRing.mul_add' depends on axioms: [propext]
'GhostRing.mul_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'GhostRing.mul_assoc' depends on axioms: [propext]
'GhostRing.phi_mul_selfInv' does not depend on any axioms
'GhostRing.selfSim' does not depend on any axioms
'GhostRing.phi_is_sum' does not depend on any axioms
'GhostRing.reciprocal_layer' does not depend on any axioms
'GhostRing.phi_pow_fib' depends on axioms: [propext, Quot.sound]
'GhostRing.fractal' depends on axioms: [propext, Classical.choice, Quot.sound]
'GhostRing.sub_pow_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Fermat.anchor_roots' does not depend on any axioms
'Fermat.anchor_pairs' does not depend on any axioms
'Fermat.first_regime' does not depend on any axioms
'Fermat.anchor_sweep' does not depend on any axioms
'Fermat.fc_lines' does not depend on any axioms
'Fermat.beal_family' depends on axioms: [propext]
'BealProblem.registerA' does not depend on any axioms
'BealProblem.registerA_merged' does not depend on any axioms
'BealProblem.registerB_layers' does not depend on any axioms
'BealProblem.registerB_reciprocal' does not depend on any axioms
'BealProblem.registerB_lock' depends on axioms: [propext, Classical.choice, Quot.sound]
'BealProblem.registerC_damping' does not depend on any axioms
'BealProblem.registerC_fractal_instances' depends on axioms: [propext, Classical.choice, Quot.sound]
'BealProblem.registerD_narration' does not depend on any axioms
'BealProblem.registerE_equalBases' does not depend on any axioms
'BealProblem.masterSeeds' does not depend on any axioms
'PhiZero.masterK_fib' depends on axioms: [propext, Classical.choice, Quot.sound]
'PhiZero.masterK_vectors' does not depend on any axioms
'PhiZero.dil_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'PhiZero.dil_chain' does not depend on any axioms
'PhiZero.second_lock' depends on axioms: [propext, Classical.choice, Quot.sound]
'PhiZero.fixed_powers' does not depend on any axioms
```

## Statute note

Everything above is kernel-checked: the decide batteries reduce inside the
kernel, the general laws are proved by induction with core tactics only
(`omega`/`simp`), and the axiom listing is `#print axioms` output re-executed
by the harness on every run. What is audited here is the exact arithmetic of
the mechanism, with the three registers of the December 2026 update closed
in the kernel.

Compiled and audited in-sandbox, December 2026.
