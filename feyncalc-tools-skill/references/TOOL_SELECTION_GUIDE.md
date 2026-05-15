# FeynCalc Tools Skill - Tool Selection Guide

**Guide to choosing the right tool for your calculation**

---

## 1. FIRE - Integration By Parts Reduction

**Purpose:** Reduce loop integrals to master integrals using IBP relations

### When to Use FIRE:
- Multi-loop calculations (2-loop, 3-loop, 4-loop)
- Need symbolic results
- IBP relations can reduce integral

### Advantages:
- Exact symbolic reduction
- Works for many topologies
- Fast parallel execution

### Disadvantages:
- Requires separate installation
- Configuration file setup
- Output requires interpretation

### Typical Workflow:
```
FeynCalc (setup) → FIRE (reduce) → LoopTools/FIESTA (evaluate)
```

### Key Functions:
- `TID[expr, q]` - FeynCalc interface to IBP

---

## 2. Kira - Differential Equations

**Purpose:** Compute master integrals using differential equations

### When to Use Kira:
- Master integrals after IBP reduction
- Analytic results needed
- Boundary conditions available

### Advantages:
- System of ODEs approach
- Often faster than direct integration
- Good for parametric dependence

### Disadvantages:
- Requires solving differential equations
- Boundary conditions may be hard

### Key Features:
- Integrates with FIRE output
- Uses LoopIntegralBases.jl
- Julia-based implementation

---

## 3. FIESTA - Numerical Integration

**Purpose:** Numerically evaluate multi-loop integrals

### When to Use FIESTA:
- Need numerical results
- Symbolic integration fails
- Phenomenology calculations

### Advantages:
- Very general (any loop order)
- Handles hard cases
- High precision available

### Disadvantages:
- Numerical only (no symbolic)
- Can be slow
- Error estimates needed

### Typical Accuracy:
- Single-precision: 10^-6 to 10^-8
- Double-precision: 10^-10 to 10^-12

---

## 4. LoopTools - Passarino-Veltman Integrals

**Purpose:** Compute 1-loop integrals analytically

### When to Use LoopTools:
- 1-loop calculations only
- Analytical or numerical OK
- Fast evaluation needed

### Advantages:
- Very fast
- Standard integrals
- Well-tested formulas

### Disadvantages:
- 1-loop only
- Limited to standard topologies

### Available Integrals:
- A0: tadpole
- B0: bubble (2-point)
- C0: triangle (3-point)
- D0: box (4-point)

---

## 5. Package-X - 1-Loop Analytic

**Purpose:** Analytic 1-loop calculations with form factors

### When to Use Package-X:
- 1-loop with form factors
- Need analytic expressions
- UV divergences important

### Advantages:
- Very transparent formulas
- Good for phenomenology
- Systematic approach

### Disadvantages:
- 1-loop only
- More overhead than LoopTools

---

## 6. PySecDec - Sector Decomposition

**Purpose:** Multi-loop numerical integration with sector decomposition

### When to Use PySecDec:
- Multi-loop numerical needed
- FIESTA not enough
- Very high precision required

### Advantages:
- General sector decomposition
- Very robust
- Multiple integration algorithms

### Disadvantages:
- Slow for complicated topologies
- Numerical only
- Python overhead

---

## 7. QGRAF - Diagram Generation

**Purpose:** Generate Feynman diagrams automatically

### When to Use QGRAF:
- Need all diagrams for process
- Large number of topologies
- Exploratory phase

### Advantages:
- Completely automatic
- Handles complex processes
- FeynArts compatible

### Disadvantages:
- Diagram counting can be slow
- Requires specification format

---

## Decision Tree

```
START: "I need to calculate..."
  │
  ├─ "...a 1-loop amplitude"
  │   ├─ "...numerically" → LoopTools
  │   └─ "...analytically with form factors" → Package-X
  │
  ├─ "...a 2+ loop amplitude"
  │   ├─ "...symbolically" → FIRE → Kira
  │   ├─ "...numerically" → FIESTA or PySecDec
  │   └─ "...IBP reduction first" → FIRE
  │
  ├─ "...all diagrams for a process"
  │   └─ → QGRAF + FeynArts
  │
  └─ "...batch of 100+ jobs"
      └─ → batch_runner.py (parallel)
```

