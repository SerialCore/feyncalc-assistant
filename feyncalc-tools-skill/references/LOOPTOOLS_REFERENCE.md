# LoopTools Reference for FeynCalc

**Source:** FeynHelpers Comprehensive Function Reference
**Category:** LoopTools - Tools for loop integrals and calculations (75 functions)

## Overview

LoopTools is a powerful package for calculating one-loop scalar and tensor integrals. FeynHelpers provides a seamless interface to LoopTools, enabling efficient numerical evaluation of Feynman integrals.

## Key Functions

### Basic Scalar Integrals

**A0(m2)**
- Tadpole integral: ∫ d^d ℓ / [(ℓ² - m²)]
- Depends only on internal mass m
- Divergent in D=4 dimensions

**B0(pp, m1², m2²)**
- Box (bubble) integral: One-loop 2-point function
- Depends on external momentum pp and two internal masses
- Fundamental for all 1-loop calculations

**C0(p1², p2², p1+p2)², m1², m2², m3²)**
- Triangle integral: One-loop 3-point function
- Required for Bhabha scattering, vertex corrections

**D0(p1², p2², p3², p1+p2)², p1+p2+p3)², m1², m2², m3², m4²)**
- Box integral: One-loop 4-point function
- Most complex 1-loop topology
- Central to collider physics

### Tensor Integrals (Passarino-Veltman)

Tensor integrals have additional loop momentum components in numerator:

- **B00(pp, m1², m2²)** - B with ℓ² in numerator
- **B11(pp, m1², m2²)** - B with ℓ_μ ℓ_ν structure
- **C00, C11, C12** - Triangle tensor variants
- **D00, D11, D12, D13, D14** - Box tensor variants

### Utility Functions

**PaVe**
- General Passarino-Veltman integral notation
- Used internally by LoopTools interface
- Example: PaVe[0, p², 0, 0, m², m²] represents B0(p², 0, m², m²)

**PaVeExpand**
- Expands Passarino-Veltman notations to explicit scalar functions
- Useful for understanding integral structure

## Usage Patterns

### Single Integral Evaluation

```mathematica
<< FeynCalc`
<< FeynHelpers`

(* Evaluate B0 integral *)
result = B0[pp, m1^2, m2^2]
```

### Batch Numerical Evaluation

```mathematica
(* Set numerical values *)
pp = 10.0;     (* external momentum squared *)
m1 = 0.511;    (* electron mass, MeV *)
m2 = 105.7;    (* muon mass, MeV *)

(* Evaluate *)
integral = B0[pp, m1^2, m2^2] /. {pp → pp, m1 → m1, m2 → m2}
```

### Tensor Integral Chain

```mathematica
(* For Compton scattering vertex correction *)
b00 = B00[pp, m1^2, m2^2];
b11 = B11[pp, m1^2, m2^2];
(* Use in spinor traces and amplitudes *)
```

## Dimensional Regularization

All integrals computed in **D = 4 - 2ε** dimensions:

- **ε → 0** limit for physical results
- Pole structure from **1/ε²** (UV) and **1/ε** (IR)
- Automatically handled by LoopTools

## Accuracy and Performance

| Feature | Capability |
|---------|-----------|
| Precision | ~15 significant digits (double precision) |
| Speed | μs per integral |
| Threshold handling | Automatic for on-shell singularities |
| Kinematic regime | Full complex plane support |

## Common Kinematic Inputs

### On-Shell Conditions
- **m² = 0** (massless particle): B0[pp, 0, m²]
- **pp = 0** (soft external momentum): B0[0, m1², m2²]
- **pp = (m1 + m2)²** (threshold)

### Mandelstam Variables
- **s = (p1 + p2)²** (center-of-mass energy)
- **t = (p1 - p3)²** (momentum transfer)
- **u = (p1 - p4)²** (auxiliary)

## Integration with FeynCalc

LoopTools integrals are called automatically by:

```mathematica
OneLoopSimplify[]    (* Reduces 1-loop amplitudes *)
PaXEvaluate[]        (* Package-X interface *)
LoopsImportResults[] (* Direct import *)
```

## Numerical Stability

**Avoid:**
- Very small masses with large momenta (precision loss)
- Exactly on-shell singularities (analytic continuation needed)
- Extreme kinematic ranges (use alternative methods)

**Recommended:**
- Use symbolic evaluation first, substitute numbers last
- Check intermediate results for convergence
- Use higher precision (quadruple) for critical regions

## Comparison with Alternatives

| Tool | Loop Order | Speed | Accuracy | QED/QCD |
|------|-----------|-------|----------|---------|
| LoopTools | 1-loop only | Fastest | ~15 digits | ✓ |
| FIESTA | Multi-loop | Slower | Configurable | ✓ |
| PySecDec | Multi-loop | Slow | Configurable | ✓ |
| Package-X | 1-loop | Fast | Symbolic | ✓ |

## Best Practices

1. **Structure calculations** to use LoopTools where possible (1-loop)
2. **Store intermediate** results to avoid recomputation
3. **Use symmetries** to reduce number of independent integrals
4. **Parallelize** batch jobs for many kinematic points
5. **Validate** against published results for known processes

## References

- LoopTools manual: http://www.feynarts.de/looptools/
- FeynHelpers documentation
- Examples: `feyncalc-tools-skill/examples/02-LoopTools-1loop-integrals.m`

---

**Last Updated:** May 2026
**Interface Version:** FeynHelpers 9.x+
