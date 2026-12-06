# Mathematical overview

## Problem

For $N$ centers on the unit sphere $S^2 \subset \mathbb{R}^3$, the covering radius is the maximum, over all points on $S^2$, of the geodesic distance (angle) to the nearest center. A lower bound asserts that every configuration of $N$ centers has covering radius at least a specified angle.

The **19 theorems** in `Challenge.lean` (`N = 9, 11, 13`, and `15` to `30`) state this directly through unit vectors in `EuclideanSpace ℝ (Fin 3)` and Mathlib's `InnerProductGeometry.angle`, with each angle threshold written as an exact rational number of degrees (`num / 100`, converted to radians via `b * Real.pi / 180`).

## Geometric reduction and contradiction

The formal development starts from spherical measure and the exact cap area, lune area, and Girard triangle-area theorems. A covering configuration is reduced, after a controlled general-position perturbation, to a spherical triangulation induced by convex-hull facets. The facet triangles cover the sphere up to their measure-zero boundaries. Their areas sum to `4π`, while Girard's theorem relates each area to its three interior angles.

At each vertex, incident angles sum to `2π`; Euler-type counting fixes the total combinatorial degree. The envelope-certificate checker verifies exact rational enclosures for the affine area-angle inequalities used in the contradiction. Integer vertex degrees are retained rather than relaxed to real-valued averages. If a covering radius were below the certified `arccos` threshold (in radians), summing the certified local inequalities would contradict the total spherical area. A separate certified Taylor bound then converts each library `arccos` threshold (in radians) into the exact rational degree lower bound exposed in `Challenge.lean`.

The precise theorem interfaces and proof objects live in the `LeanGeodesy/Spherical/` modules listed in `docs/PROVENANCE.md` (including the ported modules for `N = 9, 11, 13, 15..18` and the extended batch modules `CoveringCertBatch19and25.lean`, `CoveringCertBatch20to24.lean`, and `CoveringCertBatch26to30.lean` for `N = 19..30`). The Python certificate generators in `scripts/research/` are not trusted: certificates are checked by Lean proofs and kernel computation.

## Scope and historical record

- **Current 19-theorem scope**: unconditional covering lower bounds for `N = 9, 11, 13`, and `15` to `30`. None of these 19 theorems is a claim of exact optimality or literature priority.
- **Historical 7-theorem baseline**: the initial standalone port covered the 7 cases `N = 9, 11, 13, 15, 16, 17, 18` (ported from `LeanGeodesy` commit `b5d26aa162a2200d738eef50b4bacd0ff8a8ff7b`, CI-verified at commit `aec74bf00e987d02801805230dad2c31fe10eb5d`, registered as `PALOMAR-2026-12-03-000016` at `source.commit` `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9`, and accepted as Palomar-attested certificates in Leaps in Bounds PR #222). The additional 12 cases (`N = 19..30`) extend the same formal method within this repository and are not yet registered on Palomar or submitted to Leaps in Bounds.
- The classical Fejes Tóth general lower bound and exact optima at selected small `N` are also retained in the internal library as distinct results. See `formalization.yaml` for the machine-readable scope.
