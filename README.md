# LeanSphericalCovering

A standalone Lean 4 and Mathlib project proving **19 unconditional lower bounds** for covering the unit sphere $S^2 \subset \mathbb{R}^3$ by $N$ equal spherical caps ($N = 9, 11, 13$, and $15$ to $30$), packaged in a Mathlib-only `Challenge.lean` / `Solution.lean` interface.

The project adapts the geometric infrastructure and initial **7** bounds ($N = 9, 11, 13, 15, 16, 17, 18$, previously registered as `PALOMAR-2026-12-03-000016`) from [LeanGeodesy](https://github.com/yuiseki/LeanGeodesy/tree/b5d26aa162a2200d738eef50b4bacd0ff8a8ff7b) and extends the same integer-degree and envelope-certificate method to **12** additional cases ($N = 19$ to $30$).

## Results

`Challenge.lean` states each bound as an **exact rational lower bound in degrees** (expressed as `([(num, 1)] ...).sum / 100` degrees, compared against `InnerProductGeometry.angle (x i) y ≤ b * Real.pi / 180` in radians). Separately, the internal proof library (`LeanGeodesy/Spherical/`) proves a slightly stronger **exact `arccos` lower bound in radians** for each `N`, from which the rational degree bound in `Challenge.lean` is derived via a certified Taylor conversion.

| Constant | `Challenge.lean` declaration | Exact `Challenge.lean` threshold (degrees) | Separate library theorem threshold (radians) | Palomar status |
|---|---|---:|---|---|
| `spherical-covering-9` | `LeanSphericalCovering.covering9_lower` | `4397 / 100` (`43.97°`) | `Real.arccos (837 / 1163)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-11` | `LeanSphericalCovering.covering11_lower` | `3925 / 100` (`39.25°`) | `Real.arccos (17457 / 22543)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-13` | `LeanSphericalCovering.covering13_lower` | `3586 / 100` (`35.86°`) | `Real.arccos (8953 / 11047)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-15` | `LeanSphericalCovering.covering15_lower` | `3331 / 100` (`33.31°`) | `Real.arccos (1821 / 2179)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-16` | `LeanSphericalCovering.covering16_lower` | `3223 / 100` (`32.23°`) | `Real.arccos (1833 / 2167)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-17` | `LeanSphericalCovering.covering17_lower` | `3124 / 100` (`31.24°`) | `Real.arccos (4609 / 5391)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-18` | `LeanSphericalCovering.covering18_lower` | `3033 / 100` (`30.33°`) | `Real.arccos (1853 / 2147)` rad | Registered (`PALOMAR-2026-12-03-000016`) |
| `spherical-covering-19` | `LeanSphericalCovering.covering19_lower` | `2951 / 100` (`29.51°`) | `Real.arccos (186127 / 213873)` rad | Pending registration (19-theorem package) |
| `spherical-covering-20` | `LeanSphericalCovering.covering20_lower` | `2874 / 100` (`28.74°`) | `Real.arccos (467181 / 532819)` rad | Pending registration (19-theorem package) |
| `spherical-covering-21` | `LeanSphericalCovering.covering21_lower` | `2803 / 100` (`28.03°`) | `Real.arccos (29303 / 33197)` rad | Pending registration (19-theorem package) |
| `spherical-covering-22` | `LeanSphericalCovering.covering22_lower` | `2737 / 100` (`27.37°`) | `Real.arccos (940709 / 1059291)` rad | Pending registration (19-theorem package) |
| `spherical-covering-23` | `LeanSphericalCovering.covering23_lower` | `2675 / 100` (`26.75°`) | `Real.arccos (117933 / 132067)` rad | Pending registration (19-theorem package) |
| `spherical-covering-24` | `LeanSphericalCovering.covering24_lower` | `2617 / 100` (`26.17°`) | `Real.arccos (37839 / 42161)` rad | Pending registration (19-theorem package) |
| `spherical-covering-25` | `LeanSphericalCovering.covering25_lower` | `2563 / 100` (`25.63°`) | `Real.arccos (948257 / 1051743)` rad | Pending registration (19-theorem package) |
| `spherical-covering-26` | `LeanSphericalCovering.covering26_lower` | `2511 / 100` (`25.11°`) | `Real.arccos (950403 / 1049597)` rad | Pending registration (19-theorem package) |
| `spherical-covering-27` | `LeanSphericalCovering.covering27_lower` | `2463 / 100` (`24.63°`) | `Real.arccos (47617 / 52383)` rad | Pending registration (19-theorem package) |
| `spherical-covering-28` | `LeanSphericalCovering.covering28_lower` | `2417 / 100` (`24.17°`) | `Real.arccos (954157 / 1045843)` rad | Pending registration (19-theorem package) |
| `spherical-covering-29` | `LeanSphericalCovering.covering29_lower` | `2374 / 100` (`23.74°`) | `Real.arccos (955821 / 1044179)` rad | Pending registration (19-theorem package) |
| `spherical-covering-30` | `LeanSphericalCovering.covering30_lower` | `2333 / 100` (`23.33°`) | `Real.arccos (957377 / 1042623)` rad | Pending registration (19-theorem package) |

These statements are unconditional covering lower bounds, not claims of exact optimality or literature priority. Bibliographic background and external statement references are recorded in `docs/REFERENCES.md`.

## Proof outline

The library includes spherical measure and cap area, lune and triangle area, general-position reduction, convex-hull triangulation, vertex-angle sums, Fejes Tóth bounds, integer-degree contradictions, and an exact envelope-certificate checker. All 19 bounds combine geometric reduction to spherical triangles with affine area-angle inequalities and integer vertex degrees. `docs/MATHEMATICS.md` gives a proof-oriented account.

The Python scripts in `scripts/research/` are untrusted certificate generators. The Lean checker and kernel-checked proofs are the trust boundary.

## Build

```sh
lake exe cache get
lake build
lake build LeanSphericalCoveringAudit
lake env lean LeanGeodesy/Spherical/CoveringCert9Repro.lean
python3 scripts/check_proof_hygiene.py
python3 -m unittest discover -s tests -v
python3 scripts/run_comparator.py
python3 scripts/run_comparator.py --paranoid
```

`Challenge.lean` deliberately contains 19 `sorry` declarations as benchmark holes for Comparator. They are excluded from the proof library; `Solution.lean` supplies the proved wrappers, and `LeanSphericalCovering/Axioms.lean` enforces permanent `#print axioms` checks (`propext`, `Classical.choice`, `Quot.sound` only).

Comparator is provided by Lake in the pinned Lean toolchain (Lean 4.35.0); this project has no separate Comparator or NanoDa package dependency. On hosts where container user-namespace restrictions block bubblewrap (`bwrap`), the GitHub Actions workflow runs both regular and `--paranoid` Comparator modes on an independent Ubuntu runner.

## Verification and registration status

Lean 4 is pinned in `lean-toolchain` (`v4.35.0`); Mathlib and its transitive dependencies are pinned in `lake-manifest.json`. The project is published at <https://github.com/yuiseki/LeanSphericalCovering> under Apache-2.0 (see `docs/PROVENANCE.md` for license selection and AI-assisted development details).

| Scope | Commit | Project CI | Palomar mechanical verification | Editorial review & registration status |
|---|---|---|---|---|
| Initial 7 theorems (`N = 9, 11, 13, 15..18`, CI proof check) | `aec74bf00e987d02801805230dad2c31fe10eb5d` | Passed ([run 46827703315](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315), regular & paranoid Comparator) | — | Initial CI verification commit |
| Initial 7 theorems (`N = 9, 11, 13, 15..18`, Palomar registration) | `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9` | Proof bodies unchanged from `aec74bf` | Passed (`workflow_commit` `351a8fde2398f75215fc3e4ada37061d0ef4f151`) | **Registered** as `PALOMAR-2026-12-03-000016`; accepted as Palomar-attested certificates in [Leaps in Bounds PR #222](https://github.com/daniel-munro/leaps-in-bounds/pull/222) (merged `2026-12-03`) |
| 19 theorems (`N = 9, 11, 13, 15..30`, proof freeze) | `88ee37267da0c25aa68e46b648266cef1a1ff047` | Passed ([run 47581307475](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/47581307475), regular & paranoid Comparator) | — | Proof bodies, `Challenge.lean`, `Solution.lean`, and `comparator.json` frozen |
| 19 theorems (Palomar submission attempt) | `9a3e98631d55e83ab0f2dd8601327c6c78249a90` | Proof bodies unchanged from `88ee372` | **Passed** for all 19 theorems | Automated editorial review (`2026-12-06T01:10:26Z`) requested documentation/source/provenance revisions; **not yet registered** |
| 19 theorems (current revision) | Current `HEAD` | Proof bodies, `Challenge.lean`, `Solution.lean`, and `comparator.json` unchanged | Pending resubmission | Documentation and metadata revised; additional 12 theorems (`N = 19..30`) **not yet registered** on Palomar or submitted to Leaps in Bounds |

See `docs/PALOMAR_SUBMISSION.md` for full submission details and `docs/LEAPS_IN_BOUNDS_SUBMISSION.md` for Leaps in Bounds correspondence notes.
