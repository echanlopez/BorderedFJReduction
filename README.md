![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Release](https://img.shields.io/github/v/release/echanlopez/BorderedFJReduction?color=blue)
![Wolfram Language](https://img.shields.io/badge/Wolfram%20Language-14.0%2B-red.svg)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.18362979.svg)](https://doi.org/10.5281/zenodo.18362979)
[![Wolfram Paclet Repository](https://img.shields.io/badge/Wolfram%20Paclet%20Repository-EChanLopez%2FBorderedFJReduction-dd1100.svg?logo=data%3Aimage%2Fsvg%2Bxml%3Bbase64%2CPHN2ZyB2aWV3Qm94PSIwIDAgMTYgMTYiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI%2BPHBhdGggZD0iTTguMiAxNS40N1Y4LjExbDEuNTktLjkyIDQuNzgtMi43NnY3LjM2Wk0xLjQyIDQuNDMgNi4yMSA3LjJsMS42LjkydjcuMzZMMS40MyAxMS44Wk04IC40Mmw2LjM3IDMuNjhMOS42IDYuODYgOCA3Ljc4bC0xLjYtLjkyTDEuNjQgNC4xWm02Ljg2IDMuNUw4LjEuMDNhLjIuMiAwIDAgMC0uMiAwbC02Ljc2IDMuOWEuMi4yIDAgMCAwLS4xLjE4djcuOGMwIC4wNy4wNC4xNC4xLjE3bDYuNzYgMy45YS4yLjIgMCAwIDAgLjIgMGw2Ljc2LTMuOWEuMi4yIDAgMCAwIC4xLS4xN1Y0LjFhLjIuMiAwIDAgMC0uMS0uMTciIGZpbGw9IiNmNTgxMzQiLz48cGF0aCBkPSJtMS45OCA1LjM4IDUuMjggMy4wNXY2LjFsLTUuMjgtMy4wNVoiIGZpbGw9IiM4ZWFjY2YiLz48cGF0aCBkPSJNMTQuMDIgNS4zOHY2LjFsLTUuMjggMy4wNXYtNi4xWiIgZmlsbD0iI2E5Y2Q5MiIvPjxwYXRoIGQ9Im04IDEuMDUgNS4yOCAzLjA1TDggNy4xNSAyLjcyIDQuMVoiIGZpbGw9IiNiMDk3Y2YiLz48L3N2Zz4%3D)](https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/)

# BorderedFJReduction

<p align="center"> <img src="assets/hero.png" alt="Long exposure of the gauge motion of Brown's four masses: the corners of the square move, the masses stay at rest" width="100%"/> </p>

<p align="center"><i>A gauge symmetry, seen as a long exposure. The four rods of Brown's square turn about their masses as ρ(t) runs over its values: the corners move with alternating signs, the masses and their springs stay at rest.</i></p>

<p align="center">
  <a href="https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/"><img src="https://www.wolframcloud.com/obj/resourcesystem/webresources/PacletRepository/5.0.0/favicon/apple-touch-icon.png" alt="Wolfram Language Paclet Repository" width="64"></a><br>
  <b>Published in the <a href="https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/">Wolfram Language Paclet Repository</a></b>
</p>

Matrix bordering structure of the Faddeev-Jackiw algorithm: kernel reduction, symbolic automation and gauge-chain analysis.

> **BorderedFJReduction** is a symbolic computational engine that formalizes the Faddeev–Jackiw (FJ) reduction of singular Lagrangian systems as a geometrically constrained instance of the **Matrix Bordering Technique (MBT)**.
>
> Each consistency step of the Barcelos–Neto–Wotzasek algorithm is realized as a bordering of the pre-symplectic matrix. Because the pre-symplectic form is singular by hypothesis, the regularity of the resulting extended matrix is decided not by any inverse of that matrix, but by the **reduction to its null space**: the *reduced pairing* $\Gamma = N^{\top} B$, built from the pairing of the constraint gradients with a basis $N$ of $\ker(f^{(0)})$, controls termination through an exact determinant factorization.
>
> **New in 0.2.0: from null modes to gauge generators.** When the bordered matrix does not become regular, its residual kernel is routinely read as the space of gauge generators. That reading is not correct. Version 0.2.0 implements the theory that decides what the kernel does encode: it decomposes the kernel exactly, separates the first-class combinations from the null directions tangent to the constraint surface, and accepts a null mode as a gauge generator only when its **two-step gauge chain** $\delta\xi = \rho\thinspace u_0 + \dot\rho\thinspace u_1$ closes.
>
> **New in 0.3.0: two constraints or four.** `MasslessMotionAnalysis` applies the main theorem of the manuscript to a mechanical Lagrangian with one massless motion: it is a gauge freedom, or it is obstructed by exactly two or exactly four second-class constraints. The function gives the complete chain and tests the hypotheses.
>
> **Ranks on the constraint surface.** The code has been checked function by function against the revised manuscript. A rank computed at a generic point may drop on the constraint surface, where the motion takes place; `"SurfaceRank"` reports it, and a negative gauge verdict is no longer given where the generic rank does not decide.
>
> **Project status:** *Published.* The reduction engine corresponds to the article **"Matrix bordering structure of the Faddeev–Jackiw algorithm: kernel reduction and symbolic automation"**, E. Chan–López, A. Martín–Ruiz, J. M. Cabrera and J. M. Paulin Fuentes, *The European Physical Journal Plus* **141**, 932 (2026), published open access on 14 August 2026, [doi:10.1140/epjp/s13360-026-08146-x](https://doi.org/10.1140/epjp/s13360-026-08146-x) (preprint [arXiv:2602.12114](https://arxiv.org/abs/2602.12114)). The gauge-chain layer implements E. Chan–López, **"From Null Modes to Gauge Generators: A Bordered Faddeev–Jackiw Theory of Constraint Chains"**, [arXiv:2609.27966](https://arxiv.org/abs/2609.27966); version 0.3.0 follows its revised manuscript. The paclet has 16 documented functions, a guide page, release notes and a test suite of 44 verification tests.

___

## 📦 BorderedFJReduction

<p align="center"> <img src="docs/gauge_vs_obstructed.png" alt="Four masses on a square: springs on the masses (gauge) and springs on the corners (obstructed)" width="900"/> </p>

**Two systems that only the gauge chain tells apart.** Both arrangements of Brown's four masses have the same kinetic form, the same reduced pairing $\Gamma$, the same bracket matrix $M$ and the same null mode. Along that mode the potential $V(\rho)$ is constant when the springs hang from the masses, so the mode is a gauge direction for every stiffness $k$. When the springs hang from the corners the energy grows with $\rho$, the chain is obstructed by the class $k\thinspace (y_1 - y_2 + y_3 - y_4)$, and the symmetry reappears only on the stratum $k = 0$. The color of the rods is the energy. `GaugeChainAnalysis` and `StratifiedGaugeAnalysis` reproduce both verdicts.

___

## 🔍 Overview

BorderedFJReduction is a Wolfram Language paclet that provides a fully symbolic implementation of the Faddeev–Jackiw (FJ) reduction for singular Lagrangian systems.

The core contribution of this project is the realization that the FJ iterative extension of phase space is not a heuristic procedure, but a **geometrically constrained instance of the Matrix Bordering Technique (MBT)**, whose termination is governed by the reduction of the bordered matrix to the null space of the pre-symplectic form. This insight enables a deterministic, transparent and automatable reduction process, preserving full parametric dependence throughout the computation.

The engine returns an opaque symbolic object encapsulating the complete symplectic hierarchy, while exposing its internal structure through a controlled, queryable interface.

**Scope of the engine.** The reduction terminates in exactly one of three states: the extended matrix is **regularized**, the consistency condition produces an **inconsistency**, or the recursion **stalls** on a kernel whose contractions vanish weakly. Up to version 0.1.3 the last state was reported only as a gauge **candidate**. From version 0.2.0 the candidate is **decided**: the gauge-chain layer reports `"GaugeVerdict" -> "Gauge"` with the explicit generators, or `"NoGauge"` with the obstruction that rejects each candidate.

### Mathematical Foundation

For a first-order Lagrangian $L = a_i(\xi)\thinspace \dot\xi^{\thinspace i} - V(\xi)$ with singular pre-symplectic two-form $f^{(0)}_{ij} = \partial_i a_j - \partial_j a_i$, each iteration of the Barcelos–Neto–Wotzasek algorithm produces an antisymmetric **bordered** matrix

$$
f^{(m)} = \begin{pmatrix} f^{(0)} & B \cr -B^{\top} & 0 \end{pmatrix}, \qquad B_{j\alpha} = \frac{\partial \Omega_\alpha}{\partial \xi^{j}},
$$

where the bordering block $B$ collects the gradients of the consistency constraints $\Omega_\alpha$. Since $f^{(0)}$ is singular, any determinantal identity that presupposes an invertible anchor is unavailable; regularity is instead controlled by how $B$ couples to $\ker(f^{(0)})$.

Let the columns of $N \in \mathbb{R}^{n\times d}$ be an orthonormal basis of $\ker(f^{(0)})$ and define the **reduced pairing**

$$
\Gamma = N^{\top} B \in \mathbb{R}^{d\times k}, \qquad \Gamma_{a\alpha} = N_a^{\thinspace i}\thinspace \partial_i \Omega_\alpha .
$$

Eliminating the invertible symplectic core of $f^{(0)}$ by an orthogonal congruence yields the **exact determinant factorization**

$$
\det\big(f^{(m)}\big) = \Big(\prod_{\ell} \mu_\ell^{2}\Big)\thinspace \det(\Gamma)^2, \qquad \mu_\ell > 0,
$$

where the $\mu_\ell$ are the Pfaffian factors of the nonsingular block of $f^{(0)}$. Because the prefactor is strictly positive, for $k = d$ the extended matrix is regular **if and only if** $\det(\Gamma) \neq 0$.

**What $\Gamma$ is.** $\Gamma$ is the **primary–secondary block** of the reduced Dirac matrix, not the constraint bracket matrix. With the bracket matrix $M = B^{\top} f^{+} B$ of the generated constraints, relative to a choice of second-class splitting,

$$
C = \begin{pmatrix} 0 & -\Gamma \cr \Gamma^{\top} & M \end{pmatrix}, \qquad \mathrm{Pf}(C) = (-1)^{d(d+1)/2}\det\Gamma, \qquad \det C = \det(\Gamma)^2 ,
$$

independently of $M$. This explains the factorization: the bordered determinant is the determinant of the reduced Dirac matrix times a positive factor. What bordering does not compute is the block $M$, and that is exactly the block the first-class analysis needs.

**The residual kernel.** Writing $\Pi$ for the orthogonal projector onto $\ker\Gamma$,

$$
\dim\ker f^{(m)} = \underbrace{\dim\ker\Gamma^{\top}}_{\text{null directions tangent to }\Sigma} + \underbrace{\dim\ker\Gamma - \mathrm{rank}(\Pi M \Pi)}_{\text{first-class combinations}} .
$$

The first summand counts velocities that no constraint has yet fixed; the second, combinations that commute with all the constraints found so far, and are therefore *provisionally* first class. Neither is a count of gauge generators. Only the compression $\Pi M \Pi$, not $M$ itself, is independent of the splitting. The ranks that matter are those on the constraint surface $\Sigma$.

**Gauge chains.** A null mode $u_1 \in \ker f^{(0)}$ with nonvanishing contraction $\Phi_{u_1} = u_1\cdot\nabla V$ is not a gauge generator but the first link of a chain

$$
\delta\xi = \rho(t)\thinspace u_0(\xi) + \dot\rho(t)\thinspace u_1(\xi), \qquad f^{(0)} u_0 = \nabla\Phi_{u_1},
$$

and the chain closes into an exact symmetry of the action **if and only if** the class $[u_0\cdot\nabla V]$ vanishes in the effective ring modulo the ideal $\mathcal{I}_0$ of the *first-generation* constraints $\Omega_a = N_a\cdot\nabla V$, provided that the frame $N$ generates the null vectors over that ring. Membership in the ideal of *all* the constraints found, which is the criterion on which the iteration halts, is not sufficient.

The package automates the corresponding workflow:

* **Kernel reduction:** computes $\ker(f^{(m)})$ at every stage and the consistency contractions $v^{i}\partial_i V$ that generate the constraints $\Omega_\alpha$.
* **Weak-vanishing constraint algebra:** decides whether a generated constraint is new by **ideal membership** (Gröbner normal form), the correct notion of Dirac consistency for nonlinear constraints.
* **Exact kernel structure:** $\Gamma$, $M$, the dimension formula, the multiplier-free modes and the first-class combinations.
* **Gauge decision:** strong gauge directions, closure of two-step chains with explicit variations, symmetry certificates and canonical charges, and the obstruction class of every rejected candidate.
* **Massless motions:** for mechanical systems, the force and the null stiffness along the motion, the complete constraint chain and the parameters of each case.
* **Parameter strata:** the parameter factors whose vanishing changes a rank, a frame, the constraint structure or the gauge character, and the full reduction repeated on every stratum.

> Parameters are part of the classification, not coefficients to be cleared: **stratify first, simplify second.**

-----

## ✨ Key Features

- Fully symbolic implementation of the Faddeev–Jackiw reduction
- Theorem-driven formulation based on the Matrix Bordering Technique (not a procedural algorithm)
- **Kernel (null-space) reduction** of singular pre-symplectic matrices via the reduced pairing $\Gamma = N^{\top}B$
- Regularity governed by the exact determinant factorization $\det(f^{(m)}) = \big(\prod_\ell \mu_\ell^2\big)\det(\Gamma)^2$
- **Weak vanishing decided by ideal membership**, exact for nonlinear constraints and for trigonometric-polynomial data (via $\cos\theta\mapsto c$, $\sin\theta\mapsto s$ with the Pythagorean relations adjoined)
- **New in 0.2.0:** reduced Dirac matrix, dimension formula of the bordered kernel, first-class combinations and **gauge-chain analysis** with explicit generators, symmetry certificates, canonical charges and obstruction classes
- **New in 0.2.0:** conversion of mechanical Lagrangians quadratic in the velocities into first-order Faddeev–Jackiw systems, with the rank-jump locus of the velocity Hessian
- **New in 0.2.0:** **parameter stratification**, with the reduction and the gauge verdict repeated on every critical stratum
- **New in 0.2.0:** real inconsistency (a constraint surface without real points, such as $q^2 + 1 = 0$) and the trichotomy strong, weak or nonterminated for every null mode
- Exact preservation of parametric dependence throughout the reduction process (essential for bifurcation, stability and structural analysis)
- **New in 0.3.0:** `MasslessMotionAnalysis`, which decides between a gauge freedom, two second-class constraints and four, with exact tests of the hypotheses over the reals
- **New in 0.3.0:** comparison of the generic rank with the rank on the constraint surface (`"SurfaceRank"`), and the completion of first-class combinations by null-direction constraints
- Structured symbolic output encapsulated in a Wolfram `SummaryBox`, with an opaque but fully queryable association-based interface
- Transparent accounting of the recursion: bordering rounds, algorithm passes, multipliers, constraints adjoined per round and discarded candidates
- Publication-ready visualization of generalized symplectic structures
- Reference pages for every function, a guide page and a test suite

___

## 📐 Conceptual Architecture

The reduction process is internally organized as a **directed dependency graph** of symbolic states, rather than a linear algorithm. Each iteration corresponds to a bordered extension of the symplectic 2-form until regularity, an inconsistency or a residual kernel is detected; version 0.2.0 then follows the residual kernel along the logical spine of the gauge analysis.

<p align="center"> <img src="docs/chain_spine.png" alt="Logical spine of the gauge analysis" width="860"/> </p>

> The Faddeev–Jackiw procedure is a geometrically constrained matrix bordering process acting on symbolic symplectic data, whose termination is decided by the reduction to the null space of the pre-symplectic form, and whose residual kernel becomes gauge only when every obstruction along the chain vanishes.
___

## 📑 Table of Contents

- [🔧 Minimum Requirements](#-minimum-requirements)
- [🚀 Installation](#-installation)
- [🧮 What's New in v0.3.0](#-whats-new-in-v030)
- [🛠️ What's New in v0.2.1](#️-whats-new-in-v021)
- [🆕 What's New in v0.2.0](#-whats-new-in-v020)
- [🧪 Basic Usage](#-basic-usage)
- [🧭 Gauge Analysis](#-gauge-analysis)
- [🏗️ Brown's Mechanical Systems](#️-browns-mechanical-systems)
- [🖼️ Gallery](#️-gallery)
- [🧩 API Summary](#-api-summary)
- [⚠️ Messages and Failure Modes](#️-messages-and-failure-modes)
- [📚 Scientific Context and Related Work](#-scientific-context-and-related-work)
- [📖 Publication](#-publication)
- [👥 Authors' Contributions Statement](#-authors-contributions-statement)
- [🔮 Future Directions](#-future-directions)
- [🙏 Acknowledgements](#-acknowledgements)
- [📄 License](#-license)
- [📌 Citation and DOI](#-citation-and-doi)
- [📋 Development](#-development)

## 🔧 Minimum Requirements

- Wolfram Language / Mathematica **14.0 or later** (tested with 15.0)
- Wolfram Workbench (Eclipse-based IDE), *optional*
- Tested on Windows, macOS and Linux

## 🚀 Installation
### Option 1: Install from the Wolfram Language Paclet Repository (recommended)

The paclet is published in the [Wolfram Language Paclet Repository](https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/), with the reference pages, the guide and the release notes online:

```mathematica
PacletInstall["EChanLopez/BorderedFJReduction"]
```

Then load the package:

```mathematica
Needs["EChanLopez`BorderedFJReduction`"]
```

### Option 2: Install the release from GitHub

```mathematica
PacletInstall[
  "https://github.com/echanlopez/BorderedFJReduction/releases/download/v0.3.0/EChanLopez__BorderedFJReduction-0.3.0.paclet",
  ForceVersionInstall -> True
]
```

This edition also includes a compatibility loader: in notebooks written for 0.1.x, ``Needs["BorderedFJReduction`"]`` loads the same package. With the edition of the Paclet Repository, change that line to ``Needs["EChanLopez`BorderedFJReduction`"]``.

### Option 3: Local installation (development)

```mathematica
PacletInstall["/path/to/EChanLopez__BorderedFJReduction-0.3.0.paclet"]
```

### Version numbers

The Paclet Repository has its own numbering, which starts at 1.0.0 with the first version published there. Versions in the same row have the same code. Versions 0.2.0 and 0.2.1 also share their code; 0.3.0 changes it.

| GitHub and Zenodo | Wolfram Language Paclet Repository |
|---|---|
| v0.2.0 | 1.0.0, 1.0.1 |
| v0.2.1 | 1.0.2 |
| v0.3.0 | 1.1.0 |

> **Note:** From version 0.2.0 the paclet is named `EChanLopez/BorderedFJReduction`, with context ``EChanLopez`BorderedFJReduction` ``, as required by the Wolfram Language Paclet Repository. Every key of the 0.1.3 result keeps its meaning.

## 🧮 What's New in v0.3.0

The gauge-chain layer has been revised against the final manuscript of [arXiv:2609.27966](https://arxiv.org/abs/2609.27966).

**New function: `MasslessMotionAnalysis`.** Let $L = \tfrac12\dot q^{\top}K(q)\dot q - V(q)$ have one massless motion $w$, $K w = 0$, with $\mathcal{L}_w K = 0$. The force along the motion and its derivative, the *null stiffness*, are

$$
\varphi = w\cdot\nabla V, \qquad s = w\cdot\nabla\varphi .
$$

Theorem 4.4 of the manuscript says that, under four hypotheses, nothing else is needed:

| `"Case"` | Condition | Complete chain | Degrees of freedom |
|---|---|---|---|
| `"Gauge"` | $\varphi \equiv 0$ | $w\cdot p$, first class | $n-1$ |
| `"TwoConstraints"` | $s \neq 0$ on $\varphi = 0$ | $w\cdot p$ and $\varphi$, second class | $n-1$ |
| `"FourConstraints"` | $s = 0$ on $\varphi = 0$ | the previous two, $\chi = \lbrace\varphi, H\rbrace$ and $\psi = \lbrace\chi, H\rbrace$, second class | $n-2$ |

In the last two cases every gauge transformation, whatever its length, is trivial: it vanishes on solutions. The function returns the case, the constraints, the parameters for which each case holds, and the state of every hypothesis:

```mathematica
MasslessMotionAnalysis[m/2 (x1' + x2')^2 + m g (x1 + x2) - k1/2 (x1 - l1)^2 - k2/2 (x2 - l2)^2,
  {x1, x2}, Assumptions -> {m > 0}][[{"Case", "GaugeVerdict", "NullStiffness"}]]
(* <|"Case" -> "TwoConstraints", "GaugeVerdict" -> "NoGauge", "NullStiffness" -> k1 + k2|> *)
```

If a hypothesis fails or cannot be established the verdict is `"Undecided"`. The particle with einbein, $L = \dot x^2/2e + e x$, is such a case: it is a gauge system, and its kinetic form is not invariant along the massless motion.

**Corrections.** Four results of earlier versions change:

| Function | Versions 0.2.x | Version 0.3.0 |
|---|---|---|
| `BorderedFJMatrix`, `GaugeChainAnalysis` | `"NoGauge"` whenever no first-class combination exists at a generic point | `"NoGauge"` only if the rank does not drop on the constraint surface or on a component of it; otherwise `"Undecided"`. New key `"SurfaceRank"` |
| `ReducedConstraintMatrix` | `"SecondClassQ"` was `False` when the number of constraints differed from the number of null directions | decided by $\det C \neq 0$ for any number of constraints |
| `FirstClassCombinations` | listed combinations that are first class only together with null-direction constraints, without saying so | new keys `"Completions"` and `"FirstClassAlone"` |
| `GaugeChainAnalysis` | obstruction class computed in the polynomial ring, whatever the frame | computed in the ring in which the frame generates the null vectors; the inverted factor is under `"LocalizedAt"` |

The first change matters in practice. The Lagrangian $L = \tfrac12\dot z^2 - \tfrac12 (xy)^2$ has the exact symmetry $\delta x = \rho x$, $\delta y = -\rho y$, which the paclet does not find because its coefficients are not constant; earlier versions reported `"NoGauge"`:

```mathematica
GaugeChainAnalysis[FaddeevJackiwLagrangian[z'^2/2 - (x y)^2/2, {x, y, z}]][[
  {"GaugeVerdict", "SurfaceRank"}]]
(* <|"GaugeVerdict" -> "Undecided", "SurfaceRank" -> "DropsEverywhere"|> *)
```

The figures of the manuscript are now in the worked examples notebook and in this page, and the test suite has 44 verification tests. `FaddeevJackiwLagrangian` issues its message `reg` for a regular velocity Hessian.

## 🛠️ What's New in v0.2.1

Documentation release: the code, the options and the results are those of version 0.2.0. The formulas and several examples of the reference pages are corrected, every example has been evaluated again against its printed output, and the paclet is available from the Wolfram Language Paclet Repository.

## 🆕 What's New in v0.2.0

**Gauge-chain layer.** Eleven new functions implement the theory of [arXiv:2609.27966](https://arxiv.org/abs/2609.27966):

The last column gives the numbers of the revised manuscript; the prefix S marks its Supplementary Material.

| Function | Result | Theory |
|---|---|---|
| `FaddeevJackiwLagrangian` | first-order system from a Lagrangian quadratic in the velocities | Lemma E.1, Prop. E.2 |
| `BorderedKernelStructure` | $\Gamma$, $M$, dimension formula, multiplier-free modes | Thms. 3.1, B.2, Prop. B.4 |
| `ReducedConstraintMatrix` | reduced Dirac matrix, Pfaffian, determinantal factorization | Thm. C.5, Cor. S1.17, Prop. S1.18 |
| `FirstClassCombinations` | first-class combinations of the constraints | Thm. C.8 |
| `GaugeChainAnalysis` | strong directions, closing chains, obstructions | Thms. 4.1, A.3, D.2, D.5 |
| `NullModeClassification` | strong, weak or nonterminated null modes; real consistency | Thm. S3.7, Prop. S3.9 |
| `ParameterStrata` | critical parameter factors and their kinds | Thm. S3.1, Rem. S3.3 |
| `StratifiedGaugeAnalysis` | reduction and gauge verdict on every stratum | Rem. S3.3 |
| `MasslessMotionAnalysis` (0.3.0) | gauge freedom, two constraints or four; complete chain | Thms. 4.3, 4.4, Prop. 4.6 |
| `CanonicalCharge` | charge of a generator for declared Darboux pairs | Sec. S4 |
| `WeaklyEqualQ`, `ConstraintIdealEqualQ` | equality modulo the constraint ideal; equality of ideals | App. A |

**The engine decides its candidates.** `BorderedFJMatrix` stores the original data (`"OriginalVariables"`, `"OriginalOneForm"`, `"Potential"`, `"PresymplecticMatrix"`) and, on a candidate halt, the decision `"GaugeVerdict"` with the complete record under `"GaugeAnalysis"`. The 0.1.3 key `"GaugeSymmetry" -> "CandidateFound"` keeps its meaning: it still denotes only a candidate.

**Real inconsistency.** A constraint surface without real points now halts as `"Inconsistent"` even when $1$ is not in the constraint ideal (option `"RealConsistency"`).

**Documentation and tests.** Reference pages with Basic Examples, Scope, Options, Applications, Properties and Relations, Possible Issues and Neat Examples for all 15 functions, a guide page, release notes and 28 verification tests.

## 🧪 Basic Usage

```mathematica
Needs["EChanLopez`BorderedFJReduction`"]
```

The following animation illustrates the structured output of a typical reduction.

<p align="left">
  <img src="docs/bfjreduction.gif" alt="BorderedFJReduction basic symbolic reduction demo" width="720">
</p>

🔎 **Technical notes**

- **Parametric preservation:** physical parameters (masses, spring constants, couplings) remain symbolic throughout the computation, enabling sensitivity analysis and parametric studies without re-execution.
- **Design philosophy:** the output prioritizes *diagnostic information* (rank, iteration count, regularity status, gauge verdict) over raw symbolic expressions.

The output of `BorderedFJMatrix` is typically assigned to a symbolic object:

```mathematica
bfj = BorderedFJMatrix[kineticEnergy, symplecticPotential, vars];
```

The system may also be supplied declaratively, as an `Association` carrying the three system keys:

```mathematica
bfj = BorderedFJMatrix[<|
  "kinetic-energy"        -> kineticEnergy,
  "symplectic-potential"  -> symplecticPotential,
  "vars"                  -> vars|>];
```

A mechanical Lagrangian quadratic in the velocities is converted first:

```mathematica
sys = FaddeevJackiwLagrangian[
  m R^2/8 ((a1' - a2')^2 + (a2' - a3')^2 + (a3' - a1')^2) -
  k R^2/8 ((a1 - a2)^2 + (a2 - a3)^2 + (a3 - a1)^2), {a1, a2, a3}];

BorderedFJMatrix[sys]["GaugeVerdict"]
(* "Gauge": the simultaneous rotation of Brown's three pairs of pulleys *)
```

**Options of `BorderedFJMatrix`**

| Option | Default | Effect |
|---|---|---|
| `"MaxIterations"` | `5` | upper bound on **bordering rounds** (not on passes); the terminal readout pass is always granted |
| `"TraceStages"` | `False` | records a per-pass trace under `"StageData"` |
| `"RealConsistency"` | `Automatic` | tests the real emptiness of the constraint surface |
| `"GaugeAnalysis"` | `Automatic` | decides the gauge character of a candidate halt |
| `"CanonicalPairs"` | `{}` | Darboux pairs used for the charges of the generators |

The returned object supports the following query interface:

```mathematica
bfj["Constraints"]
bfj["ExtendedMatrix"]
bfj["InverseExtendedMatrix"]
bfj["MatrixStatus"]
bfj["GaugeSymmetry"]
bfj["GaugeVerdict"]
bfj["GaugeAnalysis"]
bfj["SurfaceRank"]
bfj["IterationCount"]
bfj["PassCount"]
bfj["Properties"]
```

| `"MatrixStatus"` | Meaning |
|---|---|
| `"Regularized"` | the bordered matrix has full rank at a generic point and `"InverseExtendedMatrix"` holds the generalized brackets; see `"SurfaceRank"` for its rank on the constraint surface |
| `"GaugeCandidate"` | the recursion stalled with a residual kernel whose contractions vanish weakly; see `"GaugeVerdict"` |
| `"Inconsistent"` | the constraint surface is empty (a variable-free constraint, or no real points) |

| `"SurfaceRank"` | Rank of the reduced matrix on the constraint surface |
|---|---|
| `"Constant"` | the generic rank |
| `"DropsOnSubset"` | smaller on a subset of lower dimension |
| `"DropsOnComponent"` | smaller on a component of maximal dimension |
| `"DropsEverywhere"` | smaller on the whole surface |

The two counters satisfy two invariants worth using as an audit:

```mathematica
Length[bfj @ "ConstraintsPerStage"] === bfj @ "IterationCount"   (* rounds *)
Total [bfj @ "ConstraintsPerStage"] === bfj @ "MultiplierCount"  (* multipliers *)
```

To visualize the generalized symplectic brackets of a regularized reduction:

```mathematica
FJSymplecticFrame[bfj]
```

<p align="left">
  <img src="docs/bfjreduction2.gif" alt="FJSymplecticFrame visualization demo" width="600">
</p>

## 🧭 Gauge Analysis

The residual kernel of the bordered matrix is routinely read as the space of gauge generators. Consider the following four-variable system, from Appendix G of [arXiv:2609.27966](https://arxiv.org/abs/2609.27966):

```mathematica
counterexample = <|
  "kinetic-energy"       -> q2 Derivative[1][q1],
  "symplectic-potential" -> q1 q3 + q2 q4,
  "vars"                 -> {q1, q2, q3, q4}|>;

bfj = BorderedFJMatrix[counterexample];
{bfj["GaugeSymmetry"], bfj["GaugeVerdict"]}
(* {"CandidateFound", "NoGauge"} *)
```

The engine halts with a two-dimensional residual kernel whose contractions both lie in the constraint ideal, the textbook signature of gauge freedom. Yet the Euler–Lagrange equations read $\dot q_2 = -q_3$, $\dot q_1 = q_4$, $q_1 = 0$, $q_2 = 0$, so $q_1 \equiv q_2 \equiv 0$ and, differentiating, $q_3 = q_4 = 0$: the system has **zero degrees of freedom and admits no gauge transformation whatsoever**. The potential depends on the degenerate coordinates only through the constraints, $V = q_3\Omega_1 + q_4\Omega_2$, so no ideal-membership test can tell this situation apart from genuine gauge freedom.

The chain criterion does:

```mathematica
GaugeChainAnalysis[bfj]["Obstructions"][[All, "ObstructionClass"]]
(* {-q4, q3}: both classes are nonzero modulo <q1, q2> *)

BorderedKernelStructure[bfj]["DimensionFormula"]
(* tangent null directions 2, ker Γ 2, rank ΠMΠ 2: no first-class combination *)
```

A genuine gauge system gives the generator explicitly, with a certificate that the chain identity holds:

```mathematica
GaugeChainAnalysis[<|"kinetic-energy" -> q2 q1', "symplectic-potential" -> q2 q3,
  "vars" -> {q1, q2, q3}|>, "CanonicalPairs" -> {q1 -> q2}]["Generators"][[1]]
(* "GaugeVariation" -> <|q1 -> ρ(t), q2 -> 0, q3 -> ρ'(t)|>,
   "SymmetryCertificate" -> True, charge q2 *)
```

And the parameters decide where the gauge character changes:

```mathematica
StratifiedGaugeAnalysis[<|"kinetic-energy" -> p1 q1' + α q1 q2',
  "symplectic-potential" -> p1^2/2 + β/2 (q1 - q2)^2, "vars" -> {q1, q2, p1}|>, {α, β}]
(* generic stratum: "Regularized", "NoGauge";  β -> -α^2: "Gauge" *)
```

___

## 🏗️ Brown's Mechanical Systems

The mechanical systems analysed by J. D. Brown are the natural test bench of the reduction: their velocity Hessians are singular, so the first-order form produced by `FaddeevJackiwLagrangian` has primary constraints, and the engine must decide whether the residual null modes are gauge. In each of them some displacement $w$ costs no kinetic energy, $K w = 0$. Such a *massless motion* cannot absorb a force: either the force $\varphi = w\cdot\nabla V$ vanishes identically, and the motion is a gauge freedom, or its vanishing restricts the configuration.

The figures are those of the manuscript of [arXiv:2609.27966](https://arxiv.org/abs/2609.27966), except the masses on a ring, whose figure comes from the [Wolfram Community notebook](https://community.wolfram.com/groups/-/m/t/3791192) *BorderedFJReduction: A Symbolic Engine for the Faddeev–Jackiw Reduction* (Staff Pick).

### Gauge freedom that no parameter removes

<p align="center"> <img src="assets/figures/three_pulleys.png" alt="Three pairs of massless pulleys threaded by one closed cord, with three masses on springs" width="560"/> </p>

**Three pairs of pulleys.** The lower pulleys are fixed and turn through $\alpha_1, \alpha_2, \alpha_3$; one closed cord threads the three pairs. Turning the three fixed pulleys together, $w = (1,1,1)$, moves no mass and stretches no spring, so $\varphi \equiv 0$ for every $k$ and every $R$.

<p align="center"> <img src="assets/figures/two_pulleys.png" alt="Two massless pulleys with one suspended mass" width="380"/> </p>

**Two pulleys and one mass.** The gauge direction $w = (-R_2, R_1)$ depends on the geometry of the apparatus: one pulley pays out as much cord as the other takes up.

### The same kinetic energy, different gauge content

<p align="center"> <img src="assets/figures/four_masses.png" alt="Four masses at the midpoints of four rods: springs on the masses and springs on the corners" width="820"/> </p>

**Four masses on a square.** The arrows show the massless motion $w = (-1, 1, -1, 1)$: the corners move and the masses stay at rest. It is a gauge freedom when the springs hang from the masses (a), and it is obstructed when they hang from the corners (b).

### Obstructed motions: two constraints or four

<p align="center"> <img src="assets/figures/compound_springs.png" alt="Compound springs: two springs in series with a massless joint, and the equivalent single spring" width="560"/> </p>

**Compound springs.** The joint of two springs in series has no mass. The null stiffness $s = w^{\top}(\nabla\nabla V)\thinspace w = k_1 + k_2$ decides the length of the constraint chain (Theorem 4.4 of the manuscript): for $s \neq 0$ there are two second-class constraints, the joint settles where the tensions balance, and the pair acts as one spring of stiffness $k_{\mathrm{eff}}$; for $k_1 + k_2 = 0$ there are four.

<p align="center"> <img src="assets/figures/pendulum_two_springs.png" alt="Pendulum hung from two springs: massless motion of the joint and equilibrium configuration" width="640"/> </p>

**Pendulum hung from two springs.** The joint $(x, y)$ is massless; it can turn about the mass, along the dashed circle, without kinetic energy.

<p align="center"> <img src="assets/brown/masses_springs_ring.png" alt="Three masses on a ring joined by springs to a massless junction" height="260"/> </p>

**Masses on a ring.** The junction of the three springs is massless and has two massless motions.

```mathematica
T4 = m/2 (((y1' + y2')/2)^2 + ((y2' + y3')/2)^2 + ((y3' + y4')/2)^2 + ((y4' + y1')/2)^2);
brown = {
  "compound spring" -> FaddeevJackiwLagrangian[m/2 (x1' + x2')^2 -
      (k1/2 (x1 - l1)^2 + k2/2 (x2 - l2)^2 - m g (x1 + x2)), {x1, x2}],
  "three pairs of pulleys" -> FaddeevJackiwLagrangian[m R^2/8 ((a1' - a2')^2 + (a2' - a3')^2 +
      (a3' - a1')^2) - k R^2/8 ((a1 - a2)^2 + (a2 - a3)^2 + (a3 - a1)^2), {a1, a2, a3}],
  "two pulleys and one mass" -> FaddeevJackiwLagrangian[m/2 (R1 b1' + R2 b2')^2 +
      m g (R1 b1 + R2 b2), {b1, b2}],
  "four masses, springs on corners" -> FaddeevJackiwLagrangian[T4 - (m g (y1 + y2 + y3 + y4) +
      k/2 ((a - y1)^2 + (a - y2)^2 + (a - y3)^2 + (a - y4)^2)), {y1, y2, y3, y4}],
  "four masses, springs on masses" -> FaddeevJackiwLagrangian[T4 - (m g (y1 + y2 + y3 + y4) +
      k/8 ((2 a - y1 - y2)^2 + (2 a - y2 - y3)^2 + (2 a - y3 - y4)^2 + (2 a - y4 - y1)^2)),
      {y1, y2, y3, y4}]};
KeyValueMap[{#1, #2["MatrixStatus"], #2["GaugeVerdict"]} &,
  Map[BorderedFJMatrix, Association[brown]]]
```

| System | `"MatrixStatus"` | Constraints | `"GaugeVerdict"` |
|---|---|---|---|
| Compound spring | `"GaugeCandidate"` | 2 | `"NoGauge"` |
| Pendulum and two springs (first-order form) | `"Regularized"` | 1 | `"NoGauge"` |
| Masses on a ring (first-order form) | `"Regularized"` | 2 | `"NoGauge"` |
| Three pairs of pulleys | `"GaugeCandidate"` | 1 | `"Gauge"` |
| Two pulleys and one mass | `"GaugeCandidate"` | 1 | `"Gauge"` |
| Four masses, springs on the corners | `"GaugeCandidate"` | 2 | `"NoGauge"` |
| Four masses, springs on the masses | `"GaugeCandidate"` | 1 | `"Gauge"` |

Five of the systems halt on a gauge candidate, but only three of them are gauge: the halting criterion of the engine cannot tell them apart, and the two-step chain of `GaugeChainAnalysis` can. The worked examples notebook [`Examples/BorderedFJReduction_Examples.nb`](Examples/BorderedFJReduction_Examples.nb) treats each system in detail, and every reference page of the paclet uses at least one of them in its Applications section.

On the stratum $k_1 + k_2 = 0$ of the compound springs the iteration finds three of the four constraints and leaves a residual kernel of dimension two. That kernel is not a gauge freedom either:

```mathematica
With[{o = BorderedFJMatrix[FaddeevJackiwLagrangian[m/2 (x1' + x2')^2 + m g (x1 + x2) -
    k1/2 (x1 - l1)^2 + k1/2 (x2 - l2)^2, {x1, x2}]]},
  o /@ {"ConstraintsLength", "KernelDimension", "GaugeVerdict"}]
(* {3, 2, "NoTwoStepChain"} *)
```

`MasslessMotionAnalysis` gives the complete chain and excludes a gauge freedom of any length:

```mathematica
MasslessMotionAnalysis[m/2 (x1' + x2')^2 + m g (x1 + x2) - k1/2 (x1 - l1)^2 + k1/2 (x2 - l2)^2,
  {x1, x2}, Assumptions -> {m > 0, k1 != 0}][[{"Case", "GaugeVerdict", "DegreesOfFreedom"}]]
(* <|"Case" -> "FourConstraints", "GaugeVerdict" -> "NoGauge", "DegreesOfFreedom" -> 0|> *)
```

___

## 🖼️ Gallery

<p align="center"> <img src="docs/parameter_plane.png" alt="Gauge stratum in the plane of parameters" width="720"/> </p> <p align="left"> <b>The two-parameter system of Section 6.3 of arXiv:2609.27966, an example of García and Pons (<i>Int. J. Mod. Phys. A</i> 12, 451, 1997) up to a total derivative. The reduced pairing is Γ = α² + β: off the parabola the reduction is regular and the constraint is second class; on it the two-step chain closes and δq<sub>1</sub> = δq<sub>2</sub> = αρ(t) is an exact gauge symmetry. The general solution acquires one arbitrary function of time exactly there.</b> </p>

___

## 🧩 API Summary

**Reduction**

- `BorderedFJMatrix` iterative bordered reduction, with regular, inconsistent and gauge verdicts
- `FaddeevJackiwLagrangian` first-order Faddeev–Jackiw system from a Lagrangian quadratic in the velocities
- `FaddeevJackiwMatrix` presymplectic matrix of a one-form

**Kernel and constraint algebra**

- `BorderedKernelStructure` exact block structure and dimension of the bordered kernel
- `ReducedConstraintMatrix` reduced Dirac matrix, Pfaffian and determinantal factorization
- `FirstClassCombinations` first-class combinations of the accumulated constraints
- `NullModeClassification` strong, weak and nonterminated null modes; real consistency

**Gauge generators and parameters**

- `GaugeChainAnalysis` strong gauge directions and closure of two-step gauge chains
- `MasslessMotionAnalysis` massless motions of mechanical systems: gauge freedom, two second-class constraints or four
- `CanonicalCharge` canonical charge of a generator for declared Darboux pairs
- `ParameterStrata` critical parameter factors and their kinds
- `StratifiedGaugeAnalysis` reduction and gauge verdict on every stratum

**Utilities**

- `WeaklyEqualQ`, `ConstraintIdealEqualQ`, `FJSymplecticFrame`, `ToSubscript`

**Keys of the `BorderedFJMatrix` object**

- *Structural data (all halts):* `"Constraints"`, `"ExtendedMatrix"`, `"ExtendedMatrixRank"`, `"ExtendedOneForm"`, `"ExtendedSymplecticVariables"`, `"MatrixStatus"`, `"GaugeSymmetry"`, `"GaugeVerdict"`, `"SurfaceRank"`, and the original data `"OriginalVariables"`, `"OriginalOneForm"`, `"Potential"`, `"PresymplecticMatrix"`
- *Recursion accounting:* `"IterationCount"`, `"PassCount"`, `"ConstraintsPerStage"`, `"MultiplierCount"`, `"ConstraintsLength"`, `"RedundantConstraints"`, `"Diagnostics"`, `"StageData"`
- *Regularized halt:* `"InverseExtendedMatrix"`
- *Gauge-candidate halt:* `"GaugeCandidateBranch"`, `"GaugeCandidateReason"`, `"GaugeCandidateMethod"`, `"KernelDimension"`, `"CandidateMultiplicity"`, `"GaugeAnalysis"`
- *Inconsistent halt:* `"InconsistencyWitness"`

The convention of the gauge-chain layer is

$$
f^{(m)} = \begin{pmatrix} f^{(0)} & B \cr -B^{\top} & 0 \end{pmatrix}.
$$

The reduction engine borders with the opposite sign of the multiplier block, which changes no rank, kernel dimension or determinant.

___

## ⚠️ Messages and Failure Modes

| Message | Condition | Result |
|---|---|---|
| `BorderedFJMatrix::lin` | the kinetic term is not linear in `Derivative[1][q]` | `$Failed` |
| `BorderedFJMatrix::maxit` | `"MaxIterations"` is not a positive integer or `Infinity` | `$Failed` |
| `BorderedFJMatrix::iter` | the allowed bordering rounds were exhausted with the matrix still unregularized | `$Failed` |
| `BorderedFJMatrix::incons` | a nonvanishing, variable-free consistency condition was generated | object with `"MatrixStatus" -> "Inconsistent"` |
| `BorderedFJMatrix::rincons` | the constraints have no common real zero | object with `"MatrixStatus" -> "Inconsistent"` |
| `BorderedFJMatrix::degsurf` | the rank of the bordered matrix drops on the constraint surface or on a component of it, and the verdict rests on that rank | object with `"GaugeVerdict" -> "Undecided"` |
| `BorderedFJMatrix::nonpoly` | the constraint data is neither polynomial nor trigonometric-polynomial; ideal tests fall back to generic gradient rank | object, with generic verdicts |
| `FaddeevJackiwLagrangian::reg` | the velocity Hessian is regular | canonical system without primary constraints |
| `MasslessMotionAnalysis::regular`, `::linear` | there is no massless motion; the Lagrangian has terms linear in the velocities | `$Failed` |
| `FaddeevJackiwLagrangian::quad` | the Lagrangian is not quadratic in the velocities | `$Failed` |
| `FJSymplecticFrame::noinv` | the object carries no `"InverseExtendedMatrix"` | `$Failed` |

**Scope of the gauge decision.** Constant-coefficient combinations, chains of two steps, and strata of codimension one. The verdict `"NoTwoStepChain"` says that first-class combinations exist and that no such chain closes; it does not exclude longer chains or coefficients that depend on the variables. For mechanical systems with one massless direction, Theorem 4.4 of the revised manuscript of [arXiv:2609.27966](https://arxiv.org/abs/2609.27966) excludes gauge transformations of any length, and `MasslessMotionAnalysis` applies it and tests its four hypotheses. Ranks are computed at a generic point and compared with their value on the constraint surface; when the comparison is not possible (non-algebraic data, or a test that exceeds its time) `"SurfaceRank"` is `Missing`, and the verdict is generic.

___

## 📚 Scientific Context and Related Work

The theoretical foundation of this package is rooted in the geometric formulation of constrained dynamics introduced by Faddeev and Jackiw, which recasts singular Lagrangian systems in terms of pre-symplectic structures rather than hierarchical constraint classifications.

The full iterative power of the method was developed by Barcelos-Neto and Wotzasek, who established a systematic procedure for extending the phase space until either a regular symplectic manifold or a gauge symmetry is revealed.

From a linear-algebra perspective, the present implementation makes explicit the connection between the Faddeev–Jackiw iteration and the Matrix Bordering Technique, a classical tool in numerical analysis and bifurcation theory for handling rank-deficient operators and structured singularities. For the singular anchor of a pre-symplectic form, regularity is decided by the reduction to the null space: the reduced pairing $\Gamma = N^{\top}B$ factorizes the determinant of the bordered matrix and is the primary–secondary block of the reduced Dirac matrix.

Version 0.2.0 places the bordered formalism inside the Dirac–Bergmann picture. It does not identify the two algorithms: it uses a dictionary between them, in which bordering computes the block $\Gamma$ and the first-class analysis recovers the block $M$. The mechanical systems of J. D. Brown (*Am. J. Phys.* **91**, 214 (2023)) are analysed by bordering and the chain criterion, and the conclusions agree with Brown's Dirac–Bergmann analysis in every case examined.

Compared with procedural computer-algebra treatments, which typically carry explicit time dependencies $q_i(t)$ and re-derive the constraint hierarchy at each step, the present engine adopts a declarative, association-based design: the physical system is a static specification of structural data, phase-space coordinates are atomic symbols, and the reduction is a deterministic transformation of symbolic states.

> **This software is not a replacement for Dirac–Bergmann methods, but a complementary algebraic formulation.**

___

## 📖 Publication

**Published article (reduction engine):**

> **Matrix bordering structure of the Faddeev–Jackiw algorithm:  
> kernel reduction and symbolic automation**  
> E. Chan–López, A. Martín–Ruiz, J. M. Cabrera and J. M. Paulin Fuentes,  
> *Eur. Phys. J. Plus* **141**, 932 (2026). Open access.  
> [doi:10.1140/epjp/s13360-026-08146-x](https://doi.org/10.1140/epjp/s13360-026-08146-x)  
> Preprint: [arXiv:2602.12114](https://arxiv.org/abs/2602.12114) [math-ph].

**Gauge-chain theory (from version 0.2.0):**

> **From Null Modes to Gauge Generators:  
> A Bordered Faddeev–Jackiw Theory of Constraint Chains**  
> E. Chan–López, [arXiv:2609.27966](https://arxiv.org/abs/2609.27966) [math-ph] (2026).

The executable reproduction of the reported reductions and gauge verdicts is in the `Examples` directory.

___

## 👥 Authors' Contributions Statement

### Versions 0.2.0 and later

- **Ramón Eduardo Chan López:** Original Idea, Conceptualization, Methodology, Software (Lead Architect, Design and Implementation), Formal Analysis, Investigation, Validation, Writing – Original Draft, and Package Maintenance.

- **José Alberto Martín Ruiz:** Conceptualization, Methodology, Formal Analysis, Software (Design Contributions), and Writing – Review & Editing.

### Historical Contributions

The initial development and earlier releases of BorderedFJReduction (versions 0.1.x) also benefited from the following contributions:

- **Jaime Manuel Cabrera:** Review & Editing (earlier development stage).

- **Jorge Mauricio Paulin Fuentes:** Review & Editing (earlier development stage).

These historical contributions are acknowledged as part of the project's development record and do not imply participation in the development or maintenance of version 0.2.0 or later.

The affiliations of the authors at the time of each release are recorded in [`AFFILIATIONS.md`](AFFILIATIONS.md).

___

## 🔮 Future Directions

The current engine targets finite-dimensional systems (point mechanics). Within that setting the directions left open are systems with several massless motions, longer chains outside the scope of Theorem 4.4, functional coefficients through syzygies modulo the constraint ideal, the gauge structure on degeneracy strata and the relation between the halting surface of the iteration and the final constraint manifold of Gotay–Nester–Hinds.

Beyond that, the algebraic architecture is designed as a kernel for future extensions toward:

- Field theories
- Symbolic tensor calculus
- Infinite-dimensional constraint surfaces
- Gauge theories (Maxwell, Yang–Mills)

The long-term vision is a Tensor Faddeev–Jackiw Engine, where constraint handling emerges directly from the algebraic structure of the symplectic form.

### **Extension to infinite-dimensional settings (remarks)**
The algebraic logic underlying matrix bordering and kernel reduction admits operator-theoretic generalizations. In the transition to continuum systems, the finite-dimensional pre-symplectic matrices are replaced by integro-differential operators and the null-space reduction lifts to the corresponding operator setting. Bordered and reduced-operator constructions of this kind have been systematically studied for bounded and complementable operators on Hilbert spaces, providing a mathematically consistent backdrop for infinite-dimensional extensions under suitable analytic hypotheses.

**References on Matrix Bordering and reduced-operator constructions:**

- G. H. Golub and C. F. Van Loan, *Matrix Computations*, 4th ed., Johns Hopkins University Press (2013). Chapter 3 discusses matrix bordering techniques and their applications in numerical linear algebra.
- A. Galántai, *Rank reduction and bordered inversion*, Linear Algebra and its Applications **336** (2001), 97–104. Rank-reduction framework for bordered matrices underlying the determinant factorization.
- C. Băcuţă, *Schur complements on Hilbert spaces*, Journal of Computational and Applied Mathematics **231** (2009). https://www.sciencedirect.com/science/article/pii/S0377042708004305. Operator-theoretic backdrop relevant to infinite-dimensional extensions.
___

## 🙏 Acknowledgements

### Historical Acknowledgement (versions 0.1.x)

The lead developer acknowledges **[Eric Rimbey](https://community.wolfram.com/web/eric3)** for his critical feedback and rigorous code reviews during the early stages of this project.

His emphasis on immutability, explicit semantic structure, and disciplined control of symbolic state played a decisive role in the design of the 0.1.x engine, particularly in its rule-based structure and transparent error handling.

This acknowledgement belongs to the project's development record and does not imply participation in version 0.2.0 or later.

___

## 📄 License

This project is released under the MIT License.

The software is intended for academic and research use, providing a transparent and reproducible implementation of the methods described in the published article and in the gauge-chain preprint.

___
## 📌 Citation and DOI

If you use this software in academic work, please cite the article, the gauge-chain preprint when the gauge analysis is used, and the archived software release:

- **Article DOI (Eur. Phys. J. Plus 141, 932 (2026)):** https://doi.org/10.1140/epjp/s13360-026-08146-x  
- **Gauge-chain preprint:** https://arxiv.org/abs/2609.27966  
- **Wolfram Language Paclet Repository:** https://resources.wolframcloud.com/PacletRepository/resources/EChanLopez/BorderedFJReduction/  
- **Concept DOI (all software versions):** https://doi.org/10.5281/zenodo.18362979  
- **Version-specific DOI (v0.3.0):** https://doi.org/10.5281/zenodo.25641904  
- **Version-specific DOI (v0.2.0, superseded):** https://doi.org/10.5281/zenodo.25615692  
- **Version-specific DOI (v0.1.3, superseded):** https://doi.org/10.5281/zenodo.22135003  
- **Version-specific DOI (v0.1.2, superseded):** https://doi.org/10.5281/zenodo.18487436  
- **Version-specific DOI (v0.1.1, superseded):** https://doi.org/10.5281/zenodo.18362980
___

## BibTeX Citation

### Article

```bibtex
@article{ChanMartinBorderedFJReduction,
  title   = {Matrix bordering structure of the Faddeev--Jackiw algorithm:
             kernel reduction and symbolic automation},
  author  = {Chan--L{\'o}pez, E. and
             Mart{\'\i}n--Ruiz, A. and
             Cabrera, Jaime Manuel and
             Paulin Fuentes, Jorge Mauricio},
  journal = {The European Physical Journal Plus},
  volume  = {141},
  pages   = {932},
  year    = {2026},
  issn    = {2190-5444},
  publisher = {Springer Berlin Heidelberg},
  doi     = {10.1140/epjp/s13360-026-08146-x}
}
```

### Gauge-chain theory

```bibtex
@misc{ChanLopezNullModes2026,
  title         = {From Null Modes to Gauge Generators:
                   A Bordered Faddeev--Jackiw Theory of Constraint Chains},
  author        = {Chan--L{\'o}pez, E.},
  year          = {2026},
  eprint        = {2609.27966},
  archivePrefix = {arXiv},
  primaryClass  = {math-ph}
}
```

### Software

```bibtex
@software{ChanLopez_BorderedFJReduction_2026,
  author    = {Chan--L{\'o}pez, Ram{\'o}n Eduardo},
  title     = {BorderedFJReduction:
  A Symbolic Engine for the Faddeev--Jackiw Reduction as Constrained Matrix Bordering},
  version   = {0.3.0},
  year      = {2026},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25641904},
  url       = {https://github.com/echanlopez/BorderedFJReduction}
}
```

## 📋 Development

For maintainers and contributors:

- [Release checklist](docs/RELEASE_CHECKLIST.md)
- [Changelog](CHANGELOG.md)
- Run the test suite with `TestReport["PacletSource/Tests/BorderedFJReduction.wlt"]` in a fresh kernel.
