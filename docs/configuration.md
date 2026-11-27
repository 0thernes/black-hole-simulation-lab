# Configuration

Runtime CLI flags, CMake build options, and environment notes for
`black-hole-simulation-lab` (Build Standard A33).

## CMake build options

| Option | Default | Effect |
|---|---|---|
| `CMAKE_BUILD_TYPE` | `Release` | Build configuration (`Release` or `Debug`) |
| `BHDS_ENABLE_LIBIRREP` | `OFF` | Reserved opt-in adapter flag (emits CMake warning; not wired yet) |
| `BHDS_ENABLE_ESHKOL` | `OFF` | Reserved opt-in adapter flag (emits CMake warning; not wired yet) |
| `BHDS_ENABLE_QGT` | `OFF` | Reserved opt-in adapter flag (emits CMake warning; not wired yet) |
| `BHDS_ENABLE_MOONLAB` | `OFF` | Reserved opt-in adapter flag (emits CMake warning; not wired yet) |

## CLI flags (`blackhole_ds`)

| Flag | Default | Effect |
|---|---|---|
| `--mass <M_sun>` | `10.0` | Black-hole mass in solar masses |
| `--spin <a/M>` | `0.0` | Dimensionless Kerr spin parameter in `[-1, 1]` |
| `--format text\|csv` | `text` | Output format for analytic observables |
| `--steps <N>` | `9` | Number of spin intervals in table mode (`steps + 1` rows) |
| `--deflection <b/M>` | — | Integrate Schwarzschild equatorial null geodesic deflection |
| `--shadow` | — | Print ASCII Schwarzschild shadow |
| `--image <file.ppm>` | — | Render Schwarzschild shadow + photon ring PPM |
| `--disk <file.ppm>` | — | Render Schwarzschild lensed accretion disk PPM |
| `--kerr-shadow <file.ppm>` | — | Render closed-form Bardeen Kerr shadow PPM |
| `--kerr-disk <file.ppm>` | — | Render frame-dragged Kerr lensed accretion disk PPM |
| `--inclination <deg>` | `80` | Observer inclination angle in degrees |
| `--help` | — | Print CLI usage summary and exit 0 |

## Environment variables

The simulator binary reads no secret keys, network endpoints, or `.env` files.

- `PATH` (Windows with MinGW): when `build/` is configured with MinGW GCC
  (`scripts/dev/build.ps1`), include the MinGW `bin/` directory on `PATH` before
  running `ctest` so `libstdc++-6.dll` and `libgcc_s_seh-1.dll` resolve.
