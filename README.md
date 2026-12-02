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
lake build LeanSphericalCoveringAudit
lake env lean LeanGeodesy/Spherical/CoveringCert9Repro.lean
python3 scripts/check_proof_hygiene.py
python3 -m unittest discover -s tests -v
python3 scripts/run_comparator.py
python3 scripts/run_comparator.py --paranoid
```

`Challenge.lean` deliberately contains seven `sorry` declarations as benchmark holes. They are excluded from the proof library; `Solution.lean` contains the actual proof wrappers.

Comparator is provided by Lake in the pinned Lean toolchain (Lean 4.35.0); this project has no separate Comparator or NanoDa package dependency. The regular command checks the Challenge/Solution correspondence and permitted axioms. The paranoid command also requests every external checker bundled with Lean: `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche`, and `con-ron`. On 2026-12-02, both commands were attempted locally but stopped before checking because this container denies bubblewrap's UID map (`setting up uid map: Permission denied`). The GitHub Actions workflow runs both commands on an independent Ubuntu runner. A local failure is not reported as a Comparator verdict.

## Verification and publication status

Lean 4 is pinned in `lean-toolchain`; Mathlib and its transitive dependencies are pinned by `lake-manifest.json`. The local Lake version observed during verification was `5.0.0-src+eb6cafb` (Lean commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`). Palomar's verifier does not use a separately released Comparator version: it installs the submitted Lean toolchain and uses its bundled `lake comparator` and NanoDa, recording the Lean commit and executable digests in its verification report. The intended submitted toolchain is Lean 4.35.0; no Palomar run has yet confirmed the resolved binaries for this repository. This repository has not received independent human review or third-party attestation. Palomar submission and Leaps in Bounds certificate drafts are preparation artifacts only; nothing has been submitted.

The destination project uses Apache-2.0 as explicitly selected for this port. The source repository did not provide a repository-level license file; see `docs/PROVENANCE.md`. AI assistance contributed to the port and documentation under author direction.

The immutable proof commit [`aec74bf00e987d02801805230dad2c31fe10eb5d`](https://github.com/yuiseki/LeanSphericalCovering/commit/aec74bf00e987d02801805230dad2c31fe10eb5d) passed [GitHub Actions run 46827703315](https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315), including regular and paranoid Lake Comparator checks. This project-level run is not a Palomar verification or Leaps in Bounds certificate attestation.
