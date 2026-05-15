# QED Curator's Guide

## What This Is

**Intelligent navigation system** mapping QED physics problems to FeynCalc examples.

When you describe your calculation, this guide tells you:
- ✅ Which example to study first
- ✅ Related examples for context
- ✅ Key functions needed
- ✅ Expected calculation pattern
- ✅ Common pitfalls

---

## Physics Problem → Example Mapping

### Electron g-2 (Anomalous Magnetic Moment)

**What**: Virtual photon loop correction to electron magnetic moment

**Why**: One of the most precisely measured QED predictions (8 decimal places!)

**Loop order**: 1-Loop (leading order), 2-Loop+ (precision tests)

**Key physics**:
- Vertex structure: γ^μ F_1(t) + iσ^{μν} F_2(t)/(2m)
- At t=0: F_2(0) = anomalous magnetic moment
- Result: a_e = α/(2π) ≈ 0.001161401...

**Best example**: `QED_ElectronGMinus2_1loop.m`

**Related examples**:
- `QED_ElectronGMinus2_Schwinger.m` - pedagogical version
- `QED_PhotonSelfEnergy_1loop.m` - similar topology
- `QED_VertexCorrection_1loop.m` - form factor extraction

**Key functions needed**:
```mathematica
CreateTopologies, InsertFields, FCFAConvert, (* Diagram generation *)
OneLoopSimplify, PaXEvaluate,                 (* Simplification *)
DiracTrace, Coefficient                       (* Form factor extraction *)
```

**Code pattern**:
```mathematica
(* 1. Setup *)
<< FeynCalc`
$LoadAddOns = {"FeynArts"};
FCClearScalarProducts[];

(* 2. Kinematics: electron on-shell, e→γ→e *)
ScalarProduct[p1, p1] = m^2;
ScalarProduct[p2, p2] = m^2;
ScalarProduct[k, k] = 0;
(* ... *)

(* 3. Generate 1-loop diagrams *)
topos = CreateTopologies[1, 2->2, ...];
diagrams = InsertFields[topos, ...];
amp = FCFAConvert[CreateFeynAmp[diagrams], ...];

(* 4. Simplify *)
ampSimp = OneLoopSimplify[Contract[amp], q];

(* 5. Evaluate *)
result = PaXEvaluate[ampSimp];

(* 6. Extract F_2 (anomalous magnetic moment) *)
F2 = Coefficient[result, DiracSigma[...]];
a_e = F2 / (2 * π);
```

**Expected result**:
```
Numeric:  α/(2π) ≈ 0.001161401
Units:    Parts per million
Exp:      0.00115965218... (CODATA 2018)
Precision: 8 decimal places!
```

**Common mistakes**:
- ❌ Using 4D instead of D-dimensional: `Use MTD[μ,ν] not MT[μ,ν]`
- ❌ Wrong spinor convention: Check u vs v, barred vs unbarred
- ❌ Missing form factor projection: Need σ^{μν} part
- ❌ Not renormalizing: Counter-term subtraction needed

**Learning difficulty**: ⭐⭐⭐ Intermediate (build up from tree first)

---

### Compton Scattering (QED)

**What**: Photon scattering off electron (γ + e → γ + e)

**Why**: Classic QED test, precision measurements, important background

**Loop order**: Tree (leading), 1-Loop (corrections)

**Key physics**:
- Tree: Two diagrams (t-channel, u-channel)
- 1-Loop: Box, triangle, bubble topologies
- Mandelstam: s = (p1+k1)², t = (p1-p2)², u = (p1-k2)²

**Best example**: 
- Tree: `QED_ComptonScattering_Tree.m`
- 1-Loop: `QED_ComptonScattering_1loop.m`

**Key functions**:
```mathematica
CreateTopologies, InsertFields,  (* Diagrams *)
Contract, DiracSimplify,         (* Algebra *)
OneLoopSimplify, PaXEvaluate     (* 1-loop *)
```

**Kinematics pattern**:
```mathematica
(* All on-shell *)
ScalarProduct[p1, p1] = m^2;  (* electron in *)
ScalarProduct[p2, p2] = m^2;  (* electron out *)
ScalarProduct[k1, k1] = 0;    (* photon in *)
ScalarProduct[k2, k2] = 0;    (* photon out *)

