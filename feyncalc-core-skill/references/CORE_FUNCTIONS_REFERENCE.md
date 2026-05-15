# FeynCalc Core Skill - Function Reference

**Complete API for fundamental FeynCalc operations**

---

## Lorentz Vectors & Metrics

### FV[p, μ]
**4-dimensional Lorentz vector component**
- **Syntax:** `FV[p, μ]` returns $p^\mu$
- **Options:**
  - Standard indices: 0, 1, 2, 3
  - μ, ν, ρ, σ etc. for symbolic indices
- **Related:** `FVD` (D-dimensional), `FVE` (ε-component)
- **Usage:**
```mathematica
FV[p, μ]           (* p^μ *)
FV[p, 0]           (* p^0 energy *)
Contract[FV[p,μ]*FV[q,μ]]  (* → SP[p,q] *)
```

### SP[p, q]
**Scalar product of two 4-vectors**
- **Syntax:** `SP[p, q]` returns $p \cdot q = p^\mu q_\mu$
- **Compact form:** `SP[p, q] ≈ p·q`
- **On-shell example:**
```mathematica
SP[p, p] = m^2  (* on-shell condition *)
SP[p, q] = s/2  (* Mandelstam variable *)
```
- **Automatic expansion via Contract[]**
- **Related:** `SPD` (D-dim), `SPE` (ε-component)

### MT[μ, ν]
**Minkowski metric tensor**
- **Signature:** $(+,-,-,-)$ (mostly minus)
- **Properties:**
  - `MT[μ,μ] = 4` (trace in 4D)
  - `MT[μ,ν] MT[ν,ρ] = MT[μ,ρ]` (projection)
- **D-dimensional:** `MTD[μ,ν]`
- **Usage:**
```mathematica
MT[μ, ν]
Contract[MT[μ,ν]*MT[ν,ρ]]  (* → MT[μ,ρ] *)
```

### Contract[expr]
**Automatic index contraction**
- **Contracts all dummy indices automatically**
- **Returns scalar products and simplified expressions**
- **Key operations:**
  - `FV[p,μ] FV[q,μ]` → `SP[p,q]`
  - `GA[μ] GA[μ]` → `4` (in D=4)
  - `MT[μ,μ]` → `4`
- **Usage:**
```mathematica
Contract[FV[p,μ]*FV[q,μ]]
Contract[GA[μ]*GA[μ]]
Contract[FV[p,μ]*MT[μ,ν]*FV[q,ν]]
```

---

## Dirac Matrices & Spinors

### GA[μ]
**Dirac gamma matrix $\gamma^\mu$**
- **Syntax:** `GA[μ]` for vector index, `GA[5]` for pseudoscalar
- **Anticommutation:** $\{\gamma^\mu, \gamma^\nu\} = 2 g^{\mu\nu}$
- **Special cases:**
  - `GA[0]` = γ⁰
  - `GA[5]` = γ⁵ (chirality)
  - `GA[μ,ν,ρ]` = γ^μ γ^ν γ^ρ
- **D-dimensional:** `GAD[μ]`
- **Usage:**
```mathematica
GA[μ] * GA[μ]      (* Gives 4*I (in 4D) *)
GA[5]              (* Pseudoscalar *)
Contract[GA[μ]*GA[μ]]  (* → 4*I *)
```

### Spinor[Momentum[p], m, 1]
**Dirac spinor u(p,m)**
- **Sign convention:** 1 = positive energy (u-spinor), -1 = negative (v-spinor)
- **Notation:**
  - `Spinor[Momentum[p], m, 1]` = u(p,m)
  - `Spinor[Momentum[p], m, -1]` = v(p,m)
- **On-shell:** $(p\!\!\!/ - m)u(p) = 0$
- **Usage:**
```mathematica
Spinor[Momentum[p], m, 1]   (* u(p,m) *)
Spinor[Momentum[p], m, -1]  (* v(p,m) *)
```

### SpinorUBar[Momentum[p], m]
**Adjoint spinor $\bar{u}(p,m)$**
- **Definition:** $\bar{u}(p) = u^\dagger(p) \gamma^0$
- **Usage with currents:**
```mathematica
SpinorUBar[Momentum[p], m] . GA[μ] . Spinor[Momentum[q], m, 1]
(* Represents ū(p) γ^μ u(q) *)
```
- **Related:** `SpinorVBar[]` for v̄

