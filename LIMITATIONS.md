# Limitations

Status as of 2026-11-26, following the statement audit of that date:
<https://github.com/0thernes/0thernes-research-archive/blob/main/docs/reviews/2026-11-26-statement-audit.md>.
See [CLAIMS.md](CLAIMS.md) for what is claimed.

## Formal (Lean) evidence

- `main` has no Lean file. The only Lean file, `proofs/ClassicalGR.lean`, is
  on the unmerged branch `cursor/research-archive-and-starfield-b952` (pull
  request #9). A squash merge or a force-push would change or remove the
  commit `9114db2` that currently holds it.
- The eight theorems are closed identities between natural-number literals.
  The substitution of physical values, the evaluation of square roots and the
  clearing of denominators are done by hand in comments. Nothing in Lean ties
  the numerals to a formula.
- One theorem relies on truncated natural-number subtraction (see ERRATA.md).
- No `lean-toolchain` file, no CI step and no archived `#print axioms` output
  exist for the Lean file. The zero-axiom result comes from a local run on
  2026-11-26.

## Numerical evidence

- The C++ engine evaluates exact GR equations in floating point and integrates
  geodesics numerically (RK4, Dormand-Prince). Results are approximations with
  tested tolerances, not exact values.
- The simulator physics has not been independently audited. CI shows that the
  code builds and its own tests pass.
- In `scripts/research/kerr_shadow_asymmetry.py`, spins below `1e-6` return a
  hard-coded `√27` circle, so the two `a = 0` anchors do not test the Bardeen
  path. At `a = 1e-5` the Bardeen path is off by about `3e-4`.
- The comparison with Takahashi (2004) in the M5 note has not been checked
  against the source.
- Brightness and colour in the renders are a `visualization_metaphor`, not a
  radiometric or GRMHD model.

## Reproducibility

- The licence is proprietary (all rights reserved). Third parties may view the
  code but not run or copy it, which limits independent replication.
- No tagged release exists yet; `VERSION` and `CMakeLists.txt` both declare `0.1.0`.
- Some older audit and workflow documents use the historical repository name
  `Stress-Test-Agents-Maxxxing`; GitHub redirects that name to this repository.

## Platforms

| OS | Status |
|---|---|
| Windows | Tested in CI (MSVC Debug & Release, 20/20 CTest) and locally (MinGW `g++`, 20/20 CTest; requires MinGW `bin/` on `PATH`) |
| Linux | CI runs `clang-format==19.1.7` on `ubuntu-latest`; C++ build/CTest not run on Linux in CI |
| macOS | Untested |

## Literal versus metaphor

| Term used | Literal meaning | Metaphor or marketing? |
|---|---|---|
| `analytic_classical` | Closed-form general-relativity equations evaluated in IEEE-754 double precision | Literal (subject to floating-point rounding) |
| `numerical_approximation` | RK4 / Dormand-Prince ODE and null-geodesic integration with tested tolerances | Literal (approximate, not exact) |
| `visualization_metaphor` (disk colour/emissivity ramp, photon-ring rim) | Procedural colour/brightness mapping chosen for readability | Metaphor — not a radiometric or GRMHD flux model |
| `knowledge/brains/` ("Brain/Soul" XML profiles) | Structured reasoning-lens prompt checklists styled after historical physicists/mathematicians | Metaphor — not a claim of simulating any person's mind (see Integrity Charter §VI) |
| "OPPENGROK" / "Research OS" | Internal project codename for the repo layout + validation scripts | Metaphor — not an operating system |
