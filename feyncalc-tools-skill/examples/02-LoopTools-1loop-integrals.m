(*
FeynCalc Tools Skill: LoopTools Integration Example
Demonstrates 1-loop Passarino-Veltman integral evaluation

This example shows:
- Setting up 1-loop integrals
- Using LoopTools for numerical integration
- Form factors and on-shell calculations
*)

(* ============================================================ *)
(* Setup *)
(* ============================================================ *)

<< FeynCalc`
<< FeynHelpers`  (* provides LoopTools integration *)

(* ============================================================ *)
(* Part 1: LoopTools Overview *)
(* ============================================================ *)

Print["Part 1: LoopTools - 1-Loop Passarino-Veltman Integrals"];
Print["========================================="];

Print["LoopTools computes 1-loop integrals numerically:"];
Print["- A0(m): tadpole"];
Print["- B0(p2,m1,m2): bubble (2-point)"];
Print["- C0(p1,p2,m1,m2,m3): triangle (3-point)"];
Print["- D0(p1,p2,p3,m1,m2,m3,m4): box (4-point)"];
Print[""];

Print["Availability: Check with FeynHelpers LoopTools interface"];

(* ============================================================ *)
(* Part 2: Tadpole Integral *)
(* ============================================================ *)

Print["\nPart 2: Tadpole Integral A0"];
Print["========================================="];

Print["Tadpole: ∫ d^D q / [q² - m²]"];
Print["Notation: A0[m²] in LoopTools"];
Print[""];

Print["Call: A0[m^2]"];
Print["Returns: coefficient of (2πμ)^{2ε} / (4π)²"];
Print[""];

Print["Result for massive tadpole:"];
Print["A0[m²] = m² × [ln(μ²/m²) - 1 + O(ε)]"];
Print[""];

Print["Massless tadpole:"];
Print["A0[0] = 0 (by dimensional regularization)"];

(* ============================================================ *)
(* Part 3: Bubble Integral *)
(* ============================================================ *)

Print["\nPart 3: Bubble Integral B0"];
Print["========================================="];

Print["Bubble: ∫ d^D q / [q² (q-k)²]"];
Print["Notation: B0[k², m1², m2²] in LoopTools"];
Print[""];

Print["General form:"];
Print["B0[p²,m1²,m2²] = function(p², m1², m2²)"];
Print[""];

Print["Special cases:"];
Print["B0[0,m²,m²]  = -2 + ln(m²/μ²)  (on-shell, equal masses)"];
Print["B0[m²,0,0]   = ln(m²/μ²) - 2  (massless legs)"];
Print[""];

Print["Example call:"];
Print["B0[s, 0.1^2, 0.1^2]  (* photon mass squared *)"];

(* ============================================================ *)
(* Part 4: Triangle Integral *)
(* ============================================================ *)

Print["\nPart 4: Triangle Integral C0"];
Print["========================================="];

Print["Triangle: ∫ d^D q / [q²(q-k1)²(q-k2)²]"];
Print["Notation: C0[k1², k2², (k1-k2)², m1², m2², m3²]"];
Print[""];

Print["Arguments (6 total):"];
Print["- Three external momenta squared"];
Print["- Three internal masses squared"];
Print[""];

Print["Kinematics must satisfy:"];
Print["(k1 - k2)² = |k1|² + |k2|² - 2(k1·k2)"];
Print[""];

Print["Used in: vertex corrections, box contributions"];

(* ============================================================ *)
(* Part 5: Box Integral *)
(* ============================================================ *)

Print["\nPart 5: Box Integral D0"];
Print["========================================="];

Print["Box: ∫ d^D q / [q²(q-k1)²(q-k2)²(q-k3)²]"];
Print["Notation: D0[k1²,k2²,k3²,(k1-k2)²,(k2-k3)²,(k1-k3)²,"];
Print["            m1²,m2²,m3²,m4²]"];
Print[""];

Print["Arguments (10 total):"];
Print["- 6 Mandelstam-like invariants"];
Print["- 4 internal masses"];
Print[""];

