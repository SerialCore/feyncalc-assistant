# FeynCalc QED Skill - Functions Reference

**QED-specific functions and operations**

---

## Particle Fields

### F[2, {1}]
**Electron field (fermion)**
- Notation: F[2] = electron, F[3] = muon, F[4] = tau
- Usage: Incoming -F[2] = positron
- In FeynArts: F[generation, flavor]

### V[1]
**Photon field (vector boson)**
- Massless: V[1] = photon γ
- Used in QED interactions

### U[1], V[1], S[1]
**Field combinations in model**
- U[1]: Unitary gauge
- V[1]: Photon
- S[1]: Scalar (if included)

---

## QED-Specific Operations

### SetMandelstam[s,t,u,p1,p2,p3,p4,m1,m2,m3,m4]
**Setup kinematic variables for 2→2 scattering**
- Defines s,t,u and scalar products
- Sets on-shell conditions
- Example:
```mathematica
SetMandelstam[s,t,u,p1,p2,-k1,-k2,
    SMP["m_e"],SMP["m_e"],SMP["m_e"],SMP["m_e"]]
```

### FermionSpinSum[expr]
**Sum over external fermion spins**
- Automatically includes spin averaging factor 1/2^n
- For fermion amplitudes in initial/final states
- Usage:
```mathematica
FermionSpinSum[amp, ExtraFactor -> 1/4]  (* 2 fermions *)
```

### ComplexConjugate[expr]
**Complex conjugate for hermitian conjugation**
- Used for |M|² = M × M†
- Works with spinors, polarizations
- Returns proper conjugate

### FeynAmpDenominatorExplicit[expr]
**Expand implicit propagator denominators**
- Makes propagator structure explicit
- Useful before spin sums
- Related: FeynAmpDenominator

---

## QED Couplings

### SMP["e"]
**Electron charge (coupling constant)**
- Elementary charge = e
- In Standard Model Parameters (SMP)
- Coupling strength: α = e²/(4π)

### SMP["m_e"]
**Electron mass**
- Physical mass parameter
- Used in on-shell calculations
- Common in self-energy calculations

### SMP["α"] or SMP["α_em"]
**Fine structure constant**
- α = e²/(4π) ≈ 1/137
- Running: α(M_Z) ≈ 1/128

---

## Loop Integrals (QED-specific)

### B0[p²,m1²,m2²]
**Bubble integral (2-point)**
- 1-loop: ∫ dq / [q² (q-p)²]
- Used in vacuum polarization
- Returns: coefficient of 1/(4π)²

### C0[p1²,p2²,p3²,m1²,m2²,m3²]
**Triangle integral (3-point)**
- 1-loop: ∫ dq / [q² (q-p1)² (q-p2)²]
- Used in vertex corrections

### D0[...]
**Box integral (4-point)**
- 1-loop box diagrams
- 10 arguments: 6 Mandelstam + 4 masses

---

## QED Form Factors

### FF[i][p²]
**Form factors for QED processes**
- Decomposition of S-matrix elements
- Vector/Axial form factors
- Used in precision calculations

---

## Common QED Patterns

| Process | Structure | Function |
|---------|-----------|----------|
| e e → e e | t-channel | 1/t² |
| e γ → e γ | Compton | B0 |
| γ → e e | Pair prod | on-shell |
| e → e γ | Self-energy | B0 |
| e-γ-e | Vertex | C0 |

---

## QED Processes (Tree Level)

- Bhabha: e⁺ e⁻ → e⁺ e⁻
- Compton: γ e → γ e
- Pair production: γ → e⁺ e⁻
- Møller: e⁻ e⁻ → e⁻ e⁻
- e⁺e⁻ → γγ
- e⁺e⁻ → l⁺l⁻ (dilepton)

---

## QED Processes (1-Loop)

- Electron g-2 anomaly
- Photon self-energy (vacuum polarization)
- Electron self-energy
- Vertex correction
- Box diagrams (Bhabha 1-loop)

---

## Renormalization Schemes

### MS (Minimal Subtraction)
**Remove pole and ln(4π) - γ_E terms**

### MS-bar (Modified MS)
**Standard: remove 1/ε_UV only**

### On-Shell
**Physical parameters: masses, charges**
- Self-energy renormalized to zero on-shell
- Most used in QED

---

## Quick Command Reference

```mathematica
(* Setup *)
<< FeynCalc`; << FeynArts`

(* Diagrams *)
diags = InsertFields[CreateTopologies[0,2->2], {...}]
amp = CreateFeynAmp[diags]
amp = FCFAConvert[amp, ...]

(* Kinematics *)
FCClearScalarProducts[]
SetMandelstam[s,t,u,...]

(* Spin Sums *)
ampSq = amp * ComplexConjugate[amp]
ampSq = FermionSpinSum[ampSq, ExtraFactor->1/4]

(* Simplify *)
DiracSimplify[ampSq]
Simplify[ampSq]

(* Verify *)
FCCompareResults[ampSq, knownResult]
```

---

## QED Coupling Strength

| Process | Coupling | Order |
|---------|----------|-------|
| Bhabha tree | e⁴ | α² |
| Compton tree | e³ | α^1.5 |
| g-2 (1-loop) | e² loop | α |
| Vertex (1-loop) | e⁴ loop | α³ |

---

## Physical Constants (SMP)

```mathematica
SMP["m_e"]        (* electron mass *)
SMP["m_mu"]       (* muon mass *)
SMP["m_tau"]      (* tau mass *)
SMP["e"]          (* electron charge *)
SMP["α_em"]       (* fine structure constant *)
SMP["M_Z"]        (* Z boson mass *)
SMP["M_W"]        (* W boson mass *)
```

---

## Debugging QED Amplitudes

**Common issues:**
1. Missing spin sum → amplitude²  still has spinor dependence
2. Wrong diagram set → missing contributions
3. Kinematics undefined → symbolic mess
4. Dimensional inconsistency → dimensional regularization needed

**Fixes:**
```mathematica
(* Ensure spin averaged *)
FermionSpinSum[amp, ExtraFactor->...]

(* Check Lorentz structure *)
LorentzToCartesian[amp]

(* Verify dimensions *)
ChangeDimension[amp, D]

(* Trace issues *)
DiracTrace[problematic_expr]
```
