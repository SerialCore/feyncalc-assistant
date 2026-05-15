# FeynCalc Tools and Integration Functions Reference

## Integration and Reduction Tools

### FIRE Interface (Integration-By-Parts)

- **FIREBurn** - Run FIRE IBP reduction
- **FIRECreateConfigFile** - Generate FIRE configuration
- **FIREImportResults** - Import reduced results
- **FIRERunReduction** - Execute reduction pipeline
- **FIREDatabase** - Database management for reductions

### Loop Integral Decomposition

- **TID** - Tensor Integral Decomposition
- **ApartFF** - Partial fraction decomposition
- **LoopIntegralToPropagators** - Convert to propagator form
- **ToSFAD** - Convert to Standard Form of FAD

### LoopTools Integration

- **LToolsUsageExamples** - One-loop integral evaluation
- **A0** - Tadpole integrals
- **B0** - Box-type integrals
- **C0** - Triangle integrals
- **D0** - Four-point integrals

## Master Integrals and Topology

### Topology Identification

- **FCTopology** - Define loop integral topologies
- **TopologyMapping** - Map equivalent topologies
- **TopoID** - Identify topology from integrals
- **TemplateTopologies** - Standard topology templates

### Master Integral Selection

- **MasterIntegralQ** - Check if integral is master
- **SelectIntegrals** - Filter integral lists
- **IntegralBasis** - Construct integral basis

## Advanced Reduction Techniques

### Differential Equations (Kira Interface)

- **KiraCreateConfigFiles** - Generate Kira configuration
- **KiraImportResults** - Import differential equation results
- **KiraRunReduction** - Execute Kira reduction

### Sector Decomposition

- **FSACreateMathematicaScripts** - FIESTA sector decomposition
- **FSARunIntegration** - Execute FIESTA integration
- **FSALoadNumericalResults** - Load numerical results

## Verification and Validation

### Consistency Checks

- **VerifyTIDL** - Verify tensor integral decomposition
- **MiCalculations** - Master integral validation
- **GrossNeveuMultiloopTID** - Known result verification
- **AsymptoticExpansion** - Expand in limits

### Renormalization Verification

- **RenormalizationCheck** - Validate renormalization
- **CounterTerms** - Identify counter term structure
- **BetaFunctionCheck** - Verify beta functions

## Batch Processing and Automation

### Scripting and Parallelization

- **CreateScriptFile** - Generate computation scripts
- **RunProcess** - Execute external processes
- **ParallelJob** - Parallel computation support
- **BatchRunner** - Automate batch calculations

### Output Management

- **ExportResults** - Save results to files
- **ImportResults** - Load computation results
- **FormatResults** - Organize output

## Symbolic Manipulation

### Advanced Simplification

- **Collect** - Group by expression structure
- **Collect2** - Two-level collection
- **FactorList** - Factorization tools
- **Expand** - Expand expressions with care

### Expression Handling

- **ReplaceAll** - Pattern-based replacement
- **ReplaceRepeated** - Iterative replacement
- **Simplify** - General simplification
- **FullSimplify** - Aggressive simplification

## Cross Section Calculation

- **CrossSectionFormula** - Standard calculation formulas
- **DifferentialCrossSection** - dσ/dΩ calculations
- **IntegratedCrossSection** - Total cross sections
- **PolynomialExpand** - Phase space integrals
