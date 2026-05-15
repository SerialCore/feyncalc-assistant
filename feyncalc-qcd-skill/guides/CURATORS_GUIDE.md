# QCD Curator's Guide

## What This Is

**Intelligent navigation** mapping QCD physics problems to FeynCalc examples and guides.

When you describe a QCD calculation, this guide tells you:
- ✅ Which example to study
- ✅ Related examples for context
- ✅ Key QCD functions needed
- ✅ Color algebra patterns
- ✅ Common calculations and pitfalls

---

## QCD Fundamentals

### SU(3) Color Structure

**What**: Quark and gluon interactions governed by SU(3) gauge symmetry  
**Key Concept**: Color charges + gluon exchanges → QCD amplitudes

**Color Basics**:
- **Quarks**: 3 colors (red, green, blue)
- **Gluons**: 8 color combinations (3×3 - 1)
- **Coupling**: α_s = g²/(4π) running with Q² scale

**Essential Functions**:
```mathematica
SUNF[a, b, c]           (* SU(3) structure constants: f^abc *)
SUNDelta[a, b]          (* Kronecker delta in color *)
SUNTrace[expr]          (* Color trace *)
Casimir2Explicit[]      (* Convert Casimirs to explicit form *)
```

---

## Physics Problem → Example Mapping

### 1. Tree-Level Quark-Gluon Scattering

**What**: q + g → q + g elastic scattering  
**Why**: Simplest QCD process, shows color flow and t-channel dominance  
**Loop Order**: Tree-level  
**Key Physics**:
- t-channel gluon exchange
- Color flow: quark color unchanged, gluon exchanges color
- Amplitude: ~t-channel propagator
- Result: dσ/dt ∝ α_s² / t² with color factor

**Best Example**: `01-quark-gluon-scattering-tree.m`

**Related Examples**:
- `07-gluon-gluon-elastic.m` - Pure gluon scattering (more complex)
- `12-quark-gluon-elastic.m` - Alternative kinematics
- `11-quark-gluon-elastic-2.m` - Cross-check

**Key Functions Needed**:
```mathematica
SUNF[a, b, c]           (* Structure constants *)
SUNDelta[a, b]          (* Color orthogonality *)
SUNTrace[...]           (* Sum over colors *)
Casimir2Explicit[]      (* Simplify color factors *)
```

**Code Pattern**:
```mathematica
(* Define amplitude with color indices *)
amp = ... * SUNF[a1, a2, a3] * ...

(* Sum over colors *)
result = SUNTrace[amp * Transpose[amp]];
result = Casimir2Explicit[result];
```

**Color Flow Diagram**:
```
q(1) ----→ q(3)
     \    /
      g(2)------- g(4)
```
- Gluon 2 carries colors a,b
- Quark colors flow through: 1→3 with gluon interaction

**Cross Section**:
- At tree level: dσ/dt ∝ C_F α_s² / t²
- Casimir: C_F = 4/3 (quark color factor)

---

### 2. Tree-Level Pair Production: qq̄ → γ/g → e⁺e⁻

**What**: Quark annihilation into lepton pair  
**Why**: Fundamental process at colliders (Drell-Yan)  
**Loop Order**: Tree-level  
**Key Physics**:
- s-channel: quark-antiquark → virtual photon → leptons
- QCD: q q̄ → gluon → l⁺l⁻ (alternative)
- Amplitude: ~1/s (s-channel pole)

**Best Example**: `05-photon-quark-pair-prod.m` (QED version)  
**QCD Version**: `08-gluon-quark-pair-prod.m`

**Related**:
- `19-quark-pair-photon-prod.m`
- `18-muon-quark-pair-prod.m` (with muons)
- `23-quark-pair-muon-prod.m` (muon final state)

**Key Functions**:
```mathematica
SetMandelstamVariables[]  (* 2→2 kinematics *)
SUNF, SUNDelta           (* Color structure *)
DiracTrace[]             (* Fermion traces *)
SUNTrace[]               (* Color sums *)
```

