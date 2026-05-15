(*
FeynCalc Core Skill: Dirac Matrices and Spinors
Example 2: Foundation of spinor algebra in QED

This example demonstrates:
- Dirac gamma matrices (γ^μ)
- Spinor objects
- Spinor traces and projections
- Chirality and helicity
- Adjoint spinors
*)

(* Load FeynCalc *)
<< FeynCalc`

(* ============================================================ *)
(* Part 1: Dirac Matrices *)
(* ============================================================ *)

Print["Part 1: Dirac Matrices (γ matrices)"];
Print["========================================="];

(* Dirac matrix γ^μ *)
gamma_mu = GA[μ];
Print["γ^μ: ", gamma_mu];

(* γ^5 (pseudoscalar - chirality projector) *)
gamma_5 = GA[5];
Print["γ^5: ", gamma_5];

(* Common gamma strings *)
gamma_1234 = GA[1, 2, 3, 4];
Print["γ^1 γ^2 γ^3 γ^4: ", gamma_1234];

(* ============================================================ *)
(* Part 2: Gamma Matrix Algebra *)
(* ============================================================ *)

Print["\nPart 2: Gamma Matrix Algebra"];
Print["========================================="];

(* Anticommutation relation: {γ^μ, γ^ν} = 2 g^{μν} *)
Print["Anticommutation: {γ^μ, γ^ν} = 2 g^{μν}"];
Print["In FeynCalc: This is automatic with Contract[]"];

(* Example: γ^μ γ_μ = 4 I *)
expr1 = GA[μ] * GA[μ];
Print["\nExpression: γ^μ γ_μ"];
Print["Before: ", expr1];

result1 = Contract[expr1];
Print["After Contract: ", result1];

(* ============================================================ *)
(* Part 3: Spinor Objects *)
(* ============================================================ *)

Print["\nPart 3: Spinor Objects"];
Print["========================================="];

(* u-spinor for particle (positive energy) *)
u_spinor = Spinor[Momentum[p], m, 1];
Print["u(p,m): ", u_spinor];

(* v-spinor for antiparticle (negative energy) *)
v_spinor = Spinor[Momentum[p], m, -1];
Print["v(p,m): ", v_spinor];

(* Adjoint spinors *)
u_bar = SpinorUBar[Momentum[p], m];
Print["ū(p,m): ", u_bar];

v_bar = SpinorVBar[Momentum[p], m];
Print["v̄(p,m): ", v_bar];

(* ============================================================ *)
(* Part 4: Spinor Contraction (Trace) *)
(* ============================================================ *)

Print["\nPart 4: Spinor Contraction"];
Print["========================================="];

(* Simple spinor contraction *)
(* ū(p) u(p) = 2m *)
contraction1 = DiracTrace[SpinorUBar[Momentum[p], m] . GA[μ] . Spinor[Momentum[p], m, 1]];
Print["ū(p) γ^μ u(p): ", contraction1];

(* Trace of gamma matrices *)
Print["\nDirac trace: Tr[γ^μ γ^ν] = 4 g^{μν}"];
Print["Tr[γ^μ γ^ν γ^ρ γ^σ] = 4(g^{μν}g^{ρσ} - g^{μρ}g^{νσ} + g^{μσ}g^{νρ})"];

(* ============================================================ *)
(* Part 5: Chirality Projectors *)
(* ============================================================ *)

Print["\nPart 5: Chirality Projectors"];
Print["========================================="];

(* Left projector: P_L = (1 - γ^5)/2 *)
P_L = (1 - GA[5])/2;
Print["P_L = (1 - γ^5)/2: ", P_L];

(* Right projector: P_R = (1 + γ^5)/2 *)
P_R = (1 + GA[5])/2;
Print["P_R = (1 + γ^5)/2: ", P_R];

(* Projection: u_L(p) = P_L u(p) *)
Print["Left-handed electron: u_L(p) = P_L u(p)"];
Print["Right-handed electron: u_R(p) = P_R u(p)"];

(* ============================================================ *)
(* Part 6: Trace Calculation Example *)
(* ============================================================ *)

Print["\nPart 6: Trace Calculation"];
Print["========================================="];

(* Clear scalar products *)
FCClearScalarProducts[];
ScalarProduct[p, p] = m^2;
ScalarProduct[q, q] = m^2;
ScalarProduct[p, q] = (s - 2*m^2)/2;

(* Define photon momentum *)
ScalarProduct[k, k] = 0;
ScalarProduct[k, p] = (s - 2*m^2)/4;
ScalarProduct[k, q] = (s - 2*m^2)/4;

(* Trace for e+ e- → γ *)
Print["Process: e+ e- → γ"];
Print["Amplitude involves: ū(k1) γ^ν v(k2) ε_ν(q)"];

(* Simplified trace (without full calculation) *)
Print["Trace structure: Tr[P_L (k1 - m) γ^ν (k2 + m)]"];

(* ============================================================ *)
(* Part 7: Momentum Slash Notation *)
(* ============================================================ *)

Print["\nPart 7: Momentum Slash Notation"];
Print["========================================="];

(* Slash notation: p̸ = γ^μ p_μ *)
pslash = GSD[p];
Print["p̸ = GSD[p]: ", pslash];

(* This is equivalent to *)
pslash_explicit = GA[μ] * FVD[p, μ];
Print["p̸ explicitly = γ^μ p_μ: ", pslash_explicit];

(* On-shell: (p̸ + m)(p̸ - m) = 0 *)
Print["On-shell: (p̸ + m)(p̸ - m) = p² - m² = 0"];

(* ============================================================ *)
(* Part 8: Spinor Chains *)
(* ============================================================ *)

Print["\nPart 8: Spinor Chains"];
Print["========================================="];

(* Electron current: j^μ = ē γ^μ e *)
Print["Electron current: j^μ(p→q) = ū(q) γ^μ u(p)"];

(* Axial current: j_5^μ = ē γ^μ γ^5 e *)
Print["Axial current: j_5^μ(p→q) = ū(q) γ^μ γ^5 u(p)"];

(* Scalar form factor *)
Print["Scalar: ū(q) u(p)"];

(* Vector form factor *)
Print["Vector: ū(q) γ^μ u(p) * ε_μ"];

(* Tensor form factor *)
Print["Tensor: ū(q) σ^{μν} u(p)"];

(* ============================================================ *)
(* Part 9: FeynArts Integration *)
(* ============================================================ *)

Print["\nPart 9: FeynArts & Spinors"];
Print["========================================="];

Print["In calculations with FeynArts:"];
Print["- Diagrams generate spinor structures"];
Print["- InsertFields[] adds fermion spinors"];
Print["- CreateFeynAmp[] builds amplitudes"];
Print["- DiracSimplify[] reduces spinor algebra"];

(* ============================================================ *)
(* Part 10: Common Spinor Properties *)
(* ============================================================ *)

Print["\nPart 10: Key Spinor Properties"];
Print["========================================="];

Print["1. Normalization:"];
Print["   u(p,m) u̅(p,m) = 2m"];
Print["   v(p,m) v̅(p,m) = -2m"];
Print["   u(p) u̅(p) + v(p) v̅(p) = 2m (completeness)"];

Print["2. Orthogonality:"];
Print["   u(p) v(p) = 0"];
Print["   ū(p) v(p) = 0"];

Print["3. Helicity:"];
Print["   h = ±1 corresponds to (1 ∓ γ^5)/2"];
Print["   p̸ u(p,h) = m u(p,h)"];

Print["4. Majorana condition (if applicable):"];
Print["   ψ̅ = ψ^T C  (charge conjugation)"];

Print["5. Dirac conjugation:"];
Print["   ψ̅ = ψ^† γ^0"];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 41, "="]];
Print["Summary: Dirac & Spinors"];
Print[StringPadLeft["", 41, "="]];
Print["✓ GA[μ]: Dirac matrices"];
Print["✓ GA[5]: Pseudoscalar"];
Print["✓ Spinor[]: u & v spinors"];
Print["✓ SpinorUBar[], SpinorVBar[]: Adjoints"];
Print["✓ DiracTrace[]: Trace of gamma strings"];
Print["✓ GSD[p]: Momentum slash notation"];
Print["✓ (1±GA[5])/2: Chirality projectors"];
