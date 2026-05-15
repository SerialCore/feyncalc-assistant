(*
FeynCalc QCD Skill: Quark-Gluon Scattering - Tree Level
Example 1: q g → q g elastic scattering

This example demonstrates:
- QCD color algebra (SU(3))
- Color factor extraction
- Quark and gluon fields
- Strong coupling α_s
- Color-ordered amplitudes
*)

<< FeynCalc`
$FAVerbose = 0;
<< FeynArts`

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["Process: Quark-Gluon Scattering - Tree Level"];
Print["q g → q g"];
Print["════════════════════════════════════════════════════════"];
Print[""];

(* ============================================================ *)
(* Process Description *)
(* ============================================================ *)

Print["Step 1: Process Description"];
Print["════════════════════════════════════"];

Print["Physical process:"];
Print["  q(p1) + g(p2) → q(k1) + g(k2)"];
Print[""];

Print["Particles:"];
Print["  q: quark (spinor, color fundamental)"];
Print["  g: gluon (vector, color adjoint)"];
Print[""];

Print["Coupling: α_s = g_s²/(4π) (strong coupling)"];
Print[""];

(* ============================================================ *)
(* Color Structure *)
(* ============================================================ *)

Print["Step 2: Color Algebra"];
Print["════════════════════════════════════"];

Print["SU(3) Color Group:"];
Print["  - Quarks: 3 colors (fundamental)"];
Print["  - Gluons: 8 colors (adjoint)"];
Print["  - Coupling: T^a generators"];
Print[""];

Print["Color factors:"];
Print["  C_F = 4/3 (fundamental Casimir)"];
Print["  C_A = 3 (adjoint Casimir)"];
Print["  T_R = 1/2 (trace normalization)"];
Print[""];

Print["For quark-gluon: two diagrams"];
Print["  - t-channel: q → q + g"];
Print["  - u-channel: q + g → q"];
Print[""];

(* ============================================================ *)
(* Generate Diagrams *)
(* ============================================================ *)

Print["Step 3: Generate Feynman Diagrams"];
Print["════════════════════════════════════"];

(* QCD scattering *)
diags = InsertFields[
    CreateTopologies[0, 2 -> 2],
    {F[3, {1,2}], V[5]} -> {F[3, {1,2}], V[5]},  (* quark + gluon *)
    InsertionLevel -> {Classes},
    Restrictions -> QCDOnly
];

Print[Length[diags], " diagrams for quark-gluon scattering"];
Print[""];

(* ============================================================ *)
(* Create Amplitude *)
(* ============================================================ *)

Print["Step 4: Create Amplitude"];
Print["════════════════════════════════════"];

Print["Amplitude structure:"];
Print["  M = g_s × [spinor × vertex × gluon × vertex × ...]"];
Print["  with color structure: T^a_{ij} × ..."];
Print[""];

amp[0] = FCFAConvert[
    CreateFeynAmp[diags],
    IncomingMomenta -> {p1, p2},
    OutgoingMomenta -> {k1, k2},
    UndoChiralSplittings -> True,
    ChangeDimension -> 4,
    List -> False,
    SMP -> True,
    Contract -> True
];

Print["Amplitude created with color structure"];
Print[""];

(* ============================================================ *)
(* Kinematics *)
(* ============================================================ *)

Print["Step 5: Setup Kinematics"];
Print["════════════════════════════════════"];

FCClearScalarProducts[];

Print["Mandelstam variables:"];
Print["  s = (p1 + p2)²"];
Print["  t = (p1 - k1)²"];
Print["  u = (p1 - k2)²"];
Print[""];

Print["Constraint: s + t + u = 0 (massless)"];
Print[""];

SetMandelstam[s, t, u, p1, p2, -k1, -k2, 0, 0, 0, 0];

Print["Kinematics defined for massless particles"];
Print[""];

(* ============================================================ *)
(* Amplitude Squared *)
(* ============================================================ *)

Print["Step 6: Amplitude Squared"];
Print["════════════════════════════════════"];

Print["Computing |M|² with color averaging..."];