### DiracTrace[expr]
**Compute trace of Dirac matrices and spinor chains**
- **Applies trace rules:**
  - Tr[odd powers] = 0
  - Tr[γ^μ γ^ν] = 4 g^μν
  - Tr[γ^μ γ^ν γ^ρ γ^σ] = 4(g^μν g^ρσ - g^μρ g^νσ + g^μσ g^νρ)
- **Usage:**
```mathematica
DiracTrace[GA[μ]*GA[ν]*GA[ρ]*GA[σ]]
DiracTrace[SpinorUBar[...]*GA[μ]*Spinor[...]*GA[ν]]
```

### GSD[p]
**Momentum slash notation $p\!\!\!/$ = γ^μ p_μ**
- **Shorthand for:** `GA[μ] FVD[p, μ]`
- **D-dimensional by default**
- **Properties:**
  - On-shell: $(p\!\!\!/ + m)(p\!\!\!/ - m) = p^2 - m^2 = 0$
  - Useful in spinor chains
- **Usage:**
```mathematica
GSD[p]
GSD[p] . GSD[q]  (* p slash q *)
```

---

## Kinematics & Scalar Products

### FCClearScalarProducts[]
**Clear all scalar product definitions**
- **Resets kinematic variables for new calculation**
- **Use before each new process**
- **Usage:**
```mathematica
FCClearScalarProducts[]
ScalarProduct[p, p] = m^2
```

### ScalarProduct[p, q] = value
**Define scalar products for kinematics**
- **Sets:** $p \cdot q$ value for amplitude calculation
- **Common patterns:**
  - On-shell: `ScalarProduct[p, p] = m^2`
  - Mandelstam: `ScalarProduct[p, q] = s/2`
  - Massless: `ScalarProduct[k, k] = 0`
- **Usage:**
```mathematica
ScalarProduct[p, p] = m^2        (* particle at rest energy *)
ScalarProduct[p, q] = s/2        (* Mandelstam s *)
ScalarProduct[p1, p2] = t/2      (* Mandelstam t *)
```

### ExpandScalarProduct[expr]
**Expand scalar product definitions**
- **Converts:** $(p+q)^2 \to p^2 + 2p \cdot q + q^2$
- **Useful for checking kinematics**
- **Usage:**
```mathematica
ExpandScalarProduct[SP[p+q, p+q]]
(* Returns: SP[p,p] + 2*SP[p,q] + SP[q,q] *)
```

---

## Color Algebra (SU(3))

### SUNF[i, j, k]
**SU(3) structure constant f^{ijk}**
- **Normalization:** Tr[T^a T^b] = δ^{ab}/2
- **Antisymmetry:** f^{ijk} = -f^{jik}
- **Usage:**
```mathematica
SUNF[i, j, k]
Tr[SUNF[i,j,k] SUNF[i,l,m]]  (* Casimir relations *)
```

### SUNDelta[i, j]
**Kronecker delta for color indices**
- **Orthogonality:** δ^{ab}
- **Trace normalization:** Σ_a T^a T^a = C_F I
- **Usage:**
```mathematica
SUNDelta[i, i]  (* = 3 for SU(3) *)
```

### Casimir Operators
**Pre-defined SU(3) Casimirs**
- `CF = 4/3` (fundamental representation)
- `CA = 3` (adjoint representation)
- `TR = 1/2` (triplet representation)
- **Usage in calculations:**
```mathematica
coeff = CA * (11/3) - CF * (2) - TR * (nf)/3
(* Running coupling β-function *)
```

---

## Dimensional Regularization

### FVD[p, μ]
**D-dimensional Lorentz vector**
- **Used for loop calculations**
- **Dimension parameter: D**
- **Expansion:** FVD = FV + FVE (split D = 4-2ε)
- **Usage:**
```mathematica
FVD[p, μ]
SPD[p, q]
MTD[μ, ν]
```

### FVE[p, μ]
**ε-component of D-dimensional vector**
- **Small component for ε = (4-D)/2**
- **Used in regularization schemes**
- **Related to FVD via:** FVD[p,μ] = FV[p,μ] + FVE[p,μ]

