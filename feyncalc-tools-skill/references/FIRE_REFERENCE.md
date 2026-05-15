# FIRE IBP Reduction Reference

**Source:** FeynHelpers Comprehensive Function Reference  
**Category:** Fiesta Integration Reduction Engine - Interface for the FIRE IBP (Integration By Parts) reduction program

FIRE (Fiesta Integration Reduction Engine) is a powerful tool for reducing multi-loop Feynman integrals using Integration-By-Parts (IBP) relations. FeynHelpers provides a comprehensive interface to FIRE, automating the configuration generation, execution, and result import.

## Key Concepts

### Integration-By-Parts (IBP)
IBP relations reduce multi-loop integrals to a smaller set of Master Integrals (MIs). FIRE performs these reductions automatically.

### Topologies and Propagators
- **FCTopology**: FeynCalc's representation of loop integral topologies
- **FeynAmpDenominator**: Low-level representation of propagators and loop structures

### Reduction Process
1. Define topology (kinematic structure)
2. Generate IBP relations with FIRE
3. Import results back to Mathematica
4. Express amplitudes in terms of Master Integrals

## Main Functions

### Core Workflow Functions

**FIREBurn**
- Reduces loop integrals to Master Integrals using IBP relations
- Takes FCTopology with loop momenta and propagators
- Returns simplified expressions with MIs and coefficients

**FIRECreateConfigFile**
- Generates FIRE configuration files (.config)
- Specifies topology name, propagators, and reduction parameters
- Config files control FIRE's behavior and performance

**FIREImportResults**
- Imports reduction results from FIRE back into Mathematica
- Maps FIRE IBP IDs to FCTopology structure
- Returns ready-to-use Master Integral replacements

### Advanced Functions

**FIREPrepareStartFile**
- Creates FIRE's start file for initial reduction setup
- Defines which integrals to target

**FIREAnalyzeOutput**
- Analyzes FIRE output to check for convergence/errors
- Provides diagnostic information

## Usage Example

```mathematica
(* Load FeynCalc and FeynHelpers *)
<< FeynCalc`
<< FeynHelpers`

(* Define a simple 1-loop box topology *)
topo = FCTopology["box1L",
  {FeynAmpDenominator[
    PropagatorDenominator[k, 0],
    PropagatorDenominator[k + p1, 0],
    PropagatorDenominator[k + p1 + p2, 0],
    PropagatorDenominator[k + p1 + p2 + p3, 0]
  ]},
  {k},
  {p1, p2, p3, p4},
  {}
];

(* Generate IBP reductions *)
result = FIREBurn[topo, {FIRE -> "/path/to/FIRE"}];
```

## Common Options

- **FIRE**: Path to FIRE executable
- **FIREPath**: Directory for intermediate files
- **TimeConstrain**: Max time per integral reduction
- **MaxIterations**: Limit on IBP iteration steps
- **Method**: Reduction strategy (Laporta, etc.)

## Performance Considerations

1. **Complexity**: Multi-loop problems can be CPU-intensive
2. **Memory**: Large topologies require significant RAM
3. **Parallel Execution**: FIRE can utilize multiple cores
4. **Caching**: Results can be saved for reuse

## Related Tools

- **Kira**: Alternative IBP reduction (different algorithm)
- **FIESTA**: Multi-loop numerical integration
- **LoopTools**: One-loop evaluation
- **PySecDec**: General numerical integration

## Troubleshooting

| Issue | Solution |
|-------|----------|
| FIRE not found | Verify FIRE binary path in FIRE option |
| Convergence issues | Check propagator structure, simplify topology |
| Memory errors | Reduce problem size or use 64-bit FIRE |
| Wrong results | Verify propagators, check for linear dependencies |

## Best Practices

1. **Use ApartFF** before FIREBurn to separate different sectors
2. **Check topology validity** with FCLoopBasisExtract first
3. **Test on simple cases** before production runs
4. **Monitor progress** with verbose output options
5. **Cache results** for repeated calculations

---

**Source:** FeynHelpers manual, FIRE documentation  
**For examples:** See `feyncalc-tools-skill/examples/01-FIRE-ibp-reduction.m`
