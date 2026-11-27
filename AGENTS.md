# AGENTS.md

Canonical instructions for every coding agent working in `0thernes/black-hole-simulation-lab`
(Codex, Claude Code, Gemini CLI, Antigravity, Cursor, Grok, and others).
`CLAUDE.md`, `GEMINI.md`, `.cursor/rules/build-standard.mdc`, and `llms.txt` only point here.
Edit this file, never the pointer files.

## Project

- Name: `black-hole-simulation-lab` (BlackHoleDS / OPPENGROK)
- Purpose: Research-first C++20 classical general-relativity black-hole simulation lab (Schwarzschild and Kerr observables, RK4/Dormand-Prince integrators, null-geodesic ray tracers, Bardeen Kerr shadow boundary, thermodynamics, quasinormal modes, and source/brain research corpora). Reproduces known classical GR results; claims no progress on any open problem in physics.
- Author: Alexander Stephen Donahue (`0thernes`, ORCID `0009-0006-8168-9648`, `0_0@0thernes.art`, Independent Researcher, Spokane, WA, USA). Never assert `"0thernes LLC"` in any file.
- Manifest: `repo.yaml` (Build Standard for LLMs v1.2.0)
- Single version source: `VERSION` (`0.1.0`, kept consistent with `CMakeLists.txt`, `CITATION.cff`, and `CHANGELOG.md`)
- Stack: C++20 (CMake >= 3.20, CTest, MSVC in CI / MinGW locally) + Python 3.11+ (corpus generators, Research OS validators, standalone Kerr shadow asymmetry script)
- License: Proprietary — All Rights Reserved (see `LICENSE`; do not alter the copyright holder in `LICENSE` without owner instruction)
- Status: active (pre-GPU CPU kernel + research corpus)

## Layout

- `include/blackhole_ds/`: Header-only C++20 physics kernel (`core/`, `metrics/`, `integrators/`, `geodesics/`, `qnm/`, `thermo/`, `viz/`, `data/`, `cli/`, `units.hpp`)
- `src/cli/main.cpp`: CLI entry point (`blackhole_ds`)
- `tests/`: 13 C++ test sources (20 CTest cases total including CLI smoke tests)
- `scripts/Validate-ResearchOS.py`: Umbrella repository structure and corpus validator
- `scripts/brains/`, `scripts/research/`: Deterministic generators and validators for `knowledge/brains/` (20 XML profiles) and `knowledge/papers/` / `docs/research/source_cards/` (20 source cards + JSONL RAG index), plus `kerr_shadow_asymmetry.py`
- `data/schema.sql`, `tools/blackhole_ds_harness.py`: SQLite schema and Python harness
- `docs/`: Architecture, audits, ADRs (`docs/log/DECISIONS.md`), vision/charter (`docs/vision/SCIENTIFIC_INTEGRITY_CHARTER.md`), research notes, and reference renders

## Commands

Run from the repository root (also wrapped in `justfile`):

- Configure + build (Release): `cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release`
- Run C++ tests (20 CTest cases): `ctest --test-dir build -C Release --output-on-failure`
- Validate repo & corpora: `python scripts/Validate-ResearchOS.py`
- Regenerate deterministic corpora & check drift:
  `python scripts/brains/build_brains.py && python scripts/research/build_source_cards.py && git diff --exit-code`
- Run Kerr shadow asymmetry check: `python scripts/research/kerr_shadow_asymmetry.py`
- Format check (matches CI `clang-format==19.1.7`): `clang-format --dry-run --Werror $(git ls-files '*.hpp' '*.cpp')`

## Hard rules (Build Standard v1.2.0)

- R1. Nothing may gate, block, or slow a commit or push. No branch protection, no required status checks, no commit/tag signing requirements, no git hooks, no push protection, no merge queues, and no coverage/lint/SAST/SBOM gate that blocks pushes (report-only).
- R2. Commit and push straight to `main`. No pull requests and no feature branches. Fixes for failing checks are follow-up commits to `main`.
- R3. CI is informational. A red CI run is a finding to fix, never a barrier.
- R4. Banned tools and files: no `.github/dependabot.yml`, no Renovate config, no PR templates, no `.coderabbit.yaml`, no Copilot review or `.github/copilot-instructions.md`, no `FUNDING.yml` unless the owner asks.
- R5. One-person lean, not corporate. Prefer one file over a framework and one command over a checklist.
- R6. Never fabricate. Every claim, number, test count, citation, and truth tier must come from a real run of the current code. Respect `docs/vision/SCIENTIFIC_INTEGRITY_CHARTER.md` and keep `CLAIMS.md`, `LIMITATIONS.md`, and `ERRATA.md` honest.
- R7. Classify every finding as exactly one of: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- R8. Precedence when rules collide: owner's explicit instruction, then R1–R8, then Build Standard v1.2.0 items, then ecosystem conventions.

## Finding classes

- `bug`: Defect in program logic (code runs but diverges from spec/intent).
- `error`: Wrong artifact or failed execution outside program logic (wrong number, claim, doc, config, version, build, or command).
- `issue`: Weakness in something that exists (works and not wrong, but unclear, inconsistent, fragile, or hard to maintain).
- `problem`: External obstacle blocking progress not caused by this project's own code/artifacts.
- `concern`: Risk that has not caused harm yet (future failure, misleading wording, cost, security/legal exposure).
- `dilemma`: Trade-off between valid options depending on owner priorities.
- `conflict`: Two requirements, sources, or rules contradict each other.
- `gap`: Something required or expected is missing, while nothing present is wrong.
- `hole`: Missing check or safeguard that could let a defect slip through unnoticed.
- `blindspot`: Unexamined user, platform, failure mode, or assumption.

## Known traps

- **`Validate-ResearchOS.py` required phrases:** `README.md` must keep the case-insensitive phrases `"zip files are intake artifacts only"`, `"scientific truth labels"`, `"build and test"`, and `"next milestones"`, and `REQUIRED_FILES` enforces specific tracked paths. Always run `python scripts/Validate-ResearchOS.py` before committing.
- **Corpus drift gate:** CI re-runs `build_brains.py` and `build_source_cards.py` and checks `git diff --exit-code`. Never hand-edit generated XML profiles, source cards, or `INDEX.jsonl`; edit the JSON seeds and re-run the builders.
- **Windows MinGW runtime DLLs:** If `build/` was configured with MinGW (`scripts/dev/build.ps1`), `ctest` requires the compiler `bin/` directory (e.g. `C:\Program Files\CodeBlocks\MinGW\bin`) on `PATH`, otherwise test executables exit with `0xc0000135` (`STATUS_DLL_NOT_FOUND`).
- **Windows bracketed path (`[Vibe Coded (AI)]`):** Always use `-LiteralPath` in PowerShell file cmdlets and avoid unescaped `glob.glob()` on repository root paths.
- **No Lean files on `main`:** Do not claim Lean formal proofs exist on `main`; see `CLAIMS.md` and `ERRATA.md`.
- **C++ formatting:** CI runs `clang-format==19.1.7 --dry-run --Werror` on all tracked `*.hpp` and `*.cpp` files. Format any C++ edits with `.clang-format` before pushing.
