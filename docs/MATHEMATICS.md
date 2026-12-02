# Mathematical overview

## Problem

For `N` centers on the unit sphere, the covering radius is the maximum, over all sphere points, of the distance to the nearest center. A lower bound says every configuration has radius at least a specified angle. The seven theorems in `Challenge.lean` state this directly through unit vectors and Mathlib's angle, with the degree threshold represented by a rational radical list.

## Geometric reduction and contradiction

The formal development starts from spherical measure and the exact cap area, lune area, and Girard triangle-area theorems. A covering configuration is reduced, after a controlled general-position perturbation, to a spherical triangulation induced by convex-hull facets. The facet triangles cover the sphere up to their measure-zero boundaries. Their areas sum to `4π`, while Girard's theorem relates each area to its three interior angles.

At each vertex, incident angles sum to `2π`; Euler-type counting fixes the total combinatorial degree. The envelope-certificate checker verifies exact rational enclosures for the area-angle inequalities used in the contradiction. Integer vertex degrees are retained rather than relaxed to real-valued averages. If a covering radius were below the certified threshold, summing the certified local inequalities would contradict the total spherical area.

The precise theorem interfaces and proof objects are in `LeanGeodesy/Spherical/` modules listed in `docs/PROVENANCE.md`. The generator is not trusted: certificates are checked by Lean proofs and kernel computation. Floating-point search or generation is not part of the theorem proof.

## Scope

The seven conclusions are unconditional lower bounds for N = 9, 11, 13, 15, 16, 17, and 18. They are not exact-optimality claims. The classical Fejes Tóth theorem and exact optima at selected N are also retained in the library, but are distinct results. See `formalization.yaml` for the machine-readable scope.
