# FeynCalc Core Skill - Curator's Guide

## What This Is

**Navigation system** for learning FeynCalc's fundamental operations.

When you're starting with FeynCalc or have a basic calculation need, this guide tells you:
- ✅ Which example to study
- ✅ Related concepts
- ✅ Key functions to master
- ✅ Common patterns
- ✅ Troubleshooting tips

---

## Core Concepts → Examples Mapping

### 1. Four-Vector Algebra & Scalar Products

**What**: Lorentz invariant products between 4-vectors  
**Why**: Foundation of all QFT calculations - invariant masses, momentum transfers, etc.  
**Examples**: 
- **01-lorentz-vectors-metrics.m** - Full coverage of 4-vector operations

**Key Physics**:
- Minkowski metric: g^μν = diag(1, -1, -1, -1)
- Scalar product: p₁·p₂ = p₁⁰p₂⁰ - **p₁·p₂** (vectors)
- On-shell: p² = m² for physical particles

**Essential Functions**:
```mathematica
SetMandelstamVariables[]  (* Define s, t, u *)
ScalarProduct[p, q]       (* p·q *)
Pair[LorentzIndex[μ], LorentzIndex[ν]] (* g^μν *)
Contract[]                (* Index contraction *)
```

**Code Pattern**:
```mathematica
<< FeynCalc`
FCClearScalarProducts[];

(* Define particles *)
ScalarProduct[p1, p1] = 0;      (* photon *)
ScalarProduct[p2, p2] = m^2;    (* electron *)
ScalarProduct[p1, p2] = (s - 0 - m^2)/2;  (* from Mandelstam *)

(* Compute *)
amp = p1·p2 + m^2;
```

**Common Pitfalls**:
- ❌ Forgetting FCClearScalarProducts[] at start
- ❌ Mixing vector notation (p) with Lorentz indices
- ❌ Not defining all needed scalar products upfront

---

### 2. Dirac Matrices & Spinor Algebra

**What**: γ-matrices, spinor objects, Fierz identities  
**Why**: Essential for fermionic processes (electrons, muons, quarks)  
**Examples**:
- **02-dirac-spinors.m** - Comprehensive Dirac matrix operations

**Key Physics**:
- Clifford algebra: {γ^μ, γ^ν} = 2g^{μν}
- Trace theorems: Tr[γ^μ γ^ν ...] = automatic in FeynCalc
- Spinor chains: ū(p₂)γ^μu(p₁) represented as spinor objects

**Essential Functions**:
```mathematica
DiracMatrix[μ]           (* γ^μ *)
DiracTrace[expr]         (* Compute Dirac traces *)
Spinor[p, m, +1]         (* Positive chirality spinor *)
Spinor[p, m, -1]         (* Negative chirality spinor *)
DiracGamma[5]            (* γ⁵ for chirality *)
ChiralityProjector[±]    (* (1±γ⁵)/2 *)
```

**Code Pattern**:
```mathematica
<< FeynCalc`

(* Spinor trace: Tr[ū_2 γ^μ u_1 ū_1 γ^ν u_2] *)
DiracTrace[
  Spinor[-p2, m_e, 1] . DiracMatrix[μ] . Spinor[p1, m_e, 1] .
  Spinor[-p1, m_e, 1] . DiracMatrix[ν] . Spinor[p2, m_e, 1]
]

(* Simplifies automatically to scalar expressions *)
```

**Common Pitfalls**:
- ❌ Forgetting Spinor arguments (momentum, mass, chirality)
- ❌ Mixing Spinor with DiracMatrix incorrectly
- ❌ Not using DiracTrace for loop calculations

---

### 3. Kinematics & Mandelstam Variables

**What**: Setting up kinematic structures for processes  
**Why**: Every process needs well-defined kinematics  
**Examples**:
- **03-kinematics-setup.m** - Full kinematics workflow

**Key Physics**:
- Mandelstam vars: s = (p₁+p₂)², t = (p₁-p₃)², u = (p₁-p₄)²
- Conservation: s + t + u = Σmᵢ²
- On-shell: p² = m² for external particles

**Essential Functions**:
```mathematica
SetMandelstamVariables[s, t, u, p1, p2, p3, p4, m1, m2, m3, m4]
ScalarProduct[]          (* Set specific products *)
MandelstamReduce[]       (* Use Mandelstam identities *)
MomentumCombine[]        (* Combine momentum expressions *)
```

**Code Pattern**:
```mathematica
(* 1. Define process *)
(* p1 + p2 → p3 + p4, all on-shell *)

(* 2. Set Mandelstam *)
SetMandelstamVariables[s, t, u, p1, p2, p3, p4, m1, m2, m3, m4];

(* 3. Use in amplitude *)
amp = FVD[p1, μ] FVD[p3, μ] / t;  (* t-channel exchange *)
```

