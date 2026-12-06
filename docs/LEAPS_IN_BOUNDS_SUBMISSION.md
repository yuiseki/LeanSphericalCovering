# Leaps in Bounds submission preparation

Status: **drafts only; not submitted to Leaps in Bounds**.

## External statement correspondence (all 19 theorems)

`LeanSphericalCovering/ExternalStatementMatch.lean` verifies definitional equivalence (`Iff.rfl`) for all **19** theorems (`N = 9, 11, 13`, and `15` to `30`) against a source snapshot of `formal/LeapsInBounds/Statements/SphericalCovering.lean` and `formal/LeapsInBounds/Statements/Radical.lean` from [`daniel-munro/leaps-in-bounds`](https://github.com/daniel-munro/leaps-in-bounds/tree/8fbae472d77af02336086ca81633a93d7463b696) (commit `8fbae472d77af02336086ca81633a93d7463b696`). The external Leaps repository uses a newer Lean/Mathlib version than this project (`v4.35.0`); the external project itself is not built here, so this is checked definitional correspondence against the pinned source text rather than an official Leaps verifier run.

## Historical 7-theorem drafts (`certificates/leaps-in-bounds/`)

The seven draft YAML files currently under `certificates/leaps-in-bounds/` (`N = 9, 11, 13, 15, 16, 17, 18`) were prepared against the initial 7-theorem commit `aec74bf00e987d02801805230dad2c31fe10eb5d` (GitHub Actions run `46827703315`, later registered on Palomar as `PALOMAR-2026-12-03-000016`). Draft certificate files for `N = 19..30` will be prepared only after the 19-theorem Palomar registration is complete so they can reference the registered commit and Palomar entry ID.

Before any Leaps in Bounds submission, check the current upstream certificate schema and target values, validate all entries with the official checker, and cite the relevant Palomar registration entry rather than labeling drafts Verified or Attested based only on project CI.
