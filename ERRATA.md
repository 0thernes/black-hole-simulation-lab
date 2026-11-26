# Errata

## 2026-11-26 statement audit

Audit log:
<https://github.com/0thernes/0thernes-research-archive/blob/main/docs/reviews/2026-11-26-statement-audit.md>.

### Corrected in the documentation in this pass

1. **Where:** `docs/research/M5_SHADOW_ASYMMETRY.md`, paragraph after the
   edge-on table.
   **What was wrong:** it said the vertical extent stays at `2√27` because the
   β-turning points are set by the polar photon orbits, "which are
   spin-insensitive". With the script's own `ξ(r)` and `η(r)`, `η` is maximal
   (27) at `r = 3M` with `ξ = −2a`, not at `ξ = 0`. The polar (`ξ = 0`) orbit
   is at `r = 2.56M` for `a = 0.9` with `η ≈ 23.36`, so it is spin-dependent.
   **Correction:** because `η(r)` attains its maximum 27 at `r = 3M` for every
   spin, the vertical extent for an equatorial observer is `2√27 M`
   independent of `a`. The numerical claim was right; the reason was not.
   **Affects a theorem statement:** no.
2. **Where:** `docs/research/M5_SHADOW_ASYMMETRY.md`, "Exact limits" item 3
   and the anchor table.
   **What was wrong:** it said the `a → 0` circle is "reproduced to machine
   precision". This holds only because the script special-cases `a < 1e-6`.
   **Correction:** the `a = 0` case is special-cased to the `√27` circle; the
   Bardeen path approaches it to about `3e-4` at `a = 1e-5` with 4000 samples.
   **Affects a theorem statement:** no.
3. **Where:** `README.md`, image captions (former lines 10 and 18-19).
   **What was wrong:** "GR-exact" and "exact GR" for values that come from
   floating-point evaluation and numerical integration.
   **Correction:** "follow the exact GR equations, integrated numerically in
   floating point"; the Bardeen boundary is closed-form and evaluated in
   floating point. **Affects a theorem statement:** no.
4. **Where:** `README.md` author note and `CITATION.cff` abstract.
   **What was wrong:** "every physics result is validated against independent
   published references". The simulator physics has not been independently
   audited.
   **Correction:** tests compare with closed-form and published reference
   values; the simulator physics has not been independently audited.
   **Affects a theorem statement:** no.
5. **Where:** `README.md` Quickstart, Repository Layout and Next Milestones.
   **What was wrong:** the clone URL used the historical repository name; the
   layout listed only `tests/smoke_tests.cpp` although 13 test sources exist;
   milestone 1 (first geodesic integrator) was listed as future although it is
   implemented.
   **Correction:** updated all three. **Affects a theorem statement:** no.

### Known issues in the code (not yet fixed)

1. **Where:** `scripts/research/kerr_shadow_asymmetry.py`, lines 46-51 and
   89-91.
   **What is wrong:** for `a < 1e-6` the boundary function returns a
   hard-coded circle of radius `√27`, and the script then asserts that this
   circle has width `2√27` and zero displacement. These two anchors cannot
   fail. With the shortcut bypassed (`a = 1e-5`, `i = 60°`) the Bardeen path
   gives width 10.392000 against 10.392305, outside the script's own `1e-6`
   tolerance.
   **Correction:** assert the reduction on the real path (for example at
   `a = 1e-4`) with a tolerance justified by the sampling; keep the circle
   only as a rendering shortcut.
   **Affects a theorem statement:** no.

### Known issues in the formal code (not yet fixed)

These concern `proofs/ClassicalGR.lean` on the unmerged branch
`cursor/research-archive-and-starfield-b952` (pull request #9, commit
`9114db2`). The file is not on `main`.

1. **Where:** `proofs/ClassicalGR.lean`, line 16,
   `photon_sphere_rhs_cleared : 3 * 1 * 1 * 3 - 1 * 9 = 0`.
   **What is wrong:** the literals are natural numbers, so `-` is truncated
   subtraction. The same form with wrong constants, `3 * 1 * 1 * 3 - 1 * 10 = 0`
   and `3 * 1 * 1 * 3 - 1 * 1000 = 0`, is also accepted by `rfl`. The theorem
   certifies only `9 ≤ 9`. The C++ twin uses signed `int` and is a real
   equality, so the Lean version is weaker than the test it mirrors.
   **Correction:** state it without subtraction, `3 * 1 * 1 * 3 = 1 * 9`, or
   type the literals as `Int`.
   **Affects a theorem statement:** yes.
2. **Where:** `proofs/ClassicalGR.lean`, lines 15-16 (comment).
   **What is wrong:** the comment says the theorem is `(3 u^2 - u) * 9` at
   `u = 1/3`. That expression is `3 - 3`; the stated `9 - 9` is
   `(3 u^2 - u) * 27`. The comment is the only link between this theorem and
   the physics.
   **Correction:** change the comment to `* 27`, or restate the theorem as
   `3 * 1 * 1 = 1 * 3` for the factor 9.
   **Affects a theorem statement:** no (comment only).
3. **Where:** `proofs/ClassicalGR.lean`, whole file (lines 16-34).
   **What is wrong:** all eight theorems are literal-only identities over
   `Nat`. The file defines no potential, no `E(r)`, `L(r)` or BPT formula, and
   no rational number. The link to Schwarzschild values exists only in
   comments.
   **Correction:** describe the file as arithmetic regression checks, or define
   `V(u) = u^2 - 2u^3`, `E^2(r)` and `L^2(r)` over `Rat` (or as numerator and
   denominator pairs over `Int`) and prove `V(1/3) = 1/27` and the other values
   by `decide` or `rfl`.
   **Affects a theorem statement:** yes (the statements do not express the
   physical values they are described as certifying).
4. **Where:** repository CI and the branch.
   **What is wrong:** no `lean-toolchain` file, no CI step and no archived
   `#print axioms` output exist for the Lean file.
   **Correction:** add a `lean-toolchain` file, an audit file with the eight
   `#print axioms` lines, and one CI step that checks both.
   **Affects a theorem statement:** no.
