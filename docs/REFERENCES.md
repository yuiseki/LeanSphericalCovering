# References and claim boundaries

## Mathematical background

- L. Fejes Tóth, “Lagerungen auf der Kugel,” *Acta Mathematica Academiae Scientiarum Hungaricae* 4 (1943). The classical general lower bound is formalized separately from the seven stronger individual bounds. Verify exact bibliographic pagination against the original before publication.
- Leaps in Bounds, [spherical covering statements](https://github.com/daniel-munro/leaps-in-bounds/blob/main/formal/LeapsInBounds/Statements/SphericalCovering.lean) and [Radical statements](https://github.com/daniel-munro/leaps-in-bounds/blob/main/formal/LeapsInBounds/Statements/Radical.lean). Checked against repository snapshot `8fbae472d77af02336086ca81633a93d7463b696` on 2026-12-02.

## External verification specs inspected

- [Palomar Policy](https://github.com/PalomarRegistry/PalomarPolicy), snapshot `4edd8c6c26840049501177ee876baa45d4cb998b`.
- [PalomarSubmission toolchains](https://github.com/PalomarRegistry/PalomarSubmission), snapshot `351a8fde2398f75215fc3e4ada37061d0ef4f151`.
- [Lean 4.35.0](https://github.com/leanprover/lean4/releases/tag/v4.35.0), which provides the bundled Lake Comparator used locally. The local installation reported Lake `5.0.0-src+eb6cafb`; Palomar's actual verifier binaries and digests are recorded separately in a Palomar mechanical report and have not yet been observed for this project.
- [LeanTammesProblem](https://github.com/yuiseki/LeanTammesProblem), snapshot `1dd8f49c74d82f730a890fc04d494f73797b311b`, used as a structural reference.
- [Leaps in Bounds certificates README](https://github.com/daniel-munro/leaps-in-bounds/blob/main/certificates/README.md).

The repository's seven bounds are formal proof results. Whether each is the current literature-best or registry-best is a time-sensitive external claim and must be checked again immediately before submission. No claim of Verified, Attested, Palomar-reviewed, or independently reviewed status is made.
