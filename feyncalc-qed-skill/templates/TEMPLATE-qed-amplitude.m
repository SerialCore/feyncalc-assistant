(*
FeynCalc QED Skill: Template for QED Amplitude Calculations
Use as starting point for any QED tree-level or 1-loop process
*)

<< FeynCalc`
$FAVerbose = 0;
<< FeynArts`

(* ============================================================ *)
(* CONFIGURATION *)
(* ============================================================ *)

$FeynCalcStartupMessages = False;

(* Process specification *)
processName = "MyQEDProcess";  (* Replace with your process name *)
incomingParticles = {F[2,{1}], -F[2,{1}]};  (* e-, e+ *)
outgoingParticles = {F[2,{1}], -F[2,{1}]};  (* e-, e+ *)
loopOrder = 0;  (* 0 for tree, 1 for 1-loop, etc. *)

Print["Process: ", processName];
Print["Incoming: ", incomingParticles];
Print["Outgoing: ", outgoingParticles];
Print["Loop order: ", loopOrder];
Print[""];

(* ============================================================ *)
(* STEP 1: GENERATE DIAGRAMS *)
(* ============================================================ *)

Print["Step 1: Generate Feynman Diagrams"];

diags = InsertFields[
    CreateTopologies[loopOrder, 2 -> 2],
    incomingParticles -> outgoingParticles,
    InsertionLevel -> {Classes},
    Restrictions -> QEDOnly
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

Print["Amplitude created"];
Print[""];

(* ============================================================ *)
(* STEP 3: KINEMATICS *)
(* ============================================================ *)

Print["Step 3: Setup Kinematics"];

FCClearScalarProducts[];

SetMandelstam[s, t, u, p1, p2, -k1, -k2,
    SMP["m_e"], SMP["m_e"], SMP["m_e"], SMP["m_e"]
];

Print["Mandelstam variables defined"];
Print[""];

(* ============================================================ *)
(* STEP 4: SQUARE AMPLITUDE *)
(* ============================================================ *)

Print["Step 4: Square Amplitude"];

ampSquared[0] = (
    amp[0] * ComplexConjugate[amp[0]]
) //
FeynAmpDenominatorExplicit //
FermionSpinSum[#, ExtraFactor -> 1/4] &  (* adjust factor for particles *)
//
DiracSimplify //
Simplify;

Print["Amplitude squared computed"];
Print[""];

(* ============================================================ *)
(* STEP 5: MASSLESS LIMIT (optional) *)
(* ============================================================ *)

Print["Step 5: Take Massless Limit"];

ampSquaredMassless[0] = (
    ampSquared[0] //
    ReplaceAll[#, {SMP["m_e"] -> 0}] &
) //
Simplify;

Print["Massless limit obtained"];
Print[""];

(* ============================================================ *)
(* STEP 6: VERIFY (if known result available) *)
(* ============================================================ *)

Print["Step 6: Verification"];

(* Define known result *)
knownResult = 0;  (* Set to analytical result if known *)

If[knownResult =!= 0,
    FCCompareResults[ampSquaredMassless[0], knownResult,
        Text -> {"CORRECT", "ERROR"},
        Interrupt -> {Hold[Quit[1]], Automatic}
    ],
    Print["(Skipping verification - define knownResult)"];
];

Print[""];

(* ============================================================ *)
(* STEP 7: NUMERICAL EVALUATION (optional) *)
(* ============================================================ *)

Print["Step 7: Numerical Results"];

(* Set kinematic point *)
s_num = 4 * SMP["m_e"]^2;  (* at threshold *)
t_num = -1;
u_num = 3 * SMP["m_e"]^2 - s_num - t_num;

ampNum = ampSquared[0] /. {s -> s_num, t -> t_num, u -> u_num};
result = N[ampNum];

Print["Numerical result at s = ", s_num, ": ", result];
Print[""];

(* ============================================================ *)
(* STEP 8: OUTPUT & EXPORT *)
(* ============================================================ *)

Print["Step 8: Results"];

Print["Final Amplitude Squared: "];
Print[ampSquaredMassless[0]];
Print[""];

(* Optional: export to file *)
(* Export[processName <> "_amplitude.txt", ampSquaredMassless[0]] *)

(* ============================================================ *)
(* COMMON MODIFICATIONS *)
(* ============================================================ *)

(*

For different processes, modify:

1. Incoming/outgoing particles:
   e- e+ → e- e+ : F[2,{1}] for electron, -F[2,{1}] for positron
   e- → e- γ : F[2,{1}] → F[2,{1}], V[1]
   e- e+ → μ- μ+ : F[2,{1}] → F[3,{1}]

2. Loop order:
   loopOrder = 0  (tree)
   loopOrder = 1  (1-loop)

3. Spin sum factor:
   - 2 fermions: 1/4
   - 4 fermions: 1/16
   - Photons: sum over polarizations

4. Masses:
   - Massless: SMP["m_e"] -> 0
   - Different particles: SMP["m_mu"], SMP["m_tau"]

*)

Print["════════════════════════════════════"];
Print["TEMPLATE COMPLETE"];
Print["════════════════════════════════════"];
Print["Modify as needed for your specific QED process"];
