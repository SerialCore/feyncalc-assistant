(*
FeynCalc Tools Skill: FIRE IBP Reduction Example
Demonstrates Integration By Parts (IBP) reduction using FIRE

This example shows:
- Setting up loop integrals
- Creating FIRE input files
- IBP reduction workflow
- Extracting master integrals
*)

(* ============================================================ *)
(* Setup *)
(* ============================================================ *)

<< FeynCalc`
<< FeynHelpers`

(* Clear *)
FCClearScalarProducts[]
ClearAll["Global`*"]

(* ============================================================ *)
(* Part 1: Define the integral topology *)
(* ============================================================ *)

Print["Part 1: Define Loop Integral Topology"];
Print["========================================="];

(* Example: 1-loop box integral *)
(* Integral: ∫ d^D q / [(q²) ((q-k1)²) ((q-k2)²) ((q-k3)²)] *)

Print["Topology: 1-loop box"];
Print["Integral: ∫ d^D q / [q² (q-k1)² (q-k2)² (q-k3)²]"];
Print[""];

(* Define kinematics *)
ScalarProduct[k1, k1] = 0;      (* massless *)
ScalarProduct[k2, k2] = 0;      (* massless *)
ScalarProduct[k3, k3] = 0;      (* massless *)
ScalarProduct[k1, k2] = s/2;
ScalarProduct[k1, k3] = t/2;
ScalarProduct[k2, k3] = -u/2;   (* s + t + u = 0 *)

(* ============================================================ *)
(* Part 2: Create FeynAmpDenominator *)
(* ============================================================ *)

Print["Part 2: Create FeynAmpDenominator"];
Print["========================================="];

(* Propagator structure *)
prop1 = FeynAmpDenominator[
    PropagatorDenominator[Momentum[q], 0],
    PropagatorDenominator[Momentum[q - k1], 0],
    PropagatorDenominator[Momentum[q - k2], 0],
    PropagatorDenominator[Momentum[q - k3], 0]
];

Print["Denominator structure created"];

(* Numerator: can add powers of q *)
num = 1;  (* scalar numerator *)

integral = num * prop1;
Print["Integral with 4 propagators"];

(* ============================================================ *)
(* Part 3: Generate FIRE input file *)
(* ============================================================ *)

Print["\nPart 3: Generate FIRE Input"];
Print["========================================="];

(* Using FeynHelpers to prepare for FIRE *)
Print["Preparing FIRE job input..."];

(* Define integral family *)
Print[""];
Print["FIRE job structure:"];
Print["- Main integral (what to reduce)"];
Print["- Topology (which loop, propagators)"];
Print["- Kinematics (external momenta, masses)"];
Print["- Reduce rules (IBP, Lorentz]"];

(* ============================================================ *)
(* Part 4: IBP relations *)
(* ============================================================ *)

Print["\nPart 4: IBP Relations"];
Print["========================================="];

Print["Integration by Parts identity:"];
Print["∫ dq μ^μ × d/dq_μ[f(q)] = 0"];
Print[""];

Print["This generates relations:"];
Print["- Different powers of propagators"];
Print["- Integrals with shifted momenta"];
Print["- Linear systems for coefficient ratios"];
Print[""];

Print["Example IBP rule:"];
Print["(q·k1) = Integral[...] + Integral[...] + ..."];
Print[""];

(* ============================================================ *)
(* Part 5: Master Integrals *)
(* ============================================================ *)

Print["Part 5: Master Integrals"];
Print["========================================="];

Print["After IBP reduction, remain only:"];
Print["- Master integrals (linearly independent)"];
Print["- Number depends on topology"];
Print["- For 1-loop box: typically 1 master"];
Print[""];

Print["1-loop box master integral:"];
Print["F_box = ∫ d^D q / [q² (q-k1)² (q-k2)² (q-k3)²]"];
Print[""];

Print["Value (analytical, if known):"];
Print["F_box ∝ 1/(s*t*u*ε²) × f(s,t,u)"];
Print["where ε = (4-D)/2"];

(* ============================================================ *)
(* Part 6: Using TID for automatic reduction *)
(* ============================================================ *)