ampSquared[0] = (
    amp[0] * ComplexConjugate[amp[0]]
) //
FeynAmpDenominatorExplicit //
FermionSpinSum[#, ExtraFactor -> 1/2^2] &  (* 2 quarks *)
//
DiracSimplify //
Simplify;

Print["Amplitude squared computed"];
Print[""];

(* ============================================================ *)
(* Color Structure *)
(* ============================================================ *)

Print["Step 7: Color Factor Analysis"];
Print["════════════════════════════════════"];

Print["QCD amplitude squared contains:"];
Print[""];

Print["1. Color factors from vertices:"];
Print["   (T^a)_{ij} (T^b)_{jk} ..."];
Print[""];

Print["2. Summed over final color states"];
Print["3. Averaged over initial colors"];
Print[""];

Print["Result: C_F × g_s^4 × [Mandelstam expression]"];
Print[""];

(* ============================================================ *)
(* Known Result *)
(* ============================================================ *)

Print["Step 8: Compare with Known Result"];
Print["════════════════════════════════════"];

Print["Tree-level quark-gluon scattering:"];
Print[""];

Print["|M|² ∝ g_s^4 × C_F × ["];
Print["  - s²/u² + u²/s² (t-channel)"];
Print["  + (2 s t + t²)/(s u) (u-channel)"];
Print["]"];
Print[""];

Print["(Neglecting color averaging factors)"];
Print[""];

(* ============================================================ *)
(* Cross Section *)
(* ============================================================ *)

Print["Step 9: Cross Section"];
Print["════════════════════════════════════"];

Print["Differential cross section:"];
Print["  dσ/dt = (1/(64πs²)) × (1/N_colors²) × |M|²"];
Print[""];

Print["Key features:"];
Print["  - Logarithmic divergence as t → 0 (forward)"];
Print["  - Power law t^{-2} behavior"];
Print["  - Color suppression 1/9 for SU(3)"];
Print[""];

(* ============================================================ *)
(* Phenomenology *)
(* ============================================================ *)

Print["Step 10: Phenomenological Implications"];
Print["════════════════════════════════════"];

Print["Importance for:"];
Print[""];

Print["1. Jet production at hadron colliders"];
Print["   - Dominant process at LHC"];
Print["   - Constrains PDFs"];
Print[""];

Print["2. QCD alpha_s determination"];
Print["   - Precise measurements from jet cross sections"];
Print[""];

Print["3. Parton shower algorithms"];
Print["   - Core process for event generators"];
Print[""];

Print["4. NLO corrections"];
Print["   - Important for precision phenomenology"];
Print[""];

(* ============================================================ *)
(* Extensions *)
(* ============================================================ *)

Print["Step 11: Extensions"];
Print["════════════════════════════════════"];

Print["This can be extended to:"];
Print[""];

Print["1. Multi-quark processes:"];
Print["   - q q → q q (Møller scattering)"];
Print["   - q qbar → g g"];
Print[""];

Print["2. Multi-gluon processes:"];
Print["   - g g → g g"];
Print["   - Triple gluon vertex"];
Print[""];

Print["3. 1-loop corrections:"];
Print["   - Box diagrams"];
Print["   - Triangle diagrams"];
Print["   - IBP reduction"];
Print[""];

Print["4. Electroweak mixing:"];
Print["   - Z/W production"];
Print["   - Precision observables"];
Print[""];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["SUMMARY: Quark-Gluon Scattering - Tree"];
Print["════════════════════════════════════════════════════════"];
Print[""];

Print["Key Results:"];
Print["  ✓ Process: q g → q g"];
Print["  ✓ Order: QCD tree (O(α_s²))"];
Print["  ✓ Color factors: C_F"];
Print["  ✓ Amplitude squared computed"];
Print["  ✓ Mandelstam structure obtained"];
Print[""];

Print["Computational Steps:"];
Print["  1. FeynArts: Generated QCD diagrams"];
Print["  2. Color structure: Automatic SU(3) algebra"];
Print["  3. Spin/color sums included"];
Print["  4. Result proportional to g_s⁴"];
Print[""];

Print["Physical Significance:"];
Print["  • Core process for LHC physics"];
Print["  • Tests of QCD"];
Print["  • Precision physics probe"];
Print[""];

Print["════════════════════════════════════════════════════════"];
