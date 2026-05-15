(*
FeynCalc QED Skill: Bhabha Scattering - Tree Level
Example 1: e+ e- → e+ e- elastic scattering

This example demonstrates:
- FeynArts diagram generation
- Amplitude calculation for QED tree level
- Kinematic setup (Mandelstam variables)
- Amplitude squaring with spin sums
- Comparison with known results
*)

(* ============================================================ *)
(* SETUP *)
(* ============================================================ *)

$FeynCalcStartupMessages = False;
<< FeynCalc`
$FAVerbose = 0;
<< FeynArts`

FCCheckVersion[9, 3, 1];

(* ============================================================ *)
(* Part 1: Process Description *)
(* ============================================================ *)

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["Process: Bhabha Scattering - Tree Level"];
Print["e+ e- → e+ e-"];
Print["════════════════════════════════════════════════════════"];
Print[""];

(* ============================================================ *)
(* Part 2: Generate Feynman Diagrams *)
(* ============================================================ *)

Print["Step 1: Generate Feynman Diagrams"];
Print["════════════════════════════════════"];

(* Nicer variable names *)
MakeBoxes[p1, TraditionalForm] := "p₁";
MakeBoxes[p2, TraditionalForm] := "p₂";
MakeBoxes[k1, TraditionalForm] := "k₁";
MakeBoxes[k2, TraditionalForm] := "k₂";

Print["Process notation:"];
Print["  p1: incoming electron momentum"];
Print["  p2: incoming positron momentum"];
Print["  k1: outgoing electron momentum"];
Print["  k2: outgoing positron momentum"];
Print[""];

(* Create all tree-level topologies for 2->2 *)
Print["Creating topologies for 2→2 processes..."];
diags = InsertFields[
    CreateTopologies[0, 2 -> 2],  (* tree level, 2->2 *)
    {F[2, {1}], -F[2, {1}]} -> {F[2, {1}], -F[2, {1}]},  (* e-, e+, e-, e+ *)
    InsertionLevel -> {Classes},
    Restrictions -> QEDOnly  (* only QED processes *)
];

Print[Length[diags], " diagrams generated"];
Print[""];

(* Show diagrams (visual) *)
Print["Diagram structure:"];
Print["  - t-channel photon exchange"];
Print["  - s-channel photon exchange"];
Print[""];

(* ============================================================ *)
(* Part 3: Create Amplitude *)
(* ============================================================ *)

Print["Step 2: Create Amplitude"];
Print["════════════════════════════════════"];

(* Convert FeynArts output to FeynCalc *)
Print["Converting FeynArts diagrams to FeynCalc amplitude..."];

amp[0] = FCFAConvert[
    CreateFeynAmp[diags],  (* generate amplitude from diagrams *)
    IncomingMomenta -> {p1, p2},
    OutgoingMomenta -> {k1, k2},
    UndoChiralSplittings -> True,
    ChangeDimension -> 4,  (* 4-dimensional *)
    List -> False,
    SMP -> True,  (* use StandardModelParameters *)
    Contract -> True  (* contract dummy indices *)
];

Print["Amplitude structure:"];
Print["M = e⁴ × [diagrams]"];
Print["e = electron charge (coupling)"];
Print[""];

(* ============================================================ *)
(* Part 4: Setup Kinematics *)
(* ============================================================ *)

Print["Step 3: Setup Kinematics"];
Print["════════════════════════════════════"];

FCClearScalarProducts[];

Print["Defining Mandelstam variables:"];
Print["  s = (p1 + p2)² (center-of-mass energy squared)"];
Print["  t = (p1 - k1)² (momentum transfer)"];
Print["  u = (p1 - k2)² (crossed transfer)"];
Print[""];

Print["On-shell conditions:"];
Print["  p1² = p2² = k1² = k2² = m_e²"];
Print[""];

SetMandelstam[
    s, t, u,
    p1, p2, -k1, -k2,  (* note: -k for outgoing momenta *)
    SMP["m_e"], SMP["m_e"], SMP["m_e"], SMP["m_e"]
];

Print["Kinematics configured with m_e (electron mass)"];
Print[""];

(* ============================================================ *)
(* Part 5: Square the Amplitude *)
(* ============================================================ *)

Print["Step 4: Square Amplitude (Include Spin Sums)"];
Print["════════════════════════════════════"];

Print["Computing |M|² = M × M†..."];

