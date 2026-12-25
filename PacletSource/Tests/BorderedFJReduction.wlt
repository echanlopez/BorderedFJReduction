(* ::Package:: *)

(* Tests of the paclet EChanLopez/BorderedFJReduction 0.2.1.  Run with
   TestReport["BorderedFJReduction.wlt"] in a fresh kernel.  Theorem and
   equation numbers refer to E. Chan-Lopez, "From Null Modes to Gauge
   Generators: a bordered Faddeev-Jackiw theory of constraint chains",
   arXiv:2609.27966 (NM), and to Chan-Lopez, Martin-Ruiz, Cabrera and Paulin
   Fuentes, Eur. Phys. J. Plus 141, 932 (2026) (EPJP). *)

If[PacletFind["EChanLopez/BorderedFJReduction"] === {},
  PacletDirectoryLoad[ParentDirectory[DirectoryName[$TestFileName]]]];

(* Loading. The paclet is found and its 15 public functions are defined. *)
VerificationTest[
  Needs["EChanLopez`BorderedFJReduction`"];
  Length[Names["EChanLopez`BorderedFJReduction`*"]],
  15,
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

(* Example 8.1 of NM. The iteration halts on two weakly vanishing contractions, exactly as
   a gauge system would; the engine therefore still reports a candidate. The new layer
   decides that there is no gauge freedom: no first-class combination exists. *)
VerificationTest[
  With[{o = BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]},
    {o["GaugeSymmetry"], o["GaugeVerdict"]}],
  {"CandidateFound", "NoGauge"},
  TestID -> "Counterexample-Verdict"
]

(* Theorem 8.2 of NM. The decisive classes of the two candidate chains are -q4 and q3,
   both nonzero modulo the ideal <q1, q2>. *)
VerificationTest[
  Lookup[GaugeChainAnalysis[BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]]["Obstructions"],
    "ObstructionClass"],
  {-q4, q3},
  TestID -> "Counterexample-ObstructionClasses"
]

(* Corollary 4.2 for Example 8.1: dim ker f^(1) = 2 + 2 - 2, with Gamma = 0 and M invertible. *)
VerificationTest[
  With[{s = BorderedKernelStructure[BorderedFJMatrix[q2 q1', q1 q3 + q2 q4, {q1, q2, q3, q4}]]},
    {s["Gamma"], s["DimensionFormula"]["Total"], s["DimensionFormula"]["Verified"], s["FirstClassCount"]}],
  {{{0, 0}, {0, 0}}, 2, True, 0},
  TestID -> "Counterexample-DimensionFormula"
]

(* Section 13.2 of NM (regime IV). The chain closes and gives the exact symmetry (51):
   delta q1 = rho, delta q2 = 0, delta q3 = rho'. *)
VerificationTest[
  BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}]["GaugeAnalysis"]["Generators"][[1, "GaugeVariation"]],
  <|q1 -> \[FormalRho][\[FormalT]], q2 -> 0, q3 -> Derivative[1][\[FormalRho]][\[FormalT]]|>,
  TestID -> "RegimeIV-GaugeVariation"
]

(* Section 13.2 of NM. With the Darboux pair q1 <-> q2 the canonical charge is the
   first-class constraint q2 itself. *)
VerificationTest[
  GaugeChainAnalysis[BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}],
    "CanonicalPairs" -> {q1 -> q2}]["Generators"][[1, "Charge", "Charge"]],
  q2,
  TestID -> "RegimeIV-Charge"
]

