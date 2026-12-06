# Leaps in Bounds submission status

## Current registration status

- **Initial 7 theorems (`N = 9, 11, 13, 15, 16, 17, 18`)**: **merged and registered as Palomar-attested certificates** in [`daniel-munro/leaps-in-bounds` PR #222](https://github.com/daniel-munro/leaps-in-bounds/pull/222) (merged `2026-12-03T14:21:53Z`), referencing Palomar entry `PALOMAR-2026-12-03-000016` (`source.commit` `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9`, `workflow_commit` `351a8fde2398f75215fc3e4ada37061d0ef4f151`). The seven files under `certificates/leaps-in-bounds/` in this repository are the earlier local preparation drafts pinned to `aec74bf00e987d02801805230dad2c31fe10eb5d` and are kept only as historical records.
- **Additional 12 theorems (`N = 19..30`)**: **not yet submitted to Leaps in Bounds**. Certificate YAML files for `N = 19..30` will be prepared only after the 19-theorem Palomar registration is complete so they can cite the registered `source.commit` and Palomar entry ID.

## External statement correspondence (all 19 theorems)

`ExternalStatementMatch.lean` (at the repository root) verifies definitional equivalence (`Iff.rfl`) for all **19** theorems (`N = 9, 11, 13`, and `15` to `30`) against a source snapshot of `formal/LeapsInBounds/Statements/SphericalCovering.lean` and `formal/LeapsInBounds/Statements/Radical.lean` from [`daniel-munro/leaps-in-bounds`](https://github.com/daniel-munro/leaps-in-bounds/tree/8fbae472d77af02336086ca81633a93d7463b696) (commit `8fbae472d77af02336086ca81633a93d7463b696`). Because the external Leaps repository uses a newer Lean/Mathlib version than this project (`v4.35.0`), the external project itself is not built here; this check verifies definitional correspondence against the pinned source text.
