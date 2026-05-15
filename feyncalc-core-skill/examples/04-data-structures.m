(*
FeynCalc Core Skill: Data Structures and Objects
Example 4: FeynCalc objects for amplitudes and calculations

This example demonstrates:
- Amplitude structure
- FeynArt integration
- InsertFields and CreateFeynAmp
- Amplitude simplification
- Expression manipulation
*)

(* Load FeynCalc *)
<< FeynCalc`

(* ============================================================ *)
(* Part 1: Amplitude Objects *)
(* ============================================================ *)

Print["Part 1: Amplitude Objects"];
Print["========================================="];

(* Amplitude list from FeynArts *)
Print["Amplitude structure (from FeynArts):"];
Print["A[diagrams] represents amplitude from diagrams"];
Print[""];

(* Example amplitude structure *)
amp_example = A[1, 1, 1];
Print["Typical amplitude: A[topology, diagram, renormalization]"];
Print["A[1,1,0] = tree level"];
Print["A[1,1,1] = 1-loop finite part"];

(* ============================================================ *)
(* Part 2: Expression Heads *)
(* ============================================================ *)

Print["\nPart 2: Common Expression Heads"];
Print["========================================="];

Print["FeynCalc uses special heads:"];
Print[""];

Print["1. Momentum[p]: Particle momentum"];
Print["   Represents 4-vector p^μ"];
Print["   Used in Spinor[], DiracTrace[], etc."];

Print[""];
Print["2. LorentzIndex[μ]: Lorentz tensor indices"];
Print["   Can be implicit or explicit"];
Print["   FV[p, μ] = p^μ"];

Print[""];
Print["3. PolarizationVector[p, μ]: Photon polarization"];
Print["   Represents ε^μ(p)"];
Print["   Transverse: p·ε = 0"];

Print[""];
Print["4. DiracIndex[i]: Spinor index (implicit)"];
Print["   Spinor[p,m,1] has spinor index"];
Print["   DiracTrace[] sums over indices"];

Print[""];
Print["5. ColorIndex[i]: Color index"];
Print["   T[i,j,k] = SU(3) structure constant"];
Print["   For QCD: gluons carry color"];

(* ============================================================ *)
(* Part 3: Momentum Head *)
(* ============================================================ *)

Print["\nPart 3: Momentum[] Head"];
Print["========================================="];

(* Explicit momentum *)
p_explicit = Momentum[p];
Print["Momentum[p]: ", p_explicit];

(* Used in spinors *)
spinor_with_mom = Spinor[Momentum[p], m, 1];
Print["Spinor with Momentum: ", spinor_with_mom];

(* Useful for clarity *)
Print["Momentum[p1], Momentum[p2], ... explicitly label"];
Print["Makes expressions more readable"];

(* ============================================================ *)
(* Part 4: LorentzIndex Head *)
(* ============================================================ *)

Print["\nPart 4: LorentzIndex[] Head"];
Print["========================================="];

(* Explicit Lorentz index *)
idx_explicit = LorentzIndex[μ];
Print["LorentzIndex[μ]: ", idx_explicit];

(* Photon field *)
photon_field = A[LorentzIndex[μ]];
Print["Photon A^μ with head: ", photon_field];

(* In FV *)
fv_explicit = FV[p, LorentzIndex[μ]];
Print["FV[p, LorentzIndex[μ]]: ", fv_explicit];

(* Simplification with ToExpression *)
Print[""];
Print["Most of the time, use shorthand:"];
Print["FV[p, μ] instead of FV[p, LorentzIndex[μ]]"];

(* ============================================================ *)
(* Part 5: Polarization Vector *)
(* ============================================================ *)

Print["\nPart 5: PolarizationVector Head"];
Print["========================================="];

(* Photon polarization *)
eps = Polarization[p, μ, I];
Print["Polarization[p, μ, I] (implicit): ", eps];

(* Or explicit *)
eps_explicit = Polarization[Momentum[p], LorentzIndex[μ], 1];
Print["Polarization with heads: ", eps_explicit];

(* Properties *)
Print[""];
Print["Properties of ε^μ(p):"];
Print["1. Transverse: p·ε = 0"];
Print["2. On-shell: p² = 0"];
Print["3. Normalization: ε·ε = ±1"];
Print["4. For 4-vector: ε⁰, ε¹, ε², ε³"];

(* ============================================================ *)
(* Part 6: Color Structures *)
(* ============================================================ *)

Print["\nPart 6: Color Structures"];
Print["========================================="];

Print["For QCD calculations:"];
Print[""];

Print["1. T[i,j,k]: SU(3) generator"];
Print["   Tr[T^i T^j] = δ^{ij}/2"];
Print["   Structure constant: f^{ijk}"];

Print[""];
Print["2. SUNIndex[i]: Color index"];
Print["   Quark: carries SUNIndex"];
Print["   Gluon: carries two SUNIndex"];
Print["   Adjoint representation"];

Print[""];
Print["3. SUNF[i,j,k]: Normalized structure constant"];
Print["   f^{ijk} with normalization"];

Print[""];
Print["4. Casimir operators:"];
Print["   C_F = 4/3 (fundamental)"];
Print["   C_A = 3 (adjoint)"];
Print["   T_R = 1/2 (triplet)"];

(* ============================================================ *)
(* Part 7: Fermion Chains *)
(* ============================================================ *)

Print["\nPart 7: Fermion Chain Structure"];
Print["========================================="];

Print["Current: j^μ = ū(p2) γ^μ u(p1)"];
Print[""];
Print["In FeynCalc:"];
Print["  SpinorUBar[Momentum[p2], m] . GA[μ] . Spinor[Momentum[p1], m]"];
Print[""];

Print["Chirality: Left P_L = (1-γ^5)/2"];
Print["  SpinorUBar[...] . GA[μ] . ((1-GA[5])/2) . Spinor[...]"];
Print[""];

Print["Vector + Axial:"];
Print["  (g_V - g_A γ^5)"];
Print[""];

Print["Tensor coupling:"];
Print["  σ^{μν} = i/2 [γ^μ, γ^ν]"];

(* ============================================================ *)
(* Part 8: Trace Head *)
(* ============================================================ *)

Print["\nPart 8: DiracTrace and Traces"];
Print["========================================="];

Print["DiracTrace[expr]: Trace of gamma matrices"];
Print[""];
Print["Properties:"];
Print["- Tr[odd powers of γ] = 0"];
Print["- Tr[γ^μ γ^ν] = 4 g^{μν}"];
Print["- Tr[γ^μ γ^ν γ^ρ γ^σ]"];
Print["  = 4(g^{μν}g^{ρσ} - g^{μρ}g^{νσ} + g^{μσ}g^{νρ})"];
Print[""];

Print["Trace properties:"];
Print["- Cyclic: Tr[A B C] = Tr[C A B]"];
Print["- Linearity: Tr[a A + b B] = a Tr[A] + b Tr[B]"];

(* ============================================================ *)
(* Part 9: Expansion Forms *)
(* ============================================================ *)

Print["\nPart 9: Expression Forms"];
Print["========================================="];

Print["Important manipulation functions:"];
Print[""];

Print["1. Contract[expr]: Contract dummy indices"];
Print["   FV[p,μ] FV[q,μ] → SP[p,q]"];

Print[""];
Print["2. ExpandScalarProduct[expr]: Expand definitions"];
Print["   (p+q)² → p² + q² + 2 p·q"];

Print[""];
Print["3. DiracSimplify[expr]: Simplify Dirac structure"];
Print["   γ^μ γ_μ → 4"];

Print[""];
Print["4. FeynmanDoubleBrackets[expr]: Combine fractions"];
Print["   1/a/b → 1/(ab)"];

(* ============================================================ *)
(* Part 10: Building a Simple Amplitude *)
(* ============================================================ *)

Print["\nPart 10: Building Amplitudes"];
Print["========================================="];

(* Clear *)
FCClearScalarProducts[];
ScalarProduct[p1, p1] = 0;
ScalarProduct[p2, p2] = m^2;
ScalarProduct[p1, p2] = s/2;

(* Coulomb vertex *)
Print["Simple example: e⁻ γ exchange"];
Print[""];
Print["Vertex: -i e γ^μ"];
Print["Propagator: i/(q² - m²)"];
Print["Amplitude structure:"];

(* Tree structure *)
tree_amp = (-(I * e)) * (GA[μ]) * (I/(SP[k, k] - m^2)) * (-(I * e)) * (GA[μ]);
Print["M ∝ γ^μ * 1/(k²) * γ^μ"];
Print[""];

(* Contraction *)
contracted_amp = Contract[tree_amp];
Print["After contraction"];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 41, "="]];
Print["Summary: Data Structures"];
Print[StringPadLeft["", 41, "="]];
Print["✓ Momentum[p]: Explicit momentum"];
Print["✓ LorentzIndex[μ]: Explicit Lorentz index"];
Print["✓ Polarization[]: Photon polarization"];
Print["✓ SUNIndex[]: Color index"];
Print["✓ DiracTrace[]: Gamma matrix trace"];
Print["✓ Contract[]: Index contraction"];
Print["✓ A[...]: Amplitude from diagrams"];
Print["✓ Spinor chains: fermion interactions"];
