# Palomar submission preparation

Status: **not submitted**. No entry ID, version, verification workflow commit, or checker URL exists yet.

Preparation artifacts: `formalization.yaml`, `Challenge.lean`, `Solution.lean`, and `comparator.json`. The seven Challenge declarations use unfolded Mathlib statements, and Solution supplies proof wrappers. The project is pinned to Lean 4.35.0 and the Mathlib revision in `lake-manifest.json`.

Policy snapshot reviewed: PalomarPolicy `4edd8c6c26840049501177ee876baa45d4cb998b`; PalomarSubmission toolchains snapshot `351a8fde2398f75215fc3e4ada37061d0ef4f151` listed v4.35.0-rc2 as minimum at inspection. Before filing, recheck current toolchain compatibility, module-system rules, Challenge ≤1,000 lines/100 KiB, all Lean files ≤10,000 lines, permitted transitive dependencies, repository size/artifacts, license, and Comparator requirements.

Local hygiene checks and Lean builds are not Comparator/NanoDa verification. No independent Comparator or NanoDa result is claimed here. After a public immutable commit exists, update `formalization.yaml` and the certificate drafts with its URL and exact commit, then run the official submission workflow.

## Local reproduction (2026-12-02)

A fresh local clone of commit `78dc25ac9f9585e45bf3160691c90416e93700a5` fetched the pinned Mathlib revision, decompressed the available cache, and completed `lake build` successfully (2,950 jobs). The Challenge emitted only the seven intentional benchmark-hole warnings. The source checkout also passed the proof-hygiene script and three regression tests.

## Local Comparator attempt (2026-12-02)

The built-in `lake comparator` was run with the current configuration. It could not start: this environment denied the bwrap UID map (`setting up uid map: Permission denied`). A first run with the legacy `enable_nanoda` flag also reported that `nanoda_bin` is absent. The unsafe `--inadvisably-no-sandbox` mode was not used. Consequently there is no Comparator or NanoDa verdict.