### GAD[μ]
**D-dimensional Dirac matrix**
- **Extends GA[] to D dimensions**
- **Anticommutation in D:**
  - $\{\gamma^\mu_D, \gamma^\nu_D\} = 2 g^{\mu\nu}_D$
- **Usage:**
```mathematica
GAD[μ]
DiracTrace[GAD[μ]*GAD[ν]*GAD[ρ]*GAD[σ]]
```

---

## Simplification Functions

### DiracSimplify[expr]
**Simplify Dirac matrix and spinor expressions**
- **Applies:** anticommutation relations, traces, projectors
- **Reduces to:** spinor chains or trace results
- **Usage:**
```mathematica
DiracSimplify[GA[μ]*GA[ν]*GA[μ]]
(* Applies anticommutation: [γ^μ,γ^ν] *)
```

### Simplify[expr]
**General algebraic simplification**
- **For FeynCalc expressions with context**
- **Often combined with Contract[]**
- **Usage:**
```mathematica
Simplify[Contract[expr]]
```

### FeynmanDoubleBrackets[expr]
**Combine nested fractions**
- **Converts:** $\frac{1}{a} \frac{1}{b} \to \frac{1}{ab}$
- **Useful for:**
  - Propagator products
  - Loop integral denominators
- **Usage:**
```mathematica
FeynmanDoubleBrackets[1/p1 * 1/p2 * 1/p3]
(* → 1/(p1*p2*p3) *)
```

---

## Integration & Integrals

### OneLoop[expr, q]
**Evaluate 1-loop integrals**
- **Integrates over loop momentum q**
- **Dimensional regularization: D = 4-2ε**
- **Requires FeynHelpers or LoopTools**
- **Usage:**
```mathematica
OneLoop[1/(q^2*(q-p)^2), q]
```

### TID[expr, q]
**Tensor integral decomposition**
- **Converts tensor integrals to scalars**
- **Using IBP (Integration by Parts)**
- **Usage:**
```mathematica
TID[expr, q]
```

---

## Amplitude Construction

### CreateFeynAmp[diagrams]
**Build amplitudes from Feyn Art diagrams (requires FeynArts)**
- **Input:** List of Feynman diagrams from FeynArts
- **Output:** Amplitude expressions
- **Usage:**
```mathematica
<< FeynArts`
diagrams = CreateTopologies[...]
amps = CreateFeynAmp[diagrams]
```

### FeynAmpDenominator[...]
**Represents loop integral denominators**
- **Encodes propagator structure**
- **Used by TID[] and loop tools**

---

## Reference & Notation

| Symbol | Meaning | D-dim | ε-component |
|--------|---------|-------|-------------|
| FV | 4-vector | FVD | FVE |
| SP | Scalar product | SPD | SPE |
| MT | Metric tensor | MTD | MTE |
| GA | Dirac matrix | GAD | - |
| GS | Momentum slash | GSD | - |

| Function | Purpose |
|----------|---------|
| Contract[] | Index contraction |
| ExpandScalarProduct[] | Definition expansion |
| DiracSimplify[] | Algebra reduction |
| DiracTrace[] | Gamma trace |
| FeynmanDoubleBrackets[] | Fraction nesting |

---

## Quick Examples

**Set up electron-photon scattering:**
```mathematica
<< FeynCalc`

(* Kinematics *)
FCClearScalarProducts[]
ScalarProduct[k, k] = 0        (* photon *)
ScalarProduct[p, p] = m^2      (* electron *)
ScalarProduct[k, p] = s/2 - m^2/2

(* Lorentz setup *)
vec_p = FV[p, μ]
vec_k = FV[k, μ]

(* Spinor current *)
current = SpinorUBar[Momentum[p], m] . GA[μ] . Spinor[Momentum[k], m, 1]

(* Contract *)
Contract[vec_p * vec_k]  (* → SP[p,k] *)
```

**Dirac algebra:**
```mathematica
(* Trace of 4 gammas *)
DiracTrace[GA[μ]*GA[ν]*GA[ρ]*GA[σ]]

(* Slash products *)
GSD[p] . GSD[q]
DiracSimplify[%]
```
