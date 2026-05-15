# FeynCalc Tools Skill - Curator's Guide

## What This Is

**Decision system** for choosing and using advanced FeynCalc calculation tools.

When you have a complex loop calculation, this guide tells you:
- ✅ Which tool to use (FIRE? Kira? FIESTA? LoopTools?)
- ✅ How to set it up
- ✅ Performance expectations
- ✅ Example workflows
- ✅ Troubleshooting strategies

---

## Quick Decision Tree

```
Do you have loop integrals?
│
├─ NO → Use FeynCalc core functions only
│
└─ YES:
    How many loops?
    │
    ├─ 1 loop:
    │  Are you happy with symbolic expressions?
    │  ├─ YES → Package-X (fastest, exact)
    │  └─ NO → LoopTools (numerical, fastest)
    │
    ├─ 2-3 loops:
    │  Do you have a way to reduce (IBP)?
    │  ├─ YES → FIRE or Kira (powerful, complex)
    │  └─ NO → FIESTA or PySecDec (numerical only)
    │
    └─ 4+ loops:
       Likely needs specialized approach
       ├─ If available: FIRE/Kira + special techniques
       └─ Otherwise: FIESTA for numerical results only
```

---

## Tool Comparison Matrix

| Tool | Loop Order | Speed | Symbolic | Numeric | CPU | Memory | Best For |
|------|-----------|-------|----------|---------|-----|--------|----------|
| **LoopTools** | 1-loop | ⭐⭐⭐⭐⭐ | No | ✓ | Low | Very Low | Fast 1-loop eval |
| **Package-X** | 1-loop | ⭐⭐⭐⭐ | ✓ | ✓ | Low | Low | Exact 1-loop |
| **FIRE** | Multi-loop | ⭐⭐⭐ | ✓ | ✓ | High | Medium | IBP reduction |
| **Kira** | Multi-loop | ⭐⭐⭐ | ✓ | ✓ | High | Medium | DE system solving |
| **FIESTA** | Multi-loop | ⭐⭐ | No | ✓ | Medium | Medium | Numerical multi-loop |
| **PySecDec** | Multi-loop | ⭐ | No | ✓ | Low | Low | General numeric integral |

---

## Tool Selection by Scenario

### Scenario 1: Simple 1-Loop Tree-Level Amplitude

**Examples**:
- Bhabha scattering (e⁺e⁻ → e⁺e⁻)
- Compton scattering (e γ → e γ)
- Muon pair production (γ → μ⁺μ⁻)

**Best Tool**: **LoopTools**

**Why**: 
- Only 1 loop → LoopTools handles perfectly
- Numerical evaluation is instant
- No complex reduction needed

**Workflow**:
1. Generate tree-level amplitude with FeynArts + FeynCalc
2. Identify 1-loop contributions (boxes, triangles, bubbles)
3. Use OneLoopSimplify[] to get Passarino-Veltman integrals
4. LoopTools evaluates A0, B0, C0, D0 automatically
5. Get result with numerical cross section

**Code Pattern**:
```mathematica
<< FeynCalc`
<< FeynHelpers`

(* 1. Tree amplitude *)
tree = ... (* from FeynArts *)

(* 2. 1-loop amplitude *)
loop = ... (* diagram expressions *)

(* 3. Simplify *)
result = OneLoopSimplify[loop];

(* 4. Evaluate *)
result = result /. {s → 100.0, t → 10.0};
Print[result];  (* Numerical answer *)
```

**Estimated Time**: 10-30 minutes per process

---

### Scenario 2: Multi-Loop IBP Reduction

**Examples**:
- 2-loop self-energy (renormalization)
- 2-loop vertex corrections
- 3-loop β-function calculations

**Best Tool**: **FIRE** (preferred) or **Kira**

**Why**:
- Multi-loop requires IBP reduction
- FIRE is robust and widely tested
- Kira solves differential equations (sometimes faster)

**Workflow**:
```
1. Define topologies (FeynCalc)
2. Generate IBP relations (FIRE)
3. Solve system (FIRE internally)
4. Get Master Integrals
5. Evaluate MIs (LoopTools, FIESTA, or analytically)
6. Reconstruct amplitude
```

