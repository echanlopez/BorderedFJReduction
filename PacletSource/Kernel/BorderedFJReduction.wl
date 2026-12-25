(* ::Package:: *)

(* :Title: BorderedFJReduction *)
(* :Context: EChanLopez`BorderedFJReduction` *)
(* :Authors: E. Chan-Lopez, A. Martin-Ruiz *)
(* :History: J. M. Cabrera and J. M. Paulin Fuentes contributed review and
             editing to versions 0.1.x *)
(* :Version: 0.3.0 *)
(* :Wolfram Language Version: 14.0+ *)
(* :Summary:
     Symbolic engine for the Faddeev-Jackiw reduction of singular
     first-order Lagrangians (Barcelos-Neto--Wotzasek bordering),
     formulated as a geometrically constrained instance of matrix
     bordering.

     SCOPE OF THIS BUILD.  The engine reduces the system until the
     extended matrix f^(m) is REGULARIZED, until an INCONSISTENCY is
     produced, or until the bordering recursion stalls in a way that is
     structurally compatible with a gauge symmetry.  "GaugeSymmetry"
     records the halt only:

         "CandidateFound"     the recursion stalled on a kernel whose
                              consistency contractions are weakly zero;
         "NotCandidateFound"  no such stall occurred along the path
                              actually traversed.

     From v0.2.0 a candidate is DECIDED by the gauge-chain layer, under
     "GaugeVerdict" and "GaugeAnalysis".

     CHANGELOG v0.2.1 -> v0.3.0  (agreement with the final manuscript)
     ---------------------------------------------------------------
     Numbers of theorems, sections and equations refer from this version
     on to the revised manuscript of arXiv:2609.27966; the prefix S marks
     its Supplementary Material.
     H1  Ranks on the constraint surface (Sec. 3.1).  Kernels are computed
         over the field of rational functions; the new key "SurfaceRank"
         says whether the rank of the reduced matrix C is the same on the
         surface.  "NoGauge" is no longer reported when that rank drops on
         the whole surface or on a component of maximal dimension: the
         verdict is then "Undecided" and BorderedFJMatrix::degsurf is
         issued.
     H2  Closure (Thm 4.1).  The class of u0 . grad V is computed in the
         ring localized at the factor where the polynomial frame fails to
         generate the null vectors, and the factor is reported under
         "LocalizedAt".
     H3  FirstClassCombinations returns the completion pi_y of each
         combination and says which combinations are first class by
         themselves (Thm C.8).
     H4  ReducedConstraintMatrix: "SecondClassQ" is decided by the
         determinant of C for any number of constraints (Rem. B.3).
         FaddeevJackiwLagrangian issues its message ::reg for a regular
         velocity Hessian.
     H5  New public function MasslessMotionAnalysis: Theorem 4.4 (two or
         four constraints) for mechanical Lagrangians with one massless
         motion, with a test of its hypotheses (A1)-(A4).

     CHANGELOG v0.1.3 -> v0.2.0  (gauge-chain layer)
     ---------------------------------------------------------------
     G1  Theory: E. Chan-Lopez, "From Null Modes to Gauge Generators: a
         bordered Faddeev-Jackiw theory of constraint chains",
         arXiv:2609.27966.  The residual kernel of f^(m) is NOT the space
         of gauge generators; the new layer decides gauge character by
         the strong criterion (Thm A.3) and the closure of two-step
         chains (Thms 4.1, D.2, D.5).
     G2  New public functions: FaddeevJackiwLagrangian,
         BorderedKernelStructure, ReducedConstraintMatrix,
         FirstClassCombinations, GaugeChainAnalysis,
         NullModeClassification, ParameterStrata,
         StratifiedGaugeAnalysis, CanonicalCharge, WeaklyEqualQ,
         ConstraintIdealEqualQ.
     G3  The result object stores the original data ("OriginalVariables",
         "OriginalOneForm", "Potential", "PresymplecticMatrix") and, on a
         candidate halt, the decision "GaugeVerdict" ("Gauge" | "NoGauge"
         | "NoTwoStepChain" | "Undecided") with the full record under
         "GaugeAnalysis" (option "GaugeAnalysis" -> Automatic).  The
         v0.1.3 keys keep their meaning: "GaugeSymmetry" ->
         "CandidateFound" is still only a candidate.
     G4  Real inconsistency (Prop. S3.9): option "RealConsistency"
         (Automatic) halts with "Inconsistent" when the real constraint
         surface is empty, even if 1 is not in the ideal (q^2 + 1).
     G5  Paclet renamed EChanLopez/BorderedFJReduction (context
         EChanLopez`BorderedFJReduction`); Needs["BorderedFJReduction`"]
         keeps working through a compatibility loader.

     CHANGELOG v0.1.2 -> v0.1.3
     ---------------------------------------------------------------
     C1  Verdict semantics.  "GaugeSymmetry" now reports
         "CandidateFound"/"NotCandidateFound"; "MatrixStatus" reports
         "GaugeCandidate" instead of "GaugeDetected"; the halt keys
         "GaugeCandidateBranch" ("ZeroContraction" |
         "DependentConstraints"), "GaugeCandidateReason",
         "GaugeCandidateMethod", "KernelDimension" and
         "CandidateMultiplicity" replace the single prose string of
         v0.1.2.  "GaugeDetectionReason" is kept as a deprecated alias.

     C2  Halting and iteration semantics.  The NestWhile predicate used
         to CALL the step function inside the test, so every pass was
         evaluated twice (all Groebner/Simplify work duplicated) and the
         halt condition was inferred from a look-ahead state that was
         then discarded.  The halt now lives in the state under "Halt"
         (None | "Regular" | "GaugeCandidate" | "Inconsistent") and the
         step function is idempotent on halted states.
         "IterationCount" is m, the number of BORDERING ROUNDS (the
         superscript of f^(m)), incremented only on extension; v0.1.2
         incremented it by the NUMBER of new constraints, prematurely
         exhausting "MaxIterations".  The total number of passes is
         reported separately as "PassCount"; a readout pass (empty
         kernel, candidate or inconsistent halt) is not an iteration.

     C3  Input validation.  The kinetic term must be linear in the
         atomic velocities Derivative[1][q]; otherwise
         BorderedFJMatrix::lin is issued and $Failed returned.  v0.1.2
         silently produced a velocity-dependent one-form and a
         meaningless f^(0).  "MaxIterations" is validated
         (positive integer or Infinity).

     C4  Identically-zero candidate constraints are discarded during the
         step and recorded in "Diagnostics", never appended.  v0.1.2
         appended them, creating multipliers with zero coupling, hence
         permanent spurious null modes and false verdicts.

     C5  Constraint novelty by ideal membership.  A candidate is
         redundant iff its Groebner normal form modulo the ideal of the
         accumulated constraints vanishes (PolynomialReduce).  This is
         the weak-vanishing notion of Dirac consistency and is exact for
         NONLINEAR constraints; it resolves the q-vs-q^2 pathology that
         defeats the linear-coefficient rank test of v0.1.2
         (CoefficientArrays[..., vars][[2]], which moreover degenerated
         to zero rows on trigonometric data).  Trigonometric-polynomial
         data is embedded exactly via Cos[v] -> c_v, Sin[v] -> s_v with
         the Pythagorean relations adjoined.  Genuinely non-algebraic
         data falls back to generic gradient rank over the function
         field and issues BorderedFJMatrix::nonpoly at most once per
         run.

     C6  Candidate multiplicity by ideal membership.  In the dependent
         branch the constant combinations w with Sum_a w_a (v^(a).dV) in
         the constraint ideal are counted as the null space of the
         monomial-coefficient matrix of the normal forms (the
         normal-form map is linear, so constant-w membership is exact
         linear algebra).  Only the DIMENSION of that space is reported
         ("CandidateMultiplicity"); the combinations themselves are the
         raw material of generator construction and are out of scope.

     C7  Globally numbered multipliers.  Successive bordering rounds
         rebuilt Array[\[FormalLambda], k] from 1, so a second round
         reused \[FormalLambda][1], collapsing distinct multipliers into
         one variable.  A "MultiplierCount" state key now numbers them
         globally.

     C8  Inconsistency detection.  A nonzero candidate constraint free
         of the phase-space variables halts with
         "MatrixStatus" -> "Inconsistent" and issues
         BorderedFJMatrix::incons.  v0.1.2 had no inconsistent branch
         and could loop into a false gauge verdict.

     C9  Summary-box coherence on every halt.  The structural counters
         ("ExtendedMatrixRank", "ConsistencyCheck", "OneFormLength",
         "VariablesLength") and the matrix itself were written only on
         extension passes, so a system halting at the FIRST pass
         displayed Missing[KeyAbsent, ...]; a first-pass regular system
         even broke DetermineRegularizationStatus, which looked up the
         never-stored "ExtendedMatrix".  All halts now record the
         halt-stage matrix, its rank and the counters, and the renderer
         degrades a missing value to an em-dash.

     C10 Every halt stores "ExtendedMatrix" -> f^(m)
         ("PartialExtendedMatrix" survives as an alias), and candidates
         discarded as weakly zero are accumulated under
         "RedundantConstraints" instead of surviving only as prose.
         "ConstraintsPerStage" records how many constraints were
         adjoined in each round, which together with
         (IterationCount, PassCount, MultiplierCount) resolves the
         rounds-versus-multipliers accounting.

     C11 Reload hygiene.  The public symbols carried the Locked
         attribute, which forbids Unprotect: re-loading the package in a
         live kernel failed at the Unprotect/ClearAll header.  Locked is
         dropped; ReadProtected and Protected are kept.

     C12 Ergonomics.  BorderedFJMatrix accepts a declarative
         Association <|"kinetic-energy" -> ..., "symplectic-potential"
         -> ..., "vars" -> ...|> (the rule is guarded by those three
         keys, so the inert result wrapper is never re-evaluated); the
         option "TraceStages" records a per-pass trace under
         "StageData"; FJSymplecticFrame validates the presence of
         "InverseExtendedMatrix" against the association itself and
         issues FJSymplecticFrame::noinv instead of returning a bare
         string.

     Not part of v0.1.3, and added in v0.2.0 (see G2, G3): gauge generator
     records, canonical charges, parameter strata and
     FaddeevJackiwLagrangian.
*)

BeginPackage["EChanLopez`BorderedFJReduction`"];

Unprotect @@ Names["EChanLopez`BorderedFJReduction`*"];
ClearAll @@ Names["EChanLopez`BorderedFJReduction`*"];

(* =====================USAGE MESSAGES===================== *)

BorderedFJMatrix::usage =
"BorderedFJMatrix[kinetic, potential, vars, opts] performs the symbolic \
Faddeev-Jackiw reduction of the first-order Lagrangian L = kinetic - \
potential over the phase-space variables vars, using geometrically \
constrained matrix bordering, and returns an opaque symbolic object \
queryable by key (see \"Properties\"). The recursion stops when the \
extended matrix is regularized, when an inconsistency is produced, or \
when it stalls on a kernel whose consistency contractions vanish \
weakly, in which case a GAUGE CANDIDATE is reported \
(\"GaugeSymmetry\" -> \"CandidateFound\"); no gauge generator is \
constructed or verified. BorderedFJMatrix[<|\"kinetic-energy\" -> ..., \
\"symplectic-potential\" -> ..., \"vars\" -> ...|>, opts] is \
equivalent. Options: \"MaxIterations\" (5, bounds bordering rounds) and \
\"TraceStages\" (False).";

FaddeevJackiwMatrix::usage =
"FaddeevJackiwMatrix[oneForm, vars] constructs the pre-symplectic matrix \
f_ij = D[a_j, vars_i] - D[a_i, vars_j] associated with a first-order \
Lagrangian whose canonical one-form has components oneForm.";

FJSymplecticFrame::usage =
"FJSymplecticFrame[obj, divColor, backColor] displays a labeled \
visualization of the inverse extended symplectic matrix (the \
generalized brackets) of a regularized BorderedFJMatrix object.";

ToSubscript::usage =
"ToSubscript[expr] converts symbolic variable names into subscripted \
form for display purposes. The function is Listable.";


(* ===================== v0.2.0: GAUGE-CHAIN LAYER, USAGE ===================== *)

FaddeevJackiwLagrangian::usage =
"FaddeevJackiwLagrangian[lag, {q1, q2, \[Ellipsis]}] converts a Lagrangian lag \
quadratic in the velocities Derivative[1][qi] into the first-order \
Faddeev\[Dash]Jackiw system on the extended variables {q, p, u}, ready for \
BorderedFJMatrix.";

BorderedKernelStructure::usage =
"BorderedKernelStructure[sys] gives the exact block structure of the kernel \
of the bordered matrix f^(m) built from the presymplectic matrix and the \
accumulated constraints of sys.";

ReducedConstraintMatrix::usage =
"ReducedConstraintMatrix[sys] gives the reduced Dirac matrix C of the \
null-direction constraints and the accumulated constraints of sys, together \
with its determinantal identities.";

FirstClassCombinations::usage =
"FirstClassCombinations[sys] gives a basis of the combinations of the \
accumulated constraints of sys that become first class after adding a \
combination of the null-direction constraints, with that completion.";

GaugeChainAnalysis::usage =
"GaugeChainAnalysis[sys] decides which null modes of sys generate gauge \
symmetries of the action, by the strong criterion and by the closure of \
two-step gauge chains.";

NullModeClassification::usage =
"NullModeClassification[sys] classifies every null mode of the bordered \
matrix of sys as strong, weak or not terminated, and tests the real \
consistency of the constraint surface.";

ParameterStrata::usage =
"ParameterStrata[sys, params] gives the factors in the parameters params \
whose vanishing changes the rank, the frame, the constraint structure or the \
gauge character of sys.";

StratifiedGaugeAnalysis::usage =
"StratifiedGaugeAnalysis[sys, params] repeats the reduction and the gauge \
analysis of sys on the generic stratum and on every critical stratum of the \
parameters params.";

CanonicalCharge::usage =
"CanonicalCharge[u, vars, pairs] gives the canonical charge of the vector \
field u with respect to the Darboux pairs pairs, together with its closedness \
test.";

