# References and claim boundaries

## Mathematical background

- **Primary source (classical Fejes Tóth bound)**: L. Fejes Tóth, “Egy gömbfelület befedése egybevágó gömbsüvegekkel,” *Matematikai és Fizikai Lapok* 50 (1943), 40–46 (<https://real-j.mtak.hu/7300/>). The classical general lower bound is formalized separately from the 19 individual integer-degree bounds. Bibliographic details were verified via the secondary source below; the 1943 Hungarian original text itself was not directly read.
- **Verified secondary source**: Oleg R. Musin, *Five Essays on the Geometry of László Fejes Tóth*, arXiv:1604.02776v6, Theorem 1.1, p. 2 (<https://arxiv.org/abs/1604.02776v6>). Consulted for Theorem 1.1 and the bibliographic citation of Fejes Tóth (1943).
- **External formal statement definitions**: Leaps in Bounds, [`formal/LeapsInBounds/Statements/SphericalCovering.lean`](https://github.com/daniel-munro/leaps-in-bounds/blob/8fbae472d77af02336086ca81633a93d7463b696/formal/LeapsInBounds/Statements/SphericalCovering.lean) and [`formal/LeapsInBounds/Statements/Radical.lean`](https://github.com/daniel-munro/leaps-in-bounds/blob/8fbae472d77af02336086ca81633a93d7463b696/formal/LeapsInBounds/Statements/Radical.lean) (repository snapshot `8fbae472d77af02336086ca81633a93d7463b696`). `ExternalStatementMatch.lean` verifies definitional equivalence (`Iff.rfl`) for all 19 theorems against these definitions.

## External verification specs inspected

- [Palomar Policy](https://github.com/PalomarRegistry/PalomarPolicy), snapshot `4edd8c6c26840049501177ee876baa45d4cb998b`.
- [PalomarSubmission toolchains](https://github.com/PalomarRegistry/PalomarSubmission), snapshot `351a8fde2398f75215fc3e4ada37061d0ef4f151`.
- [Lean 4.35.0](https://github.com/leanprover/lean4/releases/tag/v4.35.0), which provides the bundled Lake Comparator used in project CI.
- [LeanTammesProblem](https://github.com/yuiseki/LeanTammesProblem), snapshot `1dd8f49c74d82f730a890fc04d494f73797b311b`, used as a structural reference.
- [Leaps in Bounds certificates README](https://github.com/daniel-munro/leaps-in-bounds/blob/main/certificates/README.md).

## Claim boundaries

All 19 bounds (`N = 9, 11, 13`, and `15` to `30`) are unconditional formal lower-bound results, not exact-optimality or literature-priority claims. The initial 7 theorems (`N = 9, 11, 13, 15..18`) are registered on Palomar as `PALOMAR-2026-12-03-000016` (`source.commit` `c8d40e3e78c140c05797cd34ba5dbb7c2ae7bfd9`) and accepted as Palomar-attested certificates in [Leaps in Bounds PR #222](https://github.com/daniel-munro/leaps-in-bounds/pull/222) (merged `2026-12-03`). The additional 12 theorems (`N = 19..30`) passed Palomar mechanical verification as part of the 19-theorem package at commit `9a3e98631d55e83ab0f2dd8601327c6c78249a90` and are **not yet registered** on Palomar or submitted to Leaps in Bounds. No independent human peer review is claimed.
