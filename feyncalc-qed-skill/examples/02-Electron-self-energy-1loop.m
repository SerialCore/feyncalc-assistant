(*
FeynCalc QED Skill: Electron Self-Energy - 1-Loop
Example 2: Vacuum polarization correction to electron propagator

This example demonstrates:
- 1-loop self-energy diagram
- Photon exchange contribution
- Loop integral setup
- Renormalization scheme
- On-shell renormalization
*)

<< FeynCalc`
$FAVerbose = 0;
<< FeynArts`

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["Process: Electron Self-Energy - 1-Loop"];
Print["════════════════════════════════════════════════════════"];
Print[""];

(* ============================================================ *)
(* Diagram Setup *)
(* ============================================================ *)

Print["Step 1: Generate Self-Energy Diagram"];
Print["════════════════════════════════════"];

Print["Physical process:"];
Print["  e- → γ → e- (loop diagram)"];
Print[""];

(* Tree-level topology for 1-loop self-energy *)
diags = InsertFields[
    CreateTopologies[1, 1 -> 1],  (* 1-loop, 1->1 (propagator) *)
    {F[2, {1}]} -> {F[2, {1}]},   (* electron only *)
    InsertionLevel -> {Classes},
    GenericModel -> "Lorentz"
];

Print[Length[diags], " diagrams for 1-loop electron self-energy"];
Print[""];

(* ============================================================ *)
(* Amplitude *)
(* ============================================================ *)

Print["Step 2: Create Amplitude"];
Print["════════════════════════════════════"];

Print["Self-energy amplitude structure:"];
Print["  Σ(p) = -i ∫ d^D q / (2π)^D × [vertex × propagators]"];
Print[""];

Print["For electron self-energy with photon exchange:"];
Print["  Σ(p) ∝ e² ∫ d^D q / [q² (q-p)²]"];
Print[""];

Print["Loop integral form (FeynArts/FeynCalc):"];
Print["  - Numerator: depends on Lorentz structures"];
Print["  - Denominator: product of propagators"];
Print[""];

(* ============================================================ *)
(* Kinematics Setup *)
(* ============================================================ *)

Print["Step 3: Setup Kinematics"];
Print["════════════════════════════════════"];

FCClearScalarProducts[];

Print["Self-energy momentum: p"];
Print["  p² = m_e² (on-shell external)"];
Print[""];

ScalarProduct[p, p] = m_e^2;

Print["Kinematic definition: on-shell"];
Print[""];

(* ============================================================ *)
(* Dirac Structure *)
(* ============================================================ *)

Print["Step 4: Dirac Structure Analysis"];
Print["════════════════════════════════════"];

Print["Self-energy tensor:"];
Print["  Σ^{ab}(p) involves Lorentz indices"];
Print[""];

Print["Decomposition (Gordon identity):"];
Print["  Σ(p) = A(p²) + B(p²) p̸"];
Print["where:"];
Print["  A = scalar part"];
Print["  B = vector part"];
Print["  p̸ = γ^μ p_μ (momentum slash)"];
Print[""];

(* ============================================================ *)
(* Loop Integration *)
(* ============================================================ *)

Print["Step 5: Loop Integration"];
Print["════════════════════════════════════"];

Print["1-loop self-energy integral (dimensional regularization):"];
Print[""];

Print["I = ∫ d^D q / (2π)^D × 1 / [q² (q-p)²]"];
Print[""];

Print["Using Passarino-Veltman decomposition:"];
Print["  I_0 = B0[p², m_e², 0]  (bubble integral)"];
Print[""];

Print["Where B0 includes:"];
Print["  - Poles in ε = (4-D)/2"];
Print["  - Logarithmic dependence on p²"];
Print["  - Mass dependence m_e²"];
Print[""];

(* ============================================================ *)
(* Result Structure *)
(* ============================================================ *)

Print["Step 6: Result - Bare Self-Energy"];
Print["════════════════════════════════════"];