(* Mandelstam *)
ScalarProduct[p1, k1] = (s - 2*m^2)/2;
ScalarProduct[p1, p2] = (2*m^2 - t)/2;
ScalarProduct[p1, k2] = -u/2;
(* ... others from s+t+u = 2m^2 *)
```

**Cross section pattern**:
```
dσ/dt ∝ |Amplitude|² / (flux × phase space)
Low energy: Thomson scattering
High energy: Pair production dominates
```

**Learning difficulty**: ⭐⭐ Basic (good tree-level introduction)

---

### Photon Self-Energy

**What**: Electron loop contribution to photon propagator

**Why**: Coupling constant running, precision tests

**Loop order**: 1-Loop minimum

**Key physics**:
- Vacuum polarization Π(q²)
- Coupling renormalization
- Running fine structure constant α(q²)

**Best example**: `QED_PhotonSelfEnergy_1loop.m`

**Related examples**:
- `QED_ElectronSelfEnergy_1loop.m` - parallel calculation
- `QED_RunningCoupling_QED.m` - physical consequence

**Key pattern**:
```mathematica
(* 1. Photon with electron loop *)
(* 2. Off-shell photon q² *)
(* 3. Result: Π(q²) = A(q²) * q^μ q^ν + B(q²) * g^{μν} *)
(* 4. Renormalize *)
```

**Physical result**:
```
α(q²) = α(0) / (1 - α/(3π) * log(q²/m_e²))
Running up with energy
```

**Learning difficulty**: ⭐⭐⭐ Intermediate

---

### Electron Self-Energy

**What**: Photon loop contribution to electron propagator

**Why**: Mass renormalization, wavefunction renormalization

**Loop order**: 1-Loop

**Key physics**:
- Self-energy Σ(p) = A(p²) γ·p + B(p²)
- On-shell: p² = m²
- UV divergence: Renormalization needed

**Best example**: `QED_ElectronSelfEnergy_1loop.m`

**Pattern**:
```mathematica
(* Self-energy: p → [γ loop] → p *)
(* Decompose: Σ = A * γ·p + B *)
(* Extract: A, B *)
(* Renormalize with Z_ψ, Z_m *)
```

**Divergence structure**:
```
1/ε pole: UV divergence → Z_ψ counter-term
log terms: Anomalous dimensions
```

**Learning difficulty**: ⭐⭐ Basic (after kinematics setup)

---

### Pair Production (γ → e⁺e⁻)

**What**: Virtual photon creates electron-positron pair

**Why**: Important background, threshold phenomena

**Loop order**: Tree (kinematics special), 1-Loop (corrections)

**Key physics**:
- Virtual photon mass → 0
- Threshold: m_e = 0.511 MeV
- Phase space singular near threshold

**Best example**: `QED_PairProduction.m`

**Pattern**:
```mathematica
(* Virtual photon q² → 0 *)
(* Two outgoing fermions: e⁺ and e⁻ *)
(* Spinor algebra with both *)
```

**Learning difficulty**: ⭐⭐ Basic

---

### Bremsstrahlung (e → e + γ)

**What**: Electron radiates soft/collinear photons

**Why**: Important NLO process, singularity structure

**Loop order**: Tree (real), 1-Loop (virtual)

**Key physics**:
- Soft singularity: k·p → 0
- Collinear singularity: θ → 0
- Combined: NLO computation

**Key pattern**:
```mathematica
(* Virtual: 1-loop box, triangle *)
(* Real: e → e + γ *)
(* Combined: Cancel IR divergences *)
```

**Learning difficulty**: ⭐⭐⭐⭐ Advanced (IR structure)

---

## Learning Paths

### Path 1: Beginner QED (1-2 weeks)

**Goal**: Understand basic QED calculations

**Week 1: Foundation**
- Day 1-2: Read SKILL.md (Lorentz ops, spinors)
- Day 3-4: Study `QED_ElectronSelfEnergy_Tree.m`
- Day 5: Modify tree example with different particles

**Week 2: 1-Loop**
- Day 1-2: Read 1-loop examples section
- Day 3-4: Study `QED_ComptonScattering_Tree.m`
- Day 5: Study `QED_ElectronGMinus2_1loop.m`

**Deliverable**: Calculate electron g-2 to 1-loop

---

### Path 2: Intermediate QED (2-3 weeks)

**Goal**: Master precision QED calculations

**Starting point**: Completed Path 1

**Week 1: Self-Energies**
- Study photon and electron self-energy examples
- Extract running coupling
- Compare with experimental data

**Week 2: Vertex Corrections**
- Study form factor extraction
- Understand F_1, F_2 decomposition
- Connect to physical observables

**Week 3: NLO**
- Combine virtual + real
- Understand IR divergence cancellation
- Implement simple NLO process

**Deliverable**: Precision prediction (g-2 or Compton)

---

### Path 3: Advanced QED (3-4 weeks)

**Goal**: Production-quality QED calculations

**Starting point**: Completed Path 2

**Focus**:
- Multi-loop processes (2-loop g-2)
- Complex topologies
- Numerical integration (feyncalc-tools-skill)
- Batch automation

**Deliverable**: Complete 2-loop calculation or phenomenology application

---

## Common Patterns

### 1-Loop Amplitude Pattern

```mathematica
(* Setup *)
<< FeynCalc`; $LoadAddOns = {"FeynArts"};
FCClearScalarProducts[]; (* Define all scalar products *)

(* Diagram generation *)
topos = CreateTopologies[1, nIn -> nOut, ExcludeTopologies -> {...}];
diagrams = InsertFields[topos, {...} -> {...}, Model -> "QED"];
amp = FCFAConvert[CreateFeynAmp[diagrams], ...];

(* Simplification *)
ampSimp = OneLoopSimplify[Contract[amp], q];

(* Evaluation *)
result = PaXEvaluate[ampSimp];

(* Extract physics *)
(* Form factors, coupling, observable *)
```

