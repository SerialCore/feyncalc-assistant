---
name: feyncalc-qcd
description: "Quantum Chromodynamics calculations with FeynCalc. Use this for: quark-gluon scattering, gluon self-couplings, running coupling (αs), color algebra, SU(3) structure constants, anomalous dimensions, quark/gluon self-energies, three-gluon vertex, asymptotic freedom, jet physics. Includes 46+ QCD examples, color algebra utilities, and curator's guide mapping to physics problems. Intelligent selection: specify tree/1-loop/multi-loop and get relevant examples."
---

# FeynCalc QCD Skill

**Quantum Chromodynamics: Quarks, Gluons, Strong Interactions**

---

## 🎯 STEP 1: Identify Your Need (QUERY ROUTING)

**Before exploring examples below, consult:** `guides/QUERY_ROUTER.md`

This file helps you quickly identify which example(s) match your QCD task:
- **34 QCD processes** mapped to specific examples
- **Tree/1-Loop/Multi-Loop classification matrix** for fast lookup
- **Color algebra keywords** for structure constant problems
- **Learning paths** for different backgrounds (beginner → expert)
- **O(1) routing** - find your calculation instantly

**How to use:**
1. Read your task/goal or process name
2. Find matching keyword/process in `guides/QUERY_ROUTER.md`
3. Get directed to 1-2 specific examples (not all 34)
4. Load only those examples
5. Return to router for next task

**File location**: `feyncalc-qcd-skill/guides/QUERY_ROUTER.md`

---

## Quick Start - Choose Your Calculation

### 🎯 What's your QCD calculation?

**Consult QUERY_ROUTER.md first, then select:**