MasslessMotionAnalysis::usage =
"MasslessMotionAnalysis[lag, {q1, q2, \[Ellipsis]}] decides whether the massless \
motion of the mechanical Lagrangian lag is a gauge freedom or is obstructed by \
two or four second-class constraints, and tests the hypotheses of the \
statement.";

WeaklyEqualQ::usage =
"WeaklyEqualQ[a, b, constraints, vars] gives True if a and b coincide modulo \
the ideal generated by constraints.";

ConstraintIdealEqualQ::usage =
"ConstraintIdealEqualQ[cons1, cons2, vars] gives True if the two constraint \
lists generate the same ideal.";

(* messages of the new layer *)
FaddeevJackiwLagrangian::quad =
"The Lagrangian is not quadratic in the velocities Derivative[1][q]: the \
velocity Hessian depends on the velocities.";
FaddeevJackiwLagrangian::sym =
"The momentum or multiplier symbols `1` collide with the coordinates or are \
already assigned values.";
FaddeevJackiwLagrangian::reg =
"The velocity Hessian is regular: the Lagrangian is not singular and no \
primary constraint is generated.";

MasslessMotionAnalysis::input =
"A Lagrangian with a list of coordinates, or the output of \
FaddeevJackiwLagrangian, is expected.";
MasslessMotionAnalysis::linear =
"The Lagrangian has terms linear in the velocities; the analysis applies to \
kinetic energy minus potential.";
MasslessMotionAnalysis::regular =
"The velocity Hessian is regular: there is no massless motion.";

GaugeChainAnalysis::input =
"`1` is not a BorderedFJMatrix object or a system association with the keys \
\"kinetic-energy\", \"symplectic-potential\" and \"vars\".";
GaugeChainAnalysis::nonalg =
"Non-algebraic data: the class of `1` modulo the constraint ideal is decided \
generically, not ideal-theoretically.";

StratifiedGaugeAnalysis::nosys =
"StratifiedGaugeAnalysis requires a system association, not a reduced \
object, so that each stratum can be reduced from the beginning.";

(* =====================MESSAGES===================== *)

BorderedFJMatrix::iter =
"After `1` bordering round(s), the Faddeev-Jackiw matrix remains \
unregularized. Try increasing \"MaxIterations\".";

BorderedFJMatrix::lin =
"The kinetic energy is not linear in the velocities Derivative[1][q]; \
the Lagrangian is not first-order.";

BorderedFJMatrix::nonpoly =
"Non-algebraic constraint data (beyond polynomial or trigonometric \
polynomial form): ideal-membership tests fall back to generic gradient \
rank over the function field. Redundancy and candidate verdicts are \
generic, not ideal-theoretic.";

BorderedFJMatrix::incons =
"Inconsistent system: the consistency condition generated the \
nonvanishing variable-free constraint `1`.";

BorderedFJMatrix::maxit =
"The value `1` of \"MaxIterations\" is not a positive integer or \
Infinity.";

FJSymplecticFrame::noinv =
"The object carries no \"InverseExtendedMatrix\": generalized brackets \
exist only for a regularized reduction.";

BorderedFJMatrix::degsurf =
"The rank of the bordered matrix is smaller on the constraint surface than \
at a generic point (`1`). The generic rank does not decide the gauge \
character there.";

BorderedFJMatrix::rincons =
"Inconsistent system: the constraints `1` have no common real zero.";

Options[BorderedFJMatrix] = {
  "MaxIterations"   -> 5,   (* bounds BORDERING ROUNDS, not passes *)
  "TraceStages"     -> False,
  "RealConsistency" -> Automatic,
  "GaugeAnalysis"   -> Automatic,
  "CanonicalPairs"  -> {}
};

(* =====================IMPLEMENTATION===================== *)

Begin["`Private`"];

ClearAll @@ Names["EChanLopez`BorderedFJReduction`Private`*"];

(* The non-algebraic fallback notice is emitted at most once per driver
   run; the driver resets the flag. *)
$NonPolyNotified = False;

notifyNonPoly[] := If[! TrueQ[$NonPolyNotified],
  Message[BorderedFJMatrix::nonpoly];
  $NonPolyNotified = True
];

(* Property lists advertised by each halt.  Only keys actually stored
   are advertised: a "Properties" entry pointing to an absent key is a
   documentation bug, not a feature. *)
$regularProperties = {
  "Constraints", "OriginalVariables", "OriginalOneForm", "Potential",
  "PresymplecticMatrix", "GaugeVerdict", "SurfaceRank", "ExtendedMatrix", "ExtendedMatrixRank", "ExtendedOneForm",
  "ExtendedSymplecticVariables", "InverseExtendedMatrix", "IterationCount",
  "PassCount", "ConstraintsPerStage", "MultiplierCount",
  "RedundantConstraints", "MatrixStatus", "Diagnostics", "StageData"
};

$candidateProperties = {
  "Constraints", "OriginalVariables", "OriginalOneForm", "Potential",
  "PresymplecticMatrix", "GaugeVerdict", "SurfaceRank", "ExtendedMatrix", "ExtendedMatrixRank", "ExtendedOneForm",
  "ExtendedSymplecticVariables", "GaugeSymmetry", "GaugeCandidateBranch",
  "GaugeCandidateReason", "GaugeCandidateMethod", "KernelDimension",
  "CandidateMultiplicity", "GaugeAnalysis", "IterationCount", "PassCount",
  "ConstraintsPerStage", "MultiplierCount", "RedundantConstraints",
  "MatrixStatus", "Diagnostics", "StageData"
};

$inconsistentProperties = {
  "Constraints", "OriginalVariables", "OriginalOneForm", "Potential",
  "PresymplecticMatrix", "GaugeVerdict", "SurfaceRank", "ExtendedMatrix", "ExtendedMatrixRank", "ExtendedOneForm",
  "ExtendedSymplecticVariables", "InconsistencyWitness", "IterationCount",
  "PassCount", "ConstraintsPerStage", "MultiplierCount",
  "RedundantConstraints", "MatrixStatus", "Diagnostics", "StageData"
};

$noGaugeAnalysis = Missing["NotComputed",
  "Run GaugeChainAnalysis on the object, or set \"GaugeAnalysis\" -> True."];

(*==================================================================*)
(*  Main function 1: the driver                                     *)
(*==================================================================*)

