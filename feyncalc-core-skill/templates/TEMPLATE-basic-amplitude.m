(*
FeynCalc Core Skill: Template for Basic Amplitude Calculation
Use this template as a starting point for any QFT amplitude calculation
*)

(* ============================================================ *)
(* SETUP *)
(* ============================================================ *)

(* Load FeynCalc *)
<< FeynCalc`

(* Optional: Load FeynArts for diagram generation *)
(* << FeynArts` *)

(* Optional: Load FeynHelpers for advanced features *)
(* << FeynHelpers` *)

(* ============================================================ *)
(* STEP 1: CLEAR AND INITIALIZE *)
(* ============================================================ *)

(* Clear any previous definitions *)
FCClearScalarProducts[];
ClearAll["Global`*"];

(* Set calculation preferences *)
$FeynCalcStartupMessages = False;

(* ============================================================ *)
(* STEP 2: DEFINE KINEMATICS *)
(* ============================================================ *)

(* Define particle masses *)
m_e = "mass_electron";
m_p = 0;   (* photon *)
m_mu = "mass_muon";

(* Define process *)
Print["Process: [particle1] + [particle2] → [particle3] + [particle4]"];

(* Define scalar products for on-shell conditions *)
ScalarProduct[p1, p1] = 0;      (* photon *)
ScalarProduct[p2, p2] = m_e^2;  (* electron *)
ScalarProduct[p3, p3] = m_e^2;  (* electron *)
ScalarProduct[p4, p4] = 0;      (* photon *)

(* Define Mandelstam variables *)
ScalarProduct[p1, p2] = (s - 0 - m_e^2)/2;
ScalarProduct[p1, p3] = (0 - t - m_e^2)/2;
ScalarProduct[p1, p4] = (0 + 0 - u)/2;
ScalarProduct[p2, p3] = (m_e^2 + m_e^2 - u)/2;
ScalarProduct[p2, p4] = (m_e^2 - t - 0)/2;
ScalarProduct[p3, p4] = (m_e^2 + 0 - s)/2;

(* ============================================================ *)
(* STEP 3: LORENTZ STRUCTURES (if not using FeynArts) *)
(* ============================================================ *)

(* 4-vectors *)
(* Print["Defining 4-vectors..."] *)
(* p1_mu = FV[p1, μ]; *)
(* p2_mu = FV[p2, μ]; *)

(* Lorentz vectors for vertices *)
(* eps_photon = Polarization[p1, μ, I]; *)

(* Spinors for fermions *)
(* u_p2 = Spinor[Momentum[p2], m_e, 1]; *)
(* v_bar_p3 = SpinorUBar[Momentum[p3], m_e]; *)

(* ============================================================ *)
(* STEP 4: BUILD AMPLITUDE *)
(* ============================================================ *)

(* OPTION A: Manual amplitude construction *)
(* Replace [VERTEX_FACTOR], [PROPAGATOR], [SPINOR_CHAIN] *)

(* amplitude_tree = *)
(*   [VERTEX_1] * *)
(*   [PROPAGATOR_1] * *)
(*   [VERTEX_2] * *)
(*   [SPINOR_CHAIN] *)

(* OPTION B: Use FeynArts *)
(*
<< FeynArts`

(* Generate topologies *)
tops = CreateTopologies[1, 2 -> 2];  (* tree level, 2->2 *)

(* Insert fields *)
diags = InsertFields[tops, {F[1,{1}], V[1]} -> {F[1,{1}], V[1]}];

(* Create amplitude *)
amp = CreateFeynAmp[diags];
*)

(* ============================================================ *)
(* STEP 5: SIMPLIFICATION *)
(* ============================================================ *)

(* Contract dummy indices *)
amp_contracted = Contract[amp];

(* Simplify Dirac matrices *)
amp_simplified = DiracSimplify[amp_contracted];

(* Expand scalar products *)
amp_expanded = ExpandScalarProduct[amp_simplified];

(* ============================================================ *)
(* STEP 6: AMPLITUDE SQUARED *)
(* ============================================================ *)

(* For cross section: need |amplitude|^2 *)
amp_squared = Conjugate[amp_simplified] * amp_simplified;

(* Simplify *)
amp_squared_simplified = Simplify[Contract[amp_squared]];

(* ============================================================ *)
(* STEP 7: TRACE CALCULATION (if applicable) *)
(* ============================================================ *)

(* For fermion loop or tree with multiple spinors *)
(* trace_result = DiracTrace[GA[μ]*GA[ν]*GA[ρ]*GA[σ]]; *)

(* ============================================================ *)
(* STEP 8: NUMERICAL EVALUATION (optional) *)
(* ============================================================ *)

(* Set numerical values *)
s_val = 4 * m_e^2;   (* at threshold *)
t_val = -1;          (* some value *)
u_val = 3 * m_e^2 - s_val - t_val;

(* Substitute *)
amp_numerical = amp_simplified /. {s -> s_val, t -> t_val, u -> u_val};

(* Evaluate *)
result_numerical = N[amp_numerical];

(* ============================================================ *)
(* STEP 9: OUTPUT *)
(* ============================================================ *)

Print["Amplitude:"];
Print[amp_simplified];
Print[""];

Print["Amplitude squared:"];
Print[amp_squared_simplified];
Print[""];

(* Optional: Export *)
(* Export["amplitude.txt", amp_simplified]; *)

(* ============================================================ *)
(* QUICK REFERENCE *)
(* ============================================================ *)

Print["Quick Reference:"];
Print["================"];
Print["FV[p,μ]               - 4-vector p^μ"];
Print["SP[p,q]               - Scalar product p·q"];
Print["MT[μ,ν]               - Metric tensor g^{μν}"];
Print["GA[μ]                 - Dirac matrix γ^μ"];
Print["Spinor[...]           - Fermion spinor u(p)"];
Print["SpinorUBar[...]       - Adjoint ū(p)"];
Print["Contract[expr]        - Contract dummy indices"];
Print["DiracSimplify[expr]   - Simplify Dirac algebra"];
Print["DiracTrace[expr]      - Trace of gamma matrices"];
Print["GSD[p]                - Momentum slash p̸"];