**Amplitude Structure**:
- Exchange: propagator ∝ 1/(s - m²_gluon)
- For QCD gluon: massless → 1/s divergence
- Coupled to 3 independent colors

---

### 3. One-Loop Self-Energy: Quark

**What**: Virtual quark loop correction to propagator  
**Why**: Running coupling α_s, mass renormalization  
**Loop Order**: 1-loop  
**Key Physics**:
- Loop: q in, q out (same flavor)
- Contributes to: quark mass, wave function renormalization
- Result: Σ(p²) = polynomial + poles

**Best Example**: `29-quark-self-energy.m`

**Related**:
- `24-ghost-self-energy.m` (Faddeev-Popov ghosts)
- `28-gluon-self-energy.m` (gluon self-energy, more complex)
- `26-gluon-self-energy-background.m` (background field method)

**Key Functions**:
```mathematica
OneLoop[]               (* 1-loop evaluation *)
Integral[]              (* Loop integral structure *)
FeynAmpDenominator[]    (* Loop propagators *)
OneLoopSimplify[]       (* Simplify 1-loop results *)
FIREBurn[]              (* IBP reduction *)
```

**Self-Energy Diagram**:
```
p →→→ p'
  \   /
   \ /
    ●------- q loop -------●
```

**Renormalization**:
- Bare mass: m₀ = m_r + δm (counter-term)
- Wave function: Z = 1 + δZ (counter-term)
- Result: physical m, α_s at scale Q

---

### 4. One-Loop Vertex: Quark-Gluon