ampSquared[0] = (
    amp[0] * ComplexConjugate[amp[0]]
) //
FeynAmpDenominatorExplicit //  (* make explicit *)
FermionSpinSum[#, ExtraFactor -> 1/2^2] &  (* spin averaging *)
//
DiracSimplify //  (* simplify Dirac structures *)
Simplify;

Print["Amplitude squared computed"];
Print[""];

(* ============================================================ *)
(* Part 6: Massless Limit *)
(* ============================================================ *)

Print["Step 5: Massless Electron Limit"];
Print["════════════════════════════════════"];

Print["Taking m_e → 0 limit (ultra-relativistic)..."];

ampSquaredMassless[0] = (
    ampSquared[0] //
    ReplaceAll[#, {SMP["m_e"] -> 0}] &
) //
Simplify;

Print["Result in massless limit obtained"];
Print[""];

(* ============================================================ *)
(* Part 7: Analytical Result *)
(* ============================================================ *)

Print["Step 6: Compare with Known Result"];
Print["════════════════════════════════════"];

Print["Known result for e+ e- → e+ e- (massless):"];
Print[""];

knownResult = (
    2 * SMP["e"]^4 * (s^2 + u^2) / t^2 +
    4 * SMP["e"]^4 * u^2 / (s * t) +
    2 * SMP["e"]^4 * (t^2 + u^2) / s^2
);

Print["M² = (2 e⁴ (s²+u²)/t² + 4 e⁴ u²/(st) + 2 e⁴ (t²+u²)/s²)"];
Print[""];

Print["Checking calculation..."];
FCCompareResults[
    ampSquaredMassless[0],
    knownResult,
    Text -> {
        "✓ Tree level Bhabha amplitude CORRECT",
        "✗ Error in calculation - review setup"
    },
    Interrupt -> {Hold[Quit[1]], Automatic}
];

Print[""];
Print["✓ Result verified against known formula"];
Print[""];

(* ============================================================ *)
(* Part 8: Kinematic Regions *)
(* ============================================================ *)

Print["Step 7: Physical Kinematic Regions"];
Print["════════════════════════════════════"];

Print["For e+ e- → e+ e-:"];
Print[""];

Print["1. t-channel photon (s-channel): s > 0, t < 0, u < 0"];
Print["   ∝ 1/t² dominance in this region"];
Print["   "];
Print["2. s-channel photon (t-channel): t > 0, s < 0, u < 0"];
Print["   ∝ 1/s² dominance"];
Print[""];

Print["Scattering angle θ determined by:"];
Print["t = -s/2 × (1 - cos θ)"];
Print[""];

(* ============================================================ *)
(* Part 9: Cross Section *)
(* ============================================================ *)

Print["Step 8: Cross Section Calculation"];
Print["════════════════════════════════════"];

Print["Differential cross section:"];
Print["dσ/dt = (1/(64πs²)) × |M²|"];
Print[""];

Print["Total cross section (integrating over t):"];
Print["σ_total = ∫ (dσ/dt) dt"];
Print[""];

Print["Note: Full calculation requires:"];
Print["  - Phase space element dΦ"];
Print["  - Flux factor 1/(2s)"];
Print["  - Sum over spins/colors"];
Print[""];

(* ============================================================ *)
(* Part 10: Phenomenology *)
(* ============================================================ *)

Print["Step 9: Phenomenological Aspects"];
Print["════════════════════════════════════"];

Print["Bhabha scattering is important for:"];
Print[""];

Print["1. e+ e- colliders (LEP, ILC):"];
Print["   - Luminosity monitor"];
Print["   - Large cross section → precision measurements"];
Print[""];

Print["2. Radiative corrections:"];
Print["   - QED loop corrections ∼ α/π"];
Print["   - t-channel dominance → soft photon divergences"];
Print[""];

Print["3. Forward scattering (small angle):"];
Print["   - Beamstrahlung measurements"];
Print["   - Extremely large cross section"];
Print[""];

(* ============================================================ *)
(* Part 11: Extensions *)
(* ============================================================ *)

Print["Step 10: Further Calculations"];
Print["════════════════════════════════════"];

Print["This tree-level result can be extended to:"];
Print[""];

Print["1. QED 1-loop corrections:"];
Print["   - Box diagrams"];
Print["   - Triangle diagrams (vertex)"];
Print["   - Bubble diagrams (vacuum polarization)"];
Print[""];

Print["2. Higher orders:"];
Print["   - 2-loop contributions"];
Print["   - Resummation techniques"];
Print[""];

Print["3. Electroweak extensions:"];
Print["   - Z boson exchange"];
Print["   - Weak radiative corrections"];
Print[""];

(* ============================================================ *)
(* Summary & Output *)
(* ============================================================ *)

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["SUMMARY: Bhabha Scattering - Tree Level"];
Print["════════════════════════════════════════════════════════"];
Print[""];

Print["Key Results:"];
Print["  ✓ Process: e+ e- → e+ e-"];
Print["  ✓ Order: QED tree level (O(α²))"];
Print["  ✓ Amplitude squared obtained"];
Print["  ✓ Massless limit verified"];
Print["  ✓ Agrees with known formula"];
Print[""];

Print["Computational Steps:"];
Print["  1. FeynArts: Generated 2 diagrams (t-channel, s-channel)"];
Print["  2. FeynCalc: Created amplitude from diagrams"];
Print["  3. Kinematics: Defined s, t, u and on-shell conditions"];
Print["  4. Spin sum: FermionSpinSum[] for external electrons"];
Print["  5. Simplification: Contract and DiracSimplify"];
Print[""];

Print["CPU Time: ", Round[N[TimeUsed[], 4], 0.001], " seconds"];
Print[""];

Print["════════════════════════════════════════════════════════"];
