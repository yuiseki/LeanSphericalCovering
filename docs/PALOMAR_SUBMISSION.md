# Palomar submission preparation

## Registration status

- **Existing Palomar registration (`PALOMAR-2026-12-03-000016`)**: covers the initial **7** theorems (`N = 9, 11, 13, 15, 16, 17, 18`) at proof commit `aec74bf00e987d02801805230dad2c31fe10eb5d` (GitHub Actions run `46827703315`).
- **Additional 12 theorems (`N = 19..30`)**: **prepared, not yet submitted to Palomar**. No Palomar entry ID, version, verification workflow commit, or checker URL exists yet for the 19-theorem package.
- **Verification policy**: No additional independent AI audit is planned for `N = 19..30`. Verification relies on the Lean 4.35.0 kernel, permanent `#print axioms` guards in `LeanSphericalCovering/Axioms.lean`, and regular + paranoid Lake Comparator checks in GitHub Actions CI.

## Summary of theorems (7 registered + 12 new)

| `N` | Declaration (`Challenge` / `Solution`) | Lower bound (deg) | Palomar status |
|---:|---|---:|---|
| 9 | `LeanSphericalCovering.covering9_lower` | 43.97 | Registered (`PALOMAR-2026-12-03-000016`) |
| 11 | `LeanSphericalCovering.covering11_lower` | 39.25 | Registered (`PALOMAR-2026-12-03-000016`) |
| 13 | `LeanSphericalCovering.covering13_lower` | 35.86 | Registered (`PALOMAR-2026-12-03-000016`) |
| 15 | `LeanSphericalCovering.covering15_lower` | 33.31 | Registered (`PALOMAR-2026-12-03-000016`) |
| 16 | `LeanSphericalCovering.covering16_lower` | 32.23 | Registered (`PALOMAR-2026-12-03-000016`) |
| 17 | `LeanSphericalCovering.covering17_lower` | 31.24 | Registered (`PALOMAR-2026-12-03-000016`) |
| 18 | `LeanSphericalCovering.covering18_lower` | 30.33 | Registered (`PALOMAR-2026-12-03-000016`) |
| 19 | `LeanSphericalCovering.covering19_lower` | 29.51 | **New (pending additional registration)** |
| 20 | `LeanSphericalCovering.covering20_lower` | 28.74 | **New (pending additional registration)** |
| 21 | `LeanSphericalCovering.covering21_lower` | 28.03 | **New (pending additional registration)** |
| 22 | `LeanSphericalCovering.covering22_lower` | 27.37 | **New (pending additional registration)** |
| 23 | `LeanSphericalCovering.covering23_lower` | 26.75 | **New (pending additional registration)** |
| 24 | `LeanSphericalCovering.covering24_lower` | 26.17 | **New (pending additional registration)** |
| 25 | `LeanSphericalCovering.covering25_lower` | 25.63 | **New (pending additional registration)** |
| 26 | `LeanSphericalCovering.covering26_lower` | 25.11 | **New (pending additional registration)** |
| 27 | `LeanSphericalCovering.covering27_lower` | 24.63 | **New (pending additional registration)** |
| 28 | `LeanSphericalCovering.covering28_lower` | 24.17 | **New (pending additional registration)** |
| 29 | `LeanSphericalCovering.covering29_lower` | 23.74 | **New (pending additional registration)** |
| 30 | `LeanSphericalCovering.covering30_lower` | 23.33 | **New (pending additional registration)** |

## Package prepared for additional Palomar registration (19 theorems)

- **Repository**: <https://github.com/yuiseki/LeanSphericalCovering>
- **Verified proof commit**: `88ee37267da0c25aa68e46b648266cef1a1ff047` (proof bodies unchanged in subsequent doc-only commits)
- **Challenge**: <https://github.com/yuiseki/LeanSphericalCovering/blob/88ee37267da0c25aa68e46b648266cef1a1ff047/Challenge.lean> (242 lines, 8,779 bytes; within the 1,000 lines / 100 KiB limit)
- **Solution**: <https://github.com/yuiseki/LeanSphericalCovering/blob/88ee37267da0c25aa68e46b648266cef1a1ff047/Solution.lean> (238 lines)
- **Comparator config**: `comparator.json` (lists all 19 `LeanSphericalCovering.covering*_lower` declarations and only `["propext", "Quot.sound", "Classical.choice"]`)
- **Metadata**: `formalization.yaml` (aligned with all 19 declarations, `sorry_count: 0`, `sorry_in_definitions: 0`, `Apache-2.0`, `math.MG`, `52C17`)
- **GitHub Actions CI**: <https://github.com/yuiseki/LeanSphericalCovering/actions/runs/47581307475> (passed `lake build`, `tests/`, proof-hygiene checks, regular `lake comparator`, and `--paranoid` `lake comparator`)
- **Lean toolchain & dependencies**: Lean `v4.35.0` (above `v4.35.0-rc2` minimum), pinned Mathlib in `lake-manifest.json`, no non-Mathlib Lake dependencies, all Lean files use `module` headers.

Local hygiene checks, `Axioms.lean` guards, and GitHub Actions CI runs are separate from Palomar's own verification environment. Palomar installs the submitted Lean toolchain, runs its bundled `lake comparator`, and replays the proof with that toolchain's NanoDa; the Palomar-resolved executable digests remain unknown until a Palomar verification report exists for the additional registration.

## Historical record: initial 7-theorem submission (`PALOMAR-2026-12-03-000016`)

- **Proof commit**: `aec74bf00e987d02801805230dad2c31fe10eb5d`
- **Challenge**: <https://github.com/yuiseki/LeanSphericalCovering/blob/aec74bf00e987d02801805230dad2c31fe10eb5d/Challenge.lean>
- **GitHub Actions**: <https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315>
- **Exact declarations**: `LeanSphericalCovering.covering{9,11,13,15,16,17,18}_lower`.
- **Local reproduction (2026-12-02)**: Fresh local clone of `78dc25ac9f9585e45bf3160691c90416e93700a5` completed `lake build` (2,950 jobs); local `lake comparator` was blocked by host `bwrap` user-namespace restrictions (`bwrap: setting up uid map: Permission denied`), so both regular and `--paranoid` Comparator modes were verified on GitHub Actions Ubuntu runners.
