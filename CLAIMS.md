# Claims

Status as of 2026-11-26. This file states what the repository claims and what
kind of evidence supports each claim. It follows the statement audit of that
date:
<https://github.com/0thernes/0thernes-research-archive/blob/main/docs/reviews/2026-11-26-statement-audit.md>.
See also [LIMITATIONS.md](LIMITATIONS.md) and [ERRATA.md](ERRATA.md).

## Scope

This is a classical general-relativity simulation lab. It reproduces known
results (Schwarzschild 1916; Bardeen, Press and Teukolsky 1972; Bardeen 1973;
Chandrasekhar 1983). It does not claim progress on any open problem in physics,
including quantum gravity and the black-hole information problem.

## 1. C++20 Schwarzschild and Kerr ray-tracing engine

- **What:** C++20 code for Schwarzschild and Kerr observables, RK4 and
  Dormand-Prince integrators, a Carter-separated Kerr null-geodesic integrator,
  quasinormal-mode and thermodynamics headers, and 13 test sources under
  `tests/`.
- **Evidence:** GitHub Actions CI passed at commit `050455d` (run 40110397354):
  clang-format check on Ubuntu, corpus validation on Windows, and CMake build
  plus CTest in Debug and Release on Windows.
- **Kind:** numerical. The equations are those of exact general relativity; the
  rendered values come from floating-point evaluation and numerical
  integration. Brightness and colour are a `visualization_metaphor`.
- **Not verified by the audit:** the code was not rebuilt locally and the
  simulator physics was not audited.

## 2. Kerr shadow asymmetry table

- **What:** [docs/research/M5_SHADOW_ASYMMETRY.md](docs/research/M5_SHADOW_ASYMMETRY.md)
  and `scripts/research/kerr_shadow_asymmetry.py` sample the closed-form
  Bardeen (1973) Kerr shadow boundary and tabulate width, height and
  displacement against spin at inclinations 89.9 and 17 degrees.
- **Evidence:** the audit re-ran the script (exit 0); its output matches the
  documented tables to the printed digits.
- **Kind:** numerical reproduction of a known result.
- **Caveats:** two of the four asserted anchors (the `a = 0` diameter and
  displacement) test a special-cased branch, not the Bardeen formula. The
  literature comparison (Takahashi 2004) is stated in prose and was not checked
  against the source.

## 3. Lean 4 arithmetic checks (not on `main`)

- The `main` branch contains no Lean file.
- An unmerged branch, `cursor/research-archive-and-starfield-b952` (open pull
  request #9, commit `9114db2`), adds `proofs/ClassicalGR.lean`.
- That file has eight theorems, each proved by `rfl`. Each is a closed identity
  between natural-number literals, for example `6 * 6 = 12 * (6 - 3)`. They
  depend on no axioms (checked with Lean 4.35.0 on 2026-11-26, outside CI; the
  file has no toolchain pin and no CI job runs it).
- Comments, not Lean, relate the identities to cleared-denominator forms of
  textbook Schwarzschild values: photon sphere `u = 1/3`, critical potential
  `1/27`, `b_crit^2 = 27`, ISCO `E^2 = 8/9` and `L^2 = 12`, and the
  Bardeen-Press-Teukolsky ISCO `r = 6` at `a = 0`. The file defines no formula,
  variable or rational number. It is not a proof of any statement of general
  relativity.
- One theorem, `photon_sphere_rhs_cleared`, uses truncated natural-number
  subtraction and also holds with wrong constants. See ERRATA.md.
- **Classification:** arithmetic regression checks that mirror the C++
  `static_assert` identities (engineering invariant). Not a formal invariant
  suite.

## Not claimed

- No open problem is solved or advanced.
- No GRMHD, numerical-relativity solver or GPU renderer exists yet.
- No tagged release exists; `CMakeLists.txt` declares project version 0.1.0.