---

## Performance Comparison

| Tool | Loop Order | Speed | Accuracy | Symbolic |
|------|-----------|-------|----------|----------|
| LoopTools | 1-loop | ★★★★★ | good | Yes |
| Package-X | 1-loop | ★★★★ | good | Yes |
| FIRE | Multi | ★★★★ | exact | Yes |
| Kira | Multi (master) | ★★★★ | exact | Yes |
| FIESTA | Multi | ★★ | numeric | No |
| PySecDec | Multi | ★★ | numeric | No |
| QGRAF | Diagram | ★★★ | - | - |

---

## Quick Selection Matrix

| Need | Loop Order | Use This | Reason |
|------|-----------|----------|--------|
| Fast numerical | 1-loop | LoopTools | Optimized PV integrals |
| Form factors | 1-loop | Package-X | Explicit tensor decomposition |
| IBP reduction | 2+ loop | FIRE | Standard reduction tool |
| Master integrals | 2+ loop | Kira | Differential equations |
| General numerical | 2+ loop | FIESTA | Most robust |
| Ultra-precise | 2+ loop | PySecDec | Sector decomposition |
| Generate diagrams | Any | QGRAF | Complete automation |
| Batch jobs | Any | batch_runner.py | Parallel execution |

---

## Installation & Setup

### LoopTools
```bash
# Via Mathematica
<< LoopTools`
```

### FIRE
```bash
# Download from https://www.geometryloops.com
# Set up config file
./fire-executable fire.config
```

### Kira
```bash
# Julia-based
using Kira
# Or C++ version with config
```

### FIESTA
```bash
# Via FeynHelpers in FeynCalc
<< FeynHelpers`
```

### PySecDec
```bash
pip install pySecDec
```

---

## Typical Calculation Workflow

### For Phenomenology (1-loop):
```
1. FeynArts (generate diagrams)
2. FeynCalc (set up amplitudes)
3. LoopTools (evaluate numerically)
4. Result → cross section
```

### For Multi-loop Theory:
```
1. FeynArts (generate diagrams)
2. FeynCalc (set up amplitudes)
3. FIRE (IBP reduction)
4. Kira (master integral equations)
5. Result → anomalous dimensions
```

### For Precision QCD:
```
1. Generate 2-loop graphs
2. FeynCalc setup
3. FIRE reduction
4. FIESTA evaluation
5. Renormalization
6. Result → β-function coefficient
```

---

## Common Issues & Solutions

### Issue: "IBP reduction too slow"
**Solution:** 
- Try Kira instead of just FIRE
- Use coset decomposition
- Parallelize with batch_runner.py

### Issue: "LoopTools not available"
**Solution:**
- Install via Mathematica Package Manager
- Or use FeynHelpers interface
- Fallback: FIESTA for 1-loop numerical

### Issue: "Numerical instability near thresholds"
**Solution:**
- Use higher precision (PySecDec)
- Try analytic continuation
- Use Package-X form factors

### Issue: "Batch jobs running too slow"
**Solution:**
- Increase --workers parameter
- Use --sequential for debugging
- Profile with simpler test case

---

## References

| Tool | Website | Paper |
|------|---------|-------|
| FIRE | geometryloops.com | arXiv:0807.3242 |
| Kira | users.phys.ufl.edu/~harlander/ | arXiv:1905.04220 |
| FIESTA | wiki.feynmandiagrams.com | arXiv:1606.06307 |
| LoopTools | feynhelps.hepforge.org | arXiv:hep-ph/0007139 |
| Package-X | packagex.hepforge.org | arXiv:1506.00644 |
| PySecDec | github.com/Nikolaos-Sarikas | arXiv:1703.09692 |
| QGRAF | qgraf.sourceforge.net | arXiv:hep-ph/0010033 |
