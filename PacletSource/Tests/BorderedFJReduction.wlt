(* ::Package:: *)

(* Tests of the paclet EChanLopez/BorderedFJReduction 0.3.0.  Run with
   TestReport["BorderedFJReduction.wlt"] in a fresh kernel.  Theorem and
   equation numbers refer to E. Chan-Lopez, "From Null Modes to Gauge
   Generators: a bordered Faddeev-Jackiw theory of constraint chains",
   arXiv:2609.27966 (NM; numbers of the revised manuscript, with the prefix S
   for its Supplementary Material), and to Chan-Lopez, Martin-Ruiz, Cabrera and Paulin
   Fuentes, Eur. Phys. J. Plus 141, 932 (2026) (EPJP). *)

If[PacletFind["EChanLopez/BorderedFJReduction"] === {},
  PacletDirectoryLoad[ParentDirectory[DirectoryName[$TestFileName]]]];

(* Loading. The paclet is found and its 16 public functions are defined. *)
VerificationTest[
  Needs["EChanLopez`BorderedFJReduction`"];
  Length[Names["EChanLopez`BorderedFJReduction`*"]],
  16,
  TestID -> "Load-PublicSymbols"
]

(* Compatibility. Notebooks written for 0.1.x call Needs["BorderedFJReduction`"];
   the legacy loader must put the new context on $ContextPath. *)
VerificationTest[
  Needs["BorderedFJReduction`"];
  MemberQ[$ContextPath, "EChanLopez`BorderedFJReduction`"],
  True,
  TestID -> "Load-LegacyContext"
]

(* Regression (EPJP, Benchmark I). The Hojman-Urrutia system is regularized in one
   bordering round and its generalized brackets are the matrix (5) of EPJP. *)
VerificationTest[
  With[{o = BorderedFJMatrix[(q2 + q3) q1' + k q3', 1/2 ((k^2 - q3^2) - 2 q2 q3), {q1, q2, q3}]},
    {o["MatrixStatus"], o["IterationCount"], o["InverseExtendedMatrix"], o["GaugeVerdict"]}],
  {"Regularized", 1, {{0, 0, 1, 0}, {0, 0, 0, -1}, {-1, 0, 0, 1}, {0, 1, -1, 0}}, "NoGauge"},
  TestID -> "Regression-HojmanUrrutia"
]

(* Appendix G of NM. The iteration halts on two weakly vanishing contractions, exactly as
   a gauge system would; the engine therefore still reports a candidate. The new layer
   decides that there is no gauge freedom: no first-class combination exists. *)
VerificationTest[
  With[{o = BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]},
    {o["GaugeSymmetry"], o["GaugeVerdict"]}],
  {"CandidateFound", "NoGauge"},
  TestID -> "Counterexample-Verdict"
]

(* Theorem S5.4 of NM. The decisive classes of the two candidate chains are -q4 and q3,
   both nonzero modulo the ideal <q1, q2>. *)
VerificationTest[
  Lookup[GaugeChainAnalysis[BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]]["Obstructions"],
    "ObstructionClass"],
  {-q4, q3},
  TestID -> "Counterexample-ObstructionClasses"
]

(* Theorem 3.1 for Appendix G: dim ker f^(1) = 2 + 2 - 2, with Gamma = 0 and M invertible. *)
VerificationTest[
  With[{s = BorderedKernelStructure[BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]]},
    {s["Gamma"], s["DimensionFormula"]["Total"], s["DimensionFormula"]["Verified"], s["FirstClassCount"]}],
  {{{0, 0}, {0, 0}}, 2, True, 0},
  TestID -> "Counterexample-DimensionFormula"
]

(* Section S5.2 of NM (regime IV). The chain closes and gives the exact symmetry (S5.2):
   delta q1 = rho, delta q2 = 0, delta q3 = rho'. *)
VerificationTest[
  BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}]["GaugeAnalysis"]["Generators"][[1, "GaugeVariation"]],
  <|q1 -> \[FormalRho][\[FormalT]], q2 -> 0, q3 -> Derivative[1][\[FormalRho]][\[FormalT]]|>,
  TestID -> "RegimeIV-GaugeVariation"
]

(* Section S5.2 of NM. With the Darboux pair q1 <-> q2 the canonical charge is the
   first-class constraint q2 itself. *)