BorderedFJMatrix[kineticEnergy_, symplecticPotential_, vars_List,
    OptionsPattern[]] := Module[
  {maxIterations, traceQ, velocities, oneForm, potentialDerivatives,
   initialSystem, stepFunction, finalSystem, regularizationStatus, realQ,
   gaugeQ, pairs, result, ga, surface = Missing["NotComputed"]},

  maxIterations = OptionValue["MaxIterations"];
  traceQ        = TrueQ @ OptionValue["TraceStages"];
  realQ         = MemberQ[{Automatic, True}, OptionValue["RealConsistency"]];
  gaugeQ        = MemberQ[{Automatic, True}, OptionValue["GaugeAnalysis"]];
  pairs         = OptionValue["CanonicalPairs"];

  If[! Or[SameQ[maxIterations, Infinity],
          And[IntegerQ[maxIterations], Positive[maxIterations]]],
    Message[BorderedFJMatrix::maxit, maxIterations];
    Return[$Failed]
  ];

  (* C3: the one-form must exhaust the kinetic term. *)
  velocities = Map[Derivative[1], vars];
  oneForm    = Simplify[Map[Coefficient[kineticEnergy, #] &, velocities]];
  If[Or[! FreeQ[oneForm, Derivative[1][_]],
        ! PossibleZeroQ @ Simplify[kineticEnergy - oneForm . velocities]],
    Message[BorderedFJMatrix::lin];
    Return[$Failed]
  ];

  potentialDerivatives = Map[D[symplecticPotential, #] &, vars];

  $NonPolyNotified = False;

  initialSystem = <|
    "ExtendedSymplecticVariables" -> vars,
    "ExtendedOneForm"             -> oneForm,
    "Constraints"                 -> {},
    "IterationCount"              -> 0,
    "PassCount"                   -> 0,
    "GaugeSymmetry"               -> "NotCandidateFound",
    "GaugeCheck"                  -> "None",
    "Halt"                        -> None,
    "RedundantConstraints"        -> {},
    "ConstraintsPerStage"         -> {},
    "MultiplierCount"             -> 0,
    "StageData"                   -> {},
    "Diagnostics"                 -> {},
    "TraceStages"                 -> traceQ,
    "OriginalVariables"           -> vars,
    "OriginalOneForm"             -> oneForm,
    "Potential"                   -> symplecticPotential,
    "PresymplecticMatrix"         -> FaddeevJackiwMatrix[oneForm, vars]
  |>;

  stepFunction = BFJStep[kineticEnergy, symplecticPotential, vars,
    potentialDerivatives, traceQ, realQ];

  (* C2: no look-ahead evaluation; the halt lives in the state.  The
     readout pass after the last allowed bordering round is granted
     before declaring failure. *)
  finalSystem = NestWhile[stepFunction, initialSystem,
    Function[current,
      And[SameQ[Lookup[current, "Halt", None], None],
          Less[Lookup[current, "IterationCount", 0], maxIterations]]]];

  If[SameQ[Lookup[finalSystem, "Halt", None], None],
    finalSystem = stepFunction @ finalSystem
  ];

  If[SameQ[Lookup[finalSystem, "Halt", None], None],
    Message[BorderedFJMatrix::iter, maxIterations];
    Return[$Failed]
  ];

  regularizationStatus = DetermineRegularizationStatus @ finalSystem;

  If[SameQ[regularizationStatus, "NotRegularized"],
    Message[BorderedFJMatrix::iter, maxIterations];
    Return[$Failed]
  ];

  result = FilterNullConstraints @
    Append[finalSystem, "MatrixStatus" -> regularizationStatus];

  (* G3: gauge decision on candidate halts (arXiv:2609.27966). *)
  result = Switch[regularizationStatus,
    "Regularized",
      surface = surfaceRankStatus @ makeFJData[vars, oneForm,
        symplecticPotential, Lookup[result, "Constraints", {}]];
      Join[result, <|"SurfaceRank" -> surface,
        "GaugeVerdict" -> If[surfaceDropQ[surface], "Undecided", "NoGauge"]|>],
    "Inconsistent", Join[result, <|"SurfaceRank" -> Missing["Inconsistent"],
      "GaugeVerdict" -> "Inconsistent"|>],
    _, If[gaugeQ,
         ga = chainAnalysis[makeFJData[vars, oneForm, symplecticPotential,
           Lookup[result, "Constraints", {}]], pairs];
         surface = Lookup[ga, "SurfaceRank", Missing["NotComputed"]];
         Join[result, <|"GaugeAnalysis" -> ga, "SurfaceRank" -> surface,
           "GaugeVerdict" -> ga["GaugeVerdict"]|>],
         surface = Missing["NotComputed"];
         Join[result, <|"SurfaceRank" -> surface,
           "GaugeVerdict" -> Missing["NotComputed"]|>]]];
  If[And[surfaceDropQ[surface], result["GaugeVerdict"] === "Undecided"],
    Message[BorderedFJMatrix::degsurf, surface]];
  BorderedFJMatrix[result]
];

(* C12: declarative interface.  The guard on the three system keys is
   essential: the engine's own result is the INERT expression
   BorderedFJMatrix[resultAssociation], which must not be re-evaluated
   by this rule (result associations never carry "kinetic-energy"). *)
BorderedFJMatrix[system_Association, opts___Rule] /;
    AllTrue[{"kinetic-energy", "symplectic-potential", "vars"},
      KeyExistsQ[system, #] &] :=
  BorderedFJMatrix[system["kinetic-energy"], system["symplectic-potential"],
    system["vars"], opts];

(* Accessor for the association wrapped in the head BorderedFJMatrix. *)
BorderedFJMatrix[assoc_Association][key_] := assoc @ key;

(* Final status.  Reads the halt, never re-derives it. *)
DetermineRegularizationStatus[system_] :=
  Switch[Lookup[system, "Halt", None],
    "GaugeCandidate", "GaugeCandidate",
    "Inconsistent",   "Inconsistent",
    _,
      If[SameQ[MatrixRank @ Lookup[system, "ExtendedMatrix"],
               Length @ Lookup[system, "ExtendedSymplecticVariables"]],
        "Regularized", "NotRegularized"]
  ];

(* Post-processing: filters constraints that simplify to 0.  With C4 the
   zeros are already discarded during the step; this is kept as a safety
   net so the v0.1.2 output contract is preserved verbatim. *)
FilterNullConstraints[system_] := Module[
  {cleanedConstraints, cleanedConstraintsLength},
  cleanedConstraints = Select[Lookup[system, "Constraints"], UnsameQ[#, 0] &];
  cleanedConstraintsLength = Length @ cleanedConstraints;
  Join[system,
    <|"Constraints"       -> cleanedConstraints,
      "ConstraintsLength" -> cleanedConstraintsLength|>]
];

(*==================================================================*)
(*  BFJStep: one pass of the bordered reduction                     *)
(*==================================================================*)

BFJStep[kineticEnergy_, symplecticPotential_, vars_, potentialDerivatives_,
    traceQ_ : False, realQ_ : False][system_] := Module[
  {oneForm, constraints, extMatrix, nullSpace, classification, rawPhiList,
   nonzeroPhi, zeroEvents, diagnostics, inconsistentWitness, novelty,
   novelPhi, redundantPhi, result, currentPass, extendedOneForm,
   extendedVariables, extendedMatrix},

  (* C2: idempotent on halted states. *)
  If[UnsameQ[Lookup[system, "Halt", None], None], Return[system]];

  (* 1. Extract system data *)
  {oneForm, constraints} = extractSystemData @ system;

  (* 2. Compute the extended matrix f^(m) *)
  extMatrix = computeExtendedMatrix[system, oneForm, vars];

  (* 3. Compute its kernel *)
  nullSpace = computeNullSpace @ extMatrix;

  (* Empty kernel: regular halt (a readout pass, not a round). *)
  If[SameQ[Length @ nullSpace, 0],
    result = updateSystemIteration[system, extMatrix];
    Return @ updateInverseExtendedMatrix[result, extMatrix]
  ];

  (* 3b. Structural classification of the null vectors into transient
     (constraint-generating) and persistent (candidate) modes. *)
  classification = classifyNullVectors[nullSpace, vars, potentialDerivatives];
  rawPhiList     = classification["Contractions"];

  result      = Append[Association @ system,
    "PassCount" -> Lookup[system, "PassCount", 0] + 1];
  currentPass = Lookup[result, "PassCount", 0];
  If[traceQ,
    result = recordStage[result, currentPass, nullSpace, classification]
  ];

  (* 4. Every contraction identically zero: ZeroContraction candidate. *)
  If[allConstraintsZeroQ[rawPhiList],
    Return @ setGaugeCandidateZero[result, extMatrix, nullSpace]
  ];

  (* C4: discard identically-zero candidates; never border with them. *)
  nonzeroPhi  = Select[rawPhiList, ! PossibleZeroQ[Simplify[#]] &];
  zeroEvents  = Length[rawPhiList] - Length[nonzeroPhi];
  diagnostics = Lookup[result, "Diagnostics", {}];
  If[Positive[zeroEvents],
    diagnostics = Append[diagnostics, StringJoin[
      "Null constraint event (x", ToString @ zeroEvents,
      "): consistency identically satisfied along part of the kernel."]]
  ];

  (* C8: inconsistency detection. *)
  inconsistentWitness = SelectFirst[nonzeroPhi,
    FreeQ[#, Alternatives @@ vars] &, Missing["NoWitness"]];
  If[! MissingQ[inconsistentWitness],
    Message[BorderedFJMatrix::incons, inconsistentWitness];
    Return @ setInconsistentHalt[result, extMatrix, inconsistentWitness,
      diagnostics]
  ];

  (* 5. C5: constraint novelty by ideal membership. *)
  novelty      = constraintNoveltySplit[constraints, nonzeroPhi, vars];
  novelPhi     = novelty["Novel"];
  redundantPhi = novelty["Redundant"];
  If[Positive[Length @ redundantPhi],
    diagnostics = Append[diagnostics, StringJoin[
      "Redundant constraint event (x", ToString[Length @ redundantPhi],
      ", method ", novelty["Method"],
      "): candidate lies in the ideal of the accumulated constraints."]];
    result = Append[result, "RedundantConstraints" ->
      Join[Lookup[result, "RedundantConstraints", {}], redundantPhi]]
  ];
  result = Append[result, "Diagnostics" -> diagnostics];

  (* Every informative candidate is redundant: DependentConstraints
     candidate branch. *)
  If[SameQ[novelPhi, {}],
    Return @ setGaugeCandidateDependent[result, extMatrix, nullSpace, vars,
      potentialDerivatives, constraints]
  ];

  (* G4: real inconsistency of the enlarged surface (Prop. S3.9). *)
  If[And[realQ, realSurfaceStatus[Join[constraints, novelPhi], vars, 5] === False],
    Message[BorderedFJMatrix::rincons, Join[constraints, novelPhi]];
    Return @ setInconsistentHalt[result, extMatrix, Join[constraints, novelPhi],
      Lookup[result, "Diagnostics", {}]]
  ];

  (* 6. Border with the novel constraints only. *)
  {extendedOneForm, extendedVariables, extendedMatrix} =
    computeExtendedObjects[result, novelPhi, vars];

  (* 7. Update the system with the new extended objects. *)
  result = updateExtendedSystem[result, novelPhi, extendedOneForm,
    extendedVariables, extendedMatrix];

  (* 8. Generalized brackets, if the round already regularized f^(m). *)
  updateInverseExtendedMatrix[result, extendedMatrix]
];

(*------------------------------------------------------------------*)
(*  Helper functions for BFJStep                                    *)
(*------------------------------------------------------------------*)

extractSystemData[system_] := {
  Lookup[system, "ExtendedOneForm"],
  Lookup[system, "Constraints"]
};

(* Main function 2: the pre-symplectic (Faddeev-Jackiw) matrix. *)
FaddeevJackiwMatrix[oneForm_, vars_] := Simplify[
  Transpose[Outer[D, oneForm, vars]] - Outer[D, oneForm, vars]
];

computeExtendedMatrix[system_, oneForm_, vars_] := Lookup[system,
  "ExtendedMatrix",
  FaddeevJackiwMatrix[oneForm, vars]
];

computeNullSpace[matrix_] := NullSpace @ matrix;

(* Regular halt (C9): stores the halt-stage matrix and the structural
   counters, so the state is coherent even when the system is regular at
   the FIRST pass and no extension ever ran. *)
updateSystemIteration[system_, extMatrix_] := Module[
  {res = Association @ system},
  res = Append[res, "PassCount" -> Lookup[res, "PassCount", 0] + 1];
  res = Append[res, "GaugeSymmetry" -> "NotCandidateFound"];
  res = Append[res, "ExtendedMatrix" -> extMatrix];
  res = Append[res, "ExtendedMatrixRank" -> MatrixRank[extMatrix]];
  res = Append[res, "ConsistencyCheck" -> True];
  res = Append[res, "OneFormLength" ->
    Length @ Lookup[res, "ExtendedOneForm", {}]];
  res = Append[res, "VariablesLength" ->
    Length @ Lookup[res, "ExtendedSymplecticVariables", {}]];
  Append[res, "Halt" -> "Regular"]
];

(* C7: globally numbered multipliers.  The bordering keeps the -Omega
   sign convention of v0.1.2 (-newPhiList). *)
computeExtendedObjects[system_, newPhiList_, vars_] := Module[
  {oneForm, offset, newMultipliers, extendedOneForm, extendedVariables,
   extendedMatrix},
  oneForm = Lookup[system, "ExtendedOneForm"];
  offset  = Lookup[system, "MultiplierCount", 0];
  newMultipliers = Table[\[FormalLambda][offset + j], {j, Length @ newPhiList}];
  extendedOneForm   = Join[oneForm, -newPhiList];
  extendedVariables = Join[
    Lookup[system, "ExtendedSymplecticVariables"], newMultipliers];
  extendedMatrix = Simplify[
    Transpose[Outer[D, extendedOneForm, extendedVariables]] -
      Outer[D, extendedOneForm, extendedVariables]];
  {extendedOneForm, extendedVariables, extendedMatrix}
];

updateExtendedSystem[system_, newPhiList_, extendedOneForm_,
    extendedVariables_, extendedMatrix_] := Module[
  {res = Association @ system, constraints},
  constraints = Lookup[res, "Constraints"];
  res = Append[res, "ExtendedSymplecticVariables" -> extendedVariables];
  res = Append[res, "ExtendedOneForm" -> extendedOneForm];
  res = Append[res, "ExtendedMatrix" -> extendedMatrix];
  res = Append[res, "Constraints" -> Join[constraints, newPhiList]];
  res = Append[res, "ConsistencyCheck" -> True];
  res = Append[res, "ConstraintsLength" ->
    Length[Join[constraints, newPhiList]]];
  res = Append[res, "MultiplierCount" ->
    Lookup[res, "MultiplierCount", 0] + Length @ newPhiList];
  res = Append[res, "IterationCount" ->
    Lookup[res, "IterationCount", 0] + 1];
  res = Append[res, "ConstraintsPerStage" ->
    Append[Lookup[res, "ConstraintsPerStage", {}], Length @ newPhiList]];
  res = Append[res, "ExtendedMatrixRank" -> MatrixRank[extendedMatrix]];
  res = Append[res, "OneFormLength" -> Length[extendedOneForm]];
  Append[res, "VariablesLength" -> Length[extendedVariables]]
];

allConstraintsZeroQ[newPhiList_] :=
  AllTrue[newPhiList, PossibleZeroQ[Simplify[#]] &];

(*==================================================================*)
(*  Weak-vanishing toolkit                                          *)
(*==================================================================*)

(* Gradient rows over the function field.  Replaces the linear
   coefficients CoefficientArrays[..., vars][[2]] of v0.1.2, which
   captured only the linear part and silently degenerated to zero rows
   on non-polynomial (e.g. trigonometric) data.  Gradient rows are the
   correct generic linearization at a generic point and coincide with
   the linear coefficients on linear data. *)
gradientRows[exprList_, vars_] := Module[{nRows, nCols},
  nRows = Length @ exprList;
  nCols = Length @ vars;
  If[Or[SameQ[nRows, 0], SameQ[nCols, 0]],
    Return @ ConstantArray[0, {nRows, nCols}]];
  Map[Function[e, Map[D[e, #] &, vars]], exprList]
];

(* For polynomial data, redundancy is decided by the Groebner normal
   form: c lies in <phi_1, ..., phi_k> iff its remainder under
   PolynomialReduce with respect to a Groebner basis vanishes.
   GroebnerBasis treats all non-vars symbols as coefficients in the
   fraction field, so parametric dependence is preserved. *)
polynomialDataQ[exprList_, vars_] :=
  AllTrue[Flatten @ {exprList}, PolynomialQ[#, vars] &];

idealNormalForm[expr_, generators_List, vars_] := Module[{gb, e, num, den, gens},
  If[SameQ[generators, {}], Return[Simplify @ expr]];
  (* Denominators that depend only on the parameters are units of the
     coefficient field: reduce the numerators and divide back.  This keeps
     PolynomialReduce on polynomial input (with rational coefficients in the
     parameters it can fail internally with Thread::tdlen) and leaves the
     normal form, and its linearity in the input, unchanged. *)
  e = Together[expr];
  {num, den} = If[FreeQ[Denominator[e], Alternatives @@ vars],
    {Expand @ Numerator[e], Denominator[e]}, {expr, 1}];
  gens = Map[With[{t = Together[#]},
      If[FreeQ[Denominator[t], Alternatives @@ vars], Expand @ Numerator[t], #]] &,
    generators];
  gb = GroebnerBasis[gens, vars];
  Simplify[(Last @ PolynomialReduce[num, gb, vars])/den]
];

(* Coefficient rows of a list of polynomials in their joint monomial
   basis; the normal-form map is linear, so constant-coefficient ideal
   membership of a combination is the null space of this matrix. *)
monomialCoefficientMatrix[polys_List, vars_] := Module[
  {ruleSets, monomials},
  ruleSets  = Map[Association @ CoefficientRules[#, vars] &, polys];
  monomials = Union @@ Map[Keys, ruleSets];
  If[SameQ[monomials, {}],
    Return @ ConstantArray[0, {Length @ polys, 1}]];
  Map[Function[rules, Lookup[rules, monomials, 0]], ruleSets]
];

(* Exact algebraic model of an expression list: either the expressions
   are already polynomial in vars, or they are trigonometric
   polynomials, in which case Cos[v] -> c_i, Sin[v] -> s_i with the
   Pythagorean relations adjoined.  Membership modulo the relations in
   the extended ring is exactly weak vanishing on the torus of the
   physical phase space.  Missing["NotAlgebraic"] when no exact model
   exists. *)
algebraicModel[exprList_List, vars_List] := Module[{attempt},
  attempt = algebraicModelAttempt[exprList, vars];
  If[! MissingQ[attempt], Return @ attempt];
  (* compound angles (Cos[v1 - v2], ...) may atomize under TrigExpand *)
  algebraicModelAttempt[TrigExpand[exprList], vars]
];

algebraicModelAttempt[exprList_, vars_List] := Module[
  {args, cs, ss, rules, embedded, polyVars, relations},
  If[polynomialDataQ[exprList, vars],
    Return @ <|"Exprs" -> exprList, "Vars" -> vars, "Relations" -> {},
      "Method" -> "GroebnerNormalForm"|>];
  args = DeleteDuplicates @ Cases[exprList, (Sin | Cos)[a_] :> a, Infinity];
  If[Or[SameQ[args, {}], ! SubsetQ[vars, args]],
    Return @ Missing["NotAlgebraic"]];
  cs = Table[\[FormalC][i], {i, Length @ args}];
  ss = Table[\[FormalS][i], {i, Length @ args}];
  rules = Flatten @ Table[
    {Cos[args[[i]]] -> cs[[i]], Sin[args[[i]]] -> ss[[i]]},
    {i, Length @ args}];
  embedded = exprList /. rules;
  polyVars = Join[vars, cs, ss];
  If[! polynomialDataQ[embedded, polyVars],
    Return @ Missing["NotAlgebraic"]];
  relations = Table[cs[[i]]^2 + ss[[i]]^2 - 1, {i, Length @ args}];
  <|"Exprs" -> embedded, "Vars" -> polyVars, "Relations" -> relations,
    "Method" -> "TrigAlgebraicGroebner"|>
];

(* C5: constraint novelty split.  Incremental: each candidate is tested
   against the ideal of (accumulated constraints + previously accepted
   candidates).  Returns <|"Novel", "Redundant", "Method"|>. *)
constraintNoveltySplit[constraints_List, candidates_List, vars_] := Module[
  {model, method, acc, novel = {}, redundant = {}, remainder, rows, oldRank,
   polyVars, relations, embeddedCandidates},
  (* With no accumulated constraints and at most one candidate the
     membership question is trivial -- the candidate is already
     certified nonzero and variable-dependent upstream -- so both
     methods coincide exactly and no fallback notice is due. *)
  If[And[SameQ[constraints, {}], LessEqual[Length[candidates], 1]],
    Return @ <|"Novel" -> candidates, "Redundant" -> {},
      "Method" -> "TrivialNonzero"|>];
  model = algebraicModel[Join[constraints, candidates], vars];
  If[! MissingQ[model],
    (*--- exact path: polynomial or trigonometric-polynomial ideal ---*)
    method    = model["Method"];
    polyVars  = model["Vars"];
    relations = model["Relations"];
    embeddedCandidates = Drop[model["Exprs"], Length @ constraints];
    acc = Take[model["Exprs"], Length @ constraints];
    MapThread[
      Function[{c, ce},
        remainder = idealNormalForm[ce, Join[acc, relations], polyVars];
        If[PossibleZeroQ[remainder],
          AppendTo[redundant, c],
          AppendTo[novel, c]; AppendTo[acc, ce]]],
      {candidates, embeddedCandidates}],
    (*--- generic differential fallback ------------------------------*)
    method = "GenericGradientRank";
    notifyNonPoly[];
    acc = constraints;
    Do[
      rows    = gradientRows[Append[acc, c], vars];
      oldRank = If[SameQ[acc, {}], 0, MatrixRank @ gradientRows[acc, vars]];
      If[Greater[MatrixRank[rows], oldRank],
        AppendTo[novel, c]; AppendTo[acc, c],
        AppendTo[redundant, c]],
      {c, candidates}]
  ];
  <|"Novel" -> novel, "Redundant" -> redundant, "Method" -> method|>
];

(* Classify the null vectors into transient (constraint-generating) and
   persistent (candidate) modes by evaluating v.dV on the physical
   block. *)
classifyNullVectors[nullSpace_, vars_, potentialDerivatives_] := Module[
  {nVars, physicalBlock, contractions, mask, persistentIdx, transientIdx},
  nVars         = Length @ vars;
  physicalBlock = Take[nullSpace, All, nVars];
  contractions  = Simplify @ Dot[physicalBlock, potentialDerivatives];
  mask = Map[Function[c, TrueQ @ PossibleZeroQ @ Simplify @ c], contractions];
  persistentIdx = Flatten @ Position[mask, True];
  transientIdx  = Flatten @ Position[mask, False];
  <|
    "PhysicalBlock"     -> physicalBlock,
    "Contractions"      -> contractions,
    "PersistentIndices" -> persistentIdx,
    "TransientIndices"  -> transientIdx,
    "PersistentVectors" -> Part[nullSpace, persistentIdx],
    "TransientVectors"  -> Part[nullSpace, transientIdx]
  |>
];

(* C6: candidate multiplicity.  The constant combinations w with
   Sum_a w_a (v^(a).dV) in the ideal <phi_k> form a linear space; only
   its DIMENSION is reported.  The combinations themselves are the raw
   material of generator construction and are deliberately not exposed
   by this engine. *)
candidateKernelData[nullSpace_, vars_, potentialDerivatives_,
    existingConstraints_] := Module[
  {nVars, physicalBlock, contractions, model, generators, normalForms,
   coefficientMatrix, combinations, contractionRows, oldRows, augmented,
   leftNull},
  If[SameQ[Length @ nullSpace, 0],
    Return @ <|"Multiplicity" -> 0, "Method" -> "None"|>];
  nVars         = Length @ vars;
  physicalBlock = Take[nullSpace, All, nVars];
  contractions  = Simplify @ Dot[physicalBlock, potentialDerivatives];
  model = algebraicModel[Join[existingConstraints, contractions], vars];
  If[! MissingQ[model],
    (*--- ideal-theoretic path (exact, incl. trigonometric) ----------*)
    generators = Join[
      Take[model["Exprs"], Length @ existingConstraints],
      model["Relations"]];
    normalForms = Map[idealNormalForm[#, generators, model["Vars"]] &,
      Drop[model["Exprs"], Length @ existingConstraints]];
    combinations = If[AllTrue[normalForms, PossibleZeroQ],
      IdentityMatrix[Length @ nullSpace],
      coefficientMatrix =
        monomialCoefficientMatrix[normalForms, model["Vars"]];
      NullSpace @ Transpose @ coefficientMatrix];
    <|"Multiplicity" -> Length @ combinations,
      "Method"       -> model["Method"]|>,
    (*--- generic differential fallback ------------------------------*)
    notifyNonPoly[];
    contractionRows = gradientRows[contractions, vars];
    oldRows = If[SameQ[Length @ existingConstraints, 0],
      ConstantArray[0, {0, nVars}],
      gradientRows[existingConstraints, vars]];
    augmented = If[SameQ[Length @ oldRows, 0],
      contractionRows,
      Join[contractionRows, oldRows]];
    leftNull = NullSpace @ Transpose @ augmented;
    combinations = If[SameQ[Length @ leftNull, 0],
      {},
      (* drop the all-zero w-blocks contributed by internal dependencies
         of the constraint rows themselves (reducibility artifacts) *)
      DeleteCases[Take[leftNull, All, Length @ contractionRows], {0 ..}]];
    <|"Multiplicity" -> Length @ combinations,
      "Method"       -> "GenericGradientRows"|>
  ]
];

(* Per-pass trace, enabled by "TraceStages". *)
recordStage[system_, pass_, nullSpace_, classification_] := Module[
  {prior, entry},
  prior = Lookup[system, "StageData", {}];
  entry = <|
    "Pass"              -> pass,
    "IterationCount"    -> Lookup[system, "IterationCount", 0],
    "NullSpace"         -> nullSpace,
    "PersistentIndices" -> classification["PersistentIndices"],
    "TransientIndices"  -> classification["TransientIndices"],
    "Contractions"      -> classification["Contractions"]
  |>;
  Append[Association @ system, "StageData" -> Append[prior, entry]]
];

(*==================================================================*)
(*  Halting branches                                                *)
(*==================================================================*)

(* Shared structural bookkeeping written on every halt (C9/C10). *)
haltBookkeeping[system_, extendedMatrix_] := <|
  "PartialExtendedMatrix" -> extendedMatrix,   (* deprecated alias *)
  "ExtendedMatrix"        -> extendedMatrix,
  "ExtendedMatrixRank"    -> MatrixRank[extendedMatrix],
  "OneFormLength"         ->
    Length @ Lookup[Association @ system, "ExtendedOneForm", {}],
  "VariablesLength"       ->
    Length @ Lookup[Association @ system,
      "ExtendedSymplecticVariables", {}]
|>;

(* Candidate branch A: every consistency contraction of the kernel of
   f^(m) vanishes identically. *)
setGaugeCandidateZero[system_, extendedMatrix_, nullSpace_] := Module[
  {stage, reason, base},
  stage  = ToString @ Lookup[Association @ system, "IterationCount", 0];
  reason = StringJoin[
    "Null constraint event at stage f^(", stage, "): every consistency ",
    "contraction of the ", ToString @ Length @ nullSpace,
    "-dimensional kernel vanishes identically. This is a gauge ",
    "CANDIDATE; no generator is constructed or verified by this engine."];
  base = Join[Association @ system,
    haltBookkeeping[system, extendedMatrix],
    <|
      "GaugeSymmetry"         -> "CandidateFound",
      "Halt"                  -> "GaugeCandidate",
      "GaugeCandidateBranch"  -> "ZeroContraction",
      "GaugeCandidateReason"  -> reason,
      "GaugeDetectionReason"  -> reason,     (* deprecated alias *)
      "GaugeCandidateMethod"  -> "ZeroContraction",
      "GaugeCheck"            -> "ZeroContraction",
      "KernelDimension"       -> Length @ nullSpace,
      "CandidateMultiplicity" -> Length @ nullSpace,
      "GaugeAnalysis"         -> $noGaugeAnalysis,
      "ConsistencyCheck"      -> True
    |>];
  Append[base, "Properties" -> $candidateProperties]
];

(* Candidate branch B: every informative candidate constraint lies in
   the ideal of the accumulated constraints. *)
setGaugeCandidateDependent[system_, extendedMatrix_, nullSpace_, vars_,
    potentialDerivatives_, existingConstraints_] := Module[
  {stage, kernelData, reason, base},
  stage      = ToString @ Lookup[Association @ system, "IterationCount", 0];
  kernelData = candidateKernelData[nullSpace, vars, potentialDerivatives,
    existingConstraints];
  reason = StringJoin[
    "Dependent constraint event at stage f^(", stage, "): every ",
    "informative candidate of the ", ToString @ Length @ nullSpace,
    "-dimensional kernel lies in the ideal of the accumulated ",
    "constraints (method ", kernelData["Method"], "). This is a gauge ",
    "CANDIDATE; no generator is constructed or verified by this engine."];
  base = Join[Association @ system,
    haltBookkeeping[system, extendedMatrix],
    <|
      "GaugeSymmetry"         -> "CandidateFound",
      "Halt"                  -> "GaugeCandidate",
      "GaugeCandidateBranch"  -> "DependentConstraints",
      "GaugeCandidateReason"  -> reason,
      "GaugeDetectionReason"  -> reason,     (* deprecated alias *)
      "GaugeCandidateMethod"  -> kernelData["Method"],
      "GaugeCheck"            -> kernelData["Method"],
      "KernelDimension"       -> Length @ nullSpace,
      "CandidateMultiplicity" -> kernelData["Multiplicity"],
      "GaugeAnalysis"         -> $noGaugeAnalysis,
      "ConsistencyCheck"      -> True
    |>];
  Append[base, "Properties" -> $candidateProperties]
];

(* C8: inconsistent halt. *)
setInconsistentHalt[system_, extendedMatrix_, witness_, diagnostics_] :=
  Module[{base},
    base = Join[Association @ system,
      haltBookkeeping[system, extendedMatrix],
      <|
        "Halt"                 -> "Inconsistent",
        "GaugeSymmetry"        -> "NotCandidateFound",
        "InconsistencyWitness" -> witness,
        "ConsistencyCheck"     -> False,
        "Diagnostics"          -> diagnostics
      |>];
    Append[base, "Properties" -> $inconsistentProperties]
  ];

(*------------------------------------------------------------------*)
(*  Inverse of the extended matrix (generalized brackets)           *)
(*------------------------------------------------------------------*)

updateInverseExtendedMatrix[system_, extendedMatrix_] := Module[
  {res = Association @ system, invMatrix},
  Which[
    (* A candidate was reported: no brackets.  Cheapest test first. *)
    SameQ[Lookup[res, "GaugeSymmetry", "NotCandidateFound"],
      "CandidateFound"],
    res,
    (* Already inverted at this very stage: the extension pass and the
       readout pass see the same f^(m), and a symbolic Inverse followed
       by Simplify is the dominant cost of the whole reduction. *)
    And[KeyExistsQ[res, "InverseExtendedMatrix"],
        SameQ[Lookup[res, "ExtendedMatrix", None], extendedMatrix]],
    Append[res, "Properties" -> $regularProperties],
    (* Still singular: the recursion has not finished. *)
    Less[MatrixRank @ extendedMatrix, Length @ extendedMatrix],
    res,
    (* Regular: compute the generalized brackets. *)
    True,
    invMatrix = Quiet @ Simplify @ Inverse @ extendedMatrix;
    res = Append[res, "InverseExtendedMatrix" -> invMatrix];
    res = Append[res, "GaugeSymmetry" -> "NotCandidateFound"];
    Append[res, "Properties" -> $regularProperties]
  ]
];

(*==================================================================*)
(*  Presentation layer                                              *)
(*==================================================================*)

BorderedFJMatrix /: MakeBoxes[ifun : BorderedFJMatrix[assoc_Association],
    fmt_] := BoxForm`ArrangeSummaryBox[
  BorderedFJMatrix, ifun, myicon,
  {
    mylabel["ExtendedMatrixRank", assoc @ "ExtendedMatrixRank"],
    mylabel["GaugeSymmetry", assoc @ "GaugeSymmetry"],
    mylabel["GaugeVerdict", assoc @ "GaugeVerdict"]
  },
  {
    mylabel["MatrixStatus", assoc @ "MatrixStatus"],
    mylabel["ConsistencyCheck", assoc @ "ConsistencyCheck"],
    mylabel["ConstraintsLength", assoc @ "ConstraintsLength"],
    mylabel["OneFormLength", assoc @ "OneFormLength"],
    mylabel["VariablesLength", assoc @ "VariablesLength"],
    mylabel["IterationCount", assoc @ "IterationCount"],
    mylabel["PassCount", assoc @ "PassCount"]
  },
  fmt
];

(* Icon for summary box display *)
myicon := MatrixPlot[
  {{1, 1, 2}, {3, 5, 8}, {13, 21, 34}},
  ColorRules -> {0 -> LightOrange, 1 -> Purple, 2 -> LightBlue},
  Frame -> False,
  ImageSize -> Dynamic[
    {Automatic,
     Times[3.5,
       CurrentValue["FontCapHeight"] / AbsoluteCurrentValue[Magnification]]}],
  AspectRatio -> 1
];

(* Label function for the summary box.  C9: a missing value degrades to
   an em-dash instead of printing Missing[KeyAbsent, ...]. *)
mylabel[lbl_, v_] := Row @ {
  Style[StringJoin[lbl, ": "], "SummaryItemAnnotation"],
  Style[If[MissingQ @ v, "\[LongDash]", ToString @ v], "SummaryItem"]
};

(*==================================================================*)
(*  Main function 3: ToSubscript                                    *)
(*==================================================================*)

(* 0.2.0: the trailing digits form one subscript (y12 -> Subscript[y, 12],
   p\[Theta]1 -> Subscript[p\[Theta], 1]); names without trailing digits are
   returned unchanged.  For one letter and one digit this agrees with 0.1.x. *)
ToSubscript[sym_Symbol] /; UnsameQ[Context @ sym, "System`"] := Module[
  {parts = StringCases[SymbolName[sym],
     StartOfString ~~ a : (___ ~~ Except[DigitCharacter]) ~~ d : (DigitCharacter ..) ~~ EndOfString :> {a, d}]},
  If[parts === {}, sym,
    Subscript[Symbol[Context[sym] <> parts[[1, 1]]], FromDigits[parts[[1, 2]]]]]
];

ToSubscript[expr_] /; SameQ[Head @ expr, Subscript] := expr;

(* Fallback: anything not covered above is returned unchanged, so the
   function never leaks unevaluated heads into typeset output. *)
ToSubscript[expr_] := expr;

SetAttributes[ToSubscript, Listable];

(*==================================================================*)
(*  Main function 4: FJSymplecticFrame                              *)
(*==================================================================*)

FJSymplecticFrame[BorderedFJMatrix[assoc_Association],
    divColor_ : Darker @ Blue, backColor_ : LightBlue] := Module[
  {mat, vars, labels, newMat, divStyle, grd},
  If[! KeyExistsQ[assoc, "InverseExtendedMatrix"],
    Message[FJSymplecticFrame::noinv];
    Return[$Failed]
  ];
  mat  = assoc @ "InverseExtendedMatrix";
  vars = assoc @ "ExtendedSymplecticVariables";
  labels = ToSubscript[
    ReplaceAll[vars, sym_Symbol[n_] :> Subscript[sym, n]]];
  newMat   = Prepend[MapThread[Prepend, {mat, labels}], Prepend[labels, ""]];
  divStyle = Directive[divColor, Dashed, Thickness @ 1];
  grd = Grid[newMat,
    Alignment  -> Center,
    Dividers   -> {{2 -> divStyle}, {2 -> divStyle}},
    Background -> {{1 -> backColor}, {1 -> backColor}},
    ItemStyle  -> Automatic];
  MatrixForm @ {{grd}}
];


(*==================================================================*)
(*  v0.2.0  GAUGE-CHAIN LAYER                                       *)
(*  Theory: E. Chan-Lopez, "From Null Modes to Gauge Generators: a  *)
(*  bordered Faddeev-Jackiw theory of constraint chains",           *)
(*  arXiv:2609.27966.  Equation and theorem numbers below refer to  *)
(*  its revised manuscript, with the prefix S for its Supplementary *)
(*  Material.  Convention of the layer: f^(m) = {{f0, B},           *)
(*  {-B^T, 0}} (Eq. (3.1)); the reduction engine above borders with *)
(*  the opposite sign (Appendix B), which flips the multiplier      *)
(*  block of kernel vectors and changes no rank, kernel dimension   *)
(*  or determinant.                                                 *)
(*==================================================================*)

(*------------------------------------------------------------------*)
(*  Small algebraic utilities                                       *)
(*------------------------------------------------------------------*)

(* Clear denominators and content of a rational vector (frames free of
   spurious poles; the poles are recorded separately). *)
clearDenominators[v_List] := Module[{t, den, g},
  t = Together /@ v;
  den = PolynomialLCM @@ DeleteDuplicates[Denominator /@ t];
  t = Together[t den];
  g = PolynomialGCD @@ DeleteCases[t, _?PossibleZeroQ];
  If[Or[PossibleZeroQ[g], ! FreeQ[g, Complex]], t, Together[t/g]]
];

(* Symbols other than the variables: the parameters of the model. *)
parametersOf[exprs_, vars_List] := DeleteDuplicates @ Cases[exprs,
  s_Symbol /; And[UnsameQ[Context[s], "System`"], ! MemberQ[vars, s]],
  {0, Infinity}, Heads -> False];

(* Non-constant factors of an expression that involve no variable. *)
parameterFactors[expr_, vars_List] := Module[{num, den, fl},
  If[Or[PossibleZeroQ[expr], NumericQ[expr]], Return[{}]];
  {num, den} = {Numerator[#], Denominator[#]} &[Together[expr]];
  fl = Join[FactorList[num], FactorList[den]][[All, 1]];
  DeleteDuplicates @ Select[fl,
    And[! NumericQ[#], FreeQ[#, Alternatives @@ vars]] &]
];

(* Factors up to a nonzero numeric multiple are identified. *)
sameFactorQ[g1_, g2_] := With[{r = Together[g1/g2]}, And[NumericQ[r], r =!= 0]];

mergeFactorRecords[records_List] := Module[{out = {}, pos},
  Do[
    pos = FirstPosition[out, _?(sameFactorQ[#["Factor"], rec["Factor"]] &),
      Missing[], {1}, Heads -> False];
    If[MissingQ[pos],
      AppendTo[out, rec],
      out[[pos[[1]], "Kinds"]] =
        DeleteDuplicates @ Join[out[[pos[[1]], "Kinds"]], rec["Kinds"]]],
    {rec, records}];
  out
];

(* Greatest common divisor of the r x r minors of a matrix, r its rank:
   the locus where the rank drops below r (Theorem S3.1). *)
rankDropFactor[mat_, vars_List] := Module[{r, rows, cols, minors},
  If[Or[mat === {}, mat === {{}}], Return[1]];
  r = MatrixRank[mat];
  If[r == 0, Return[1]];
  rows = Length[mat]; cols = Length[First[mat]];
  minors = Flatten @ Table[Numerator @ Together @ Det[mat[[rs, cs]]],
    {rs, Subsets[Range[rows], {r}]}, {cs, Subsets[Range[cols], {r}]}];
  minors = DeleteCases[minors, _?PossibleZeroQ];
  If[minors === {}, 1, PolynomialGCD @@ minors]
];

(* Pfaffian by expansion along the first row (small matrices). *)
pfaffian[m_] := Module[{n = Length[m]},
  Which[
    n == 0, 1,
    OddQ[n], 0,
    True, Sum[With[{keep = Complement[Range[n], {1, j}]},
      (-1)^j m[[1, j]] pfaffian[m[[keep, keep]]]], {j, 2, n}]]
];

(* The pseudo-inverse of a singular symmetric or antisymmetric matrix by
   bordering with a basis of its kernel: the top-left block of the inverse
   of {{f, N^T}, {N, 0}} is the Moore-Penrose inverse f^+ for any basis N
   (Lemma B.1 and Eq. (3.2)). *)
pseudoInverseByBordering[f_, rows_List] := Module[{n = Length[f], d, kmat},
  d = Length[rows];
  If[n == 0, Return[{}]];
  If[d == 0, Return[Together @ Inverse[f]]];
  kmat = ArrayFlatten[{{f, Transpose[rows]}, {rows, ConstantArray[0, {d, d}]}}];
  Together[Inverse[kmat][[1 ;; n, 1 ;; n]]]
];

(* Constant vectors c with mat . c identically zero (Hypothesis H7: constant
   coefficients).  Exact for polynomial and trigonometric-polynomial data;
   otherwise generic, by evaluation at random rational points. *)
constantNullSpace[mat_, vars_List] := Module[
  {cols, cc, cv, nums, model, polys, eqs, arr, samples, rows},
  If[Or[mat === {}, First[mat, {}] === {}],
    Return[<|"Basis" -> {}, "Method" -> "Empty"|>]];
  cols = Length[First[mat]];
  If[FreeQ[mat, Alternatives @@ vars],
    Return[<|"Basis" -> NullSpace[Together[mat]], "Method" -> "Exact"|>]];
  cv = Array[cc, cols];
  nums = Numerator /@ Together[mat . cv];
  model = algebraicModel[nums, vars];
  If[! MissingQ[model],
    polys = If[model["Relations"] === {}, model["Exprs"],
      Map[idealNormalForm[#, model["Relations"], model["Vars"]] &,
        model["Exprs"]]];
    eqs = DeleteCases[Flatten @ Map[
      If[PossibleZeroQ[#], {}, Values @ CoefficientRules[Expand[#], model["Vars"]]] &,
      polys], _?PossibleZeroQ];
    If[eqs === {},
      Return[<|"Basis" -> IdentityMatrix[cols], "Method" -> model["Method"]|>]];
    arr = Normal @ CoefficientArrays[eqs, cv][[2]];
    Return[<|"Basis" -> NullSpace[Together[arr]], "Method" -> model["Method"]|>]];
  samples = Table[
    Quiet @ Check[Together[mat /. Thread[vars -> RandomInteger[{3, 97}, Length[vars]]/
      RandomInteger[{2, 11}, Length[vars]]]], $Failed],
    {Length[vars] + cols + 3}];
  rows = Join @@ Select[samples, FreeQ[#, $Failed | ComplexInfinity | Indeterminate] &];
  <|"Basis" -> NullSpace[rows], "Method" -> "GenericSampling"|>
];

(* Normal form of expr modulo the ideal generated by gens (Appendix A,
   effective ring R; trigonometric data embedded as in the engine). *)
weakNormalForm[expr_, gens_List, vars_List, loc_] /; FreeQ[loc, Alternatives @@ vars] :=
  weakNormalForm[expr, gens, vars];

(* The same in the ring localized at loc: the inverse of loc is a new
   variable $inverse with the relation $inverse loc = 1 (Appendix A). *)
weakNormalForm[expr_, gens_List, vars_List, loc_] :=
  weakNormalForm[expr, Append[gens, 1 - $inverse loc], Append[vars, $inverse]];

weakNormalForm[expr_, gens_List, vars_List] := Module[{e, g, model, nf},
  e = Together[expr];
  If[PossibleZeroQ[e], Return[<|"Remainder" -> 0, "Method" -> "Identical"|>]];
  g = DeleteCases[gens, _?PossibleZeroQ];
  model = algebraicModel[Join[g, {Numerator[e]}], vars];
  If[MissingQ[model],
    Return[<|"Remainder" -> Simplify[e], "Method" -> "NonAlgebraic"|>]];
  nf = idealNormalForm[Last[model["Exprs"]],
    Join[Most[model["Exprs"]], model["Relations"]], model["Vars"]];
  <|"Remainder" -> nf, "Method" -> model["Method"]|>
];

(* Cofactors h with expr = Sum h_a gens_a, when division by the list of
   generators itself leaves no remainder (Theorem 4.1, proof). *)
idealCofactors[expr_, gens_List, vars_List] := Module[{model, back, q, r, args},
  model = algebraicModel[Join[gens, {Numerator[Together[expr]]}], vars];
  If[MissingQ[model], Return[Missing["NonAlgebraic"]]];
  If[Denominator[Together[expr]] =!= 1 &&
     ! FreeQ[Denominator[Together[expr]], Alternatives @@ vars],
    Return[Missing["RationalRepresentative"]]];
  {q, r} = PolynomialReduce[Last[model["Exprs"]],
    Join[Most[model["Exprs"]], model["Relations"]], model["Vars"]];
  If[! PossibleZeroQ[Simplify[r]], Return[Missing["CofactorsNotFound"]]];
  args = DeleteDuplicates @ Cases[Join[gens, {expr}], (Sin | Cos)[a_] :> a, Infinity];
  back = Flatten @ Table[{\[FormalC][i] -> Cos[args[[i]]], \[FormalS][i] -> Sin[args[[i]]]},
    {i, Length[args]}];
  Take[q, Length[gens]] / Denominator[Together[expr]] /. back
];

(*------------------------------------------------------------------*)
(*  Input normalization                                             *)
(*------------------------------------------------------------------*)

fjSystemQ[a_Association] :=
  AllTrue[{"kinetic-energy", "symplectic-potential", "vars"}, KeyExistsQ[a, #] &];
fjSystemQ[_] := False;

oneFormOf[kin_, vars_List] := Module[{vel = Map[Derivative[1], vars], a},
  a = Simplify[Map[Coefficient[kin, #] &, vel]];
  If[Or[! FreeQ[a, Derivative[1][_]], ! PossibleZeroQ @ Simplify[kin - a . vel]],
    $Failed, a]
];

(* The factor at which the ring has to be localized for the columns of N to
   generate the null vectors (Theorem 4.1, Remark D.3).  The kernel of f0
   and the free module spanned by the rows are both reflexive, so over a
   polynomial ring they coincide if and only if they do in codimension one,
   that is, if the maximal minors of N have no common factor. *)
frameLocalizer[rows_List, vars_List] := Module[{d = Length[rows], minors, g},
  If[d == 0, Return[1]];
  minors = DeleteCases[Together /@ Flatten[Minors[rows, d]], _?PossibleZeroQ];
  g = PolynomialGCD @@ minors;
  Times @@ Select[FactorList[g][[All, 1]], ! FreeQ[#, Alternatives @@ vars] &]
];

(* The data on which every function of the layer acts. *)
makeFJData[vars_List, a_List, V_, cons_List] := Module[
  {f0, raw, rows, poles},
  f0 = FaddeevJackiwMatrix[a, vars];
  raw = NullSpace[f0];
  poles = DeleteDuplicates @ Flatten @ Map[
    Select[FactorList[Denominator[Together[#]]][[All, 1]], ! NumericQ[#] &] &,
    Flatten[raw]];
  rows = clearDenominators /@ raw;
  <|"Variables" -> vars, "OneForm" -> a, "Potential" -> V,
    "Gradient" -> Map[D[V, #] &, vars], "PresymplecticMatrix" -> f0,
    "KernelRows" -> rows, "PoleFactors" -> poles,
    "Constraints" -> DeleteCases[cons, _?PossibleZeroQ],
    "Parameters" -> parametersOf[{a, V, cons}, vars]|>
];

fjData[BorderedFJMatrix[assoc_Association]] /; KeyExistsQ[assoc, "OriginalVariables"] :=
  makeFJData[assoc["OriginalVariables"], assoc["OriginalOneForm"],
    assoc["Potential"], Lookup[assoc, "Constraints", {}]];

fjData[sys_Association] /; fjSystemQ[sys] := Module[{vars, a, cons, obj, d0},
  vars = sys["vars"];
  a = oneFormOf[sys["kinetic-energy"], vars];
  If[FailureQ[a], Message[BorderedFJMatrix::lin]; Return[$Failed]];
  cons = Lookup[sys, "Constraints", Automatic];
  If[cons === Automatic,
    obj = Quiet @ BorderedFJMatrix[sys["kinetic-energy"],
      sys["symplectic-potential"], vars, "GaugeAnalysis" -> False];
    cons = If[MatchQ[obj, BorderedFJMatrix[_Association]],
      obj[[1]]["Constraints"],
      (* engine did not halt: first-generation constraints *)
      d0 = makeFJData[vars, a, sys["symplectic-potential"], {}];
      DeleteCases[Together[d0["KernelRows"] . d0["Gradient"]], _?PossibleZeroQ]]];
  makeFJData[vars, a, sys["symplectic-potential"], cons]
];

fjData[sys_Association] /; And[! fjSystemQ[sys],
    AllTrue[{"OneForm", "Potential", "Variables"}, KeyExistsQ[sys, #] &]] :=
  makeFJData[sys["Variables"], sys["OneForm"], sys["Potential"],
    Lookup[sys, "Constraints", {}]];

fjData[other_] := (Message[GaugeChainAnalysis::input, Short[other]]; $Failed);

(*------------------------------------------------------------------*)
(*  Theorems 3.1, B.2 and C.8, Proposition B.4                      *)
(*------------------------------------------------------------------*)

kernelStructure[data_Association] := Module[
  {vars, n, f0, rows, d, cons, k, B, gam, fplus, M, kerG, kerGT, Mr, rkM,
   fcC, firstClass, fm, kerFm, dimFormula, mfree},
  vars = data["Variables"]; n = Length[vars];
  f0 = data["PresymplecticMatrix"]; rows = data["KernelRows"]; d = Length[rows];
  cons = data["Constraints"]; k = Length[cons];
  B = If[k == 0, ConstantArray[0, {n, 0}],
    Transpose @ Table[Map[D[c, #] &, vars], {c, cons}]];
  gam = If[Or[d == 0, k == 0], ConstantArray[0, {d, k}], Together[rows . B]];
  fplus = pseudoInverseByBordering[f0, rows];
  M = If[k == 0, {}, Together[Transpose[B] . fplus . B]];
  kerG = Which[k == 0, {}, d == 0, IdentityMatrix[k], True, NullSpace[gam]];
  kerGT = Which[d == 0, {}, k == 0, IdentityMatrix[d], True, NullSpace[Transpose[gam]]];
  Mr = If[kerG === {}, {}, Together[kerG . M . Transpose[kerG]]];
  rkM = If[Mr === {}, 0, MatrixRank[Mr]];
  fcC = Which[kerG === {}, {}, rkM == 0, IdentityMatrix[Length[kerG]], True, NullSpace[Mr]];
  firstClass = If[fcC === {}, {}, Together[fcC . kerG]];
  fm = If[k == 0, f0,
    ArrayFlatten[{{f0, B}, {-Transpose[B], ConstantArray[0, {k, k}]}}]];
  kerFm = NullSpace[fm];
  dimFormula = Length[kerGT] + Length[kerG] - rkM;
  mfree = If[kerGT === {}, {}, Map[Join[#, ConstantArray[0, k]] &, Together[kerGT . rows]]];
  <|
    "BorderedMatrix"         -> fm,
    "ConstraintGradients"    -> B,
    "KernelFrame"            -> rows,
    "Gamma"                  -> gam,
    "PseudoInverse"          -> fplus,
    "BracketMatrix"          -> M,
    "KernelOfGamma"          -> kerG,
    "KernelOfGammaTranspose" -> kerGT,
    "CompressedBracketRank"  -> rkM,
    "KernelBasis"            -> kerFm,
    "KernelDimension"        -> Length[kerFm],
    "DimensionFormula"       -> <|
        "TangentNullDirections" -> Length[kerGT],
        "KernelOfGamma"         -> Length[kerG],
        "CompressedBracketRank" -> rkM,
        "Total"                 -> dimFormula,
        "Verified"              -> (dimFormula === Length[kerFm])|>,
    "MultiplierFreeModes"    -> mfree,
    "FirstClassCombinations" -> firstClass,
    "FirstClassConstraints"  -> If[firstClass === {}, {}, Together[firstClass . cons]],
    "FirstClassCount"        -> Length[firstClass],
    "Constraints"            -> cons,
    "Convention"             -> "f^(m) = {{f0, B}, {-B^T, 0}}"
  |>
];

(*------------------------------------------------------------------*)
(*  Section 3.1: ranks on the constraint surface                    *)
(*------------------------------------------------------------------*)

reducedMatrix[ks_Association] := Module[{gam = ks["Gamma"], M = ks["BracketMatrix"], d},
  d = Length[ks["KernelFrame"]];
  If[d == 0, M, ArrayFlatten[{{ConstantArray[0, {d, d}], -gam}, {Transpose[gam], M}}]]
];

(* Dimension of the variety of a list of polynomials: the largest number of
   variables that no leading monomial involves alone. *)
varietyDimension[polys_List, vars_List] := Module[{gb, supports, n = Length[vars], s},
  gb = GroebnerBasis[polys, vars, MonomialOrder -> DegreeReverseLexicographic,
    CoefficientDomain -> RationalFunctions];
  If[gb === {}, Return[n]];
  supports = Map[Flatten @ Position[
      First @ First @ MonomialList0[#, vars], _?Positive, {1}] &, gb];
  If[MemberQ[supports, {}], Return[-1]];
  s = SelectFirst[Reverse @ Subsets[Range[n]],
    Function[set, NoneTrue[supports, SubsetQ[set, #] &]], {}];
  Length[s]
];
MonomialList0[p_, vars_] := CoefficientRules[p, vars, DegreeReverseLexicographic];

$surfaceMinorLimit = 400;
$surfaceTime = 10;

(* dim ker f^(m) = dim ker C (Theorem 3.1), and an antisymmetric matrix has
   rank r at a point if and only if some principal r x r Pfaffian does not
   vanish there.  Result: "Constant" (the rank on the surface is the generic
   one), "DropsOnSubset" (smaller on a subset of lower dimension),
   "DropsOnComponent" (smaller on a component of maximal dimension) or
   "DropsEverywhere". *)
surfaceRankStatus[data_Association] := surfaceRankStatus[data, kernelStructure[data]];
surfaceRankStatus[data_Association, ks_Association] := Module[
  {cons = data["Constraints"], vars = data["Variables"], cmat, r, n, pfs, model,
   eqs, pf, mv, all},
  If[cons === {}, Return["Constant"]];
  cmat = Together @ reducedMatrix[ks];
  n = Length[cmat]; r = MatrixRank[cmat];
  If[r == 0, Return["Constant"]];
  If[Binomial[n, r] > $surfaceMinorLimit, Return[Missing["NotComputed"]]];
  pfs = DeleteCases[Map[Numerator @ Together @ pfaffian[cmat[[#, #]]] &,
    Subsets[Range[n], {r}]], _?PossibleZeroQ];
  If[AnyTrue[pfs, FreeQ[#, Alternatives @@ vars] &], Return["Constant"]];
  model = algebraicModel[Join[cons, pfs], vars];
  If[MissingQ[model], Return[Missing["NonAlgebraic"]]];
  mv = model["Vars"];
  eqs = Join[Take[model["Exprs"], Length[cons]], model["Relations"]];
  pf = Drop[model["Exprs"], Length[cons]];
  all = TimeConstrained[Which[
      GroebnerBasis[Join[eqs, pf], mv, CoefficientDomain -> RationalFunctions] === {1},
        "Constant",
      AllTrue[pf, GroebnerBasis[Join[eqs, {1 - $inverse #}], Append[mv, $inverse],
          CoefficientDomain -> RationalFunctions] === {1} &],
        "DropsEverywhere",
      varietyDimension[Join[eqs, pf], mv] >= varietyDimension[eqs, mv],
        "DropsOnComponent",
      True, "DropsOnSubset"],
    $surfaceTime, Missing["TimedOut"]];
  (* over the reals the degeneracy locus can be empty although it has
     complex points *)
  If[And[MemberQ[{"DropsOnComponent", "DropsOnSubset"}, all],
      TimeConstrained[Quiet @ Resolve[Exists[Evaluate[mv],
        Evaluate[And @@ Thread[Join[eqs, pf] == 0]]], Reals], $surfaceTime, True] === False],
    "Constant", all]
];

surfaceDropQ[status_] := MemberQ[{"DropsOnComponent", "DropsEverywhere"}, status];

Options[BorderedKernelStructure] = {};
BorderedKernelStructure[sys_] := Module[{data = fjData[sys]},
  If[FailureQ[data], $Failed, kernelStructure[data]]];

(* Theorem C.8.  A combination Omega_eta of the listed ones is first class in
   the set (pi, Omega) after adding pi_y, with Gamma^T y + M eta = 0; it is
   first class by itself if and only if M eta = 0. *)
FirstClassCombinations[sys_] := Module[{data = fjData[sys], ks, etas, rhs, ys},
  If[FailureQ[data], Return[$Failed]];
  ks = kernelStructure[data];
  etas = ks["FirstClassCombinations"];
  rhs = Map[Together[ks["BracketMatrix"] . #] &, etas];
  ys = Map[If[data["KernelRows"] === {}, {},
      If[AllTrue[#, PossibleZeroQ], ConstantArray[0, Length[data["KernelRows"]]],
        Together @ LinearSolve[Transpose[ks["Gamma"]], -#]]] &, rhs];
  <|"Combinations" -> etas,
    "Constraints"  -> ks["FirstClassConstraints"],
    "Completions"  -> ys,
    "FirstClassAlone" -> Map[AllTrue[#, PossibleZeroQ] &, rhs],
    "Count"        -> ks["FirstClassCount"]|>
];

(*------------------------------------------------------------------*)
(*  Theorem C.5, Corollary S1.17, Propositions S1.18 and S1.21      *)
(*------------------------------------------------------------------*)

ReducedConstraintMatrix[sys_] := Module[
  {data = fjData[sys], ks, gam, M, d, k, cmat, t, detJ, gram, detFm, pfC, square},
  If[FailureQ[data], Return[$Failed]];
  ks = kernelStructure[data];
  gam = ks["Gamma"]; M = ks["BracketMatrix"];
  d = Length[data["KernelRows"]]; k = Length[data["Constraints"]];
  If[k == 0, Return[<|"Gamma" -> gam, "Matrix" -> Missing["NoConstraints"]|>]];
  cmat = reducedMatrix[ks];
  square = (d == k);
  detJ = Coefficient[Expand @ Together @
    Det[t IdentityMatrix[Length[data["Variables"]]] - data["PresymplecticMatrix"]], t, d];
  gram = If[d == 0, 1, Together @ Det[data["KernelRows"] . Transpose[data["KernelRows"]]]];
  detFm = Together @ Det[ks["BorderedMatrix"]];
  pfC = If[square, Together @ pfaffian[cmat], Missing["NotSquare"]];
  <|
    "Matrix"        -> cmat,
    "Gamma"         -> gam,
    "BracketMatrix" -> M,
    "Blocks"        -> <|"PrimaryPrimary" -> ConstantArray[0, {d, d}],
                         "PrimarySecondary" -> -gam, "SecondarySecondary" -> M|>,
    "Pfaffian"      -> pfC,
    "PfaffianIdentity" -> If[square,
        PossibleZeroQ @ Together[pfC - (-1)^(d (d + 1)/2) Det[gam]], Missing["NotSquare"]],
    "Determinant"   -> Together @ Det[cmat],
    "DeterminantIdentity" -> If[square,
        PossibleZeroQ @ Together[Det[cmat] - Det[gam]^2], Missing["NotSquare"]],
    "PfaffianFactor" -> detJ,
    "FrameGramDeterminant" -> gram,
    "BorderedDeterminant" -> detFm,
    "Factorization" -> If[square,
        PossibleZeroQ @ Together[detFm - detJ Det[gam]^2/gram], Missing["NotSquare"]],
    "SecondClassQ"  -> ! PossibleZeroQ[Together @ Det[cmat]],
    "SurfaceRank"   -> surfaceRankStatus[data, ks],
    "Note" -> "M is relative to the Euclidean second-class splitting; only its \
compression to the kernel of Gamma is intrinsic (Proposition C.7)."
  |>
];

(*------------------------------------------------------------------*)
(*  Theorems 4.1, A.3, D.1, D.2, D.5, S5.4 and Section S4           *)
(*------------------------------------------------------------------*)

Options[GaugeChainAnalysis] = {"CanonicalPairs" -> {}};

GaugeChainAnalysis[sys_, OptionsPattern[]] := Module[{data = fjData[sys]},
  If[FailureQ[data], Return[$Failed]];
  chainAnalysis[data, OptionValue["CanonicalPairs"]]
];

complementRows[base_List, cand_List] := Module[{acc = base, out = {}},
  Do[If[MatrixRank[Append[acc, c]] > If[acc === {}, 0, MatrixRank[acc]],
      AppendTo[acc, c]; AppendTo[out, c]], {c, cand}];
  out
];

chainAnalysis[data_Association, pairs_] := Module[
  {vars, n, f0, rows, d, gradV, phi, I1, strongC, strongVecs, G, candAll,
   cand, kmat, sol, u1s, u0s, mus, reps, nfs, methods, closeC, gens, obstr,
   ks, fcCount, verdict, xd, records, accIdeal, vel, loc, surface, locVars},
  vars = data["Variables"]; n = Length[vars];
  f0 = data["PresymplecticMatrix"]; rows = data["KernelRows"]; d = Length[rows];
  gradV = data["Gradient"];
  ks = kernelStructure[data]; fcCount = ks["FirstClassCount"];
  If[d == 0,
    Return[<|"GaugeVerdict" -> "NoGauge",
      "Reason" -> "The presymplectic matrix is regular: no null direction.",
      "StrongDirections" -> {}, "Generators" -> {}, "Obstructions" -> {},
      "FirstClassCount" -> 0, "SurfaceRank" -> "Constant"|>]];
  surface = surfaceRankStatus[data, ks];
  loc = frameLocalizer[rows, vars];
  (* first-generation contractions Phi_a = N_a . grad V (Eq. (2.6)) *)
  phi = Together[rows . gradV];
  I1 = DeleteCases[phi, _?PossibleZeroQ];
  accIdeal = DeleteDuplicates @ Join[I1, data["Constraints"]];
  (* Theorem A.3: strong gauge directions, constant combinations *)
  strongC = constantNullSpace[{phi}, vars]["Basis"];
  strongVecs = If[strongC === {}, {}, Together[strongC . rows]];
  (* Theorem D.2(a): solvability of the first chain equation *)
  G = Together[rows . Transpose[Map[Function[ph, Map[D[ph, #] &, vars]], phi]]];
  candAll = constantNullSpace[G, vars]["Basis"];
  cand = complementRows[strongC, candAll];
  kmat = ArrayFlatten[{{f0, Transpose[rows]}, {rows, ConstantArray[0, {d, d}]}}];
  u1s = {}; u0s = {}; mus = {}; reps = {};
  Do[
    With[{u1 = Together[c . rows], ph1 = Together[c . phi]},
      sol = Together @ LinearSolve[kmat, Join[Map[D[ph1, #] &, vars], ConstantArray[0, d]]];
      AppendTo[u1s, u1];
      AppendTo[u0s, Take[sol, n]];
      AppendTo[mus, Drop[sol, n]];
      AppendTo[reps, Together[Take[sol, n] . gradV]]],
    {c, cand}];
  locVars = If[FreeQ[loc, Alternatives @@ vars], vars, Append[vars, $inverse]];
  With[{w = Map[weakNormalForm[#, I1, vars, loc] &, reps]},
    nfs = Map[#["Remainder"] &, w]; methods = Map[#["Method"] &, w]];
  If[MemberQ[methods, "NonAlgebraic"], Message[GaugeChainAnalysis::nonalg, "u0 . grad V"]];
  (* Theorem 4.1: the class [u0 . grad V] in R/I is linear in the candidate,
     so the closing chains form the constant null space of the classes *)
  closeC = If[cand === {}, {}, constantNullSpace[{nfs}, locVars]["Basis"]];
  xd = Array[vel, n];   (* local velocity symbols: no symbol is created in the user context *)
  records = Map[Function[e, Module[{u1, u0, rep, ph1, h, u0c, cert, charge, err},
      u1 = Together[e . u1s]; u0 = Together[e . u0s]; rep = Together[e . reps];
      ph1 = Together[u1 . gradV];
      h = If[PossibleZeroQ[rep], ConstantArray[0, Length[I1]],
        idealCofactors[rep, I1, vars]];
      u0c = If[MissingQ[h], u0,
        Together[u0 - h . Map[rows[[First @ FirstPosition[phi, #]]] &, I1]]];
      (* Theorem D.1 with l = 1: A_{u0} - d/dt A_{u1} must vanish identically *)
      cert = PossibleZeroQ @ Simplify[xd . (f0 . u0c) + u0c . gradV -
        xd . Map[D[ph1, #] &, vars]];
      charge = If[pairs === {}, Missing["NoCanonicalStructure"],
        CanonicalCharge[u0c, vars, pairs]];
      <|"ChainLink" -> u1, "ChainElement" -> u0c,
        "UncorrectedChainElement" -> u0, "DecisiveClass" -> 0,
        "Correction" -> If[MissingQ[h], h, "u0 -> u0 - Sum h_a N_a"],
        "GaugeVariation" -> AssociationThread[vars,
          u0c \[FormalRho][\[FormalT]] + u1 Derivative[1][\[FormalRho]][\[FormalT]]],
        "TangentToSurface" -> If[data["Constraints"] === {}, True,
          AllTrue[Together[Transpose[ks["ConstraintGradients"]] . u0c], PossibleZeroQ]],
        "SymmetryCertificate" -> cert,
        "Charge" -> charge|>]], closeC];
  obstr = Select[MapThread[<|"ChainLink" -> #1, "ChainElement" -> #2,
      "Representative" -> #3, "ObstructionClass" -> Together[#4 /. $inverse -> 1/loc],
      "ClassModuloAccumulatedIdeal" -> weakNormalForm[#3, accIdeal, vars]["Remainder"],
      "Method" -> #5|> &, {u1s, u0s, reps, nfs, methods}],
    ! PossibleZeroQ[#["ObstructionClass"]] &];
  verdict = Which[
    Or[strongVecs =!= {}, records =!= {}], "Gauge",
    fcCount == 0, If[surfaceDropQ[surface], "Undecided", "NoGauge"],
    cand =!= {}, "NoTwoStepChain",
    True, "Undecided"];
  <|
    "GaugeVerdict"     -> verdict,
    "StrongDirections" -> strongVecs,
    "Generators"       -> records,
    "GeneratorCount"   -> Length[strongVecs] + Length[records],
    "Obstructions"     -> obstr,
    "ChainCandidates"  -> u1s,
    "FirstGenerationConstraints" -> I1,
    "FirstClassCount"  -> fcCount,
    "SurfaceRank"      -> surface,
    "LocalizedAt"      -> loc,
    "KernelDimension"  -> ks["KernelDimension"],
    "DimensionFormula" -> ks["DimensionFormula"],
    "Scope" -> "Two-step chains with constant coefficients (Theorems 4.1 and D.2). \
For mechanical systems with one massless direction, Theorem 4.4 excludes chains of \
any length under its hypotheses (A1)-(A4); see MasslessMotionAnalysis."
  |>
];

(*------------------------------------------------------------------*)
(*  Section S4: canonical charges                                   *)
(*------------------------------------------------------------------*)

CanonicalCharge[u_List, vars_List, pairs_List] := Module[
  {n = Length[vars], alpha, iq, ip, closed, t, G, method},
  alpha = ConstantArray[0, n];
  Do[
    iq = FirstPosition[vars, pr[[1]], Missing[], {1}, Heads -> False];
    ip = FirstPosition[vars, pr[[2]], Missing[], {1}, Heads -> False];
    If[And[! MissingQ[iq], ! MissingQ[ip]],
      alpha[[ip[[1]]]] += u[[iq[[1]]]];
      alpha[[iq[[1]]]] -= u[[ip[[1]]]]],
    {pr, pairs}];
  closed = AllTrue[Flatten @ Table[
    Simplify[D[alpha[[j]], vars[[i]]] - D[alpha[[i]], vars[[j]]]], {i, n}, {j, i + 1, n}],
    PossibleZeroQ];
  Which[
    ! closed, G = Missing["NotClosed"]; method = "None",
    FreeQ[alpha, Alternatives @@ vars], G = Expand[alpha . vars]; method = "ConstantDirection",
    True, G = Simplify @ Integrate[(alpha /. Thread[vars -> t vars]) . vars, {t, 0, 1},
      Assumptions -> 0 < t < 1]; method = "PoincareHomotopy"];
  <|"Charge" -> G, "OneForm" -> alpha, "Closed" -> closed,
    "DeclaredPairs" -> pairs, "Method" -> method|>
];

(*------------------------------------------------------------------*)
(*  Theorem S3.7 and Proposition S3.9                               *)
(*------------------------------------------------------------------*)

Options[NullModeClassification] = {"TimeConstraint" -> 10};

realSurfaceStatus[cons_List, vars_List, tc_] := Module[{model, eqs},
  If[cons === {}, Return[True]];
  model = algebraicModel[cons, vars];
  If[MissingQ[model], Return[Missing["NonAlgebraic"]]];
  eqs = And @@ Thread[Join[model["Exprs"], model["Relations"]] == 0];
  TimeConstrained[Quiet @ Resolve[Exists[Evaluate[model["Vars"]], eqs], Reals], tc,
    Missing["TimedOut"]]
];

complexInconsistentQ[cons_List, vars_List] := Module[{model},
  If[cons === {}, Return[False]];
  model = algebraicModel[cons, vars];
  If[MissingQ[model], Return[Missing["NonAlgebraic"]]];
  GroebnerBasis[Join[model["Exprs"], model["Relations"]], model["Vars"]] === {1}
];

NullModeClassification[sys_, OptionsPattern[]] := Module[
  {data = fjData[sys], ks, vars, n, cons, modes, real, cplx, verdict},
  If[FailureQ[data], Return[$Failed]];
  ks = kernelStructure[data]; vars = data["Variables"]; n = Length[vars];
  cons = data["Constraints"];
  modes = Map[Function[v, Module[{phiV = Together[Take[v, n] . data["Gradient"]], nf},
      nf = weakNormalForm[phiV, cons, vars];
      <|"Mode" -> v, "Contraction" -> phiV,
        "Class" -> Which[PossibleZeroQ[phiV], "Strong",
          PossibleZeroQ[nf["Remainder"]], "Weak", True, "NotTerminated"],
        "Method" -> nf["Method"]|>]], ks["KernelBasis"]];
  cplx = complexInconsistentQ[cons, vars];
  real = realSurfaceStatus[cons, vars, OptionValue["TimeConstraint"]];
  verdict = Which[
    TrueQ[cplx] || real === False, "Inconsistent",
    AllTrue[modes, MemberQ[{"Strong", "Weak"}, #["Class"]] &], "Terminated",
    True, "NotTerminated"];
  <|"Modes" -> modes, "Verdict" -> verdict,
    "ComplexInconsistent" -> cplx, "RealSurfaceNonempty" -> real,
    "Counts" -> Counts[Map[#["Class"] &, modes]]|>
];

(*------------------------------------------------------------------*)
(*  Theorem S3.1 and Remark S3.3: parameter strata                  *)
(*------------------------------------------------------------------*)

ParameterStrata[sys_, params_List] := Module[
  {data = fjData[sys], vars, ks, ga, recs = {}, add, mech},
  If[FailureQ[data], Return[$Failed]];
  vars = data["Variables"];
  add[expr_, kind_] := Do[
    If[! FreeQ[g, Alternatives @@ params],
      AppendTo[recs, <|"Factor" -> g, "Kinds" -> {kind}|>]],
    {g, parameterFactors[expr, vars]}];
  If[And[AssociationQ[sys], KeyExistsQ[sys, "HessianRankJumpFactors"]],
    Do[add[g, "VelocityHessianRankJump"], {g, sys["HessianRankJumpFactors"]}]];
  Do[add[g, "FramePole"], {g, data["PoleFactors"]}];
  add[rankDropFactor[data["PresymplecticMatrix"], vars], "PresymplecticRankJump"];
  ks = kernelStructure[data];
  If[data["Constraints"] =!= {},
    add[rankDropFactor[ks["Gamma"], vars], "GammaDegeneracy"];
    Do[add[Denominator[Together[x]], "BracketPole"], {x, Flatten[{ks["BracketMatrix"]}]}];
    If[ks["KernelOfGamma"] =!= {},
      add[rankDropFactor[Together[ks["KernelOfGamma"] . ks["BracketMatrix"] .
        Transpose[ks["KernelOfGamma"]]], vars], "ConstraintStructureChange"]]];
  ga = chainAnalysis[data, {}];
  Do[add[o["ObstructionClass"], "GaugeCharacterTransition"], {o, ga["Obstructions"]}];
  mergeFactorRecords[recs]
];

Options[StratifiedGaugeAnalysis] = {"CanonicalPairs" -> Automatic};

StratifiedGaugeAnalysis[sys_Association, params_List, OptionsPattern[]] := Module[
  {strata, branches, run, pairs},
  If[! fjSystemQ[sys], Message[StratifiedGaugeAnalysis::nosys]; Return[$Failed]];
  pairs = Replace[OptionValue["CanonicalPairs"],
    Automatic :> Lookup[sys, "CanonicalPairs", {}]];
  strata = ParameterStrata[sys, params];
  run[s_Association, label_, factor_] := Module[{obj, st, ga},
    obj = Quiet @ BorderedFJMatrix[s, "GaugeAnalysis" -> False];
    If[! MatchQ[obj, BorderedFJMatrix[_Association]],
      Return[<|"Stratum" -> label, "Factor" -> factor, "MatrixStatus" -> "NotHalted",
        "GaugeVerdict" -> Missing["NotHalted"]|>]];
    st = obj[[1]]["MatrixStatus"];
    ga = Which[st === "Inconsistent", <|"GaugeVerdict" -> "Inconsistent"|>,
      True, chainAnalysis[fjData[obj], pairs]];
    <|"Stratum" -> label, "Factor" -> factor, "MatrixStatus" -> st,
      "Constraints" -> obj[[1]]["Constraints"],
      "GaugeVerdict" -> ga["GaugeVerdict"],
      "Generators" -> Lookup[ga, "Generators", {}],
      "StrongDirections" -> Lookup[ga, "StrongDirections", {}],
      "FirstClassCount" -> Lookup[ga, "FirstClassCount", Missing[]]|>];
  branches = {run[sys, "Generic", None]};
  Do[
    Do[
      Module[{s},
        s = If[And[KeyExistsQ[sys, "Lagrangian"], KeyExistsQ[sys, "Coordinates"]],
          Quiet @ FaddeevJackiwLagrangian[sys["Lagrangian"] /. rule, sys["Coordinates"],
            "Momenta" -> sys["Momenta"]],
          MapAt[ReplaceAll[rule], sys, {{Key["kinetic-energy"]}, {Key["symplectic-potential"]}}]];
        AppendTo[branches,
          If[Or[! AssociationQ[s], ! FreeQ[Values[KeyTake[s,
              {"kinetic-energy", "symplectic-potential"}]], ComplexInfinity | Indeterminate]],
            <|"Stratum" -> rule, "Factor" -> rec["Factor"], "Kinds" -> rec["Kinds"],
              "MatrixStatus" -> "Excluded",
              "GaugeVerdict" -> Missing["SingularSubstitution"]|>,
            Append[run[s, rule, rec["Factor"]], "Kinds" -> rec["Kinds"]]]]],
      {rule, Quiet @ Solve[rec["Factor"] == 0, params]}],
    {rec, strata}];
  <|"Strata" -> strata, "Branches" -> branches|>
];

(*------------------------------------------------------------------*)
(*  Lemma E.1 and Proposition E.2: from mechanics to first order    *)
(*------------------------------------------------------------------*)

Options[FaddeevJackiwLagrangian] = {"Momenta" -> Automatic,
  "MultiplierSymbol" -> \[FormalU]};

FaddeevJackiwLagrangian[lag_, qs : {__Symbol}, OptionsPattern[]] := Module[
  {n = Length[qs], vels, wv, ww, lagS, zero, kmat, l, V0, mom, raw, W, c, us,
   bad, Kp, pml, prim, HC, Vext, jump, poles},
  vels = Map[Derivative[1], qs];
  wv = Array[ww, n];
  lagS = lag /. Thread[vels -> wv];
  If[! FreeQ[lagS, Derivative[1][_]], Message[FaddeevJackiwLagrangian::quad]; Return[$Failed]];
  zero = Thread[wv -> 0];
  kmat = Together @ D[lagS, {wv, 2}];
  If[! FreeQ[kmat, ww], Message[FaddeevJackiwLagrangian::quad]; Return[$Failed]];
  l = Together[D[lagS, {wv}] /. zero];
  V0 = Together[-(lagS /. zero)];
  If[! PossibleZeroQ @ Simplify[lagS - (wv . kmat . wv/2 + l . wv - V0)],
    Message[FaddeevJackiwLagrangian::quad]; Return[$Failed]];
  mom = Replace[OptionValue["Momenta"],
    Automatic :> Map[Symbol[StringJoin["p", SymbolName[#]]] &, qs]];
  raw = NullSpace[kmat];
  W = clearDenominators /@ raw;
  c = Length[W];
  us = Table[OptionValue["MultiplierSymbol"][a], {a, c}];
  bad = Join[Intersection[mom, qs], Select[mom, ValueQ]];
  If[Or[Length[mom] =!= n, ! DuplicateFreeQ[mom], bad =!= {}],
    Message[FaddeevJackiwLagrangian::sym, bad]; Return[$Failed]];
  Kp = pseudoInverseByBordering[kmat, W];
  pml = mom - l;
  If[c == 0, Message[FaddeevJackiwLagrangian::reg]];
  prim = If[c == 0, {}, Together[W . pml]];
  HC = Simplify[pml . Kp . pml/2 + V0];
  Vext = If[c == 0, HC, HC + us . prim];
  (* rank-jump locus of K (Lemma E.1 presupposes rank K = n - c): the
     common factors of its maximal nonvanishing minors and the poles of
     K^+.  Poles of the rational kernel frame are a property of the frame,
     not of K (Theorem S3.1), and are reported separately. *)
  jump = DeleteDuplicates @ Join[
    parameterFactors[rankDropFactor[kmat, qs], Join[qs, mom]],
    Flatten @ Map[parameterFactors[Denominator[Together[#]], Join[qs, mom]] &,
      Flatten[{Kp}]]];
  poles = DeleteDuplicates @ Flatten @ Map[
    parameterFactors[Denominator[Together[#]], Join[qs, mom]] &, Flatten[{raw}]];
  <|
    "kinetic-energy"       -> mom . vels,
    "symplectic-potential" -> Vext,
    "vars"                 -> Join[qs, mom, us],
    "Lagrangian"           -> lag,
    "Coordinates"          -> qs,
    "Momenta"              -> mom,
    "Multipliers"          -> us,
    "VelocityHessian"      -> kmat,
    "HessianRank"          -> n - c,
    "HessianKernel"        -> W,
    "HessianPseudoInverse" -> Kp,
    "PrimaryConstraints"   -> prim,
    "CanonicalHamiltonian" -> HC,
    "CanonicalPairs"       -> Thread[qs -> mom],
    "HessianRankJumpFactors" -> mergeFactorRecords[Map[<|"Factor" -> #, "Kinds" -> {}|> &,
        jump]][[All, "Factor"]],
    "HessianFramePoleFactors" -> poles
  |>
];

(*------------------------------------------------------------------*)
(*  Theorems 4.3 and 4.4: massless motions, two or four constraints *)
(*------------------------------------------------------------------*)

(* Algebraic form of a list of conditions: Cos[v] and Sin[v] become new
   variables with the Pythagorean relation.  Result: the conditions, the
   variables to quantify and the relations. *)
algebraicConditions[conds_List, vars_List] := Module[{cs, args, rules, rel},
  cs = conds;
  args = DeleteDuplicates @ Cases[cs, (Sin | Cos)[a_] :> a, Infinity];
  If[! SubsetQ[vars, args],
    cs = TrigExpand[cs];
    args = DeleteDuplicates @ Cases[cs, (Sin | Cos)[a_] :> a, Infinity];
    If[! SubsetQ[vars, args], Return[Missing["NonAlgebraic"]]]];
  rules = Flatten @ Table[{Cos[args[[i]]] -> \[FormalC][i], Sin[args[[i]]] -> \[FormalS][i]},
    {i, Length[args]}];
  rel = Table[\[FormalC][i]^2 + \[FormalS][i]^2 == 1, {i, Length[args]}];
  <|"Conditions" -> (cs /. rules),
    "Variables" -> Join[vars, Table[\[FormalC][i], {i, Length[args]}],
      Table[\[FormalS][i], {i, Length[args]}]],
    "Relations" -> And @@ rel|>
];

parameterPart[assum_, vars_List] := And @@ Select[
  If[Head[assum] === And, List @@ assum, {assum}], FreeQ[#, Alternatives @@ vars] &];

(* Condition on the parameters for the existence of a real point with cond
   in the region assum: True, False, a condition, or Missing. *)
existsOnRegion[cond_, vars_List, assum_, tc_] := Module[{m, r, par},
  m = algebraicConditions[{cond, assum}, vars];
  If[MissingQ[m], Return[m]];
  r = TimeConstrained[Quiet @ Resolve[Exists[Evaluate[m["Variables"]],
      Evaluate[m["Relations"] && m["Conditions"][[2]] && m["Conditions"][[1]]]], Reals],
    tc, $Failed];
  If[Or[r === $Failed, ! FreeQ[r, Exists | ForAll | Resolve]],
    Return[Missing["Undecided"]]];
  par = parameterPart[assum, vars];
  r = TimeConstrained[Quiet @ Simplify[r, par], tc, r];
  If[BooleanQ[r], r, TimeConstrained[Quiet @ FullSimplify[r, par], tc, r]]
];

(* Condition on the parameters for hyp => cond at every point of the region. *)
holdsOnRegion[cond_, hyp_, vars_List, assum_, tc_] := Module[{r, par},
  If[TimeConstrained[Quiet @ Simplify[cond, hyp && assum], tc] === True, Return[True]];
  r = existsOnRegion[hyp && ! cond, vars, assum, tc];
  If[Or[BooleanQ[r], MissingQ[r]], Return[If[BooleanQ[r], ! r, r]]];
  par = parameterPart[assum, vars];
  TimeConstrained[Quiet @ FullSimplify[! r, par], tc, ! r]
];

poissonBracket[f_, g_, qs_List, ps_List] := Sum[
  D[f, qs[[i]]] D[g, ps[[i]]] - D[f, ps[[i]]] D[g, qs[[i]]], {i, Length[qs]}];

Options[MasslessMotionAnalysis] = {Assumptions :> $Assumptions,
  "Momenta" -> Automatic, "TimeConstraint" -> 10};

MasslessMotionAnalysis[sys_Association, opts : OptionsPattern[]] /;
    AllTrue[{"Lagrangian", "Coordinates", "Momenta"}, KeyExistsQ[sys, #] &] :=
  MasslessMotionAnalysis[sys["Lagrangian"], sys["Coordinates"],
    "Momenta" -> sys["Momenta"], opts];

MasslessMotionAnalysis[lag_, qs : {__Symbol}, OptionsPattern[]] := Module[
  {s, n = Length[qs], hess, Kp, ps, V, W, c, w, lieK, phi, stiff, assum, tc, minors,
   a1, a2, nonempty, regular, a3, two, four, a4, case, verdict, cond, cons, chi,
   psi, gam, surface, base, zero, HC, det, dof, char, x, simp},
  s = Quiet[FaddeevJackiwLagrangian[lag, qs, "Momenta" -> OptionValue["Momenta"]],
    FaddeevJackiwLagrangian::reg];
  If[FailureQ[s], Return[$Failed]];
  hess = s["VelocityHessian"]; Kp = s["HessianPseudoInverse"]; ps = s["Momenta"];
  W = s["HessianKernel"]; c = Length[W];
  If[c == 0, Message[MasslessMotionAnalysis::regular]; Return[$Failed]];
  zero = Thread[Map[Derivative[1], qs] -> 0];
  If[! AllTrue[Simplify[D[lag, {Map[Derivative[1], qs]}] /. zero], PossibleZeroQ],
    Message[MasslessMotionAnalysis::linear]; Return[$Failed]];
  V = -(lag /. zero);
  assum = OptionValue[Assumptions]; If[ListQ[assum], assum = And @@ assum];
  tc = OptionValue["TimeConstraint"];
  simp = Function[e, Simplify[e, parameterPart[assum, qs]]];
  If[c > 1, Return[<|"MasslessMotions" -> W, "Case" -> Missing["SeveralMasslessMotions"],
    "GaugeVerdict" -> "Undecided", "Hypotheses" -> <|"A1" -> False|>|>]];
  w = simp[First[W]];
  (* Lie derivatives of K and V along w (Sec. 2.1) *)
  lieK = Simplify @ Table[Sum[w[[k]] D[hess[[i, j]], qs[[k]]] + hess[[k, j]] D[w[[k]], qs[[i]]] +
      hess[[i, k]] D[w[[k]], qs[[j]]], {k, n}], {i, n}, {j, n}];
  a2 = AllTrue[Flatten[lieK], PossibleZeroQ];
  phi = simp[w . D[V, {qs}]];
  stiff = simp[w . D[phi, {qs}]];
  (* (A1): a real symmetric K is positive semidefinite of rank n - 1 if and
     only if det K = 0 and the elementary symmetric functions e_1, ..., e_(n-1)
     of its eigenvalues are positive. *)
  char = CoefficientList[Expand @ Det[x IdentityMatrix[n] + hess], x];
  minors = Simplify @ Table[char[[n - k + 1]], {k, 1, n - 1}];
  a1 = If[n < 2, False,
    holdsOnRegion[And @@ Thread[Append[minors, Simplify[w . w]] > 0], True, qs, assum, tc]];
  base = <|"MasslessMotion" -> w, "Force" -> phi, "NullStiffness" -> stiff|>;
  HC = s["CanonicalHamiltonian"];
  Which[
    (* Theorem 4.3: K w = 0, L_w K = 0 and L_w V = 0 make delta q = rho w exact *)
    And[a2, PossibleZeroQ[phi]],
      Return[Join[base, <|"Case" -> "Gauge", "GaugeVerdict" -> "Gauge", "Conditions" -> True,
        "GaugeVariation" -> AssociationThread[qs, w \[FormalRho][\[FormalT]]],
        "Constraints" -> s["PrimaryConstraints"], "BracketDeterminant" -> 0,
        "DegreesOfFreedom" -> If[a1 === False, Missing["NotCovered"], n - 1],
        "Hypotheses" -> <|"A1" -> a1, "A2" -> True|>|>]],
    ! a2,
      Return[Join[base, <|"Case" -> Missing["NotCovered"], "GaugeVerdict" -> "Undecided",
        "Hypotheses" -> <|"A1" -> a1, "A2" -> False|>|>]]];
  nonempty = existsOnRegion[phi == 0, qs, assum, tc];
  (* with L_w K = 0 the equations of motion contain phi = 0 (Eq. (2.2)) *)
  If[nonempty === False,
    Return[Join[base, <|"Case" -> Missing["NoSolutions"], "GaugeVerdict" -> "Inconsistent",
      "Hypotheses" -> <|"A1" -> a1, "A2" -> True, "A3" -> False|>|>]]];
  regular = holdsOnRegion[Or @@ Thread[Simplify[D[phi, {qs}]] != 0], phi == 0, qs, assum, tc];
  a3 = Which[regular === False, False, MissingQ[nonempty], nonempty, MissingQ[regular], regular,
    True, Simplify[nonempty && regular]];
  four = holdsOnRegion[stiff == 0, phi == 0, qs, assum, tc];
  two = If[four === True, False, holdsOnRegion[stiff != 0, phi == 0, qs, assum, tc]];
  case = Which[
    four === True, "FourConstraints",
    two === True, "TwoConstraints",
    two =!= False && ! MissingQ[two], "TwoConstraints",
    two === False && four =!= False && ! MissingQ[four], "FourConstraints",
    True, Missing["NotCovered"]];
  a4 = Which[case === "FourConstraints", four, case === "TwoConstraints", two,
    MissingQ[two] || MissingQ[four], Missing["Undecided"], True, False];
  If[AnyTrue[{a1, a3, a4}, # === False || MissingQ[#] &],
    Return[Join[base, <|"Case" -> If[MemberQ[{a1, a3, a4}, False], Missing["NotCovered"],
        Missing["Undecided"]],
      "GaugeVerdict" -> "Undecided",
      "Hypotheses" -> <|"A1" -> a1, "A2" -> True, "A3" -> a3, "A4" -> a4|>|>]]];
  cond = TimeConstrained[FullSimplify[a1 && a3 && a4, parameterPart[assum, qs]], tc, a1 && a3 && a4];
  If[case === "TwoConstraints",
    cons = Append[s["PrimaryConstraints"], phi]; det = simp[stiff^2]; dof = n - 1;
    surface = <||>,
    (* Eqs. (4.13) and (4.14) in the original coordinates: on phi = 0 the gradient of
       phi annihilates w, so gamma does not depend on the inverse chosen *)
    chi = simp[poissonBracket[phi, HC, qs, ps]];
    psi = simp[poissonBracket[chi, HC, qs, ps]];
    gam = simp[D[phi, {qs}] . Kp . D[phi, {qs}]];
    cons = Join[s["PrimaryConstraints"], {phi, chi, psi}]; det = gam^4;
    surface = existsOnRegion[And @@ Thread[cons == 0], Join[qs, ps], assum, tc];
    dof = If[surface === False, Missing["EmptyConstraintSurface"], n - 2];
    surface = <|"FinalSurfaceNonempty" -> surface|>];
  Join[base, <|"Case" -> case, "GaugeVerdict" -> "NoGauge", "Conditions" -> cond,
    "Constraints" -> cons, "BracketDeterminant" -> det, "DegreesOfFreedom" -> dof|>, surface,
    <|"CaseConditions" -> <|
        "Gauge" -> holdsOnRegion[phi == 0, True, qs, assum, tc],
        "TwoConstraints" -> If[MissingQ[two], two, simp[a3 && two]],
        "FourConstraints" -> If[MissingQ[four], four, simp[a3 && four]]|>,
      "Hypotheses" -> <|"A1" -> a1, "A2" -> True, "A3" -> a3, "A4" -> a4|>|>]
];

MasslessMotionAnalysis[___] := (Message[MasslessMotionAnalysis::input]; $Failed);

(*------------------------------------------------------------------*)
(*  Comparison predicates                                           *)
(*------------------------------------------------------------------*)

WeaklyEqualQ[a_, b_, cons_List, vars_List] :=
  PossibleZeroQ @ weakNormalForm[a - b, cons, vars]["Remainder"];

ConstraintIdealEqualQ[c1_List, c2_List, vars_List] := And[
  AllTrue[c1, PossibleZeroQ[weakNormalForm[#, c2, vars]["Remainder"]] &],
  AllTrue[c2, PossibleZeroQ[weakNormalForm[#, c1, vars]["Remainder"]] &]];

End[];

Protect @@ Names["EChanLopez`BorderedFJReduction`*"];

(* C11: ReadProtected and Protected only.  Locked would forbid the
   Unprotect at the head of this file, breaking every reload. *)
SetAttributes[BorderedFJMatrix,     {ReadProtected, Protected}];
SetAttributes[FaddeevJackiwMatrix,  {ReadProtected, Protected}];
SetAttributes[ToSubscript,          {ReadProtected, Protected}];
SetAttributes[FJSymplecticFrame,    {ReadProtected, Protected}];
SetAttributes[{FaddeevJackiwLagrangian, BorderedKernelStructure,
  ReducedConstraintMatrix, FirstClassCombinations, GaugeChainAnalysis,
  NullModeClassification, ParameterStrata, StratifiedGaugeAnalysis,
  CanonicalCharge, MasslessMotionAnalysis, WeaklyEqualQ,
  ConstraintIdealEqualQ}, {ReadProtected, Protected}];

EndPackage[];
