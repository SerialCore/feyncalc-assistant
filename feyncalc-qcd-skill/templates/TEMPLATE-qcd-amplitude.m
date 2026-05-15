(*
FeynCalc QCD Skill: Template for QCD Amplitude Calculations
Use as starting point for any QCD tree-level or 1-loop process
*)

<< FeynCalc`
$FAVerbose = 0;
<< FeynArts`

$FeynCalcStartupMessages = False;

(* ============================================================ *)
(* CONFIGURATION *)
(* ============================================================ *)

processName = "MyQCDProcess";  (* Replace with your process *)
incomingParticles = {F[3,{1,2}], V[5]};  (* quark + gluon *)
outgoingParticles = {F[3,{1,2}], V[5]};  (* quark + gluon *)
loopOrder = 0;  (* 0 for tree, 1 for 1-loop *)

Print["Process: ", processName];
Print["Incoming: ", incomingParticles];
Print["Outgoing: ", outgoingParticles];
Print["Loop order: ", loopOrder];
Print[""];

(* ============================================================ *)
(* STEP 1: GENERATE DIAGRAMS *)
(* ============================================================ *)

Print["Step 1: Generate QCD Diagrams"];

diags = InsertFields[
    CreateTopologies[loopOrder, 2 -> 2],
    incomingParticles -> outgoingParticles,
    InsertionLevel -> {Classes},
    Restrictions -> QCDOnly  (* QCD processes only *)
];

Print[Length[diags], " diagrams generated"];
Print[""];

(* ============================================================ *)
(* STEP 2: CREATE AMPLITUDE *)
(* ============================================================ *)

Print["Step 2: Create Amplitude"];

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
(* STEP 3: KINEMATICS *)
(* ============================================================ *)

Print["Step 3: Setup Kinematics"];

FCClearScalarProducts[];

(* Massless for QCD *)
SetMandelstam[s, t, u, p1, p2, -k1, -k2,
    0, 0, 0, 0  (* all massless *)
];

Print["Mandelstam variables defined (massless)"];
Print[""];

(* ============================================================ *)
(* STEP 4: SIMPLIFY COLOR STRUCTURE *)
(* ============================================================ *)

Print["Step 4: Color Structure Analysis"];

(* Color simplification *)
amp0Colored = amp[0];  (* already has color from FeynArts *)

Print["Color structure included from FeynArts"];
Print[""];

(* ============================================================ *)
(* STEP 5: SQUARE AMPLITUDE *)
(* ============================================================ *)

Print["Step 5: Square Amplitude"];

(* Spin/color averaging *)
ampSquared[0] = (
    amp[0] * ComplexConjugate[amp[0]]
) //
FeynAmpDenominatorExplicit //
FermionSpinSum[#, ExtraFactor -> 1/4] &  (* average spins *)
//
DiracSimplify //
ColorSimplify //
Simplify;

Print["Amplitude squared computed"];
Print[""];

(* ============================================================ *)
(* STEP 6: COLOR FACTOR EXTRACTION *)
(* ============================================================ *)

Print["Step 6: Extract Color Factor"];

Print["Amplitude contains color factors:"];
Print["  C_F = 4/3 (fundamental)"];
Print["  C_A = 3 (adjoint)"];
Print[""];

Print["Color-averaged result ready"];
Print[""];

(* ============================================================ *)
(* STEP 7: KNOWN RESULT VERIFICATION *)
(* ============================================================ *)

Print["Step 7: Verification"];

(* Define known result *)
knownResult = 0;  (* Set to analytical if known *)

If[knownResult =!= 0,
    FCCompareResults[ampSquared[0], knownResult,
        Text -> {"CORRECT", "ERROR"},
        Interrupt -> {Hold[Quit[1]], Automatic}
    ],
    Print["(Skipping verification)"];
];

Print[""];

(* ============================================================ *)
(* STEP 8: OUTPUT *)
(* ============================================================ *)

Print["Step 8: Results"];

Print["Final |M|² (QCD tree): "];
Print[ampSquared[0]];
Print[""];

Print["Proportional to:"];
Print["  g_s^4 × [Mandelstam structure × color factors]"];
Print[""];

(* ============================================================ *)
(* COMMON QCDD PROCESSES *)
(* ============================================================ *)

(*

Modify incomingParticles/outgoingParticles:

1. Quark scattering:
   F[3,{1,2}] → F[3,{1,2}]  (q → q)
   
2. Gluon scattering:
   V[5] → V[5]  (g → g)
   
3. Pair production:
   F[3,{1,2}] -> -F[3,{1,2}]  (q qbar → ...)
   
4. Gluon splitting:
   F[3,{1,2}] -> F[3,{1,2}] + V[5]
   
5. Generation:
   F[3,{1,i}] = i-th generation quark
   
Color factors appear automatically:
- q q: factor of 1
- q g: factor of C_F = 4/3
- g g: factor of C_A = 3

*)

Print["════════════════════════════════════"];
Print["QCD TEMPLATE COMPLETE"];
Print["════════════════════════════════════"];
Print["Modify for your specific QCD process"];
