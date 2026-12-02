# Palomar submission preparation

Status: **not submitted**. No entry ID, version, verification workflow commit, or checker URL exists yet.

Preparation artifacts: `formalization.yaml`, `Challenge.lean`, `Solution.lean`, and `comparator.json`. The seven Challenge declarations use unfolded Mathlib statements, and Solution supplies proof wrappers. The project is pinned to Lean 4.35.0 and the Mathlib revision in `lake-manifest.json`.

Palomar's current submission documentation (checked 2026-12-02) requires Lean `v4.35.0-rc2` or later. Palomar does not select a separately released Comparator version: it installs the submitted Lean toolchain, runs its bundled `lake comparator`, and replays the proof with that toolchain's NanoDa; the mechanical report records the Lean commit and executed binary digests. Thus Palomar's verifier version is the toolchain-bundled build for the submitted Lean release, while this machine locally reports Lake `5.0.0-src+eb6cafb` and Lean 4.35.0 at commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. The Palomar-resolved executable digests remain unknown until a Palomar verification report exists. Before filing, recheck current module-system rules, Challenge ≤1,000 lines/100 KiB, all Lean files ≤10,000 lines, permitted transitive dependencies, repository size/artifacts, license, and Comparator requirements.

Local hygiene checks and Lean builds are not Palomar verification. The GitHub Actions workflow runs the toolchain-bundled Comparator in regular and paranoid modes; that workflow result is separate from Palomar's own pinned verification environment. No Palomar Comparator/NanoDa result or independent human review is claimed here. After a public immutable commit exists, update `formalization.yaml` and the certificate drafts with its URL and exact commit, then run the official submission workflow.

## Local reproduction (2026-12-02)

A fresh local clone of commit `78dc25ac9f9585e45bf3160691c90416e93700a5` fetched the pinned Mathlib revision, decompressed the available cache, and completed `lake build` successfully (2,950 jobs). The Challenge emitted only the seven intentional benchmark-hole warnings. The source checkout also passed the proof-hygiene script and three regression tests.

## Local Comparator attempt (2026-12-02)

`lake comparator --help` and `lake check --help` were inspected. The pinned Lean toolchain provides Lake Comparator directly; no separately installed Comparator package or NanoDa executable is used by this project. `comparator.json` keeps the four required configuration fields and the three standard permitted axioms, without a legacy NanoDa toggle.

The exact commands `lake comparator --config=comparator.json` and `lake comparator --config=comparator.json --paranoid` were attempted. Both stopped before proof comparison with `bwrap: setting up uid map: Permission denied`. Read-only diagnostics confirmed that `unshare --user --map-root-user true` and a direct read-only `bwrap` invocation fail with `Operation not permitted`, even though the visible user-namespace sysctls allow unprivileged namespaces. This indicates a restriction in the execution environment's namespace/capability boundary. No host security setting was changed, and the unsafe `--inadvisably-no-sandbox` mode was not used. There is no local Comparator verdict. CI now runs the same regular and paranoid checks on an independent GitHub-hosted Ubuntu runner; its result remains pending until that workflow runs successfully.