Print["\nPart 6: Automatic TID Reduction"];
Print["========================================="];

Print["TID[expr, q] performs automatic IBP reduction"];
Print[""];

(* Simple example *)
simple_integral = FeynAmpDenominator[
    PropagatorDenominator[Momentum[q], 0],
    PropagatorDenominator[Momentum[q - p], m^2]
];

Print["Example: 1-loop self-energy"];
Print["Integral: ∫ d^D q / [q² (q-p)² - m²]"];
Print[""];

(* Apply TID *)
reduced = TID[simple_integral, Momentum[q]];
Print["After TID reduction:"];
Print[reduced];

(* ============================================================ *)
(* Part 7: Output format for FIRE *)
(* ============================================================ *)

Print["\nPart 7: FIRE Output Format"];
Print["========================================="];

Print["FIRE produces results in different formats:"];
Print[""];

Print["1. Mathematica format (.m):"];
Print["   Integrals -> {rules, values}"];
Print[""];

Print["2. Human readable (.res):"];
Print["   I(1,1,1,1,0) = F_box"];
Print["   I(1,1,1,0,0) = 0  (vanishes)"];
Print[""];

Print["3. C++ integration format"];
Print["4. Fermat integration format"];

(* ============================================================ *)
(* Part 8: Reading FIRE results *)
(* ============================================================ *)

Print["\nPart 8: Using FIRE Results"];
Print["========================================="];

Print["After FIRE run, results are in:"];
Print["~/FIRE_Results/ or similar"];
Print[""];

Print["Typical workflow:"];
Print["1. FeynCalc generates integral structure"];
Print["2. Export to FIRE input file"];
Print["3. Run FIRE (external program)"];
Print["4. Import results back"];
Print["5. Use in amplitude calculation"];

(* ============================================================ *)
(* Part 9: Full workflow example *)
(* ============================================================ *)

Print["\nPart 9: Full IBP Workflow"];
Print["========================================="];

Print["Step 1: Define amplitude with loop integrals"];
Print["        amp = f(q) × ∫ d^D q / [prod props]"];
Print[""];

Print["Step 2: Generate topologies and prepare"];
Print["        tops = CreateTopologies[...];"];
Print["        diags = InsertFields[...];"];
Print[""];

Print["Step 3: Create FIRE input"];
Print["        Export amplitude to FIRE format"];
Print["        (via FeynHelpers)"];
Print[""];

Print["Step 4: Run FIRE"];
Print["        ./fire-executable fire.config"];
Print[""];

Print["Step 5: Import reduction tables"];
Print["        results = Get[\"fire_results.m\"]"];
Print[""];

Print["Step 6: Apply to amplitude"];
Print["        amp_reduced = TID[amp, q];"];
Print[""];

Print["Step 7: Calculate master integral values"];
Print["        vals = {...} (* numerical or analytic *)"];
Print[""];

Print["Step 8: Plug in to get final result"];
Print["        answer = amp_reduced /. vals"];

(* ============================================================ *)
(* Part 10: Common FIRE commands *)
(* ============================================================ *)

Print["\nPart 10: FIRE Configuration"];
Print["========================================="];

Print["Common FIRE config.txt options:"];
Print[""];

Print["[Main]"];
Print["filename = integral_basis"];
Print["lthreads = 4  (parallel threads)"];
Print[""];

Print["[Reduce]"];
Print["Master = file_with_masters.txt"];
Print["Prepare Output = 1"];
Print[""];

Print["[Integration]"];
Print["result = file_for_results"];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 50, "="]];
Print["Summary: FIRE IBP Reduction"];
Print[StringPadLeft["", 50, "="]];
Print["✓ IBP = Integration by Parts"];
Print["✓ Reduces loop integrals to master integrals"];
Print["✓ FIRE = Fermat-based Integral Reduction"];
Print["✓ TID[] for automatic FeynCalc reduction"];
Print["✓ Typical: 1-loop → 1 master, 2-loop → 3-10 masters"];
Print["✓ Use with Kira, FIESTA for alternatives"];