VerificationTest[
  GaugeChainAnalysis[BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}],
    "CanonicalPairs" -> {q1 -> q2}]["Generators"][[1, "Charge", "Charge"]],
  q2,
  TestID -> "RegimeIV-Charge"
]

(* Theorem C.8 of NM for regime IV: the single generated constraint is first class. *)
VerificationTest[
  FirstClassCombinations[BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}]]["Constraints"],
  {q2},
  TestID -> "RegimeIV-FirstClass"
]

(* Regime III of NM: no constraint is generated, and e3 is a strong gauge direction
   (Theorem A.3), since f e3 = 0 and e3 . grad V = 0 identically. *)
VerificationTest[
  GaugeChainAnalysis[<|"kinetic-energy" -> q2 q1', "symplectic-potential" -> q1^2 q2,
    "vars" -> {q1, q2, q3}|>][[{"GaugeVerdict", "StrongDirections"}]],
  <|"GaugeVerdict" -> "Gauge", "StrongDirections" -> {{0, 0, 1}}|>,
  TestID -> "RegimeIII-StrongDirection"
]

(* Proposition S3.9 of NM. The constraint q1^2 + 1 has no real zero although 1 is not in
   the ideal it generates; the engine must halt as inconsistent. *)
VerificationTest[
  BorderedFJMatrix[q2 q1', (q1^2 + 1) q3, {q1, q2, q3}]["MatrixStatus"],
  "Inconsistent",
  {BorderedFJMatrix::rincons},
  TestID -> "RealInconsistency"
]

(* Example S1.9 and Corollary S1.17 of NM. For L = q2 q1' - m q3^2/2 the reduced Dirac matrix
   is {{0, -m}, {m, 0}}, its Pfaffian is -det Gamma and det f^(1) factorizes as in (S1.8). *)
VerificationTest[
  ReducedConstraintMatrix[BorderedFJMatrix[q2 q1', m/2 q3^2, {q1, q2, q3}]][[
    {"Matrix", "PfaffianIdentity", "Factorization"}]],
  <|"Matrix" -> {{0, -m}, {m, 0}}, "PfaffianIdentity" -> True, "Factorization" -> True|>,
  TestID -> "ReducedMatrix-Example51"
]

(* Remark B.3 of NM: regularity with k != d. With d = 1, k = 3, Gamma = (1, 0, 0) and an
   invertible compression of M, formula (3.4) gives an empty kernel. *)
VerificationTest[
  BorderedKernelStructure[<|"OneForm" -> {x2, 0, 0}, "Potential" -> 0,
    "Variables" -> {x1, x2, z}, "Constraints" -> {z, x1, x2}|>][[{"Gamma", "KernelDimension"}]],
  <|"Gamma" -> {{1, 0, 0}}, "KernelDimension" -> 0|>,
  TestID -> "Kernel-RegularWithKNotD"
]

(* Section 6.3 of NM. For L = p1 q1' + alpha q1 q2' - p1^2/2 - beta (q1 - q2)^2/2 the pairing is
   Gamma = alpha^2 + beta and the reduction is regular off the parabola beta = -alpha^2. *)
VerificationTest[
  With[{s = <|"kinetic-energy" -> p1 q1' + \[Alpha] q1 q2',
      "symplectic-potential" -> p1^2/2 + \[Beta]/2 (q1 - q2)^2, "vars" -> {q1, q2, p1}|>},
    {ReducedConstraintMatrix[s]["Gamma"], BorderedFJMatrix[s]["MatrixStatus"]}],
  {{{\[Alpha]^2 + \[Beta]}}, "Regularized"},
  TestID -> "Transition-GenericRegular"
]

(* Section 6.3 of NM. On the stratum beta = -alpha^2 the two-step chain closes; the chain
   element translates q1 and q2 together, as in (6.6). *)
VerificationTest[
  With[{r = StratifiedGaugeAnalysis[<|"kinetic-energy" -> p1 q1' + \[Alpha] q1 q2',
      "symplectic-potential" -> p1^2/2 + \[Beta]/2 (q1 - q2)^2, "vars" -> {q1, q2, p1}|>,
      {\[Alpha], \[Beta]}]},
    {r["Strata"][[All, "Factor"]], r["Branches"][[2, "Stratum"]], r["Branches"][[2, "GaugeVerdict"]],
     r["Branches"][[2, "Generators", 1, "ChainElement"]]}],
  {{\[Alpha]^2 + \[Beta]}, {\[Beta] -> -\[Alpha]^2}, "Gauge", {-\[Alpha], -\[Alpha], 0}},
  TestID -> "Transition-CriticalStratum"
]

(* Section 5.1 of NM (Brown's three pairs of pulleys). The primary constraint is
   p1 + p2 + p3, the chain closes and the charge is the constraint itself (up to sign). *)
VerificationTest[
  With[{s = FaddeevJackiwLagrangian[m R^2/8 ((a1' - a2')^2 + (a2' - a3')^2 + (a3' - a1')^2) -
      k R^2/8 ((a1 - a2)^2 + (a2 - a3)^2 + (a3 - a1)^2), {a1, a2, a3}]},
    With[{g = GaugeChainAnalysis[s, "CanonicalPairs" -> s["CanonicalPairs"]]},
      {s["PrimaryConstraints"], s["HessianRankJumpFactors"], g["GaugeVerdict"],
       Expand[g["Generators"][[1, "Charge", "Charge"]]^2]}]],
  {{pa1 + pa2 + pa3}, {m, R}, "Gauge", Expand[(pa1 + pa2 + pa3)^2]},
  TestID -> "Brown-ThreePulleys"
]

(* Appendix I of NM (two pulleys and one mass). The gauge direction rotates the pulleys in
   the ratio -R2 : R1; the frame pole R1 is not a rank jump of the velocity Hessian. *)
VerificationTest[
  With[{s = FaddeevJackiwLagrangian[m/2 (R1 b1' + R2 b2')^2 + m g (R1 b1 + R2 b2), {b1, b2}]},
    {s["HessianRankJumpFactors"], s["HessianFramePoleFactors"],
     Take[GaugeChainAnalysis[s]["Generators"][[1, "ChainElement"]], 2]}],
  {{m, R1^2 + R2^2}, {R1}, {-R2, R1}},
  TestID -> "Brown-TwoPulleys"
]

(* Section 5.4 of NM (four masses, springs on the masses): the alternating mode is gauge. *)
VerificationTest[
  GaugeChainAnalysis[FaddeevJackiwLagrangian[
    m/2 (((y1' + y2')/2)^2 + ((y2' + y3')/2)^2 + ((y3' + y4')/2)^2 + ((y4' + y1')/2)^2) -
    (m g (y1 + y2 + y3 + y4) + k/8 ((2 a - y1 - y2)^2 + (2 a - y2 - y3)^2 + (2 a - y3 - y4)^2 +
      (2 a - y4 - y1)^2)), {y1, y2, y3, y4}]]["GaugeVerdict"],
  "Gauge",
  TestID -> "Brown-FourMassesGauge"
]

(* Section 5.4 of NM (springs on the corners). Same kinetic form, same Gamma and M, but the
   chain is obstructed by k (y1 - y2 + y3 - y4), and the gauge symmetry reappears only on the
   stratum k = 0 (gauge-character transition). *)
VerificationTest[
  With[{r = StratifiedGaugeAnalysis[FaddeevJackiwLagrangian[
      m/2 (((y1' + y2')/2)^2 + ((y2' + y3')/2)^2 + ((y3' + y4')/2)^2 + ((y4' + y1')/2)^2) -
      (m g (y1 + y2 + y3 + y4) + k/2 ((a - y1)^2 + (a - y2)^2 + (a - y3)^2 + (a - y4)^2)),
      {y1, y2, y3, y4}], {k}]},
    Map[{#["Stratum"], #["GaugeVerdict"]} &, r["Branches"]]],
  {{"Generic", "NoGauge"}, {{k -> 0}, "Gauge"}},
  TestID -> "Brown-FourMassesControl"
]

(* Section 5.2 of NM (compound spring). Singular kinetic form, second-class pair, no gauge. *)
VerificationTest[
  GaugeChainAnalysis[FaddeevJackiwLagrangian[m/2 (x1' + x2')^2 - k1/2 (x1 - l1)^2 - k2/2 (x2 - l2)^2,
    {x1, x2}]]["GaugeVerdict"],
  "NoGauge",
  TestID -> "Brown-CompoundSpring"
]

(* Remark S4.5 of NM. Declaring only three of the four Darboux pairs gives the partial charge
   -p1 + p2 - p3, which differs from the constraint by the undeclared pair. *)
VerificationTest[
  CanonicalCharge[{-1, 1, -1, 1, 0, 0, 0, 0}, {y1, y2, y3, y4, p1, p2, p3, p4},
    {y1 -> p1, y2 -> p2, y3 -> p3}]["Charge"],
  -p1 + p2 - p3,
  TestID -> "Charge-PartialDeclaration"
]

(* Proposition S3.6 of NM: <q, q^2> = <q> but <q^2> is strictly smaller than <q>. *)
VerificationTest[
  {ConstraintIdealEqualQ[{q, q^2}, {q}, {q}], ConstraintIdealEqualQ[{q^2}, {q}, {q}]},
  {True, False},
  TestID -> "Ideal-Equality"
]

(* Weak equality with trigonometric data: on the surface Sin[t] p1 - Cos[t] p2 = 0 the
   function Cos[t] p1 + Sin[t] p2 equals p1/Cos[t], by the Pythagorean relation. *)
VerificationTest[
  WeaklyEqualQ[Cos[t] (Cos[t] p1 + Sin[t] p2), p1, {Sin[t] p1 - Cos[t] p2}, {t, p1, p2}],
  True,
  TestID -> "WeakEquality-Trigonometric"
]

(* Theorem S3.7 of NM for Appendix G: both null modes are weak, the surface is real and
   nonempty, so the iteration is terminated. *)
VerificationTest[
  NullModeClassification[BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]][[
    {"Verdict", "Counts", "RealSurfaceNonempty"}]],
  <|"Verdict" -> "Terminated", "Counts" -> <|"Weak" -> 2|>, "RealSurfaceNonempty" -> True|>,
  TestID -> "Trichotomy-Counterexample"
]


(* ToSubscript keeps all trailing digits in one subscript and leaves names without
   digits unchanged. *)
VerificationTest[
  ToSubscript[{y12, q1, x}],
  {Subscript[y, 12], Subscript[q, 1], x},
  TestID -> "ToSubscript-Digits"
]

(* A system with no null mode left gives empty counts, not a Missing value. *)
VerificationTest[
  NullModeClassification[<|"kinetic-energy" -> p1 (x1' + x2'),
    "symplectic-potential" -> p1^2/2 + k1 x1^2/2 + k2 x2^2/2, "vars" -> {x1, x2, p1}|>][[
    {"Verdict", "Counts"}]],
  <|"Verdict" -> "Terminated", "Counts" -> <||>|>,
  TestID -> "Trichotomy-NoModes"
]

(* Brown's pendulum hanging from two springs: the normal forms have rational
   coefficients in the parameters; the reduction runs without messages. *)
VerificationTest[
  BorderedFJMatrix[FaddeevJackiwLagrangian[m/2 ((x' + l Cos[th] th')^2 + (y' + l Sin[th] th')^2) -
    (k (x^2 + y^2 + d^2) + m g (y - l Cos[th])), {x, y, th}]]["GaugeVerdict"],
  "NoGauge",
  TestID -> "Brown-PendulumTwoSprings"
]

(* Brown's four masses from their mechanical Lagrangian: springs on the masses give a
   gauge symmetry, springs on the corners obstruct it. *)
VerificationTest[
  Module[{T4 = m/2 ((y1' + y2')^2/4 + (y2' + y3')^2/4 + (y3' + y4')^2/4 + (y4' + y1')^2/4)},
    {GaugeChainAnalysis[FaddeevJackiwLagrangian[T4 - (m g (y1 + y2 + y3 + y4) +
        k/8 ((2 a - y1 - y2)^2 + (2 a - y2 - y3)^2 + (2 a - y3 - y4)^2 + (2 a - y4 - y1)^2)),
        {y1, y2, y3, y4}]]["GaugeVerdict"],
     GaugeChainAnalysis[FaddeevJackiwLagrangian[T4 - (m g (y1 + y2 + y3 + y4) +
        k/2 ((a - y1)^2 + (a - y2)^2 + (a - y3)^2 + (a - y4)^2)), {y1, y2, y3, y4}]]["GaugeVerdict"]}],
  {"Gauge", "NoGauge"},
  TestID -> "Brown-FourMasses-Lagrangian"
]

(* Section 3.1 of NM: ranks are evaluated on the constraint surface. L = -(x y)^2/2 + z'^2/2 has
   the exact symmetry delta x = rho x, delta y = -rho y, whose coefficients are not constant.
   The brackets of the four constraints have rank four at a generic point, but the rank drops
   everywhere on the surface x y = 0, so the generic count cannot give "NoGauge". *)
VerificationTest[
  With[{o = BorderedFJMatrix[FaddeevJackiwLagrangian[-(x y)^2/2 + z'^2/2, {x, y, z}]]},
    {o["GaugeVerdict"], o["SurfaceRank"]}],
  {"Undecided", "DropsEverywhere"},
  {BorderedFJMatrix::degsurf},
  TestID -> "SurfaceRank-NonconstantSymmetry"
]

(* Section 3.1 of NM. For L = q2 q1' - q1 q3^2 the constraint is 2 q1 q3 and Gamma = 2 q1. The
   matrix is regular at a generic point, but on the component q1 = 0 the equations are
   q1 = 0, q2' = -q3^2, and q3(t) is arbitrary. *)
VerificationTest[
  With[{o = BorderedFJMatrix[q2 q1', q1 q3^2, {q1, q2, q3}]},
    {o["MatrixStatus"], o["GaugeVerdict"], o["SurfaceRank"]}],
  {"Regularized", "Undecided", "DropsOnComponent"},
  {BorderedFJMatrix::degsurf},
  TestID -> "SurfaceRank-Component"
]

(* Section 5.3 of NM (pendulum on two springs): the null stiffness vanishes on the surface only
   where the mass is at the midpoint of the anchors, a subset of lower dimension, and the
   verdict of the generic point stands. *)
VerificationTest[
  GaugeChainAnalysis[FaddeevJackiwLagrangian[m/2 ((x' + l Cos[th] th')^2 + (y' + l Sin[th] th')^2) -
    (k (x^2 + y^2 + d^2) + m g (y - l Cos[th])), {x, y, th}]][[{"GaugeVerdict", "SurfaceRank"}]],
  <|"GaugeVerdict" -> "NoGauge", "SurfaceRank" -> "DropsOnSubset"|>,
  TestID -> "SurfaceRank-Pendulum"
]

(* Theorem 4.4 (II) of NM on the stratum k1 + k2 = 0 of the compound springs. The iteration
   finds three of the four constraints and leaves a kernel of dimension two (Proposition 4.6);
   the two-step chain does not close. *)
VerificationTest[
  With[{o = BorderedFJMatrix[FaddeevJackiwLagrangian[m/2 (x1' + x2')^2 + m g (x1 + x2) -
      k1/2 (x1 - l1)^2 + k1/2 (x2 - l2)^2, {x1, x2}]]},
    {o["ConstraintsLength"], o["KernelDimension"], o["GaugeVerdict"]}],
  {3, 2, "NoTwoStepChain"},
  TestID -> "TwoOrFour-ThreeConstraintsFound"
]

(* Remark B.3 of NM: with one null direction and three constraints the reduced matrix can be
   invertible although Gamma is not square, and the set is second class. *)
VerificationTest[
  ReducedConstraintMatrix[<|"OneForm" -> {x2, 0, 0}, "Potential" -> 0,
    "Variables" -> {x1, x2, z}, "Constraints" -> {z, x1, x2}|>][[{"Determinant", "SecondClassQ"}]],
  <|"Determinant" -> 1, "SecondClassQ" -> True|>,
  TestID -> "ReducedMatrix-NotSquareSecondClass"
]

(* Theorem C.8 of NM. With Gamma = (1, 0, 0) and {Omega1, Omega2} the only nonzero bracket,
   Omega2 is not first class by itself: it is so only after adding a multiple of pi_1. The
   completion y satisfies Gamma^T y + M eta = 0. *)
VerificationTest[
  Module[{s = <|"OneForm" -> {x2, 0, 0, 0}, "Potential" -> 0, "Variables" -> {x1, x2, z, w},
      "Constraints" -> {z + x1, x2, x2}|>, f, b},
    f = FirstClassCombinations[s]; b = BorderedKernelStructure[s];
    {MemberQ[f["FirstClassAlone"], False],
     AllTrue[MapThread[Transpose[b["Gamma"]] . #1 + b["BracketMatrix"] . #2 &,
       {f["Completions"], f["Combinations"]}], AllTrue[#, PossibleZeroQ] &]}],
  {True, True},
  TestID -> "FirstClass-Completion"
]

(* Theorem 4.1 of NM. The kernel frame of L = (x2 x3 + x4^2) x1' has minors with the common
   factor x3, so it generates the null vectors only after localization at x3. *)
VerificationTest[
  GaugeChainAnalysis[<|"kinetic-energy" -> (x2 x3 + x4^2) x1',
    "symplectic-potential" -> (x2 x3 + x4^2) x5, "vars" -> {x1, x2, x3, x4, x5}|>][[
    {"GaugeVerdict", "LocalizedAt"}]],
  <|"GaugeVerdict" -> "Gauge", "LocalizedAt" -> x3|>,
  TestID -> "Closure-Localization"
]

(* Theorem 4.4 (I) of NM for the compound springs. The null stiffness is k1 + k2; off its zeros
   the chain has two second-class constraints, with bracket determinant s^2, and n - 1 = 1 degree
   of freedom. The conditions name the three cases of the plane of stiffnesses. *)
VerificationTest[
  With[{r = MasslessMotionAnalysis[m/2 (x1' + x2')^2 + m g (x1 + x2) - k1/2 (x1 - l1)^2 -
      k2/2 (x2 - l2)^2, {x1, x2}, Assumptions -> {m > 0}]},
    {r["Case"], r["NullStiffness"], Expand[r["BracketDeterminant"] - (k1 + k2)^2], r["DegreesOfFreedom"],
     r["CaseConditions", "Gauge"] /. {k1 -> 0, k2 -> 0}, r["CaseConditions", "TwoConstraints"] /. {k1 -> 1, k2 -> -1},
     r["CaseConditions", "FourConstraints"] /. {{k1 -> 1, k2 -> -1}, {k1 -> 0, k2 -> 0}}}],
  {"TwoConstraints", k1 + k2, 0, 1, True, False, {True, False}},
  TestID -> "TwoOrFour-CompoundSprings"
]

(* Theorem 4.4 (II) of NM on the stratum k1 + k2 = 0: four second-class constraints. The matrix of
   their canonical brackets, computed here from the definition, has on the surface the determinant
   gamma^4 of (4.15) that the function reports. *)
VerificationTest[
  Module[{r, c, q = {x1, x2}, p = {px1, px2}, br, sol},
    r = MasslessMotionAnalysis[m/2 (x1' + x2')^2 + m g (x1 + x2) - k1/2 (x1 - l1)^2 + k1/2 (x2 - l2)^2,
      q, Assumptions -> {m > 0, k1 != 0}];
    c = r["Constraints"]; br[f_, h_] := D[f, {q}] . D[h, {p}] - D[f, {p}] . D[h, {q}];
    sol = First @ Solve[c == 0, Join[q, p]];
    {r["Case"], Length[c], r["DegreesOfFreedom"], r["FinalSurfaceNonempty"],
     Simplify[(Det[Outer[br, c, c]] - r["BracketDeterminant"]) /. sol]}],
  {"FourConstraints", 4, 0, True, 0},
  TestID -> "TwoOrFour-CriticalStratum"
]

(* Section 5.5 of NM, a reaction kept as a coordinate, here with gravity. The rod gives a chain of
   four constraints and one degree of freedom; the determinant is checked as above, modulo the
   constraints. *)
VerificationTest[
  Module[{r, c, q = {x, y, z}, p = {px, py, pz}, br},
    r = MasslessMotionAnalysis[m/2 (x'^2 + y'^2) - m g y - z (x^2 + y^2 - l^2)/2, q,
      Assumptions -> {m > 0, l > 0}];
    c = r["Constraints"]; br[f_, h_] := D[f, {q}] . D[h, {p}] - D[f, {p}] . D[h, {q}];
    {r["Case"], r["DegreesOfFreedom"],
     WeaklyEqualQ[Det[Outer[br, c, c]], r["BracketDeterminant"], c, Join[q, p]]}],
  {"FourConstraints", 1, True},
  TestID -> "TwoOrFour-Rod"
]

(* Theorem 4.3 of NM: with the springs on the masses the force along the massless motion vanishes
   identically and the motion is a gauge freedom; on the corners it is obstructed for k != 0, and
   the case k = 0 is the gauge one. *)
VerificationTest[
  Module[{T4 = m/2 ((y1' + y2')^2/4 + (y2' + y3')^2/4 + (y3' + y4')^2/4 + (y4' + y1')^2/4), a1, a2},
    a1 = MasslessMotionAnalysis[T4 - k/8 ((2 a - y1 - y2)^2 + (2 a - y2 - y3)^2 + (2 a - y3 - y4)^2 +
        (2 a - y4 - y1)^2), {y1, y2, y3, y4}, Assumptions -> {m > 0}];
    a2 = MasslessMotionAnalysis[T4 - k/2 ((a - y1)^2 + (a - y2)^2 + (a - y3)^2 + (a - y4)^2),
      {y1, y2, y3, y4}, Assumptions -> {m > 0}];
    {a1["GaugeVerdict"], a2["GaugeVerdict"], Lookup[a2["CaseConditions"], {"Gauge", "TwoConstraints", "FourConstraints"}]}],
  {"Gauge", "NoGauge", {k == 0, k != 0, False}},
  TestID -> "TwoOrFour-FourMasses"
]

(* Section 5.3 of NM (pendulum on two springs). The null stiffness vanishes at the points of the
   surface where the mass is at the midpoint of the anchors, so (A4) fails without a region; it
   holds where the mass hangs below the support. *)
VerificationTest[
  Module[{L = m/2 ((x' + l Cos[t] t')^2 + (y' + l Sin[t] t')^2) - k (x^2 + y^2 + d^2) - m g (y - l Cos[t])},
    {MasslessMotionAnalysis[L, {x, y, t}, Assumptions -> {m > 0, k > 0, l > 0}]["Hypotheses", "A4"],
     MasslessMotionAnalysis[L, {x, y, t}, Assumptions -> {m > 0, k > 0, l > 0, y - l Cos[t] < 0}]["Case"]}],
  {False, "TwoConstraints"},
  TestID -> "TwoOrFour-PendulumRegion"
]

(* Appendix F.5 of NM: each system violates one hypothesis, and the theorem decides none of them.
   Indefinite K (A1), a kinetic form that is not invariant (A2, the particle with einbein, which is
   a gauge system) and an ineffective constraint (A3). *)
VerificationTest[
  Map[{#["GaugeVerdict"], Keys @ Select[#["Hypotheses"], # === False &]} &,
    {MasslessMotionAnalysis[x' y' - z x, {x, y, z}],
     MasslessMotionAnalysis[x'^2/(2 e) + e x, {x, e}, Assumptions -> {e > 0}],
     MasslessMotionAnalysis[x'^2/2 - z x^2/2, {x, z}]}],
  {{"Undecided", {"A1"}}, {"Undecided", {"A2"}}, {"Undecided", {"A3"}}},
  TestID -> "TwoOrFour-Hypotheses"
]

(* Theorem 4.4 of NM: the final surface can be empty. For L = x'^2/2 - z x the fourth constraint is
   z = 0, outside the region 1 < z < 2. *)
VerificationTest[
  MasslessMotionAnalysis[x'^2/2 - z x, {x, z}, Assumptions -> {1 < z < 2}][[
    {"Case", "FinalSurfaceNonempty", "DegreesOfFreedom"}]],
  <|"Case" -> "FourConstraints", "FinalSurfaceNonempty" -> False,
    "DegreesOfFreedom" -> Missing["EmptyConstraintSurface"]|>,
  TestID -> "TwoOrFour-EmptySurface"
]

(* A regular Lagrangian has no massless motion. *)
VerificationTest[
  MasslessMotionAnalysis[x'^2/2 - x^2/2, {x}],
  $Failed,
  {MasslessMotionAnalysis::regular},
  TestID -> "TwoOrFour-Regular"
]

(* Lemma E.1 of NM presupposes a singular velocity Hessian. For a regular one the first-order
   system has no primary constraint; the function says so and gives the canonical system. *)
VerificationTest[
  FaddeevJackiwLagrangian[x'^2/2 - x^2/2, {x}][[{"PrimaryConstraints", "symplectic-potential", "vars"}]],
  <|"PrimaryConstraints" -> {}, "symplectic-potential" -> (px^2 + x^2)/2, "vars" -> {x, px}|>,
  {FaddeevJackiwLagrangian::reg},
  TestID -> "Lagrangian-RegularHessian"
]
