# Provenance

- Source repository: [LeanGeodesy](https://github.com/yuiseki/LeanGeodesy).
- Source branch: `agy`.
- Source commit: `b5d26aa162a2200d738eef50b4bacd0ff8a8ff7b`.
- Lean: `leanprover/lean4:v4.35.0`.
- Mathlib: `56a005855ea17e0b0958f73ec801ae140b0a1679`, with transitive dependencies pinned in `lake-manifest.json`.
- Imported proof modules: 40 LeanGeodesy source modules; see the `LeanGeodesy/` tree.
- Initial standalone repository commit: `78dc25ac9f9585e45bf3160691c90416e93700a5`.
- Current repository has no configured Git remote; this work is local and has not been pushed or published.

The port adds Lean module headers, makes cross-module imports public, and adjusts declaration visibility (`private` declarations used across module boundaries are exported) where required by the module system. Two explicit Mathlib imports were added for module-system dependency checking. These are visibility/build adaptations; no mathematical theorem statement or proof argument was intentionally changed.

The source checkout had no repository-level `LICENSE` file. The repository owner explicitly selected Apache-2.0 for this destination project, and that license is applied here. This records the destination choice and does not assert that the source repository previously carried that license.

The project was prepared with AI coding assistance under direction from the repository author. No independent human review or third-party attestation is claimed.
