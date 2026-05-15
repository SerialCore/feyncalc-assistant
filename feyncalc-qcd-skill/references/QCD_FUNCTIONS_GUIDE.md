# FeynCalc QCD Skill - Functions Reference

**QCD-specific functions, color algebra, and operations**

---

## QCD Particle Fields

### F[3, {g, i}]
**Quark field**
- g = generation (1,2,3 for u,c,t or d,s,b)
- i = color index (implicit in FeynArts)
- Fundamental representation: 3 colors

### -F[3, {g, i}]
**Anti-quark field**
- Opposite color flow
- Same generation as quark

### V[5], V[6], V[7]
**Gluon field**
- Massless vector boson
- Adjoint representation: 8 colors
- All QCD interactions

---

## Color Algebra

### SUNF[a, b, c]
**SU(3) Structure constant f^{abc}**
- Antisymmetric: f^{abc} = -f^{bac}
- Normalization: Σ_a f^{abc}f^{adc} = 3δ^{bd}
- Usage:
```mathematica
Tr[SUNF[a,b,c] * ...]
```

### SUNDelta[i, j]
**Color delta function δ^{ij}**
- Orthonormality of colors
- δ^{ii} = 3 (for SU(3))

### Casimir Operators

```mathematica
CF = 4/3    (* Fundamental representation, Casimir *)
CA = 3      (* Adjoint representation *)
TR = 1/2    (* Trace normalization *)
```

**Usage:**
- β-function: β_0 = (11 C_A - 2 n_f T_R)
- Anomalous dimensions: γ ∝ C_F

---

## QCD Couplings

### SMP["g_s"]
**Strong coupling constant**
- αs = g_s²/(4π)
- Running: α_s(μ²) depends on renormalization scale

### SMP["α_s"]
**Strong coupling fine structure**
- Alternative notation: α_s(M_Z) ≈ 0.118

---

## QCD-Specific Operations

### SetMandelstam[...]
**Identical to QED, but for QCD particles**
```mathematica
SetMandelstam[s,t,u, p1,p2,-k1,-k2, 0,0,0,0]
(* massless for q,g *)
```

### FermionSpinSum[expr]
**Sum over quark spins (2 for each quark)**
- ExtraFactor for averaging
- Usage in |M|²

### ColorSimplify[expr]
**Simplify color structures**
- Contracts color indices
- Reduces Casimirs
- Traces over color matrices

### DiracTrace[expr]
**Trace of Dirac matrices in QCD**
- Same as QED
- For quark spinor chains

---

## QCD Loop Integrals

### Running Coupling
**α_s evolution:**
```mathematica
αs(Q) = αs(M_Z) / [1 + (β_0/(4π)) ln(Q²/M_Z²)]
```

### 1-loop β-function
```mathematica
β_0 = (11/3) C_A - (4/3) T_R n_f
    = 11 - (2/3) × n_f
```

### 2-loop β-function
```mathematica
β_1 = (34/3) C_A² - (20/3) C_A T_R n_f - 4 C_F T_R n_f
```

---

## QCD Processes (Tree Level)

| Process | Diagram | Structure |
|---------|---------|-----------|
| q g → q g | 2 | C_F |
| g g → g g | 3 | C_A |
| q qbar → q qbar | 2 | 1 + C_F/C_A |
| q q → q q | 1 | 1 |
| q qbar → g g | 1 | 1 |
| g g → q qbar | 1 | T_R |

---

## QCD Processes (1-Loop)

- Quark self-energy (α_s running)
- Gluon self-energy (β-function)
- Quark-gluon vertex
- Triple gluon vertex
- Quark-gluon box diagram

---

## Color Flow Analysis

**Forward color flow:**
- q → q: direct propagation
- g → g: internal line

**Color algebra:**
- Implicit in amplitudes
- Automatic in FeynArts/FeynCalc
- ColorSimplify[] for explicit

---

## Renormalization

### MS-bar scheme (standard)
**Remove 1/ε_UV pole**

### Common factors:
- 1-loop: α_s/(4π) / ε_UV
- 2-loop: [α_s/(4π)]² / ε_UV²

### Running mass:
```mathematica
m(μ) from m(M_Z) via anomalous dimension
```

---

## QCD Phenomenology

### PDF evolution
- DGLAP equations
- Quark/gluon distributions

### Jet algorithms
- Anti-kt, kt, Cambridge/Aachen
- QCD tree as input for showers

### Fragmentation
- QCD/hadronization scale
- Color reconnection

---

## Quick Command Reference

```mathematica
(* Setup *)
<< FeynCalc`; << FeynArts`

(* QCD diagrams *)
diags = InsertFields[CreateTopologies[0,2->2],
    {F[3,{1,2}], V[5]} -> {F[3,{1,2}], V[5]},
    Restrictions -> QCDOnly]

(* Amplitude *)
amp = FCFAConvert[CreateFeynAmp[diags], ...]

(* Kinematics *)
FCClearScalarProducts[]
SetMandelstam[s,t,u,...,0,0,0,0]  (* massless *)

(* Color structures *)
ColorSimplify[amp]

(* Spin sums *)
ampSq = FermionSpinSum[amp * ComplexConjugate[amp], ...]

(* Result *)
Simplify[ampSq]
```

---

## Multi-Gluon Amplitudes

**Color ordering:**
- Amplitude ordered by color indices
- Recursive generation possible
- BCFW recursion relations

**Soft collinear limits:**
- Soft gluon → 0 momentum
- Collinear → parallel momenta
- Structure: 1/ω × subleading

---

## Debugging QCD Amplitudes

1. **Color index mismatch** → use ColorSimplify[]
2. **Wrong diagram count** → check Restrictions
3. **Dimension issues** → use ChangeDimension[]
4. **Trace problems** → check DiracSimplify[]

---

## Related Processes

- SCET (soft-collinear effective theory)
- Resummation (soft/collinear)
- NLO calculations (automated tools: NLOTools, MCATNLO)
- Electroweak+QCD mixing