**Common Pitfalls**:
- ❌ Forgetting mass definitions
- ❌ Not conserving momentum properly
- ❌ Using wrong Mandelstam variable for channel

---

### 4. Data Structures & FeynCalc Objects

**What**: Internal representation of amplitudes, tensors, colors  
**Why**: Necessary to work with FeynCalc output and manipulate expressions  
**Examples**:
- **04-data-structures.m** - FeynCalc objects and structure manipulation

**Key Structures**:
- **LorentzIndex[μ]** - Named Lorentz index
- **CartesianIndex[i]** - Spatial index (3D)
- **SUNIndex[a]** - Color index (QCD)
- **FeynAmpDenominator** - Loop propagators

**Essential Functions**:
```mathematica
LorentzIndex[μ]          (* Named Lorentz index *)
CartesianIndex[i]        (* Spatial index *)
Contract[expr]           (* Contract all indices *)
Collect2[expr, var]      (* Smart collection *)
FCRenameDummyIndices[]   (* Standardize indices *)
FeynAmpDenominator[]      (* Loop structure *)
```

**Code Pattern**:
```mathematica
(* Contract indices in amplitude *)
amp = ... (expressions with indices)
result = Contract[amp];

(* Work with loop structures *)
loop = FeynAmpDenominator[
  PropagatorDenominator[k, m1^2],
  PropagatorDenominator[k+p, m2^2]
];
```

**Common Pitfalls**:
- ❌ Leaving uncontracted indices (will give errors)
- ❌ Not using Contract[] before final results
- ❌ Confusing different index types

---

## Quick Reference Table

| Concept | Main Function | Example Use |
|---------|---------------|-------------|
| 4-vectors | `FVD[p, μ]` | Amplitude numerator |
| Scalar product | `SPD[p, q]` | Invariant mass |
| Dirac matrix | `DiracMatrix[μ]` | Spinor amplitude |
| Spinor | `Spinor[p, m, ±]` | Fermion wave function |
| Lorentz index | `LorentzIndex[μ]` | Tensor index |
| Contract | `Contract[expr]` | Simplify indices |
| Mandelstam | `SetMandelstamVariables[]` | Setup kinematics |

---

## Learning Path

### Level 1: Basics (1-2 hours)
1. Run **01-lorentz-vectors-metrics.m**
2. Understand `FVD`, `SPD`, `Contract`
3. Try modifying example with different masses

### Level 2: Spinors (2-3 hours)
1. Run **02-dirac-spinors.m**
2. Understand `Spinor`, `DiracMatrix`, `DiracTrace`
3. Try computing simple fermion traces

### Level 3: Amplitudes (3-4 hours)
1. Run **03-kinematics-setup.m**
2. Set up your own process kinematics
3. Build simple tree-level amplitude

### Level 4: Advanced (4+ hours)
1. Run **04-data-structures.m**
2. Understand loop structures
3. Combine all concepts for complex calculations

---

## Common Workflow

```mathematica
(* Step 1: Initialize *)
<< FeynCalc`
FCClearScalarProducts[];
$FeynCalcStartupMessages = False;

(* Step 2: Define kinematics *)
SetMandelstamVariables[s, t, u, p1, p2, p3, p4, m_e, m_e, m_e, m_e];

(* Step 3: Build amplitude *)
amp = FVD[p1, μ] FVD[p3, μ] / t + FVD[p1, μ] FVD[p4, μ] / u;

(* Step 4: Contract indices *)
amp = Contract[amp];

(* Step 5: Simplify *)
amp = ExpandAll[amp] // Simplify;

(* Step 6: Get result *)
Print[amp];
```

---

## Troubleshooting

| Problem | Cause | Solution |
|---------|-------|----------|
| "Index ... appears more than twice" | Uncontracted indices | Use `Contract[expr]` |
| Wrong Dirac trace result | Dimension mismatch | Specify dimension (D or 4) explicitly |
| Scalar products undefined | Not set up | Use `SetMandelstamVariables[]` |
| Spinor errors | Wrong arguments | Check: Spinor[p, mass, chirality] |
| Memory error | Expression too large | Use `Collect2[]` to collect terms |

---

## Resources

- **Examples**: All files in `feyncalc-core-skill/examples/`
- **Templates**: `feyncalc-core-skill/templates/TEMPLATE-basic-amplitude.m`
- **Functions**: `feyncalc-core-skill/references/CORE_FUNCTIONS_REFERENCE.md`
- **Full FeynCalc docs**: http://www.feyncalc.org/

---

**Last Updated:** May 2026  
**Level:** Beginner to Intermediate
