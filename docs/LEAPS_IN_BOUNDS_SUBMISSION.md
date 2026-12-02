# Leaps in Bounds submission preparation

Status: **drafts only; not submitted or attested**. This repository has no public immutable commit yet, so YAML `lean.url` values intentionally remain placeholders. Do not submit placeholders.

Seven drafts are under `certificates/leaps-in-bounds/`. Each points at a Challenge theorem and an exact rational radical lower bound. Before submission: publish a reviewed immutable commit, replace placeholders, check current certificate schema and target values, validate all entries with the official checker, and obtain any required independent attestation. Never label the drafts Verified or Attested based only on local Lean builds.

Suggested PR title: `Add certified lower bounds for spherical covering constants 9, 11, 13, 15, 16, 17, and 18`

Suggested PR body: These certificates provide Lean statements for unconditional lower bounds at the listed sphere-covering constants. The proof project is pinned and builds with Lean/Mathlib; the exact proof and independent validation instructions will be linked after public review. The claims are lower bounds, not exact optima. This is a formalization of results developed in LeanGeodesy; literature-priority claims are not asserted here.

The seven `Iff.rfl` checks in `ExternalStatementMatch.lean` compile against a source snapshot of the relevant official definitions. The official Leaps project is pinned to a newer Lean/Mathlib version (v4.36.0) than this port (v4.35.0); the external project itself was not built here. Treat this as checked definitional correspondence against the fetched source text, not an official external verification.
