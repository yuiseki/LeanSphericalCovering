# Leaps in Bounds submission preparation

Status: **drafts only; not submitted or attested**. The seven `lean.url` values are pinned to the immutable public proof commit [`aec74bf00e987d02801805230dad2c31fe10eb5d`](https://github.com/yuiseki/LeanSphericalCovering/commit/aec74bf00e987d02801805230dad2c31fe10eb5d), whose full GitHub Actions run passed both Lake Comparator modes.

Seven drafts are under `certificates/leaps-in-bounds/`. Each points at a Challenge theorem and an exact rational radical lower bound. Before submission, check the current certificate schema and target values, validate all entries with the official checker, and obtain any required independent attestation. Never label the drafts Verified or Attested based only on project CI.

## Pinned verification evidence

- Public repository: <https://github.com/yuiseki/LeanSphericalCovering>
- Proof commit: `aec74bf00e987d02801805230dad2c31fe10eb5d`
- Challenge source: <https://github.com/yuiseki/LeanSphericalCovering/blob/aec74bf00e987d02801805230dad2c31fe10eb5d/Challenge.lean>
- Comparator configuration: `comparator.json`
- Comparator declarations: `LeanSphericalCovering.covering9_lower`, `covering11_lower`, `covering13_lower`, `covering15_lower`, `covering16_lower`, `covering17_lower`, `covering18_lower`
- Passing GitHub Actions run: <https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315> (regular and paranoid Comparator, build, axiom audit, hygiene, certificate regression and negative tests all passed)
- Statement metadata: `formalization.yaml`
- Mathematical account: `docs/MATHEMATICS.md`
- Research provenance: `docs/PROVENANCE.md`

The successful CI run is evidence for this exact proof commit. A later documentation commit does not change the pinned Challenge statement. These are still drafts: no Leaps in Bounds certificate was submitted, checked by its official verifier, or attested.

Suggested PR title: `Add certified lower bounds for spherical covering constants 9, 11, 13, 15, 16, 17, and 18`

Suggested PR body: These certificates provide Lean statements for unconditional lower bounds at the listed sphere-covering constants. The exact Challenge statements and a passing Lake Comparator run are linked in the preparation materials. The claims are lower bounds, not exact optima. This is a formalization of results developed in LeanGeodesy; literature-priority claims are not asserted here. The drafts have not yet been checked by the official Leaps in Bounds verifier or attested.

The seven `Iff.rfl` checks in `ExternalStatementMatch.lean` compile against a source snapshot of the relevant official definitions. The official Leaps project is pinned to a newer Lean/Mathlib version (v4.36.0) than this port (v4.35.0); the external project itself was not built here. Treat this as checked definitional correspondence against the fetched source text, not an official external verification.