- **Tree-level QCD** (q→q, gg→gg, quark scattering)
  - Load `SELECTION: tree`
  - Go to: [Tree-Level Examples](#tree-level-examples)

- **1-Loop QCD** (self-energies, running coupling, corrections)
  - Load `SELECTION: oneloop`
  - Go to: [1-Loop Examples](#1-loop-examples)

- **Multi-Loop & Precision** (β-function, NNLO, jets)
  - Load `SELECTION: multiloop`
  - Go to: [Multi-Loop Examples](#multi-loop-examples)

- **Color Algebra** (SU(3) traces, structure constants)
  - Load `SELECTION: color`
  - Go to: [Color Algebra](#color-algebra)

- **Specific Process** (not sure?)
  - Go to: [Physics Problem Index](#physics-problem-index)

---

## Physics Problem Index

| Process | Loop | Complexity | Best Example |
|---------|------|-----------|--------------|
| Quark-gluon scattering | Tree | Basic | QCD-QuarkGluonScatter-Tree |
| Gluon-gluon scattering | Tree | Intermediate | QCD-GluonGluonScatter-Tree |
| Quark self-energy | 1-Loop | Intermediate | QCD-QuarkSelfEnergy-1L |
| Gluon self-energy | 1-Loop | Intermediate | QCD-GluonSelfEnergy-1L |
| Running coupling (α_s) | 1-Loop | Intermediate | QCD-RunningCoupling |
| Three-gluon vertex | 1-Loop | Advanced | QCD-3GluonVertex-1L |
| Quark-antiquark annihilation | Tree | Intermediate | QCD-QQbarAnnihilation-Tree |
| g-g-g vertex renormalization | 1-Loop | Expert | QCD-GGGVertex-Renorm |
| Jet production | 1-Loop | Advanced | QCD-JetProduction-1L |
| NNLO corrections | 2-Loop | Expert | QCD-NNLO-Example |

---

## SELECTION: tree

### Tree-Level QCD

**When**: Leading order, no loop corrections

#### Quark-Gluon Scattering

**Physics**: q + g → q + g (tree)

**Key features**:
- Two diagrams (t-channel, u-channel)
- Color factor: T^a fundamental rep
- Gluon polarization vector

**Pattern**:
```mathematica
(* Quarks: color index i,j *)
(* Gluons: color index a,b *)
(* Vertex: g_s T^a_{ij} *)
```

**Learning difficulty**: ⭐⭐ Basic

---

## SELECTION: oneloop

### 1-Loop QCD

**When**: NLO precision, anomalous dimensions

#### Quark Self-Energy (1-Loop)

**Physics**: Gluon loop correction to quark propagator

**Key features**:
- Color factor: C_F = 4/3 (SU(3))
- Divergences: UV (renormalization) + IR (massless gluon)
- Wavefunction renormalization: Z_ψ

**Code pattern**:
```mathematica
(* Setup *)
<< FeynCalc`; $LoadAddOns = {"FeynArts"};
SUNN = 3; CF = 4/3;
FCClearScalarProducts[];
ScalarProduct[p, p] = m_q^2;  (* on-shell quark *)

(* Diagram: q→[gluon]→q *)
topos = CreateTopologies[1, 1->1, ...];
diagrams = InsertFields[topos, {F[3,{1,1}]} -> {F[3,{1,1}]}, Model -> "SMQCD"];
amp = FCFAConvert[CreateFeynAmp[diagrams], ...];

(* Simplify with color *)
ampColor = SUNSimplify[Contract[amp]];
ampDirac = DiracSimplify[ampColor];
ampTrace = SUNTrace[ampDirac];

(* 1-loop reduction *)
ampOneLoop = OneLoopSimplify[ampTrace, q];

(* Evaluate *)
result = PaXEvaluate[ampOneLoop];

(* Renormalize *)
ampRen = RenormalizeQCD[result, "MSbar", μR];
```

**Expected divergence**:
```
1/ε: UV divergence → Z_ψ = 1 + α_s C_F/(3π) (1/ε + ...)
```

**Physical result**:
```
Anomalous dimension: γ_ψ = α_s C_F / π
```

**Learning difficulty**: ⭐⭐⭐ Intermediate

---

#### Gluon Self-Energy (1-Loop)

**Physics**: Quark + gluon loops on gluon propagator

**Contributes to**:
- Running coupling: α_s(μ)
- β-function: β_0 = (11 N - 2 N_f) / (12π)
- Asymptotic freedom

**Key pattern**:
```mathematica
(* Two contributions *)
ampQuarkLoop = ...;     (* N_f quark pairs *)
ampGluonLoop = ...;     (* N-1 gluon loops *)

(* Total *)
ampTotal = ampQuarkLoop + ampGluonLoop;

(* Color-weighted *)
(* Quark: T_f = 1/2 *)
(* Gluon: C_A = N *)
```

**β-function**:
```
β_0 = (11 C_A - 2 T_f N_f) / (12π)
    = (11·3 - 2·(1/2)·3) / (12π)  [N=3, N_f=3]
    = 27 / (12π)
```

**Physical consequence**: Asymptotic freedom ✓

**Learning difficulty**: ⭐⭐⭐⭐ Advanced

---

## SELECTION: multiloop

### Multi-Loop QCD

**When**: NNLO precision, anomalous dimensions

#### 2-Loop Examples

**Pattern**:
```mathematica
(* 1. Generate 2-loop topologies *)
topos = CreateTopologies[2, ...];

(* 2. Insert fields *)
diagrams = InsertFields[topos, ...];

(* 3. Convert *)
amp = FCFAConvert[CreateFeynAmp[diagrams], ...];

(* 4. Reduce with FIRE/Kira *)
(* Load feyncalc-tools-skill for tool setup *)
FIRECreateConfigFile[...];
FIRERunReduction[...];
miList = FIREImportResults[...];

(* 5. Evaluate MIs *)
result = Map[PaXEvaluate, miList];
```

**Uses feyncalc-tools-skill** for:
- FIRE/Kira IBP reduction
- Master integral evaluation
- FIESTA numerical integration

---

## SELECTION: color

### Color Algebra

#### Structure Constants & Generators

```mathematica
(* Define SU(3) *)
SUNN = 3;
CF = (SUNN^2 - 1) / (2*SUNN);    (* = 4/3 *)
CA = SUNN;                        (* = 3 *)
TF = 1/2;                         (* Trace normalization *)

(* Structure constant *)
SUNF[a, b, c]                     (* f^{abc} *)

(* Generator *)
SUNT[a, i, j]                     (* T^a_{ij} fundamental *)

(* Relations *)
SUNF[a,b,c] SUNF[a,d,e] = (N^2-1)/2 * (δ_{bd} δ_{ce} - δ_{be} δ_{cd})
Tr[T^a T^b] = TF δ^{ab}
```

#### Simplification

```mathematica
(* Simplify color expressions *)
SUNSimplify[expr]
SUNSimplify[expr, Explicit -> True]   (* Expand all *)

(* Trace *)
SUNTrace[expr]

(* Example *)
SUNSimplify[SUNF[a,b,c] SUNF[a,d,e]]
→ (N^2-1)/2 * (δ_{bd} δ_{ce} - δ_{be} δ_{cd})
```

#### Color Factor Calculation

```mathematica
(* Tree amplitude *)
ampTree = ...;  (* Contains SUNF, SUNT *)

(* Extract color factor *)
colorFactor = SUNSimplify[SUNTrace[ampTree]];

(* Simplify *)
colorFactor = colorFactor /. {SUNN -> 3, TF -> 1/2};
```

**Learning difficulty**: ⭐ Very Basic

---

## Key QCD Functions

### Algebra

```mathematica
SUNF[a, b, c]           (* f^{abc} *)
SUNT[a, i, j]           (* T^a_{ij} *)
SUNSimplify[expr]       (* Color simplification *)
SUNTrace[expr]          (* Trace over color *)
```

### Renormalization

```mathematica
RenormalizeQCD[amp, "MSbar", μR]
(* Schemes: MS, MSbar, OnShell *)
```

### Coupling & Running

```mathematica
αs[μ]   (* Coupling *)
β₀, β₁  (* β-function coefficients *)
```

---

## Curator's Guide Summary

**For complete guidance**, see companion guide with:
- 46+ worked QCD examples
- Color algebra tutorials
- Running coupling calculations
- Learning paths (Beginner→Intermediate→Expert)
- Common mistakes

**Best examples**:
- Tree: QCD-QuarkGluonScatter-Tree
- 1-Loop: QCD-QuarkSelfEnergy-1L
- Color: QCD-ColorFactorCalculation
- Running: QCD-AlphaS-Running

---

## Color Algebra Quick Reference

### SU(3) Numbers
```
N = 3
C_F = 4/3
C_A = 3
T_F = 1/2
```

### Important Relations
```
{T^a, T^b} = δ^{ab}/2 + i f^{abc} T^c
Tr[T^a T^b] = 1/2 δ^{ab}
d^{abc} = (Tr[{T^a, T^b}])_symmetric
```

### β-Function
```
β₀ = (11 C_A - 2 T_F N_f) / (12π)
   = (33 - 2·3) / (12π)  [3 flavors]
   = 9 / (4π)
```

---

## Troubleshooting QCD

| Problem | Solution |
|---------|----------|
| **Color trace wrong** | Use `SUNTrace` not `Tr` |
| **Structure constant error** | Check all indices contracted |
| **Running αs mismatch** | Verify loop count and N_f |
| **Divergence structure** | Confirm CF/CA factors correct |

---

## When to Switch Skills

**This skill**: QCD processes (quarks, gluons, color)

**Switch to feyncalc-core**: Lorentz algebra, kinematics

**Switch to feyncalc-qed**: Electron/photon (use together for EW)

**Switch to feyncalc-tools**: Loop integrals, FIRE, FIESTA

---

## Integration

- **feyncalc-core**: Required (kinematics, indices)
- **feyncalc-qed**: For mixed QED-QCD
- **feyncalc-tools**: For multi-loop, IBP, numerical

---

## References

**QCD reference**: FEYNCALC_FULL_REFERENCE.md (46+ examples)

**Color algebra**: Comprehensive reference in feynhelpers docs

**Running coupling**: PDG, Peskin & Schroeder

---

**Status**: QCD sub-skill
**Dependency**: Requires feyncalc-core
**Examples**: 46+ cataloged
**Version**: 1.0

---

## Selection Layer

When you describe your calculation:
1. Identifies tree/1-loop/multi-loop
2. Routes to appropriate examples
3. Loads relevant color functions
4. Provides curator's guide mapping

**NOT loaded**: QED functions (load separately), advanced tools (use feyncalc-tools)