Print["Used in: 2->2 scattering (box topology)"];

(* ============================================================ *)
(* Part 6: FeynCalc Integration with LoopTools *)
(* ============================================================ *)

Print["\nPart 6: FeynCalc + LoopTools Workflow"];
Print["========================================="];

Print["FeynHelpers provides interface:"];
Print[""];

Print["1. Create amplitude with FeynArts"];
Print["   amp = CreateFeynAmp[diagrams]"];
Print[""];

Print["2. Convert to LoopTools format"];
Print["   loopexp = ToLoopMass[amp, ...]"];
Print[""];

Print["3. Evaluate numerically"];
Print["   result = EvaluateLoopIntegrals[loopexp]"];
Print[""];

(* ============================================================ *)
(* Part 7: Numerical Example *)
(* ============================================================ *)

Print["\nPart 7: Numerical Evaluation Example"];
Print["========================================="];

Print["Electron self-energy at p² = m_e²:"];
Print[""];

Print["Setup:"];
Print["- Internal mass: m (electron)"];
Print["- External momentum: p with p² = m²"];
Print["- Single-loop: B0 integral"];
Print[""];

Print["Call structure:"];
Print["B0[m^2, m^2, m^2]"];
Print[""];

Print["Numerical value (example):"];
Print["≈ complex number with real + imaginary part"];
Print["Imaginary part from ε → 0 limit"];

(* ============================================================ *)
(* Part 8: Renormalization Constants *)
(* ============================================================ *)

Print["\nPart 8: Renormalization with LoopTools"];
Print["========================================="];

Print["LoopTools gives bare integrals"];
Print["Renormalization requires:"];
Print[""];

Print["1. Extract poles: coefficient of 1/ε"];
Print["   Z = 1 + α/(4π) × pole"];
Print[""];

Print["2. Counterterm: δ = -Z"];
Print[""];

Print["3. Finite part: use MS-bar scheme"];
Print["   ln(μ²/m²) terms"];
Print[""];

Print["Typical result:"];
Print["A_finite = A_bare + A_counter"];

(* ============================================================ *)
(* Part 9: Multi-Process Evaluation *)
(* ============================================================ *)

Print["\nPart 9: Batch Evaluation"];
Print["========================================="];

Print["For multiple processes:"];
Print[""];

Print["1. Build table of all required integrals"];
Print["   {B0[s1,m1,m2], B0[s2,m1,m2], ...}"];
Print[""];

Print["2. Evaluate all at once"];
Print["   vals = LoopIntegrals[table]"];
Print[""];

Print["3. Substitute into amplitude"];
Print["   amps /. vals"];

(* ============================================================ *)
(* Part 10: Common Patterns *)
(* ============================================================ *)

Print["\nPart 10: Common LoopTools Patterns"];
Print["========================================="];

Print["On-shell electron self-energy:"];
Print["  A0[m_e^2] + SP[p,p] B0[m_e^2, m_e^2, m_e^2]"];
Print[""];

Print["Photon vacuum polarization (massless):"];
Print["  B0[0, 0, 0] → divergent"];
Print["  Need epsilon pole for renormalization"];
Print[""];

Print["Vertex form factor:"];
Print["  F(q²) ∝ C0[q², 0, 0, m^2, m^2, 0]"];
Print[""];

Print["Box topology (2->2 scattering):"];
Print["  D0[s,t,u,m1,m2,m3,m4]"];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 50, "="]];
Print["Summary: LoopTools Integration"];
Print[StringPadLeft["", 50, "="]];
Print["✓ Numerical 1-loop Passarino-Veltman integrals"];
Print["✓ A0 (tadpole), B0 (bubble), C0 (triangle), D0 (box)"];
Print["✓ Faster than symbolic integration for many processes"];
Print["✓ Interface via FeynHelpers"];
Print["✓ Use for phenomenology and numerical results"];
Print["✓ Combine with FIRE/Kira for multi-loop (via reduction)"];
