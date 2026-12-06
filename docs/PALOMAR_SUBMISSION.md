# Palomar submission preparation

## Registration and verification status by commit

| Scope | Commit | Project CI | Palomar mechanical verification | Editorial review & registration |
|---|---|---|---|---|
| Initial 7 theorems (`N = 9, 11, 13, 15..18`, CI proof check) | `aec74bf00e987d02801805230dad2c31fe10eb5d` | Passed ([run 46827703315](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315)) | — | Initial CI verification commit |
| Initial 7 theorems (`N = 9, 11, 13, 15..18`, Palomar registration) | `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9` | Proof bodies unchanged from `aec74bf` | Passed (`workflow_commit` `351a8fde2398f75215fc3e4ada37061d0ef4f151`) | **Registered** as `PALOMAR-2026-12-03-000016`; accepted as Palomar-attested certificates in [Leaps in Bounds PR #222](https://github.com/daniel-munro/leaps-in-bounds/pull/222) (merged `2026-12-03`) |
| 19 theorems (`N = 9, 11, 13, 15..30`, proof freeze) | `88ee37267da0c25aa68e46b648266cef1a1ff047` | Passed ([run 47581307475](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/47581307475), regular & paranoid Comparator) | — | Proof bodies, `Challenge.lean`, `Solution.lean`, and `comparator.json` frozen |
| 19 theorems (submission attempt) | `9a3e98631d55e83ab0f2dd8601327c6c78249a90` | Proof bodies unchanged from `88ee372` | **Passed** for all 19 theorems | Automated editorial review (`2026-12-06T01:10:26Z`) requested documentation, source, and provenance revisions; **not yet registered** |
| 19 theorems (resubmission preparation) | Current `HEAD` | Proof bodies, `Challenge.lean`, `Solution.lean`, and `comparator.json` unchanged | Pending resubmission | Documentation and `formalization.yaml` revised; additional 12 theorems (`N = 19..30`) **not yet registered** on Palomar or submitted to Leaps in Bounds |

- **Existing registration (`PALOMAR-2026-12-03-000016`)** covers only the initial **7** theorems (`N = 9, 11, 13, 15, 16, 17, 18`).
- **The 19-theorem package (adding `N = 19..30`) is NOT yet registered on Palomar.** No Palomar entry ID or version exists yet for the 19-theorem package.
- **Verification policy**: No additional independent AI audit is planned for `N = 19..30`. Verification relies on the Lean 4.35.0 kernel, permanent `#print axioms` guards in `LeanSphericalCovering/Axioms.lean`, regular + paranoid Lake Comparator checks in GitHub Actions CI, and Palomar's own mechanical verifier.

## Summary of theorems (7 registered + 12 new)

| `N` | Declaration (`Challenge` / `Solution`) | Exact `Challenge.lean` bound (degrees) | Separate library bound (radians) | Palomar status |
|---:|---|---:|---|---|
| 9 | `LeanSphericalCovering.covering9_lower` | `4397 / 100` (`43.97°`) | `Real.arccos (837 / 1163)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 11 | `LeanSphericalCovering.covering11_lower` | `3925 / 100` (`39.25°`) | `Real.arccos (17457 / 22543)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 13 | `LeanSphericalCovering.covering13_lower` | `3586 / 100` (`35.86°`) | `Real.arccos (8953 / 11047)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 15 | `LeanSphericalCovering.covering15_lower` | `3331 / 100` (`33.31°`) | `Real.arccos (1821 / 2179)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 16 | `LeanSphericalCovering.covering16_lower` | `3223 / 100` (`32.23°`) | `Real.arccos (1833 / 2167)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 17 | `LeanSphericalCovering.covering17_lower` | `3124 / 100` (`31.24°`) | `Real.arccos (4609 / 5391)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 18 | `LeanSphericalCovering.covering18_lower` | `3033 / 100` (`30.33°`) | `Real.arccos (1853 / 2147)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| 19 | `LeanSphericalCovering.covering19_lower` | `2951 / 100` (`29.51°`) | `Real.arccos (186127 / 213873)` rad | **New (not yet registered)** |
| 20 | `LeanSphericalCovering.covering20_lower` | `2874 / 100` (`28.74°`) | `Real.arccos (467181 / 532819)` rad | **New (not yet registered)** |
| 21 | `LeanSphericalCovering.covering21_lower` | `2803 / 100` (`28.03°`) | `Real.arccos (29303 / 33197)` rad | **New (not yet registered)** |
| 22 | `LeanSphericalCovering.covering22_lower` | `2737 / 100` (`27.37°`) | `Real.arccos (940709 / 1059291)` rad | **New (not yet registered)** |
| 23 | `LeanSphericalCovering.covering23_lower` | `2675 / 100` (`26.75°`) | `Real.arccos (117933 / 132067)` rad | **New (not yet registered)** |
| 24 | `LeanSphericalCovering.covering24_lower` | `2617 / 100` (`26.17°`) | `Real.arccos (37839 / 42161)` rad | **New (not yet registered)** |
| 25 | `LeanSphericalCovering.covering25_lower` | `2563 / 100` (`25.63°`) | `Real.arccos (948257 / 1051743)` rad | **New (not yet registered)** |
| 26 | `LeanSphericalCovering.covering26_lower` | `2511 / 100` (`25.11°`) | `Real.arccos (950403 / 1049597)` rad | **New (not yet registered)** |
| 27 | `LeanSphericalCovering.covering27_lower` | `2463 / 100` (`24.63°`) | `Real.arccos (47617 / 52383)` rad | **New (not yet registered)** |
| 28 | `LeanSphericalCovering.covering28_lower` | `2417 / 100` (`24.17°`) | `Real.arccos (954157 / 1045843)` rad | **New (not yet registered)** |
| 29 | `LeanSphericalCovering.covering29_lower` | `2374 / 100` (`23.74°`) | `Real.arccos (955821 / 1044179)` rad | **New (not yet registered)** |
| 30 | `LeanSphericalCovering.covering30_lower` | `2333 / 100` (`23.33°`) | `Real.arccos (957377 / 1042623)` rad | **New (not yet registered)** |

## Package prepared for Palomar resubmission (19 theorems)

- **Repository**: <https://github.com/yuiseki/LeanSphericalCovering>
- **Frozen proof commit**: `88ee37267da0c25aa68e46b648266cef1a1ff047` (proof bodies, `Challenge.lean`, `Solution.lean`, and `comparator.json` unchanged in subsequent documentation commits)
- **Challenge**: `Challenge.lean` (242 lines, 8,779 bytes; within the 1,000 lines / 100 KiB limit)
- **Solution**: `Solution.lean` (238 lines)
- **Comparator config**: `comparator.json` (lists all 19 `LeanSphericalCovering.covering*_lower` declarations and only `["propext", "Quot.sound", "Classical.choice"]`)
- **Metadata**: `formalization.yaml` (schema `v0.4`, aligned with all 19 declarations, separated provenance sources, corrected Fejes Tóth 1943 citation + Musin secondary source, and `leaps-in-bounds` related formalization)
- **GitHub Actions CI**: <https://github.com/yuiseki/LeanSphericalCovering/actions/runs/47581307475> (passed `lake build`, `tests/`, proof-hygiene checks, regular `lake comparator`, and `--paranoid` `lake comparator`)
- **Palomar mechanical verification**: passed for all 19 theorems at commit `9a3e98631d55e83ab0f2dd8601327c6c78249a90`; resubmission will re-run Palomar's mechanical and editorial checks on the revised commit.
- **Lean toolchain & dependencies**: Lean `v4.35.0` (above `v4.35.0-rc2` minimum), pinned Mathlib in `lake-manifest.json`, no non-Mathlib Lake dependencies, all Lean files use `module` headers.

## Historical record: initial 7-theorem registration (`PALOMAR-2026-12-03-000016`)

- **Initial CI proof commit**: `aec74bf00e987d02801805230dad2c31fe10eb5d` ([GitHub Actions run 46827703315](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315))
- **Palomar registered `source.commit`**: `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9` (`workflow_commit`: `351a8fde2398f75215fc3e4ada37061d0ef4f151`; public record: <https://data.palomar-registry.org/entries/PALOMAR-2026-12-03-000016-v1.json>)
- **Challenge at registered commit**: <https://github.com/yuiseki/LeanSphericalCovering/blob/c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9/Challenge.lean>
- **Leaps in Bounds acceptance**: [PR #222](https://github.com/daniel-munro/leaps-in-bounds/pull/222) (merged `2026-12-03`, registering the initial 7 theorems as Palomar-attested certificates)
- **Exact declarations**: `LeanSphericalCovering.covering{9,11,13,15,16,17,18}_lower`.
- **Local reproduction (2026-12-02)**: Fresh local clone of `78dc25ac9f9585e45bf3160691c90416e93700a5` completed `lake build` (2,950 jobs); local `lake comparator` was blocked by host `bwrap` user-namespace restrictions (`bwrap: setting up uid map: Permission denied`), so both regular and `--paranoid` Comparator modes were verified on GitHub Actions Ubuntu runners.