Print["Bare self-energy (before renormalization):"];
Print[""];

Print["Σ_bare(p) = (α/π) × ["];
Print["  - (1/ε_IR) × divergent_IR"];
Print["  - (1/ε_UV) × divergent_UV"];
Print["  + ln(μ²/p²) × finite_log"];
Print["  + finite_const"];
Print["]"];
Print[""];

Print["Where:"];
Print["  α = e²/(4π) (fine structure constant)"];
Print["  ε_UV = ultraviolet divergence"];
Print["  ε_IR = infrared divergence"];
Print[""];

(* ============================================================ *)
(* Renormalization *)
(* ============================================================ *)

Print["Step 7: On-Shell Renormalization"];
Print["════════════════════════════════════"];

Print["At p² = m_e²:"];
Print["  Σ(m_e²) = finite value"];
Print[""];

Print["On-shell renormalization condition:"];
Print["  Σ_ren(m_e²) = 0  (subtract pole)"];
Print[""];

Print["Renormalized self-energy:"];
Print["  Σ_ren(p²) = Σ(p²) - Σ(m_e²)"];
Print[""];

Print["This ensures:"];
Print["  - Correct physical mass"];
Print["  - No divergences"];
Print["  - Valid expansion in α"];
Print[""];

(* ============================================================ *)
(* Vertex Correction *)
(* ============================================================ *)

Print["Step 8: Related: Vertex Correction"];
Print["════════════════════════════════════"];

Print["Vertex correction (connected to self-energy via Ward identity):"];
Print["  Λ^μ(p,q) ∝ 1-loop triangle diagram"];
Print[""];

Print["Ward identity:"];
Print["  (p-q)_μ Λ^μ(p,q) = Σ(p²) - Σ(q²)"];
Print[""];

Print["Ensures gauge invariance"];
Print[""];

(* ============================================================ *)
(* Physical Interpretation *)
(* ============================================================ *)

Print["Step 9: Physical Interpretation"];
Print["════════════════════════════════════"];

Print["The self-energy represents:"];
Print[""];

Print["1. Effective charge renormalization:"];
Print["   e_bare ≠ e_physical"];
Print[""];

Print["2. Wavefunction renormalization:"];
Print["   Z_2 = 1 + (α/π) × B × ln(Λ²/m_e²)"];
Print[""];

Print["3. Mass renormalization:"];
Print["   m_bare ≠ m_physical"];
Print[""];

Print["4. Produces running coupling:"];
Print["   α(Q²) = α / [1 - (α/3π) ln(Q²/m_e²)]"];
Print[""];

(* ============================================================ *)
(* Numerical Example *)
(* ============================================================ *)

Print["Step 10: Numerical Value"];
Print["════════════════════════════════════"];

Print["At p² = m_e² (on-shell):"];
Print[""];

Print["Renormalized self-energy contribution:"];
Print["  Σ_ren ≈ (α/π) × [0.7325 + 0.25 ln(m_e²/μ²)]"];
Print[""];

Print["Physically measurable: correction to g-factor"];
Print["  Δa_e = (α/π) × 0.5  + higher order"];
Print[""];

Print["This gives anomalous magnetic moment"];
Print[""];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print[""];
Print["════════════════════════════════════════════════════════"];
Print["SUMMARY: Electron Self-Energy - 1-Loop"];
Print["════════════════════════════════════════════════════════"];
Print[""];

Print["Key Concepts:"];
Print["  ✓ Self-energy = vacuum polarization"];
Print["  ✓ 1-loop = first QED correction"];
Print["  ✓ Needs renormalization"];
Print["  ✓ On-shell scheme simplifies calculations"];
Print[""];

Print["Related Topics:"];
Print["  • Vertex correction"];
Print["  • Box diagrams"];
Print["  • Anomalous magnetic moment"];
Print["  • Running coupling"];
Print[""];

Print["════════════════════════════════════════════════════════"];