**Setup Complexity**: Medium-High

**Code Pattern**:
```mathematica
<< FeynCalc`
<< FeynHelpers`

(* 1. Define 2-loop topology *)
topo = FCTopology["myTopo", 
  {FeynAmpDenominator[...], ...},
  {k1, k2},  (* 2 loop momenta *)
  {p1, p2},  (* external *)
  {}
];

(* 2. Separate into sectors *)
sectors = FCLoopBasisExtract[...];

(* 3. Run FIRE *)
results = FIREBurn[topo, FIREPath → "/path/to/FIRE"];

(* 4. Get MIs *)
MIs = FIREImportResults[results];

(* 5. Use in amplitude *)
amp = ...expressions... /. MIs;
```

**Estimated Time**: 2-6 hours for first setup, 30 min for variants

---

### Scenario 3: Numerical Multi-Loop Evaluation

**Examples**:
- 2-3 loop numerical cross sections (no symbolic result needed)
- Threshold expansion in one variable
- Precision tests at specific kinematics

**Best Tool**: **FIESTA** or **PySecDec**

**Why**:
- Both can evaluate arbitrary multi-loop integrals numerically
- FIESTA: Often faster, more features
- PySecDec: More general, pure Python (easier setup)

**Workflow**:
1. Define integral (loop momenta, propagators)
2. Configure numerical parameters (precision, adaptive sectors)
3. Run evaluation
4. Get result with error estimate

**Setup Complexity**: Low-Medium

**Code Pattern** (FIESTA):
```mathematica
<< FeynHelpers`

(* Define integral *)
integral = GLI["topo", {1, 1, 1, 1}];

(* Setup FIESTA *)
fiestas = FSAPrepareSDEvaluate[...];

(* Evaluate numerically *)
result = FSARunIntegration[fiestas];

Print[result]; (* numerical value ± error *)
```

**Estimated Time**: 1-3 hours depending on complexity

---

## Installation & Setup

### LoopTools
```bash
# Pre-compiled binaries included with FeynArts
# Usually already available if FeynArts installed
# In Mathematica:
<< FeynArts`
<< FeynHelpers`
(* Should work immediately *)
```

### FIRE
```bash
# Standalone tool, needs separate installation
# Download from: http://www.geometria.ru/Rolf.html
# Unpack to /path/to/FIRE
# In Mathematica:
<< FeynHelpers`
FIRECreateConfigFile[..., FIREPath → "/path/to/FIRE"];
```

### Kira
```bash
# Alternative IBP solver
# Download from: https://gitlab.com/karamfilovs/kira
# Setup similar to FIRE
KiraCreateConfigFiles[..., KiraPath → "/path/to/Kira"];
```

### FIESTA
```bash
# Requires compilation
# Download and follow: http://fire.bitbucket.io/
# Can use with FeynHelpers interface
FSAPrepareSDEvaluate[..., FSAPath → "/path/to/fiesta"];
```

### PySecDec
```bash
# Pure Python package (easier)
pip install pySecDec
# In Mathematica:
<< FeynHelpers`
(* Create config, export to Python *)
```

---

## Performance Benchmarks

### 1-Loop Compton Scattering
- **Tree**: <1 second
- **1-loop (LoopTools)**: <1 second
- **1-loop (numerical eval)**: <1 second
- **Tool choice**: LoopTools

### 2-Loop Self-Energy (5 MIs)
- **FIRE reduction**: 10-30 seconds
- **Kira reduction**: 5-15 seconds (variable)
- **LoopTools eval MIs**: 1-2 seconds
- **Total (FIRE)**: ~20-40 seconds
- **Tool choice**: Kira if available, else FIRE

### 3-Loop Gluon Vertex (50+ MIs)
- **FIRE reduction**: 5-20 minutes
- **Kira**: 2-10 minutes (if converges)
- **FIESTA numerical**: 1-5 minutes per point
- **Tool choice**: Kira > FIRE for speed, FIESTA for robustness

### Performance Scaling
```
1-loop:      O(1 second)
2-loop:      O(10-100 seconds)
3-loop:      O(1-10 minutes)
4-loop:      O(10+ minutes)
5-loop+:     Highly problem-dependent, can be hours
```

---

## Troubleshooting

| Problem | Tool | Diagnosis | Solution |
|---------|------|-----------|----------|
| "FIRE not found" | FIRE | Path incorrect | Verify FIREPath in option |
| Convergence too slow | FIRE/Kira | Too many MIs | Check for linear dependencies, use ApartFF |
| Memory overflow | Any | Problem too large | Reduce to subset, parallelize |
| Wrong numerical result | FIESTA | Bad sector config | Increase integration precision |
| Infinite loop | Kira | DE system singular | Check for missing mass scales |
| Installation fail | Any tool | Binary incompatible | Try alternative tool or recompile |

---

## Workflow Examples

### Example 1: Complete 1-Loop QED Cross Section

```mathematica
(* Goal: σ(e⁺e⁻ → μ⁺μ⁻) at 1-loop *)

