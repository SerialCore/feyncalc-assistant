(*
FeynCalc Core Skill: Kinematics Setup
Example 3: Defining and managing particle momenta and invariants

This example demonstrates:
- Particle momentum definition
- Mandelstam variables (s, t, u)
- On-shell conditions
- Kinematic constraints
- Phase space factorization
*)

(* Load FeynCalc *)
<< FeynCalc`

(* ============================================================ *)
(* Part 1: Basic Kinematic Setup *)
(* ============================================================ *)

Print["Part 1: Basic Kinematic Setup"];
Print["========================================="];

(* Clear any previous scalar product definitions *)
FCClearScalarProducts[];

(* Define four particle process: a + b → c + d *)
Print["Process: a(p1) + b(p2) → c(p3) + d(p4)"];
Print[""];

(* Four-momenta *)
Print["Four-momenta:"];
Print["p1 = momentum of incoming particle a"];
Print["p2 = momentum of incoming particle b"];
Print["p3 = momentum of outgoing particle c"];
Print["p4 = momentum of outgoing particle d"];

(* Conservation *)
Print[""];
Print["Momentum conservation: p1 + p2 = p3 + p4"];

(* ============================================================ *)
(* Part 2: Mandelstam Variables *)
(* ============================================================ *)

Print["\nPart 2: Mandelstam Variables"];
Print["========================================="];

(* s-channel (center-of-mass energy squared) *)
Print["s = (p1 + p2)² = (p3 + p4)²"];

(* t-channel (momentum transfer) *)
Print["t = (p1 - p3)² = (p2 - p4)²"];

(* u-channel (crossed momentum transfer) *)
Print["u = (p1 - p4)² = (p2 - p3)²"];

(* Constraint *)
Print[""];
Print["Sum rule: s + t + u = Σ m_i²"];

(* ============================================================ *)
(* Part 3: Setting On-Shell Conditions *)
(* ============================================================ *)

Print["\nPart 3: On-Shell Conditions"];
Print["========================================="];

(* Particle masses *)
m_a = 0;    (* massless, e.g., photon *)
m_b = m_e;  (* massive, e.g., electron *)
m_c = m_e;  (* electron *)
m_d = 0;    (* massless, e.g., photon *)

Print["Particle masses:"];
Print["m_a = 0 (photon)"];
Print["m_b = m_e (electron)"];
Print["m_c = m_e (electron)"];
Print["m_d = 0 (photon)"];
Print[""];

(* Define scalar products for on-shell conditions *)
ScalarProduct[p1, p1] = m_a^2;
ScalarProduct[p2, p2] = m_b^2;
ScalarProduct[p3, p3] = m_c^2;
ScalarProduct[p4, p4] = m_d^2;

Print["Scalar products (on-shell):"];
Print["SP[p1, p1] = p1² = 0"];
Print["SP[p2, p2] = p2² = m_e²"];
Print["SP[p3, p3] = p3² = m_e²"];
Print["SP[p4, p4] = p4² = 0"];

(* ============================================================ *)
(* Part 4: Mandelstam Variables (Explicit) *)
(* ============================================================ *)

Print["\nPart 4: Defining Mandelstam Variables"];
Print["========================================="];

(* Expand s-channel *)
s_expand = ExpandScalarProduct[SP[p1 + p2, p1 + p2]];
Print["s = (p1+p2)²: ", s_expand];

(* Define using Mandelstam parameters *)
ScalarProduct[p1, p2] = (s - m_a^2 - m_b^2)/2;
ScalarProduct[p1, p3] = (m_a^2 - t - m_c^2)/2;
ScalarProduct[p1, p4] = (m_a^2 + m_d^2 - u)/2;
ScalarProduct[p2, p3] = (m_b^2 + m_c^2 - u)/2;
ScalarProduct[p2, p4] = (m_b^2 - t - m_d^2)/2;
ScalarProduct[p3, p4] = (m_c^2 + m_d^2 - s)/2;

Print["Mandelstam variables defined:"];
Print["SP[p1,p2] = (s - m_a² - m_b²)/2"];
Print["SP[p1,p3] = (m_a² - t - m_c²)/2"];
Print["SP[p1,p4] = (m_a² + m_d² - u)/2"];
Print["SP[p2,p3] = (m_b² + m_c² - u)/2"];
Print["SP[p2,p4] = (m_b² - t - m_d²)/2"];
Print["SP[p3,p4] = (m_c² + m_d² - s)/2"];

(* ============================================================ *)
(* Part 5: Kinematic Constraints *)
(* ============================================================ *)

Print["\nPart 5: Kinematic Constraints"];
Print["========================================="];

(* For 2→2 process with massless particles *)
m_a = 0; m_b = 0; m_c = 0; m_d = 0;

Print["Two massless particles → two massless particles"];
Print[""];
Print["Constraints:"];
Print["1. p1² = p2² = p3² = p4² = 0 (on-shell)"];
Print["2. p1 + p2 = p3 + p4 (momentum conservation)"];
Print["3. s + t + u = 0 (massless sum rule)"];
Print[""];

(* Allowed kinematic regions *)
Print["Kinematic regions:"];
Print["Physical s-channel: s > 0, t < 0, u < 0"];
Print["Physical t-channel: t > 0, s < 0, u < 0"];
Print["Physical u-channel: u > 0, s < 0, t < 0"];

(* ============================================================ *)
(* Part 6: Center-of-Mass Frame *)
(* ============================================================ *)

Print["\nPart 6: Center-of-Mass Frame"];
Print["========================================="];

Print["In COM frame:"];
Print["p1 = (E, p⃗)"];
Print["p2 = (E, -p⃗)"];
Print["p3 = (E, p'⃗)"];
Print["p4 = (E, -p'⃗)"];
Print[""];

Print["With E = √s/2, s = (E_cm)²"];
Print["Scattering angle θ determined by t-channel"];
Print["t = -p² (1 - cos θ) = -2p²(1 - cos θ)"];

(* ============================================================ *)
(* Part 7: Threshold Kinematics *)
(* ============================================================ *)

Print["\nPart 7: Threshold Kinematics"];
Print["========================================="];

(* Threshold for production: a + b → c + d *)
Print["Threshold (minimum energy for process):"];
Print["s_threshold = (m_c + m_d)²"];
Print[""];

(* Example: electron-positron to muon pair *)
Print["Example: e⁺ e⁻ → μ⁺ μ⁻"];
Print["s_threshold = (2 m_μ)² = 4 m_μ²"];
Print["At threshold: p3⃗ = p4⃗ (muons at rest in COM)"];

(* ============================================================ *)
(* Part 8: Phase Space Integration *)
(* ============================================================ *)

Print["\nPart 8: Phase Space Factorization"];
Print["========================================="];

Print["For 2→2 scattering:"];
Print["dΩ_ps = (1/(16π²)) * (|p3|/s)^0.5 * dt"];
Print[""];
Print["where:"];
Print["- |p3| is outgoing momentum magnitude"];
Print["- dt is Mandelstam t integration range"];
Print["- Limits: t_min = (m_c + m_d)² - s"];
Print["         t_max = (m_c - m_d)²"];

(* ============================================================ *)
(* Part 9: Crossing Symmetry *)
(* ============================================================ *)

Print["\nPart 9: Crossing Symmetry"];
Print["========================================="];

Print["Process a(p1) + b(p2) → c(p3) + d(p4)"];
Print[""];
Print["Crossed to: a(p1) + c(-p3) → b(-p2) + d(p4)"];
Print[""];
Print["Mandelstam variables exchange:"];
Print["Original:  s channel = (p1+p2)²"];
Print["Crossed:   u channel = (p1-p4)²"];
Print[""];
Print["Same amplitude at different kinematic points!"];

(* ============================================================ *)
(* Part 10: Practical Example - Compton Scattering *)
(* ============================================================ *)

Print["\nPart 10: Example - Compton Scattering"];
Print["========================================="];

(* Clear and restart *)
FCClearScalarProducts[];

(* Compton: γ(k) + e(p) → γ(k') + e(p') *)
Print["Process: γ(k) + e(p) → γ(k') + e(p')"];
Print[""];

(* Masses *)
Print["m_γ = 0 (photon)"];
Print["m_e = m_e (electron)"];

(* On-shell *)
ScalarProduct[k, k] = 0;      (* incoming photon *)
ScalarProduct[p, p] = m_e^2;  (* incoming electron *)
ScalarProduct[kp, kp] = 0;    (* outgoing photon *)
ScalarProduct[pp, pp] = m_e^2; (* outgoing electron *)

(* Mandelstam variables *)
(* s = (k + p)² *)
(* t = (k - k')² = (p' - p)² *)
(* u = (k - p')² = (p - k')² *)

ScalarProduct[k, p] = (s - m_e^2)/2;
ScalarProduct[k, kp] = (m_e^2 - t)/2;
ScalarProduct[k, pp] = (m_e^2 - u)/2;
ScalarProduct[p, kp] = (m_e^2 - u)/2;
ScalarProduct[p, pp] = (s - m_e^2)/2 + m_e^2 - (s - m_e^2)/2 - m_e^2 + m_e^2;
ScalarProduct[kp, pp] = (s - m_e^2)/2;

Print["Scalar products defined for Compton scattering"];
Print["Ready for amplitude calculation!"];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 41, "="]];
Print["Summary: Kinematics Setup"];
Print[StringPadLeft["", 41, "="]];
Print["✓ FCClearScalarProducts[]: Reset kinematics"];
Print["✓ ScalarProduct[p,q] = value: Define s·t"];
Print["✓ s,t,u Mandelstam variables"];
Print["✓ On-shell conditions: p² = m²"];
Print["✓ Momentum conservation"];
Print["✓ ExpandScalarProduct[]: Check relations"];
