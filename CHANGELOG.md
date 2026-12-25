# Changelog

All notable changes to this project are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), 
and the project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html) 
as far as applicable to research software.

---

## [0.3.0] - 2026-12-25
**GitHub Release:** v0.3.0 | **Paclet:** EChanLopez/BorderedFJReduction 0.3.0 | **DOI:** 10.5281/zenodo.25641904 | **Wolfram Language Paclet Repository:** 1.1.0

Revision of the gauge-chain layer against the final manuscript of E. Chan-López, *From Null Modes to Gauge Generators* (arXiv:2609.27966).

### Fixed
- `BorderedFJMatrix` and `GaugeChainAnalysis` reported `"NoGauge"` from ranks computed at a generic point, also when the rank drops on the whole constraint surface or on a component of it. For example, `L = z'^2/2 - (x y)^2/2` has a gauge symmetry and was reported as `"NoGauge"`. The verdict is now `"Undecided"` in those cases, with the message `BorderedFJMatrix::degsurf`.
- `ReducedConstraintMatrix`: `"SecondClassQ"` was `False` whenever the number of constraints differed from the number of null directions, also when the reduced matrix is invertible.
- `GaugeChainAnalysis`: the obstruction class was computed in the polynomial ring also when the kernel frame does not generate the null vectors over it.
- `FaddeevJackiwLagrangian` gave an internal `Dot` message for a regular velocity Hessian; it now issues its own message `reg`.
- Statements of the README and of the reference pages about the first-class count and about the ideal used in the closure criterion.

### Added
- `MasslessMotionAnalysis`: for a mechanical Lagrangian with one massless motion it decides between a gauge freedom, two second-class constraints and four (Theorems 4.3 and 4.4), gives the complete chain, its bracket determinant, the degrees of freedom and the parameters of each case, and tests the hypotheses (A1) to (A4) by quantifier elimination over the reals. Reference page with examples in every section.
- `"SurfaceRank"` in `BorderedFJMatrix`, `GaugeChainAnalysis` and `ReducedConstraintMatrix`.
- `"Completions"` and `"FirstClassAlone"` in `FirstClassCombinations`; `"LocalizedAt"` in `GaugeChainAnalysis`.
- Sixteen verification tests (44 in total); the tests of 0.2.x pass, with the count of public symbols updated.
- Figures of the manuscript in the worked examples notebook and in the README (`assets/figures`), and new examples in five reference pages.

### Changed
- Numbers of theorems, sections and equations in the source, the tests and the README refer to the revised manuscript.

---

## [0.2.1] - 2026-12-24
**GitHub Release:** v0.2.1 | **Paclet:** EChanLopez/BorderedFJReduction 0.2.1 | **Wolfram Language Paclet Repository:** 1.0.2

Documentation release. The code, the options and the results are those of 0.2.0.

### Added
- Installation from the [Wolfram Language Paclet Repository](https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/) with `PacletInstall["EChanLopez/BorderedFJReduction"]`, and the table of equivalent version numbers in the README.

### Fixed
- Formulas of the reference pages, among them the chain identity in `GaugeChainAnalysis`, the Pfaffian in `ReducedConstraintMatrix`, the one-forms in `FaddeevJackiwMatrix` and the condition on the constraint ideal in `NullModeClassification`.
- Examples in which the text and the output did not agree: a form that is not closed (`CanonicalCharge`), a parameter without strata (`ParameterStrata`), the trailing digits of a name (`ToSubscript`), and the captions of several examples in `FirstClassCombinations`, `FJSymplecticFrame`, `NullModeClassification`, `StratifiedGaugeAnalysis`, `BorderedKernelStructure` and `BorderedFJMatrix`.
- Authors of the worked examples notebook, in agreement with the attribution of version 0.2.0.

### Changed
- Formulas are stored as typeset mathematics, so that the pages read the same in the desktop and on the web; function names inside the notes are links.

---

## [0.2.0] - 2026-12-24
**GitHub Release:** v0.2.0 | **Paclet:** EChanLopez/BorderedFJReduction 0.2.0 | **DOI:** 10.5281/zenodo.25615692

### Added
- Gauge-chain layer based on E. Chan-López, *From Null Modes to Gauge Generators* (arXiv:2609.27966): `FaddeevJackiwLagrangian`, `BorderedKernelStructure`, `ReducedConstraintMatrix`, `FirstClassCombinations`, `GaugeChainAnalysis`, `NullModeClassification`, `ParameterStrata`, `StratifiedGaugeAnalysis`, `CanonicalCharge`, `WeaklyEqualQ`, `ConstraintIdealEqualQ`.
- `BorderedFJMatrix` stores `"OriginalVariables"`, `"OriginalOneForm"`, `"Potential"` and `"PresymplecticMatrix"`, and decides candidate halts under `"GaugeVerdict"` (`"Gauge"`, `"NoGauge"`, `"NoTwoStepChain"`, `"Undecided"`, `"Inconsistent"`), with the full record under `"GaugeAnalysis"`.
- Options `"RealConsistency"`, `"GaugeAnalysis"` and `"CanonicalPairs"` of `BorderedFJMatrix`.
- Reference pages for all 15 functions, each with Basic Examples, Scope, Applications, Properties & Relations, Possible Issues and Neat Examples (and Options where the function has options); guide page, release notes and a test suite with 28 verification tests.
- Figures of Brown's mechanical systems (compound spring, pendulum suspended from two springs, masses on a ring, four masses on a square, three pairs of pulleys, two pulleys and one mass) from the Wolfram Community notebook and arXiv:2609.27966, used in the reference pages, the worked examples notebook and the README.