<< FeynCalc`
<< FeynHelpers`

(* 1. Generate diagrams *)
LoadFeynArts[];
top = CreateTopologies[1, 2 → 2];
dia = InsertFields[top, {F[2, {1}], -F[2, {1}]} → {F[3, {1}], -F[3, {1}]}];

(* 2. Convert to FeynCalc *)
amps = FCFAConvert[dia, ...];

(* 3. Calculate tree *)
tree = amps[[1]];

(* 4. Calculate 1-loop *)
loop = amps[[2]];
loop = OneLoopSimplify[loop];

(* 5. Combine *)
total = tree + loop;

(* 6. Square and sum *)
amp2 = Simplify[total * ComplexConjugate[total]];

(* 7. Contract to scalar *)
result = DiracTrace[...] // FeynSimplify;

(* 8. Integrate to cross section *)
sigma = 1/(2*m_e^2) * result

(* 9. Evaluate numerically *)
sigma_num = sigma /. {s → (100.)^2, m_e → 0.511}
Print["σ = ", sigma_num, " pb"]
```

**Time estimate**: 1-2 hours (first time), 30 min (subsequent)

---

### Example 2: 2-Loop IBP Reduction

```mathematica
(* Goal: Reduce 2-loop box to Master Integrals *)

<< FeynCalc`
<< FeynHelpers`

(* 1. Define topology *)
topo = FCTopology["box2L", 
  {FeynAmpDenominator[...], ...},
  {k1, k2},
  {p1, p2, p3, p4},
  {mb → 0}  (* massless bottom *)
];

(* 2. Run FIRE *)
result = FIREBurn[
  topo,
  FIREPath → "/home/user/FIRE/";
  TimeConstrain → 300  (* max 5 min *)
];

(* 3. Import *)
MIs = FIREImportResults[result, topo];

(* 4. Check MIs *)
Print["Number of MIs: ", Length[MIs]];
Print["Typical MI: ", MIs[[1]]];

(* 5. Use in calculation *)
amplitude = expr /. MIs;
```

**Time estimate**: 0.5-2 hours (setup + reduction)

---

## Best Practices

1. **Test small cases first**: Validate tool on 1-loop before 2-loop
2. **Check for linearly dependent propagators**: Use ApartFF before FIRE/Kira
3. **Parallelize when possible**: Use batch job runners (see batch_runner.py)
4. **Cache intermediate results**: Save MIs to avoid recomputation
5. **Version control**: Track FIRE/Kira versions (results may vary)
6. **Validate results**: Compare with literature or alternative tools

---

## Resources

- **FIRE manual**: http://www.geometria.ru/Rolf.html
- **Kira docs**: https://gitlab.com/karamfilovs/kira
- **FIESTA docs**: http://fire.bitbucket.io/
- **PySecDec**: https://github.com/gudrunhe/pySecDec
- **FeynHelpers**: Documentation in FeynCalc package
- **Examples**: All files in `feyncalc-tools-skill/examples/`

---

**Last Updated:** May 2026  
**Level:** Intermediate to Advanced  
**Estimated Learning Time:** 8-16 hours for tool proficiency