### Renormalization Pattern

```mathematica
(* Bare amplitude *)
ampBare = ...;

(* Evaluate *)
ampEval = PaXEvaluate[ampBare];

(* Renormalize *)
ampRen = ampEval + counterTerm;

(* Physical result *)
ampPhysical = ampRen /. {...};
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| **Result looks wrong** | Check kinematics definition |
| **Divergences not handled** | Verify D-dimensional setup |
| **Trace ambiguous** | Use `TraceOfUnsignedPauli->True` |
| **Huge expression** | Break into pieces, intermediate saves |
| **Numerical wrong sign** | Check spinor ordering |

---

## Quick Reference

| Calculation | Files | Complexity | Time |
|-------------|-------|-----------|------|
| Tree Compton | 1 file | ⭐ | 30 min |
| 1-Loop g-2 | 2 files | ⭐⭐⭐ | 2 hours |
| NLO process | 3+ files | ⭐⭐⭐⭐ | 4+ hours |
| 2-Loop g-2 | 5+ files | ⭐⭐⭐⭐⭐ | 1+ day |

---

## Next Steps

**Ready to code?**
1. Choose a calculation from Physics Problem Index
2. Load the SKILL.md for your skill (feyncalc-core, feyncalc-qed, etc.)
3. Follow the best example
4. Modify and adapt

**Need tool help?**
- Load **feyncalc-tools-skill** for FIRE, FIESTA, Package-X details

**Need QCD?**
- Load **feyncalc-qcd-skill** for quark/gluon calculations

---

**Status**: Complete QED curator's guide
**Examples referenced**: 26+ QED calculations
**Learning paths**: 3 structured progressions
**Physics problems covered**: 8+