(* Theorem 6.1 of NM for regime IV: the single generated constraint is first class. *)
VerificationTest[
  FirstClassCombinations[BorderedFJMatrix[q2 q1', q2 q3, {q1, q2, q3}]]["Constraints"],
  {q2},
  TestID -> "RegimeIV-FirstClass"
]

(* Regime III of NM: no constraint is generated, and e3 is a strong gauge direction
   (Theorem 3.4), since f e3 = 0 and e3 . grad V = 0 identically. *)
VerificationTest[
  GaugeChainAnalysis[<|"kinetic-energy" -> q2 q1', "symplectic-potential" -> q1^2 q2,
    "vars" -> {q1, q2, q3}|>][[{"GaugeVerdict", "StrongDirections"}]],
  <|"GaugeVerdict" -> "Gauge", "StrongDirections" -> {{0, 0, 1}}|>,
  TestID -> "RegimeIII-StrongDirection"
]

(* Proposition 11.6 of NM. The constraint q1^2 + 1 has no real zero although 1 is not in
   the ideal it generates; the engine must halt as inconsistent. *)
VerificationTest[
  BorderedFJMatrix[q2 q1', (q1^2 + 1) q3, {q1, q2, q3}]["MatrixStatus"],
  "Inconsistent",
  {BorderedFJMatrix::rincons},
  TestID -> "RealInconsistency"
]

(* Example 5.1 and Corollary 5.13 of NM. For L = q2 q1' - m q3^2/2 the reduced Dirac matrix
   is {{0, -m}, {m, 0}}, its Pfaffian is -det Gamma and det f^(1) factorizes as in (46). *)
VerificationTest[
  ReducedConstraintMatrix[BorderedFJMatrix[q2 q1', m/2 q3^2, {q1, q2, q3}]][[
    {"Matrix", "PfaffianIdentity", "Factorization"}]],
  <|"Matrix" -> {{0, -m}, {m, 0}}, "PfaffianIdentity" -> True, "Factorization" -> True|>,
  TestID -> "ReducedMatrix-Example51"
]

(* Remark 4.4 of NM: regularity with k != d. With d = 1, k = 3, Gamma = (1, 0, 0) and an
   invertible compression of M, formula (17) gives an empty kernel. *)
VerificationTest[
  BorderedKernelStructure[<|"OneForm" -> {x2, 0, 0}, "Potential" -> 0,
    "Variables" -> {x1, x2, z}, "Constraints" -> {z, x1, x2}|>][[{"Gamma", "KernelDimension"}]],
  <|"Gamma" -> {{1, 0, 0}}, "KernelDimension" -> 0|>,
  TestID -> "Kernel-RegularWithKNotD"
]

(* Section 13.5 of NM. For L = p1 q1' + alpha q1 q2' - p1^2/2 - beta (q1 - q2)^2/2 the pairing is
   Gamma = alpha^2 + beta and the reduction is regular off the parabola beta = -alpha^2. *)
VerificationTest[
  With[{s = <|"kinetic-energy" -> p1 q1' + \[Alpha] q1 q2',
      "symplectic-potential" -> p1^2/2 + \[Beta]/2 (q1 - q2)^2, "vars" -> {q1, q2, p1}|>},
    {ReducedConstraintMatrix[s]["Gamma"], BorderedFJMatrix[s]["MatrixStatus"]}],
  {{{\[Alpha]^2 + \[Beta]}}, "Regularized"},
  TestID -> "Transition-GenericRegular"
]

(* Section 13.5 of NM. On the stratum beta = -alpha^2 the two-step chain closes; the chain
   element translates q1 and q2 together, as in (62)-(63). *)
VerificationTest[
  With[{r = StratifiedGaugeAnalysis[<|"kinetic-energy" -> p1 q1' + \[Alpha] q1 q2',
      "symplectic-potential" -> p1^2/2 + \[Beta]/2 (q1 - q2)^2, "vars" -> {q1, q2, p1}|>,
      {\[Alpha], \[Beta]}]},
    {r["Strata"][[All, "Factor"]], r["Branches"][[2, "Stratum"]], r["Branches"][[2, "GaugeVerdict"]],
     r["Branches"][[2, "Generators", 1, "ChainElement"]]}],
  {{\[Alpha]^2 + \[Beta]}, {\[Beta] -> -\[Alpha]^2}, "Gauge", {-\[Alpha], -\[Alpha], 0}},
  TestID -> "Transition-CriticalStratum"
]

(* Section 14.2 of NM (Brown's three pairs of pulleys). The primary constraint is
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

(* Section 14.3 of NM (two pulleys and one mass). The gauge direction rotates the pulleys in
   the ratio -R2 : R1; the frame pole R1 is not a rank jump of the velocity Hessian. *)
VerificationTest[
  With[{s = FaddeevJackiwLagrangian[m/2 (R1 b1' + R2 b2')^2 + m g (R1 b1 + R2 b2), {b1, b2}]},
    {s["HessianRankJumpFactors"], s["HessianFramePoleFactors"],
     Take[GaugeChainAnalysis[s]["Generators"][[1, "ChainElement"]], 2]}],
  {{m, R1^2 + R2^2}, {R1}, {-R2, R1}},
  TestID -> "Brown-TwoPulleys"
]

(* Section 14.4 of NM (four masses, springs on the masses): the alternating mode is gauge. *)
VerificationTest[
  GaugeChainAnalysis[FaddeevJackiwLagrangian[
    m/2 (((y1' + y2')/2)^2 + ((y2' + y3')/2)^2 + ((y3' + y4')/2)^2 + ((y4' + y1')/2)^2) -
    (m g (y1 + y2 + y3 + y4) + k/8 ((2 a - y1 - y2)^2 + (2 a - y2 - y3)^2 + (2 a - y3 - y4)^2 +
      (2 a - y4 - y1)^2)), {y1, y2, y3, y4}]]["GaugeVerdict"],
  "Gauge",
  TestID -> "Brown-FourMassesGauge"
]

(* Section 14.5 of NM (springs on the corners). Same kinetic form, same Gamma and M, but the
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

(* Remark 14.6 of NM (compound spring). Singular kinetic form, second-class pair, no gauge. *)
VerificationTest[
  GaugeChainAnalysis[FaddeevJackiwLagrangian[m/2 (x1' + x2')^2 - k1/2 (x1 - l1)^2 - k2/2 (x2 - l2)^2,
    {x1, x2}]]["GaugeVerdict"],
  "NoGauge",
  TestID -> "Brown-CompoundSpring"
]

(* Remark 14.5 of NM. Declaring only three of the four Darboux pairs gives the partial charge
   -p1 + p2 - p3, which differs from the constraint by the undeclared pair. *)
VerificationTest[
  CanonicalCharge[{-1, 1, -1, 1, 0, 0, 0, 0}, {y1, y2, y3, y4, p1, p2, p3, p4},
    {y1 -> p1, y2 -> p2, y3 -> p3}]["Charge"],
  -p1 + p2 - p3,
  TestID -> "Charge-PartialDeclaration"
]

(* Proposition 11.4 of NM: <q, q^2> = <q> but <q^2> is strictly smaller than <q>. *)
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

(* Theorem 11.5 of NM for Example 8.1: both null modes are weak, the surface is real and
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
