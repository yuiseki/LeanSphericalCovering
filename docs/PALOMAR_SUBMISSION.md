# Palomar submission preparation

Status: **not submitted**. No entry ID, version, verification workflow commit, or checker URL exists yet.

Preparation artifacts: `formalization.yaml`, `Challenge.lean`, `Solution.lean`, and `comparator.json`. The seven Challenge declarations use unfolded Mathlib statements, and Solution supplies proof wrappers. The project is pinned to Lean 4.35.0 and the Mathlib revision in `lake-manifest.json`.

Palomar's current submission documentation (checked 2026-12-02) requires Lean `v4.35.0-rc2` or later. Palomar does not select a separately released Comparator version: it installs the submitted Lean toolchain, runs its bundled `lake comparator`, and replays the proof with that toolchain's NanoDa; the mechanical report records the Lean commit and executed binary digests. Thus Palomar's verifier version is the toolchain-bundled build for the submitted Lean release, while this machine locally reports Lake `5.0.0-src+eb6cafb` and Lean 4.35.0 at commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. The Palomar-resolved executable digests remain unknown until a Palomar verification report exists. Before filing, recheck current module-system rules, Challenge ≤1,000 lines/100 KiB, all Lean files ≤10,000 lines, permitted transitive dependencies, repository size/artifacts, license, and Comparator requirements.

Local hygiene checks and Lean builds are not Palomar verification. GitHub Actions run `46827703315` passed for immutable proof commit `aec74bf00e987d02801805230dad2c31fe10eb5d`, including both toolchain-bundled Lake Comparator modes and all project checks. Its result is separate from Palomar's own verification environment. No Palomar Comparator/NanoDa result or independent human review is claimed here. The Palomar source snapshot is pinned above; a submission must use that exact Challenge/Solution and `comparator.json` at a public immutable commit, then record the Palomar report's resolved tool binaries and digests. This package is not submitted.

## Local reproduction (2026-12-02)

A fresh local clone of commit `78dc25ac9f9585e45bf3160691c90416e93700a5` fetched the pinned Mathlib revision, decompressed the available cache, and completed `lake build` successfully (2,950 jobs). The Challenge emitted only the seven intentional benchmark-hole warnings. The source checkout also passed the proof-hygiene script and three regression tests.

## Local Comparator attempt (2026-12-02)

`lake comparator --help` and `lake check --help` were inspected. The pinned Lean toolchain provides Lake Comparator directly; no separately installed Comparator package or NanoDa executable is used by this project. `comparator.json` keeps the four required configuration fields and the three standard permitted axioms, without a legacy NanoDa toggle.

The exact commands `lake comparator --config=comparator.json` and `lake comparator --config=comparator.json --paranoid` were attempted. Both stopped before proof comparison with `bwrap: setting up uid map: Permission denied`. Read-only diagnostics confirmed that `unshare --user --map-root-user true` and a direct read-only `bwrap` invocation fail with `Operation not permitted`, even though the visible user-namespace sysctls allow unprivileged namespaces. This indicates a restriction in the execution environment's namespace/capability boundary. No host security setting was changed, and the unsafe `--inadvisably-no-sandbox` mode was not used. GitHub Actions run `46827703315` passed both modes on an independent Ubuntu runner; no Palomar result is implied.

## Pinned public proof and CI result

- Repository: <https://github.com/yuiseki/LeanSphericalCovering>
- Proof commit with passing verification: `aec74bf00e987d02801805230dad2c31fe10eb5d`
- Challenge: <https://github.com/yuiseki/LeanSphericalCovering/blob/aec74bf00e987d02801805230dad2c31fe10eb5d/Challenge.lean>
- Comparator config: `comparator.json`
- GitHub Actions: <https://github.com/yuiseki/LeanSphericalCovering/actions/runs/46827703315>
- Exact declarations: the seven `LeanSphericalCovering.covering{9,11,13,15,16,17,18}_lower` theorems compared by that configuration.

Final source audit against the Palomar policy and submission guide checked on 2026-12-02: Lean 4.35.0 is above the v4.35.0-rc2 minimum; the project manifest is committed; all Lean files use module headers; the Challenge size and per-file line limits pass local checks; the root license is Apache-2.0; the Comparator config names the seven Challenge/Solution declarations and only the three standard axioms; and the project has no non-Mathlib Lake dependency. Palomar's own verifier has not run, so its exact executed binary digests and report remain outstanding.
