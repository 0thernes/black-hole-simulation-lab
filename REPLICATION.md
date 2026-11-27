# Replication protocol

How to reproduce the build, test suite, corpus validation, and Kerr shadow
asymmetry table of `black-hole-simulation-lab` from a clean clone.
(Build Standard v1.2.0: B01, B43, B44.)

> **Licensing note:** This repository is currently distributed under a
> proprietary All-Rights-Reserved source-viewing license (`LICENSE`). Third-party
> execution requires permission from the author; see `LICENSE` §3 and
> [LIMITATIONS.md](LIMITATIONS.md).

## Requirements

- **OS:** Windows 10/11 (MSVC tested in GitHub Actions CI; MinGW GCC tested locally)
  or Linux/macOS with a C++20 compiler (CI checks `clang-format` on Ubuntu; C++ build
  is tested on `windows-latest` in CI).
- **Build tools:** CMake >= 3.20, C++20 compiler (MSVC or GCC/MinGW or Clang).
- **Python:** Python 3.11+ (optional packages in `requirements-dev.txt`: `lxml`,
  `jsonschema` for full XSD + JSON Schema validation; stdlib fallback runs without them).
- **Formatting (optional, matches CI):** `clang-format==19.1.7`.

## Steps

### Windows PowerShell (MSVC)

```powershell
git clone https://github.com/0thernes/black-hole-simulation-lab.git
cd black-hole-simulation-lab

# 1. Build and run all 20 CTest suites
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure

# 2. Validate repository structure and corpora (and verify deterministic regeneration)
python -m pip install -r requirements-dev.txt
python scripts/brains/build_brains.py
python scripts/research/build_source_cards.py
git diff --exit-code
python scripts/Validate-ResearchOS.py
python scripts/brains/validate_brains.py
python scripts/research/validate_source_cards.py

# 3. Reproduce Kerr shadow asymmetry table (docs/research/M5_SHADOW_ASYMMETRY.md)
python scripts/research/kerr_shadow_asymmetry.py
```

### Windows with MinGW (GCC)

If `build/` was configured with `-G "MinGW Makefiles"` (as in `scripts/dev/build.ps1`),
ensure the MinGW `bin/` directory (for example `C:\Program Files\CodeBlocks\MinGW\bin`)
is on `PATH` before invoking `ctest`, so `libstdc++-6.dll` and `libgcc_s_seh-1.dll`
resolve without exit code `0xc0000135`.

### Linux / macOS

```bash
git clone https://github.com/0thernes/black-hole-simulation-lab.git
cd black-hole-simulation-lab
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
python3 scripts/Validate-ResearchOS.py
python3 scripts/research/kerr_shadow_asymmetry.py
```

## Expected results

| Check | Expected output | Notes |
|---|---|---|
| `ctest --test-dir build -C Release --output-on-failure` | `100% tests passed, 0 tests failed out of 20` | 13 C++ unit/physics suites + 7 CLI tests (~30 s on CPU) |
| `python scripts/Validate-ResearchOS.py` | `Research OS validation passed.` | Also runs `validate_brains.py` (20 profiles) and `validate_source_cards.py` (20 cards) |
| `build_brains.py` + `build_source_cards.py` + `git diff --exit-code` | Exit 0 (no diff) | Byte-identical deterministic corpus regeneration |
| `python scripts/research/kerr_shadow_asymmetry.py` | Exit 0; `a=0` diameter `10.3923`, `a=1` photon orbits `1.0000` / `4.0000`, edge-on `d_eq` change `-6.4%` (`10.392 -> 9.726`) | See `ERRATA.md` for caveat on `a < 1e-6` shortcut |

## Reporting

Open an issue on `https://github.com/0thernes/black-hole-simulation-lab/issues`
with your OS, compiler version, commit SHA, command run, and observed output.

## Replication log

| Date | Who | Machine and OS | Version / Commit | Outcome | Notes |
|---|---|---|---|---|---|
| 2026-11-26 | GitHub Actions CI | `windows-latest` (MSVC) + `ubuntu-latest` (`clang-format 19.1.7`) | `c2f9296` (v0.1.0) | PASS | Run `45903174739`: format, validate, Debug + Release build & CTest all green |
| 2026-11-27 | Local verification (author workstation) | Windows 11, CMake 4.3.3, MinGW `g++`, Python 3.12 | `0.1.0` (`c2f9296` + hardening) | PASS | 20/20 CTest passed (31.19 s); `Validate-ResearchOS.py` passed; `kerr_shadow_asymmetry.py` exit 0 (`lxml` not installed locally, JSON Schema validation ran) |
