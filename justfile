# black-hole-simulation-lab task runner (Build Standard A31, B01)
set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

default: validate build test

# Configure and build C++20 kernel and test binaries (Release)
build config="Release":
    cmake -S . -B build -DCMAKE_BUILD_TYPE={{config}}
    cmake --build build --config {{config}}

# Run all 20 CTest suites
test config="Release":
    ctest --test-dir build -C {{config}} --output-on-failure

# Validate repository structure, brain corpus, and source-card corpus
validate:
    python scripts/Validate-ResearchOS.py
    python scripts/brains/validate_brains.py
    python scripts/research/validate_source_cards.py

# Regenerate deterministic corpora and check for drift
corpus-check:
    python scripts/brains/build_brains.py
    python scripts/research/build_source_cards.py
    git diff --exit-code

# Reproduce headline build, tests, validation, and Kerr shadow asymmetry table
reproduce config="Release":
    cmake -S . -B build -DCMAKE_BUILD_TYPE={{config}}
    cmake --build build --config {{config}}
    ctest --test-dir build -C {{config}} --output-on-failure
    python scripts/Validate-ResearchOS.py
    python scripts/research/kerr_shadow_asymmetry.py

# Remove local build directory
clean:
    cmake -E rm -rf build