### Changed
- Paclet renamed `EChanLopez/BorderedFJReduction` (context ``EChanLopez`BorderedFJReduction` ``); ``Needs["BorderedFJReduction`"]`` keeps working through a compatibility loader.
- Real inconsistency: a constraint surface without real points (e.g. `q^2 + 1 = 0`) halts as `"Inconsistent"` even when `1` is not in the ideal.
- `ToSubscript` keeps all trailing digits in one subscript (`y12` -> `Subscript[y, 12]`); names without trailing digits are returned unchanged. For one letter and one digit the result is that of 0.1.x.

### Attribution
- Authors of version 0.2.0: E. Chan-López and A. Martín-Ruiz. The contributions of J. M. Cabrera, J. M. Paulin Fuentes and E. Rimbey to versions 0.1.x are kept in the README as historical record.

### Fixed
- Ideal normal forms with coefficients rational in the parameters (e.g. Brown's pendulum suspended from two springs written from its mechanical Lagrangian) no longer trigger `Thread::tdlen` inside `PolynomialReduce`: parameter-only denominators are cleared before the reduction.
- `NullModeClassification` returns empty `"Counts"` instead of a `Missing` value when no null mode is left.

### Unchanged
- All keys of 0.1.3 keep their meaning; `"GaugeSymmetry" -> "CandidateFound"` still denotes only a candidate.

---

## [0.1.3] - 2026-08
**GitHub Release:** v0.1.3 | **Paclet Version:** 0.1.3 | **DOI:** 10.5281/zenodo.22135003

### Changed
- Verdict vocabulary: `"GaugeSymmetry"` reports `"CandidateFound"` / `"NotCandidateFound"`; `"MatrixStatus"` reports `"GaugeCandidate"`.
- Halting in the state, `"IterationCount"` counts bordering rounds, `"PassCount"` counts passes.
- Constraint novelty by ideal membership (Gröbner normal forms, exact trigonometric embedding); globally numbered multipliers; detection of variable-free inconsistent constraints.

---


## [0.1.2] - 2026-02-04
**GitHub Release:** v0.1.2 | **Paclet Version:** 0.1.1

### Fixed
- Fixed unintended global symbol leakage causing context conflicts in `Needs`
- Corrected paclet packaging to ensure clean namespace isolation

### Notes
- **No changes to the underlying algorithm or mathematical formulation**
- This version supersedes v0.1.1 and v0.1.0 for all practical and scientific use
- Paclet internal version: 0.1.1
- All validation tests produce identical results to previous versions

---

## [0.1.1] - 2026-01-24
**GitHub Release:** v0.1.1 | **Paclet Version:** 0.1.0

### Changed
- Minor metadata adjustments for Zenodo archival and DOI registration

### Notes
- **No functional changes relative to v0.1.0**
- This release exists solely to ensure proper archival and DOI registration via Zenodo
- Paclet internal version remains: 0.1.0 (no regeneration)

---

## [0.1.0] - 2026-01-24
**GitHub Release:** v0.1.0 | **Paclet Version:** 0.1.0

### Added
- **Initial public release**
- Symbolic implementation of the Faddeev–Jackiw reduction using geometrically constrained matrix bordering
- Deterministic Matrix Bordering Technique formulation (theorem-driven, not procedural)
- Iterative constraint propagation with explicit rank diagnostics
- Automatic detection of constraint hierarchies and gauge symmetries via null-space analysis
- Structured, queryable symbolic output via Wolfram `SummaryBox`
- Publication-ready visualization of the inverse symplectic structure via `FJSymplecticFrame`

### Notes
- Establishes the core theoretical and software architecture of the package
- Intended for analytical and research use on finite-dimensional constrained systems
- Accompanies manuscript: *"Faddeev–Jackiw Reduction of Singular Lagrangians: A Matrix Bordering Approach with Symbolic Implementation"*

[0.1.2]: https://github.com/echanlopez/BorderedFJReduction/releases/tag/v0.1.2
[0.1.1]: https://github.com/echanlopez/BorderedFJReduction/releases/tag/v0.1.1
[0.1.0]: https://github.com/echanlopez/BorderedFJReduction/releases/tag/v0.1.0