**What**: Virtual gluon correction to quark-gluon interaction  
**Why**: Running coupling, anomalous dimensions  
**Loop Order**: 1-loop  
**Key Physics**:
- Vertex: q̄γ^μ T^a q at tree level
- 1-loop: adds box, triangle, bubble corrections
- Result: Γ^μ(p, p') = form factors × γ^μ

**Challenges**:
- Complex color algebra with structure constants
- Multiple topologies (box, triangle, bubble)
- Infra-red divergences (when external quark soft)

**IBP Reduction**:
Use FIRE to reduce to Master Integrals:
- Box integral I_box (most singular)
- Triangle integrals I_tri1, I_tri2, ...
- Bubble integrals I_bubble

**Example Structure**:
```mathematica
(* Full 1-loop vertex *)
Γ_μ = γ^μ + correction_terms

(* Separated by topology *)
correction = c1 * I_box + c2 * I_tri + c3 * I_bubble + ...
```

---

### 5. Two-Loop Renormalization

**What**: Next-order corrections needed for precision physics  
**Why**: Running α_s, mass anomalous dimensions  
**Loop Order**: 2-loop  
**Key Physics**:
- Multiple scales and topologies
- 1/ε² and 1/ε poles appear
- Requires IBP reduction systems

**Examples**:
- `30-qcd-1loop-renormalization.m` (1-loop renormalization)
- `31-qcd-1loop-renormalization-massless.m` (massless limit)
- `32-ghost-2loop-self-energy.m` (2-loop ghost)
- `33-gluon-higgs-2loop.m` (gluon-Higgs vertex, 2-loop)
- `34-gluon-2loop-self-energy.m` (2-loop gluon)

**Computation Strategy**:
1. Generate diagrams (FeynArts)
2. Convert to FeynCalc (FCFAConvert)
3. Reduce with FIRE/Kira (IBP relations)
4. Evaluate master integrals (LoopTools, FIESTA)
5. Extract α_s contributions (poles, logs)

---

### 6. Color Flows & Gauge Theory

**What**: Understanding color structure in amplitudes  
**Why**: Color dictates leading/subleading contributions  
**Key Concepts**:
- **Color flow**: Which gluons connect which quarks
- **Leading color**: N_c → ∞ dominance
- **Planar** vs **Non-planar** diagrams

**Example Processes**:
- `13-quark-quark-elastic-same.m` - Same-flavor scattering
- `15-quark-quark-elastic-same.m` - Different kinematics
- `17-quark-quark-elastic-diff.m` - Different flavors

**Color Counting**:
- **Quark color**: 3 states
- **Gluon color**: 8 states
- **In amplitude**: ∝ 1/N_c for certain channels

**Common Patterns**:
```mathematica
(* Color factors in cross section *)
N_c = 3;           (* SU(3) group *)
T_R = 1/2;         (* Fundamental rep trace *)
C_F = 4/3;         (* Fundamental Casimir *)
C_A = 3;           (* Adjoint Casimir *)

(* Leading-order color-dressed amplitude *)
|M|² ∝ C_A² + (C_A/N_c)² + ...
```

---

## Quick Reference: QCD Functions

| Function | Purpose | Example |
|----------|---------|---------|
| `SUNF[a, b, c]` | Structure constant f^abc | Color triple vertex |
| `SUNDelta[a, b]` | Color delta function δ^ab | Propagator contraction |
| `SUNTrace[expr]` | Sum over color indices | Color-dress amplitude |
| `Casimir2Explicit[]` | N_c → explicit | Leading order |
| `SetMandelstamVariables[]` | Kinematics setup | Any process |
| `FeynAmpDenominator[]` | Loop structure | Multi-loop |
| `OneLoopSimplify[]` | 1-loop reduction | 1-loop evaluation |

---

## Running Coupling α_s

**Definition**: α_s(Q²) = g²/(4π) at scale Q

**Running Formula** (1-loop):
```
α_s(Q²) = α_s(μ²) / (1 + β₀ ln(Q²/μ²))

β₀ = (11 N_c - 2 N_f) / (12π)  for N_f < 5
```

**In FeynCalc**: Set α_s value numerically in amplitude.

**Example**:
```mathematica
alpha_s = 0.118;        (* at Q = M_Z *)
mu = 91.2;              (* Z mass *)
Q = 10.0;               (* Your scale *)

(* Evolve *)
alpha_s_Q = alpha_s / (1 + (33 - 2*5)/(12*Pi) * Log[Q^2/mu^2]);
```

---

## Troubleshooting QCD Calculations

| Problem | Cause | Solution |
|---------|-------|----------|
| Color indices undefined | Not using SUNF/SUNDelta | Define explicitly or use SUNTrace |
| Wrong color factor | Forgot to sum colors | Use `SUNTrace[amp*Adj[amp]]` |
| Divergent 1-loop | Forgot dimensional regularization | Use FeynHelpers with ε expansion |
| IBP fails to converge | Linearly dependent propagators | Use ApartFF first |
| Memory overflow | Too many diagrams | Parallelize or reduce loop order |

---

## Learning Path

### Beginner (4-6 hours)
1. Read this guide section 1-3
2. Run example `01-quark-gluon-scattering-tree.m`
3. Understand color factors in cross section
4. Try varying masses/kinematics

### Intermediate (8-12 hours)
1. Run tree-level pair production examples
2. Implement one tree-level QCD process yourself
3. Learn SU(3) color algebra
4. Compute one cross section

### Advanced (16+ hours)
1. Study 1-loop examples (self-energy, vertex)
2. Learn IBP reduction with FIRE
3. Implement 1-loop calculation
4. Compare with published results

---

## Resources

- **Examples**: `feyncalc-qcd-skill/examples/` (34 files)
- **Templates**: `feyncalc-qcd-skill/templates/TEMPLATE-qcd-amplitude.m`
- **Functions**: `feyncalc-qcd-skill/references/QCD_FUNCTIONS_GUIDE.md`
- **Tools**: `feyncalc-tools-skill/references/TOOL_SELECTION_GUIDE.md` (FIRE, Kira, etc.)
- **QCD Resources**: PDG Review of Particle Physics (QCD section)

---

**Last Updated:** May 2026  
**Level:** Intermediate to Advanced  
**Estimated Learning Time:** 16-24 hours for full mastery
