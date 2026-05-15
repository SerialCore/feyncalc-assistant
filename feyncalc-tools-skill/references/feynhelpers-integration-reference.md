# FeynCalc FeynHelpers Integration Reference

## FeynHelpers External Tools Integration

### FIESTA (Numerical Integration)

**Description**: Fiesta Integration Evaluation by a Sum of Terms in Asymptotic expansion

- **FSACreateMathematicaScripts** - Generate FIESTA calculation scripts
- **FSAOrderInEps** - Set expansion order in ε
- **FSAPrecision** - Numerical precision control
- **FSAIntegrator** - Choose integration algorithm
- **FSADataPath** - Output directory management
- **FSAParameterRules** - Kinematic parameters for evaluation

### FIRE6 Integration Reduction Engine

**Description**: Interface for FIRE IBP reduction

- **FIREBurn** - Execute IBP reduction
- **FIRECreateConfigFile** - Configuration file generation
- **FIRECreateStartFile** - Start file preparation
- **FIREImportResults** - Result import and processing
- **FIREDatabase** - Result caching and database
- **FIREThreads** - Parallel processing control

### PySecDec (Numerical Integration)

**Description**: Sector decomposition and numerical evaluation

- **PSDCreatePythonScripts** - Generate PySecDec scripts
- **PSDRunIntegration** - Execute PySecDec integration
- **PSDIntegrator** - Integration method selection
- **PSDRegionNumber** - Region selection
- **PSDLoadNumericalResults** - Import results

### Package-X Integration

**Description**: One-loop integral evaluation

- **PaXEvaluate** - Direct one-loop evaluation
- **PaXSimplify** - One-loop simplification
- **PaXConvert** - Format conversion for Package-X

### LoopTools Integration

**Description**: One-loop scalar integrals

- **LToolsEvaluate** - Evaluate one-loop integrals
- **A0, B0, C0, D0** - Standard scalar integral functions

### Kira Interface

**Description**: Integration reduction via differential equations

- **KiraCreateConfigFiles** - Configuration generation
- **KiraCreateJobFile** - Job specification
- **KiraImportResults** - Result import
- **KiraRunReduction** - Execute Kira reduction

### QGRAF Diagram Generation

**Description**: Automated Feynman diagram generation

- **QGCreate** - Initialize QGRAF calculation
- **QGRunQGraf** - Execute QGRAF
- **QGImportDiagrams** - Import generated diagrams
- **QGFormatConversion** - Diagram format conversion

### Fermat Computer Algebra

**Description**: Symbolic matrix operations

- **FerRowReduce** - Row reduction of matrices
- **FerSolve** - Solve linear systems
- **FerMatrix** - Matrix operations

## Configuration and Setup

### Path Configuration

- **$FeynCalcDirectory** - FeynCalc installation path
- **$FeynHelpersDirectory** - FeynHelpers installation path
- **$FeynHelpersLoadInterfaces** - Interface loading control

### Global Options

- **Global`Options` - Default option settings
- **$ProcessorCount** - CPU core detection
- **$TemporaryDirectory** - Temporary file location

## Output and Result Management

### File I/O

- **Export** - Save results to disk
- **Import** - Load results from disk
- **Get** - Load Mathematica code files
- **Put** - Save Mathematica expressions

### Result Processing

- **Chop** - Remove numerical noise
- **Simplify** - Symbolic simplification
- **N** - Numerical evaluation
- **ReplaceAll** - Pattern substitution

## Debugging and Logging

- **Print** - Output diagnostics
- **Message** - Warning system
- **Timing** - Performance measurement
- **MemoryInUse** - Memory monitoring
- **FIREShowOutput** - Debug verbosity control
- **FSAShowOutput** - FIESTA verbosity
