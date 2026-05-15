(*
FeynCalc Core Skill: Lorentz Vectors and Metric Tensors
Example 1: Foundation of 4-vector algebra in FeynCalc

This example demonstrates:
- 4-dimensional Lorentz vectors FV[]
- Scalar products SP[]
- Metric tensors MT[]
- D-dimensional extensions for regularization
- Basic contractions
*)

(* Load FeynCalc *)
<< FeynCalc`

(* ============================================================ *)
(* Part 1: Basic Lorentz Vectors *)
(* ============================================================ *)

Print["Part 1: Basic Lorentz Vectors"];
Print["========================================="];

(* Define a 4-vector: p^μ *)
vector_p = FV[p, μ];
Print["4-vector p^μ: ", vector_p];

(* Another 4-vector: q^μ *)
vector_q = FV[q, μ];
Print["4-vector q^μ: ", vector_q];

(* ============================================================ *)
(* Part 2: Scalar Products *)
(* ============================================================ *)

Print["\nPart 2: Scalar Products"];
Print["========================================="];

(* Scalar product: p·q = p^μ q_μ *)
scalar_prod_pq = SP[p, q];
Print["p·q = ", scalar_prod_pq];

(* Self-product: p·p = p^2 (mass-squared on-shell) *)
scalar_prod_pp = SP[p, p];
Print["p·p = p^2 = ", scalar_prod_pp];

(* ============================================================ *)
(* Part 3: Metric Tensor *)
(* ============================================================ *)

Print["\nPart 3: Metric Tensor"];
Print["========================================="];

(* Metric tensor g^{μν} *)
metric_uu = MT[μ, ν];
Print["g^{μν}: ", metric_uu];

(* Raising/lowering indices *)
Print["g_{μν} (lower indices): ", MT[μ, ν]];

(* ============================================================ *)
(* Part 4: Index Contraction *)
(* ============================================================ *)

Print["\nPart 4: Index Contraction"];
Print["========================================="];

(* Product of two 4-vectors *)
product = FV[p, μ] * FV[q, μ];
Print["FV[p,μ] * FV[q,μ] before contraction: ", product];

(* Contract dummy indices *)
contracted = Contract[product];
Print["After Contract[]: ", contracted];

(* Self-product contraction *)
self_product = FV[p, μ] * FV[p, μ];
Print["FV[p,μ] * FV[p,μ] before contraction: ", self_product];

self_contracted = Contract[self_product];
Print["After Contract[]: ", self_contracted];

(* ============================================================ *)
(* Part 5: Scalar Product Definition *)
(* ============================================================ *)

Print["\nPart 5: Defining Scalar Products"];
Print["========================================="];

(* Clear any previous definitions *)
FCClearScalarProducts[];

(* Define on-shell conditions *)
ScalarProduct[p, p] = m_p^2;
ScalarProduct[q, q] = m_q^2;

Print["Set: SP[p,p] = m_p^2"];
Print["Set: SP[q,q] = m_q^2"];

(* Use Mandelstam variables *)
ScalarProduct[p, q] = s/2;
Print["Set: SP[p,q] = s/2"];

(* Now contractions use these *)
expr = FV[p, μ] * FV[p, μ];
result_with_defs = Contract[expr];
Print["FV[p,μ] * FV[p,μ] with definitions: ", result_with_defs];

expr2 = FV[p, μ] * FV[q, μ];
result_with_defs2 = Contract[expr2];
Print["FV[p,μ] * FV[q,μ] with definitions: ", result_with_defs2];

(* ============================================================ *)
(* Part 6: D-Dimensional Vectors (Regularization) *)
(* ============================================================ *)

Print["\nPart 6: D-Dimensional Vectors"];
Print["========================================="];

(* D-dimensional vectors for dimensional regularization *)
vector_d = FVD[p, μ];
Print["D-dimensional vector FVD[p,μ]: ", vector_d];

(* D-dimensional scalar product *)
scalar_prod_d = SPD[p, q];
Print["D-dimensional SP[p,q]: ", scalar_prod_d];

(* D-dimensional metric *)
metric_d = MTD[μ, ν];
Print["D-dimensional metric MTD[μ,ν]: ", metric_d];

(* ============================================================ *)
(* Part 7: Epsilon-Component (D = 4 - 2ε) *)
(* ============================================================ *)

Print["\nPart 7: Epsilon Components"];
Print["========================================="];

(* ε-component vectors *)
vector_e = FVE[p, μ];
Print["ε-component FVE[p,μ]: ", vector_e];

(* Relation: FVD = FV + FVE *)
Print["Relation: FVD[p,μ] = FV[p,μ] + FVE[p,μ]"];

(* ============================================================ *)
(* Part 8: Complex Contraction Example *)
(* ============================================================ *)

Print["\nPart 8: Complex Contraction"];
Print["========================================="];

(* Clear definitions for fresh calculation *)
FCClearScalarProducts[];
ScalarProduct[k1, k1] = 0;   (* on-shell photon *)
ScalarProduct[k2, k2] = 0;   (* on-shell photon *)
ScalarProduct[k1, k2] = s/2;

(* Polarization vectors *)
expr_complex = FV[k1, μ] * FV[k1, ν] * FV[k2, μ];
Print["Expression: FV[k1,μ] * FV[k1,ν] * FV[k2,μ]"];
Print["Before: ", expr_complex];

contracted_complex = Contract[expr_complex];
Print["After Contract: ", contracted_complex];

(* ============================================================ *)
(* Part 9: Expanding Scalar Products *)
(* ============================================================ *)

Print["\nPart 9: Expanding Scalar Products"];
Print["========================================="];

(* Expression with scalar products *)
expr_sp = (SP[p, q] + SP[p, p])^2;
Print["Expression: (SP[p,q] + SP[p,p])^2"];
Print["Expanded: ", Expand[expr_sp]];

(* ============================================================ *)
(* Summary *)
(* ============================================================ *)

Print["\n" <> StringPadLeft["", 41, "="]];
Print["Summary: Lorentz Vectors & Metrics"];
Print[StringPadLeft["", 41, "="]];
Print["✓ FV[p,μ]: 4-vector components"];
Print["✓ SP[p,q]: Scalar products"];
Print["✓ MT[μ,ν]: Metric tensor"];
Print["✓ Contract[]: Automatic index contraction"];
Print["✓ FVD, SPD, MTD: D-dimensional versions"];
Print["✓ FVE, SPE, MTE: ε-component versions"];
Print["✓ ScalarProduct[]: Define kinematics"];
