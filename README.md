# LeanSphericalCovering

A standalone Lean 4 and Mathlib project for unconditional lower bounds in spherical covering. The project ports checked proofs from [LeanGeodesy](https://github.com/yuiseki/LeanGeodesy) and packages seven results in a Mathlib-only Challenge/Solution interface.

## Results

| Constant | Lower bound | Exact Lean threshold |
|---|---:|---|
| spherical-covering-9 | 43.97° | `arccos (837 / 1163)` |
| spherical-covering-11 | 39.25° | `arccos (17457 / 22543)` |
| spherical-covering-13 | 35.86° | `arccos (8953 / 11047)` |
| spherical-covering-15 | 33.31° | `arccos (1821 / 2179)` |
| spherical-covering-16 | 32.23° | `arccos (1833 / 2167)` |
| spherical-covering-17 | 31.24° | `arccos (4609 / 5391)` |
| spherical-covering-18 | 30.33° | `arccos (1853 / 2147)` |

The statements are unconditional covering lower bounds, not claims of exact optimality. They improve on the classical Fejes Tóth bound at the listed N; bibliographic and registry comparisons are recorded in `docs/REFERENCES.md` and must be rechecked against live sources before submission.

## Proof outline

The library includes spherical measure and cap area, lune and triangle area, general-position reduction, convex-hull triangulation, vertex-angle sums, Fejes Tóth bounds, integer-degree contradictions, and an exact envelope-certificate checker. The new bounds combine geometric reduction to spherical triangles with affine area-angle inequalities and integer vertex degrees. `docs/MATHEMATICS.md` gives a proof-oriented account.

The Python script in `scripts/research/` is an untrusted certificate generator. The Lean checker and kernel-checked proofs are the trust boundary.

## Build

```sh
lake exe cache get
lake build
python3 scripts/check_proof_hygiene.py
python3 -m unittest discover -s tests -v
```

`Challenge.lean` deliberately contains seven `sorry` declarations as benchmark holes. They are excluded from the proof library; `Solution.lean` contains the actual proof wrappers.

## Verification and publication status

Lean 4 is pinned in `lean-toolchain`; Mathlib and its transitive dependencies are pinned by `lake-manifest.json`. This repository has not received independent human review or third-party attestation. Palomar submission and Leaps in Bounds certificate drafts are preparation artifacts only; nothing has been submitted.

The destination project uses Apache-2.0 as explicitly selected for this port. The source repository did not provide a repository-level license file; see `docs/PROVENANCE.md`. AI assistance contributed to the port and documentation under author direction.
