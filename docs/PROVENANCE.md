# Provenance

- Public repository: <https://github.com/yuiseki/LeanSphericalCovering>
- Port source repository (initial 7 theorems, `N = 9, 11, 13, 15..18`): [LeanGeodesy](https://github.com/yuiseki/LeanGeodesy/tree/b5d26aa162a2200d738eef50b4bacd0ff8a8ff7b), branch `agy`, commit `b5d26aa162a2200d738eef50b4bacd0ff8a8ff7b`.
- Extended 12 theorems (`N = 19..30`): developed directly in `LeanSphericalCovering` (`LeanGeodesy/Spherical/CoveringCertBatch19and25.lean`, `CoveringCertBatch20to24.lean`, and `CoveringCertBatch26to30.lean`) by extending the ported integer-degree and affine area-angle envelope-certificate method.
- Lean toolchain: `leanprover/lean4:v4.35.0`.
- Mathlib: `56a005855ea17e0b0958f73ec801ae140b0a1679`, with transitive dependencies pinned in `lake-manifest.json`.
- Initial standalone repository commit: `78dc25ac9f9585e45bf3160691c90416e93700a5`.
- Initial 7-theorem registered commit: `aec74bf00e987d02801805230dad2c31fe10eb5d` (registered as `PALOMAR-2026-12-03-000016`).
- 19-theorem frozen proof commit: `88ee37267da0c25aa68e46b648266cef1a1ff047` (GitHub Actions CI run `47581307475`).

The initial port of 40 `LeanGeodesy` source modules added Lean `module` headers, made cross-module imports public, and adjusted declaration visibility (`private` declarations used across module boundaries were exported) where required by the module system, plus two explicit Mathlib imports for module-system dependency checking. No mathematical theorem statement or proof argument was intentionally changed during the port.

The source `LeanGeodesy` checkout had no repository-level `LICENSE` file. The repository owner (`yuiseki`) explicitly selected Apache-2.0 for `LeanSphericalCovering`, and that license is applied here. This records the destination choice and does not assert that the source repository previously carried that license.

AI coding assistance (OpenAI Codex and Google Gemini under Codex / Antigravity) contributed to the port, `N = 19..30` certificate generation, proof assembly, and documentation under direction from the repository author. All theorem proofs are checked by the Lean kernel. No independent human peer review is claimed.
