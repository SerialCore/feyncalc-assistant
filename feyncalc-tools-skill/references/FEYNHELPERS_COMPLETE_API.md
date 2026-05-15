# FeynHelpers Comprehensive Function Reference

**Complete reference guide extracted from FeynHelpers manual (367 functions across 10 categories)**

Last Updated: May 2026

## Table of Contents

1. [Configuration Variables](#configuration) - 12 functions
2. [FIESTA Functions](#fiesta) - 78 functions
3. [FIRE Functions](#fire) - 37 functions
4. [Fermat Functions](#fermat) - 10 functions
5. [Kira Functions](#kira) - 20 functions
6. [LoopTools Functions](#looptools) - 75 functions
7. [PSD Functions](#psd) - 69 functions
8. [Package-X Functions](#packagex) - 28 functions
9. [QG/QGRAF Functions](#qg) - 31 functions
10. [Utility Functions](#utility) - 7 functions

## Function Statistics

| Category | Count | Description |
|----------|-------|-------------|
| Configuration | 12 | Global configuration variables and settings for FeynHelpers |
| FIESTA | 78 | Fiesta Integration Evaluation by a Sum of Terms in Asymptotic expansion interface |
| FIRE | 37 | Fiesta Integration Reduction Engine - Interface for the FIRE IBP (Integration By Parts) reduction program |
| Fermat | 10 | Fermat computer algebra system interface - For symbolic computation |
| Kira | 20 | Kira - Integration Reduction Application interface for Differential Equations |
| LoopTools | 75 | LoopTools - Tools for loop integrals and calculations. Calculates one-loop scalar functions |
| PSD | 69 | PySecDec integration and evaluation interface - Numerical integration of multi-dimensional integrals |
| PackageX | 28 | Package-X - A mathematica package for the analytic calculation of one-loop integrals |
| QG | 31 | QG - Interface to QGRAF (Quick Graph Analysis For Feynman diagrams) |
| Utility | 7 | General utility and helper functions |

## Configuration Variables

**Description:** Global configuration variables and settings for FeynHelpers
**Functions:** 12

### Quick Reference

| Function | Description |
|----------|-------------|
| `DollarFeynHelpersDirectory` | Configuration or utility function... |
| `DollarFeynHelpersLastCommitDateHash` | Configuration or utility function... |
| `DollarFeynHelpersLoadInterfaces` | Configuration or utility function... |
| `DollarFeynHelpersVersion` | Configuration or utility function... |
| `DollarLTools` | Configuration or utility function... |
| `DollarQGInsertionsDirectory` | with QGRAF.... |
| `DollarQGLogOutputAmplitudes` | Configuration or utility function... |
| `DollarQGLogOutputDiagrams` | Configuration or utility function... |
| `DollarQGModelsDirectory` | Configuration or utility function... |
| `DollarQGScriptsDirectory` | Configuration or utility function... |
| `DollarQGStylesDirectory` | Configuration or utility function... |
| `DollarQGTeXDirectory` | Configuration or utility function... |

### Detailed Reference

#### DollarFeynHelpersDirectory

**Description:**  
Configuration or utility function

---

#### DollarFeynHelpersLastCommitDateHash

**Description:**  
Configuration or utility function

---

#### DollarFeynHelpersLoadInterfaces

**Description:**  
Configuration or utility function

---

#### DollarFeynHelpersVersion

**Description:**  
Configuration or utility function

---

#### DollarLTools

**Description:**  
Configuration or utility function

---

#### DollarQGInsertionsDirectory

**Description:**  
with QGRAF.

---

#### DollarQGLogOutputAmplitudes

**Description:**  
Configuration or utility function

---

#### DollarQGLogOutputDiagrams

**Description:**  
Configuration or utility function

---

#### DollarQGModelsDirectory

**Description:**  
Configuration or utility function

---

#### DollarQGScriptsDirectory

**Description:**  
Configuration or utility function

---

#### DollarQGStylesDirectory

**Description:**  
Configuration or utility function

---

#### DollarQGTeXDirectory

**Description:**  
Configuration or utility function

---


## FIESTA Functions

**Description:** Fiesta Integration Evaluation by a Sum of Terms in Asymptotic expansion interface
**Functions:** 78

### Quick Reference

| Function | Description |
|----------|-------------|
| `FSAAdditionalPrefactor` | It specifies the additional prefactor to be multiplied with... |
| `FSAAnalyticIntegration` | It specifies the value of the AnalyticIntegration option to... |
| `FSAAnalyzeWorstPower` | It specifies the value of the AnalyzeWorstPower option to be... |
| `FSAAssemblyIntegration` | It specifies the value of the AssemblyIntegration option to... |
| `FSAAsyLP` | It specifies the value of the AsyLP option to be passed to t... |
| `FSABalanceMode` | It specifies the value of the BalanceMode option to be passe... |
| `FSABalancePower` | It specifies the value of the BalancePower option to be pass... |
| `FSABalanceSamplingPoints` | It specifies the value of the BalanceSamplingPoints option t... |
| `FSABucketSize` | It specifies the value of the BucketSize option to be passed... |
| `FSACIntegratePath` | It specifies the value of the CIntegratePath option to be pa... |
| `FSAChunkSize` | It specifies the value of the ChunkSize option to be passed... |
| `FSAComplexMode` | It specifies the value of the ComplexMode option to be passe... |
| `FSAContourShiftCoefficient` | It specifies the value of the ContourShiftCoefficient option... |
| `FSAContourShiftIgnoreFail` | It specifies the value of the ContourShiftIgnoreFail option... |
| `FSAContourShiftShape` | It specifies the value of the ContourShiftShape option to be... |
| `FSACreateMathematicaScripts` | topology topo. The files are saved to the directory path/top... |
| `FSADataPath` | It specifies the value of the DataPath option to be passed t... |
| `FSADebugAllEntries` | It specifies the value of the DebugAllEntries option to be p... |
| `FSADebugMemory` | It specifies the value of the DebugMemory option to be passe... |
| `FSADebugParallel` | It specifies the value of the DebugParallel option to be pas... |
| `FSADebugSector` | It specifies the value of the DebugSector option to be passe... |
| `FSADryRun` | When set to True, no files will be written to the disk.... |
| `FSAEpVarNegativeTermsHandling` | It specifies the value of the EpVarNegativeTermsHandling opt... |
| `FSAExactIntegrationOrder` | It specifies the value of the ExactIntegrationOrder option t... |
| `FSAExactIntegrationTimeout` | It specifies the value of the ExactIntegrationTimeout option... |
| `FSAExpandResult` | It specifies the value of the ExpandResult option to be pass... |
| `FSAExpandVar` | It specifies the value of the ExpandVar option to be passed... |
| `FSAFixSectors` | It specifies the value of the FixSectors option to be passed... |
| `FSAFixedContourShift` | It specifies the value of the FixedContourShift option to be... |
| `FSAGPUIntegration` | It specifies the value of the GPUIntegration option to be pa... |
| `FSAGraph` | It specifies the value of the Graph option to be passed to t... |
| `FSAIntegrator` | It specifies the value of the Integrator option to be passed... |
| `FSAIntegratorOptions` | It specifies the value of the IntegratorOptions option to be... |
| `FSALambdaIterations` | It specifies the value of the LambdaIterations option to be... |
| `FSALambdaSplit` | It specifies the value of the LambdaSplit option to be passe... |
| `FSALoadNumericalResults` | files is the output of FSAPrepareSDEvaluate that contains th... |
| `FSAMPMin` | It specifies the value of the MPMin option to be passed to t... |
| `FSAMPPrecisionShift` | It specifies the value of the MPPrecisionShift option to be... |
| `FSAMPSmallX` | It specifies the value of the MPSmallX option to be passed t... |
| `FSAMPThreshold` | It specifies the value of the MPThreshold option to be passe... |
| `FSAMathematicaBinary` | It specifies the value of the MathematicaBinary option to be... |
| `FSAMathematicaKernelPath` | It specifies the full path to the Mathematica Kernel that wi... |
| `FSAMinimizeContourTransformation` | It specifies the value of the MinimizeContourTransformation... |
| `FSAMixSectors` | It specifies the value of the MixSectors option to be passed... |
| `FSANoAVX` | It specifies the value of the NoAVX option to be passed to t... |
| `FSANoDatabaseLock` | It specifies the value of the NoDatabaseLock option to be pa... |
| `FSANumberOfLinks` | It specifies the value of the NumberOfLinks option to be pas... |
| `FSANumberOfSubkernels` | It specifies the value of the NumberOfSubkernels option to b... |
| `FSAOnlyPrepare` | It specifies the value of the OnlyPrepare option to be passe... |
| `FSAOnlyPrepareRegions` | It specifies the value of the OnlyPrepareRegions option to b... |
| `FSAOptimizeIntegrationStrings` | It specifies the value of the OptimizeIntegrationStrings opt... |
| `FSAOrderInEps` | It specifies the order in \(\) up to which the integral need... |
| `FSAPMVar` | It specifies the value of the PMVar option to be passed to t... |
| `FSAParameterRules` | It specifies numerical values of kinematic parameters passed... |
| `FSAPath` | Configuration or utility function... |
| `FSAPolesMultiplicity` | It specifies the value of the PolesMultiplicity option to be... |
| `FSAPrecision` | It specifies the value of the Precision option to be passed... |
| `FSAPrimarySectorCoefficients` | It specifies the value of the PrimarySectorCoefficients opti... |
| `FSAQHullPath` | It specifies the value of the QHullPath option to be passed... |
| `FSARegVar` | It specifies the value of the RegVar option to be passed to... |
| `FSARegionNumber` | It specifies the value of the RegionNumber option to be pass... |
| `FSARemoveDatabases` | It specifies the value of the RemoveDatabases option to be p... |
| `FSAResolutionMode` | It specifies the value of the ResolutionMode option to be pa... |
| `FSAReturnErrorWithBrackets` | It specifies the value of the ReturnErrorWithBrackets option... |
| `FSARunIntegration` | function returns True if the evaluation succeeds and False o... |
| `FSASDExpandAsy` | expanded using the method of regions. The default value is F... |
| `FSASDExpandAsyOrder` | which the integral should be expanded in the respective vari... |
| `FSAScriptFileName` | value is "FIESTAScript.m".... |
| `FSASectorSplitting` | It specifies the value of the SectorSplitting option to be p... |
| `FSASectorSymmetries` | It specifies the value of the SectorSymmetries option to be... |
| `FSASeparateTerms` | It specifies the value of the SeparateTerms option to be pas... |
| `FSAShowOutput` | When set to True, the output of the current process run will... |
| `FSAStrategy` | It specifies the value of the Strategy option to be passed t... |
| `FSAUsingC` | It specifies the value of the UsingC option to be passed to... |
| `FSAXVar` | It specifies the value of the XVar option to be passed to th... |
| `FSAZeroCheckCount` | It specifies the value of the ZeroCheckCount option to be pa... |
| `FSAd0` | It specifies the value of the d0 option to be passed to the... |
| `FiestaUsageExamples` | FCTopology symbols). If needed, those scripts can be also ev... |

### Detailed Reference

#### FSAAdditionalPrefactor

**Description:**  
It specifies the additional prefactor to be multiplied with the result of the integral evaluation.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAAnalyticIntegration

**Description:**  
It specifies the value of the AnalyticIntegration option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAAnalyzeWorstPower

**Description:**  
It specifies the value of the AnalyzeWorstPower option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAAssemblyIntegration

**Description:**  
It specifies the value of the AssemblyIntegration option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAAsyLP

**Description:**  
It specifies the value of the AsyLP option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSABalanceMode

**Description:**  
It specifies the value of the BalanceMode option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSABalancePower

**Description:**  
It specifies the value of the BalancePower option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSABalanceSamplingPoints

**Description:**  
It specifies the value of the BalanceSamplingPoints option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSABucketSize

**Description:**  
It specifies the value of the BucketSize option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSACIntegratePath

**Description:**  
It specifies the value of the CIntegratePath option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAChunkSize

**Description:**  
It specifies the value of the ChunkSize option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAComplexMode

**Description:**  
It specifies the value of the ComplexMode option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAContourShiftCoefficient

**Description:**  
It specifies the value of the ContourShiftCoefficient option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAContourShiftIgnoreFail

**Description:**  
It specifies the value of the ContourShiftIgnoreFail option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAContourShiftShape

**Description:**  
It specifies the value of the ContourShiftShape option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSACreateMathematicaScripts

**Description:**  
topology topo. The files are saved to the directory path/topoNameXindices. The function returns a list of two strings that point to the script for FIESTA and the output file. One can also use the FeynAmpDenominator-representation as in

**Warnings/Caveats:**

⚠️ option that you most likely would like to specify is

**Related Functions:**

- FSAOrderInEps
- FSAIntegrator
- FSAComplexMode
- FSASDExpandAsy
- FSASDExpandAsyOrder

---

#### FSADataPath

**Description:**  
It specifies the value of the DataPath option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSADebugAllEntries

**Description:**  
It specifies the value of the DebugAllEntries option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSADebugMemory

**Description:**  
It specifies the value of the DebugMemory option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSADebugParallel

**Description:**  
It specifies the value of the DebugParallel option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSADebugSector

**Description:**  
It specifies the value of the DebugSector option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSADryRun

**Description:**  
When set to True, no files will be written to the disk.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAEpVarNegativeTermsHandling

**Description:**  
It specifies the value of the EpVarNegativeTermsHandling option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAExactIntegrationOrder

**Description:**  
It specifies the value of the ExactIntegrationOrder option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAExactIntegrationTimeout

**Description:**  
It specifies the value of the ExactIntegrationTimeout option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAExpandResult

**Description:**  
It specifies the value of the ExpandResult option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAExpandVar

**Description:**  
It specifies the value of the ExpandVar option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAFixSectors

**Description:**  
It specifies the value of the FixSectors option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAFixedContourShift

**Description:**  
It specifies the value of the FixedContourShift option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAGPUIntegration

**Description:**  
It specifies the value of the GPUIntegration option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAGraph

**Description:**  
It specifies the value of the Graph option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAIntegrator

**Description:**  
It specifies the value of the Integrator option to be passed to the FIESTA package when evaluating an integral. The default value is "quasiMonteCarlo". Other possible values are "tensorTrain", "vegasCuba", "suaveCuba",

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAIntegratorOptions

**Description:**  
It specifies the value of the IntegratorOptions option to be passed to the FIESTA package when evaluating an integral. The default value is \{ \{ "maxeval",\ "50000"\},\ \{ "epsrel",\ "1.000000E-05"\},\ \{ "epsabs",\ "1.000000E-12"\},\ \{ "integralTr

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSALambdaIterations

**Description:**  
It specifies the value of the LambdaIterations option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSALambdaSplit

**Description:**  
It specifies the value of the LambdaSplit option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSALoadNumericalResults

**Description:**  
files is the output of FSAPrepareSDEvaluate that contains the full paths to FIESTAScript.m and the output file. The optionChop (set to 10^(-10) by default) tells the function to remove numerical artefacts.

**Related Functions:**

- PSDCreatePythonScripts

---

#### FSAMPMin

**Description:**  
It specifies the value of the MPMin option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMPPrecisionShift

**Description:**  
It specifies the value of the MPPrecisionShift option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMPSmallX

**Description:**  
It specifies the value of the MPSmallX option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMPThreshold

**Description:**  
It specifies the value of the MPThreshold option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMathematicaBinary

**Description:**  
It specifies the value of the MathematicaBinary option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMathematicaKernelPath

**Description:**  
It specifies the full path to the Mathematica Kernel that will be used to run FIESTA. The default value is Automatic.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMinimizeContourTransformation

**Description:**  
It specifies the value of the MinimizeContourTransformation option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAMixSectors

**Description:**  
It specifies the value of the MixSectors option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSANoAVX

**Description:**  
It specifies the value of the NoAVX option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSANoDatabaseLock

**Description:**  
It specifies the value of the NoDatabaseLock option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSANumberOfLinks

**Description:**  
It specifies the value of the NumberOfLinks option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSANumberOfSubkernels

**Description:**  
It specifies the value of the NumberOfSubkernels option to be passed to the FIESTA package when evaluating an integral. The default value is 4 meaning that 4 parallel kernels will be used during the computation.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAOnlyPrepare

**Description:**  
It specifies the value of the OnlyPrepare option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAOnlyPrepareRegions

**Description:**  
It specifies the value of the OnlyPrepareRegions option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAOptimizeIntegrationStrings

**Description:**  
It specifies the value of the OptimizeIntegrationStrings option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAOrderInEps

**Description:**  
It specifies the order in \(\) up to which the integral needs to be calculated. The default value is 0.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAPMVar

**Description:**  
It specifies the value of the PMVar option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAParameterRules

**Description:**  
It specifies numerical values of kinematic parameters passed to FIESTA's UF function.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAPath

**Description:**  
Configuration or utility function

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAPolesMultiplicity

**Description:**  
It specifies the value of the PolesMultiplicity option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAPrecision

**Description:**  
It specifies the value of the Precision option to be passed to the FIESTA package when evaluating an integral. The default value is 8 meaning 8 significant digits.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAPrimarySectorCoefficients

**Description:**  
It specifies the value of the PrimarySectorCoefficients option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAQHullPath

**Description:**  
It specifies the value of the QHullPath option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSARegVar

**Description:**  
It specifies the value of the RegVar option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSARegionNumber

**Description:**  
It specifies the value of the RegionNumber option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSARemoveDatabases

**Description:**  
It specifies the value of the RemoveDatabases option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAResolutionMode

**Description:**  
It specifies the value of the ResolutionMode option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAReturnErrorWithBrackets

**Description:**  
It specifies the value of the ReturnErrorWithBrackets option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSARunIntegration

**Description:**  
function returns True if the evaluation succeeds and False otherwise. Alternatively, one can use FSARunIntegration[ path,\ topo]} where topo is an FCTopology symbol and the full path is implied to be path/topoName/FiestaScript.m.

**Related Functions:**

- FSAShowOutput
- FSAMathematicaKernelPath

---

#### FSASDExpandAsy

**Description:**  
expanded using the method of regions. The default value is False

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSASDExpandAsyOrder

**Description:**  
which the integral should be expanded in the respective variable. The default value is 0.

**Related Functions:**

- FSAPrepareMathematicaScripts
- FSASDExpandAsy

---

#### FSAScriptFileName

**Description:**  
value is "FIESTAScript.m".

**Related Functions:**

- FSAPrepareMathematicaScripts
- FSASDExpandAsy

---

#### FSASectorSplitting

**Description:**  
It specifies the value of the SectorSplitting option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSASectorSymmetries

**Description:**  
It specifies the value of the SectorSymmetries option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSASeparateTerms

**Description:**  
It specifies the value of the SeparateTerms option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAShowOutput

**Description:**  
When set to True, the output of the current process run will be shown via Print. When set to False the output is suppressed.

**Related Functions:**

- FSARunIntegration

---

#### FSAStrategy

**Description:**  
It specifies the value of the Strategy option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAUsingC

**Description:**  
It specifies the value of the UsingC option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAXVar

**Description:**  
It specifies the value of the XVar option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAZeroCheckCount

**Description:**  
It specifies the value of the ZeroCheckCount option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FSAd0

**Description:**  
It specifies the value of the d0 option to be passed to the FIESTA package when evaluating an integral.

**Related Functions:**

- FSAPrepareMathematicaScripts

---

#### FiestaUsageExamples

**Description:**  
FCTopology symbols). If needed, those scripts can be also evaluated in background. The main high-level function of this interface is called FSACreateMathematicaScripts. In the simplest case we need two

**Options/Parameters:**

- `the`
- `if`

---


## FIRE Functions

**Description:** Fiesta Integration Reduction Engine - Interface for the FIRE IBP (Integration By Parts) reduction program
**Functions:** 37

### Quick Reference

| Function | Description |
|----------|-------------|
| `FIREAddPropagators` | propagators and put them to unity after the reduction is com... |
| `FIREAutoDetectRestrictions` | It specifies the value of the AutoDetectRestrictions option... |
| `FIREBinaryPath` | The default value is FileNameJoin[ \{ \$UserBaseDirectory,\... |
| `FIREBucket` | It specifies the \#{ bucket} parameter to be set in a FIRE .... |
| `FIREBurn` | p1,\ p2,\ ...} with integration-by-parts (IBP) relations. FI... |
| `FIRECalc` | It specifies the \#{ calc} parameter to be set in a FIRE .co... |
| `FIRECompressor` | It specifies the \#{ compressor} parameter to be set in a FI... |
| `FIREConfigFiles` | The first file contains the lists of loop momenta, external... |
| `FIRECreateConfigFile` | path/topoName as topoName.config where topoName is the FCTop... |
| `FIRECreateIntegralFile` | path/topoName/LoopIntegrals.m and can be referred to in the... |
| `FIRECreateLiteRedFiles` | background via RunProcess. The function returns True if the... |
| `FIRECreateStartFile` | RunProcess. The function returns True if the evaluation succ... |
| `FIREDatabase` | It specifies the \#{ database} parameter to be set in a FIRE... |
| `FIREFthreads` | It specifies the \#{ fthreads} parameter to be set in a FIRE... |
| `FIREImportResults` | Notice that topoName can be also a list of replacement rules... |
| `FIREIntegrals` | It specifies the \#{ integrals} parameter to be set in a FIR... |
| `FIRELI` | It specifies the value of the LI option when running FIRE's... |
| `FIRELthreads` | It specifies the \#{ lthreads} parameter to be set in a FIRE... |
| `FIREMathematicaKernelPath` | It specifies the full path to the Mathematica Kernel that wi... |
| `FIREOutput` | It specifies the \#{ output} parameter to be set in a FIRE .... |
| `FIREParallel` | It specifies whether the preparation of start or sbases file... |
| `FIREPath` | The default value is FileNameJoin[ \{ \$UserBaseDirectory,\... |
| `FIREPosPref` | It specifies the \#{ pospref} parameter to be set in a FIRE... |
| `FIREPrepareStartFile` | The functions creates the corresponding Mathematica script C... |
| `FIREProblemId` | It specifies the problem ID for the reduction. The default v... |
| `FIRERun` | files.... |
| `FIRERunReduction` | True if the evaluation succeeds and False otherwise. If path... |
| `FIREShowOutput` | When set to True, the output of the current process run will... |
| `FIRESilentMode` | i.e.~warnings or error messages will be still visible.... |
| `FIREStartFile` | is the Database folder inside \$FeynCalcDirectory.... |
| `FIRESthreads` | It specifies the \#{ lthreads} parameter to be set in a FIRE... |
| `FIREThreads` | It specifies the \#{ threads} parameter to be set in a FIRE... |
| `FIREToFCTopology` | proper FCTopology object. Use the option Names to specify th... |
| `FIREUsageExamples` | the corresponding lists of FCTopology symbols) to masters. I... |
| `FIREUseLiteRed` | It specifies whether the reduction should be prepared using... |
| `FIREUsingFermat` | Before you activate FERMAT, please make sure that you have r... |
| `FireUsageExamples` | the corresponding lists of FCTopology symbols) to masters. I... |

### Detailed Reference

#### FIREAddPropagators

**Description:**  
propagators and put them to unity after the reduction is complete. In some cases it may be desirable to choose the missing propagators manually. This can be done by specifying the propagators via AddPropagators->\{ prop1,\ prop2,\ ...\}}.

**Related Functions:**

- FIREBurn

---

#### FIREAutoDetectRestrictions

**Description:**  
It specifies the value of the AutoDetectRestrictions option when running FIRE's Prepare command. The default value is True.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIREBinaryPath

**Description:**  
The default value is FileNameJoin[ \{ \$UserBaseDirectory,\ "Applications",\ "FIRE6",\ "bin",\ "FIRE6"\}]}.

**Related Functions:**

- FIRERunReduction

---

#### FIREBucket

**Description:**  
It specifies the \#{ bucket} parameter to be set in a FIRE .config-file. The default value is 29.

**Related Functions:**

- FIREThreads
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREIntegrals

---

#### FIREBurn

**Description:**  
p1,\ p2,\ ...} with integration-by-parts (IBP) relations. FIREBurn expects that the input does not contain any loop integrals with linearly dependent propagators. Therefore, prior to starting the reduction, use ApartFF.

---

#### FIRECalc

**Description:**  
It specifies the \#{ calc} parameter to be set in a FIRE .config-file. The default value is ``flint''.

**Related Functions:**

- FIREBucket
- FIREThreads
- FIRECompressor
- FIREFthreads
- FIRELthreads

---

#### FIRECompressor

**Description:**  
It specifies the \#{ compressor} parameter to be set in a FIRE .config-file. The default value is "zstd".

**Related Functions:**

- FIREBucket
- FIREFthreads
- FIRELthreads
- FIREIntegrals
- FIREPosPref

---

#### FIREConfigFiles

**Description:**  
The first file contains the lists of loop momenta, external momenta and propagators. Normally it ends with the FIRE command SaveStart. The second file loads the .start file that was generated previously and

**Related Functions:**

- FIREBurn

---

#### FIRECreateConfigFile

**Description:**  
path/topoName as topoName.config where topoName is the FCTopology-identifier. The function returns the full path to the generated .config file. If the directory specified in path/topoName does not exist, it

**Options/Parameters:**

- `FIREBucket`
- `FIRECompressor`
- `FIREFThreads`
- `FIRELThreads`
- `FIREPosPref`
- `FIRESThreads`
- `FIREThreads`

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREIntegrals

---

#### FIRECreateIntegralFile

**Description:**  
path/topoName/LoopIntegrals.m and can be referred to in the corresponding FIRE .config file. If the directory specified in path/topoName does not exist, it will be created automatically. If it already exists, its content will be

**Related Functions:**

- FIRECreateConfigFile
- FIREIntegrals

---

#### FIRECreateLiteRedFiles

**Description:**  
background via RunProcess. The function returns True if the evaluation succeeds and False otherwise. Notice that lbases files must be created before generating sbases using FIRECreateStartFiles (or running the respective scripts directly) .

**Related Functions:**

- FIRECreateConfigFile
- FIREPrepareStartFile
- FIREMathematicaKernelPath

---

#### FIRECreateStartFile

**Description:**  
RunProcess. The function returns True if the evaluation succeeds and False otherwise. Alternatively, one can use FIRECreateStartFile[ path,\ topo]} where topo is an FCTopology symbol and the full path is implied to be path/topoName/CreateStartFile.m.

**Related Functions:**

- FIRECreateConfigFile
- FIREPrepareStartFile
- FIREMathematicaKernelPath

---

#### FIREDatabase

**Description:**  
It specifies the \#{ database} parameter to be set in a FIRE .config-file. The default value is ./.

**Related Functions:**

- FIREBucket
- FIREThreads
- FIRECompressor
- FIREFthreads
- FIRELthreads

---

#### FIREFthreads

**Description:**  
It specifies the \#{ fthreads} parameter to be set in a FIRE .config-file. The default value is twice times the number of physical cores (\$ProcessorCount) on your machine with the separate home.bway.net/lewis/ mode

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREThreads
- FIRELthreads
- FIREIntegrals

---

#### FIREImportResults

**Description:**  
Notice that topoName can be also a list of replacement rules that link FIRE ids to FCTopology ids. For the sake of convenience one can also use full FCTopology objects instead of their ids as in FIREImportResults[ topo,\ path]} or

**Related Functions:**

- FIRECreateConfigFile
- FIRECreateStartFile
- FIRERunReduction

---

#### FIREIntegrals

**Description:**  
It specifies the \#{ integrals} parameter to be set in a FIRE .config file. The default value is "LoopIntegrals.m".

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIRELI

**Description:**  
It specifies the value of the LI option when running FIRE's Prepare command. The default value is True.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIRELthreads

**Description:**  
It specifies the \#{ lthreads} parameter to be set in a FIRE .config-file. The default value is 4.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREThreads
- FIREFthreads
- FIREIntegrals

---

#### FIREMathematicaKernelPath

**Description:**  
It specifies the full path to the Mathematica Kernel that will be used to run FIRE. The default value is Automatic.

**Related Functions:**

- FIRECreateStartFile

---

#### FIREOutput

**Description:**  
It specifies the \#{ output} parameter to be set in a FIRE .config file. When set to Default, the file name is just the name of topology preceded by ".config"

---

#### FIREParallel

**Description:**  
It specifies whether the preparation of start or sbases files should be parallelized. The default value is 2 meaning that 2 parallel kernels will be used for this task.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIREPath

**Description:**  
The default value is FileNameJoin[ \{ \$UserBaseDirectory,\ "Applications",\ "FIRE6",\ "FIRE6.m"\}]}.

**Related Functions:**

- FIREBurn

---

#### FIREPosPref

**Description:**  
It specifies the \#{ pospref} parameter to be set in a FIRE .config-file. The default value is Default meaning that this parameters is not set.

**Related Functions:**

- FIREThreads
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREIntegrals

---

#### FIREPrepareStartFile

**Description:**  
The functions creates the corresponding Mathematica script CreateStartFile.m and saves it in path/topoName. Notice that the script still needs to be evaluated in Mathematica to generate the actual FIRE .start-file. This can be conveniently done

**Related Functions:**

- FIRECreateConfigFile
- FIRECreateStartFile
- FIRERunReduction

---

#### FIREProblemId

**Description:**  
It specifies the problem ID for the reduction. The default value is 4242.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIRERun

**Description:**  
files.

**Related Functions:**

- FIREBurn

---

#### FIRERunReduction

**Description:**  
True if the evaluation succeeds and False otherwise. If path represents a full path to a file, then this file is used as the .config file. If it is just a path to a directory, then path/topoName/topoName.config is assumed to be the full path.

**Related Functions:**

- FIRECreateConfigFile
- FIRECreateStartFile

---

#### FIREShowOutput

**Description:**  
When set to True, the output of the current process run will be shown via Print. When set to False the output is suppressed.

---

#### FIRESilentMode

**Description:**  
i.e.~warnings or error messages will be still visible.

**Related Functions:**

- FIREBurn

---

#### FIREStartFile

**Description:**  
is the Database folder inside \$FeynCalcDirectory.

**Related Functions:**

- FIREBurn

---

#### FIRESthreads

**Description:**  
It specifies the \#{ lthreads} parameter to be set in a FIRE .config-file. The default value is the number of physical cores (\$ProcessorCount) on your machine.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREThreads
- FIREFthreads
- FIREIntegrals

---

#### FIREThreads

**Description:**  
It specifies the \#{ threads} parameter to be set in a FIRE .config-file. The default value is the number of physical cores (\$ProcessorCount) on your machine.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREIntegrals

---

#### FIREToFCTopology

**Description:**  
proper FCTopology object. Use the option Names to specify the id of the resulting topology.

**Related Functions:**

- FIRECreateConfigFile
- FIREPrepareStartFile

---

#### FIREUsageExamples

**Description:**  
the corresponding lists of FCTopology symbols) to masters. If needed, the reduction can be done by running the corresponding scripts from a Mathematica notebook, although we do not recommend using this approach for complicated calculations.

---

#### FIREUseLiteRed

**Description:**  
It specifies whether the reduction should be prepared using LiteRed. The default value is True.

**Related Functions:**

- FIREBucket
- FIRECompressor
- FIREFthreads
- FIRELthreads
- FIREThreads

---

#### FIREUsingFermat

**Description:**  
Before you activate FERMAT, please make sure that you have read and understood its license agreement.

**Related Functions:**

- FIREBurn

---

#### FireUsageExamples

**Description:**  
the corresponding lists of FCTopology symbols) to masters. If needed, the reduction can be done by running the corresponding scripts from a Mathematica notebook, although we do not recommend using this approach for complicated calculations.

---


## Fermat Functions

**Description:** Fermat computer algebra system interface - For symbolic computation
**Functions:** 10

### Quick Reference

| Function | Description |
|----------|-------------|
| `FerCommand` | strings. At the moment only a very limited set of Fermat ins... |
| `FerImportArrayAsSparseMatrix` | with dimensions dimX and dimY.... |
| `FerInputFile` | temporary file will be automatically created and removed aft... |
| `FerMatrixToFermatArray` | The function returns a string that represents the matrix, a... |
| `FerOutputFile` | temporary file will be automatically created and removed aft... |
| `FerPath` | If set to Automatic, Fermat binaries are expected to be loca... |
| `FerRowReduce` | symbolic variables to be nonzero by default. The location of... |
| `FerRunScript` | The option FerPath should point to an executable Fermat bina... |
| `FerScriptFile` | will be automatically created and removed after a successful... |
| `FerSolve` | matrix using Fermat by R. Lewis. The location of script, inp... |

### Detailed Reference

#### FerCommand

**Description:**  
strings. At the moment only a very limited set of Fermat instructions is implemented.

---

#### FerImportArrayAsSparseMatrix

**Description:**  
with dimensions dimX and dimY.

---

#### FerInputFile

**Description:**  
temporary file will be automatically created and removed after a successful evaluation.

**Related Functions:**

- FerSolve
- FerRowReduce
- FerRunScript

---

#### FerMatrixToFermatArray

**Description:**  
The function returns a string that represents the matrix, a list of auxiliary variables (introduced to be compatible with the restrictions of Fermat) and a replacement rule for converting auxiliary variables

---

#### FerOutputFile

**Description:**  
temporary file will be automatically created and removed after a successful evaluation.

**Related Functions:**

- FerSolve
- FerRowReduce
- FerRunScript

---

#### FerPath

**Description:**  
If set to Automatic, Fermat binaries are expected to be located in FileNameJoin[ \{ \$FeynHelpersDirectory,\ "ExternalTools",\ "Fermat",\ "ferl6",\ "fer64"\}]} and FileNameJoin[ \{ \$FeynHelpersDirectory,\ "ExternalTools",\ "Fermat",\ "ferm6",\ "fer6

**Related Functions:**

- FerSolve
- FerRowReduce
- FerRunScript

---

#### FerRowReduce

**Description:**  
symbolic variables to be nonzero by default. The location of script, input and output files is controlled by the options FerScriptFile, FerInputFile, FerOutputFile. When set to Automatic (default), these

**Warnings/Caveats:**

⚠️ difference

**Related Functions:**

- FerRowReduce

---

#### FerRunScript

**Description:**  
The option FerPath should point to an executable Fermat binary

**Related Functions:**

- FerRowReduce
- FerSolve

---

#### FerScriptFile

**Description:**  
will be automatically created and removed after a successful evaluation.

**Related Functions:**

- FerSolve
- FerRowReduce
- FerRunScript

---

#### FerSolve

**Description:**  
matrix using Fermat by R. Lewis. The location of script, input and output files is controlled by the options FerScriptFile, FerInputFile, FerOutputFile. When set to Automatic (default), these files will be automatically created via

**Related Functions:**

- FerRowReduce

---


## Kira Functions

**Description:** Kira - Integration Reduction Application interface for Differential Equations
**Functions:** 20

### Quick Reference

| Function | Description |
|----------|-------------|
| `KIRAUsageExamples` | the corresponding lists of FCTopology symbols) to masters. I... |
| `KiraBinaryPath` | It specifies the path to the Kira binary. The default value... |
| `KiraCreateConfigFiles` | FCTopology or list thereof. Here sectors is a list of sector... |
| `KiraCreateIntegralFile` | path/topoName/KiraLoopIntegrals.txt and can be referred to i... |
| `KiraCreateJobFile` | e.g.~\{ \{ 1,\ 0,\ 0,\ 0\},\ \{ 1,\ 1,\ 0,\ 0\},\ \{ 1,\ 1,\... |
| `KiraFermatPath` | It specifies the full path to the Fermat binary used by Kira... |
| `KiraGetRS` | belonging to sector sec1. The input can be also a list of su... |
| `KiraImplicitIncomingMomenta` | It specifies incoming momenta in the original amplitude that... |
| `KiraImportResults` | Notice that topoName can be also a list of replacement rules... |
| `KiraIncomingMomenta` | It specifies incoming momenta in the original amplitude. The... |
| `KiraIntegralOrdering` | It specifies the value of the integral_ordering parameter in... |
| `KiraIntegrals` | It specifies the file containing integrals to be reduced by... |
| `KiraJobFileName` | It specifies the file name for the created job file. The def... |
| `KiraLabelSector` | Configuration or utility function... |
| `KiraMassDimensions` | It specifies the mass dimensions of kinematic invariants occ... |
| `KiraMomentumConservation` | It specifies the momentum conservation in the original ampli... |
| `KiraOutgoingMomenta` | It specifies outgoing momenta in the original amplitude. The... |
| `KiraRunReduction` | if the evaluation succeeds and False otherwise. If path repr... |
| `KiraShowOutput` | When set to True, the output of the current process run will... |
| `KiraUsageExamples` | the corresponding lists of FCTopology symbols) to masters. I... |

### Detailed Reference

#### KIRAUsageExamples

**Description:**  
the corresponding lists of FCTopology symbols) to masters. If needed, the reduction can be done by running the corresponding scripts from a Mathematica notebook, although we do not recommend using this approach for complicated calculations.

**Warnings/Caveats:**

⚠️ not only to specify the correct path to the KIRA

---

#### KiraBinaryPath

**Description:**  
It specifies the path to the Kira binary. The default value is just ``kira''.

---

#### KiraCreateConfigFiles

**Description:**  
FCTopology or list thereof. Here sectors is a list of sectors need to be reduced, e.g.~\{ \{ 1,\ 0,\ 0,\ 0\},\ \{ 1,\ 1,\ 0,\ 0\},\ \{ 1,\ 1,\ 1,\ 0\}\}} etc. The functions creates the corresponding yaml files and saves them in

**Related Functions:**

- KiraMassDimensions
- KiraImplicitIncomingMomenta

---

#### KiraCreateIntegralFile

**Description:**  
path/topoName/KiraLoopIntegrals.txt and can be referred to in the corresponding Kira job file. If the directory specified in path/topoName does not exist, it will be created automatically. If it already exists, its content will be

**Related Functions:**

- KiraCreateConfigFile
- KiraIntegrals

---

#### KiraCreateJobFile

**Description:**  
e.g.~\{ \{ 1,\ 0,\ 0,\ 0\},\ \{ 1,\ 1,\ 0,\ 0\},\ \{ 1,\ 1,\ 1,\ 0\}\}} etc. The values of r and s correspond to the maximal positive and negative powers that may appear in the loop integrals to be reduced.

**Related Functions:**

- KiraCreateConfigFiles
- KiraJobFileName
- KiraIntegrals

---

#### KiraFermatPath

**Description:**  
It specifies the full path to the Fermat binary used by Kira to run the reduction. This is done via the option KiraFermatPath. The default value is Automatic meaning that suitable binaries are expected to be located in

---

#### KiraGetRS

**Description:**  
belonging to sector sec1. The input can be also a list of such entries. If the option Max is set to True (default), only the largest \{ r,\ s\}} combination made of the largest r and the largest s values in this sector

**Related Functions:**

- KiraLabelSector
- KiraCreateJobFile

---

#### KiraImplicitIncomingMomenta

**Description:**  
It specifies incoming momenta in the original amplitude that have been eliminated using momentum conservation. These momenta may not appear in the integrals that need to be reduced, but should be nevertheless passed

**Related Functions:**

- KiraCreateConfigFiles

---

#### KiraImportResults

**Description:**  
Notice that topoName can be also a list of replacement rules that link FIRE ids to FCTopology ids. For the sake of convenience one can also use full FCTopology objects instead of their ids as in KiraImportResults[ topo,\ path]} or

**Related Functions:**

- KiraCreateConfigFiles
- KiraCreateJobFile
- KiraRunReduction

---

#### KiraIncomingMomenta

**Description:**  
It specifies incoming momenta in the original amplitude. The default value is Automatic, meaning that FeynHelpers will simply treat all external momenta present in the topology as incoming ones. This is

**Related Functions:**

- KiraCreateConfigFiles

---

#### KiraIntegralOrdering

**Description:**  
It specifies the value of the integral_ordering parameter in the job file. The default value is 2. This means that KIRA will integrals with dots rather those with numerators when choosing the master integrals.

**Related Functions:**

- KiraCreateJobFile

---

#### KiraIntegrals

**Description:**  
It specifies the file containing integrals to be reduced by Kira. The default value is \{ "KiraLoopIntegrals.txt"\}}.

**Related Functions:**

- KiraCreateJobFile

---

#### KiraJobFileName

**Description:**  
It specifies the file name for the created job file. The default value is "job.yaml".

**Related Functions:**

- KiraCreateJobFile

---

#### KiraLabelSector

**Description:**  
Configuration or utility function

**Related Functions:**

- KiraCreateJobFile

---

#### KiraMassDimensions

**Description:**  
It specifies the mass dimensions of kinematic invariants occurring in the given topologies.

**Related Functions:**

- KiraCreateConfigFiles

---

#### KiraMomentumConservation

**Description:**  
It specifies the momentum conservation in the original amplitude. The default value is an empty list. Normally, you do not need to use this option as long as the option KiraIncomingMomenta is set to Automatic.

**Related Functions:**

- KiraCreateConfigFiles

---

#### KiraOutgoingMomenta

**Description:**  
It specifies outgoing momenta in the original amplitude. The default value is an empty list. Normally, you do not need to use this option as long as the option KiraIncomingMomenta is set to Automatic.

**Related Functions:**

- KiraCreateConfigFiles

---

#### KiraRunReduction

**Description:**  
if the evaluation succeeds and False otherwise. If path represents a full path to a file, then this file is used as the .config file. If it is just a path to a directory, then path/topoName/job.yaml is assumed to be the full path.

**Related Functions:**

- FIRECreateConfigFile
- FIRECreateStartFile

---

#### KiraShowOutput

**Description:**  
When set to True, the output of the current process run will be shown via Print. When set to False the output is suppressed.

---

#### KiraUsageExamples

**Description:**  
the corresponding lists of FCTopology symbols) to masters. If needed, the reduction can be done by running the corresponding scripts from a Mathematica notebook, although we do not recommend using this approach for complicated calculations.

**Warnings/Caveats:**

⚠️ not only to specify the correct path to the KIRA

---


## LoopTools Functions

**Description:** LoopTools - Tools for loop integrals and calculations. Calculates one-loop scalar functions
**Functions:** 75

### Quick Reference

| Function | Description |
|----------|-------------|
| `LToolsA0` | regarding this LoopTools symbol.... |
| `LToolsA00` | See ?LoopTools A00 for further information regarding this Lo... |
| `LToolsA0i` | See ?LoopTools A0i for further information regarding this Lo... |
| `LToolsB0` | regarding this LoopTools symbol.... |
| `LToolsB00` | See ?LoopTools B00 for further information regarding this Lo... |
| `LToolsB001` | See ?LoopTools B001 for further information regarding this L... |
| `LToolsB0i` | See ?LoopTools B0i for further information regarding this Lo... |
| `LToolsB1` | regarding this LoopTools symbol.... |
| `LToolsB11` | See ?LoopTools B11 for further information regarding this Lo... |
| `LToolsB111` | See ?LoopTools B111 for further information regarding this L... |
| `LToolsC0` | regarding this LoopTools symbol.... |
| `LToolsC0i` | See ?LoopTools C0i for further information regarding this Lo... |
| `LToolsClearCache` | See ?LoopTools ClearCache for further information regarding... |
| `LToolsD0` | regarding this LoopTools symbol.... |
| `LToolsD0i` | See ?LoopTools D0i for further information regarding this Lo... |
| `LToolsDB0` | See ?LoopTools DB0 for further information regarding this Lo... |
| `LToolsDB00` | See ?LoopTools DB00 for further information regarding this L... |
| `LToolsDB1` | See ?LoopTools DB1 for further information regarding this Lo... |
| `LToolsDB11` | See ?LoopTools DB11 for further information regarding this L... |
| `LToolsDR1eps` | See ?LoopTools DR1eps for further information regarding this... |
| `LToolsDRResult` | See ?LoopTools DRResult for further information regarding th... |
| `LToolsDebugA` | regarding this LoopTools symbol.... |
| `LToolsDebugAll` | regarding this LoopTools symbol.... |
| `LToolsDebugB` | regarding this LoopTools symbol.... |
| `LToolsDebugC` | regarding this LoopTools symbol.... |
| `LToolsDebugD` | regarding this LoopTools symbol.... |
| `LToolsDebugE` | regarding this LoopTools symbol.... |
| `LToolsE0` | regarding this LoopTools symbol.... |
| `LToolsE0i` | See ?LoopToolsE0i` for further information regarding this Lo... |
| `LToolsEvaluate` | In contrast to the default behavior of LoopTools, the functi... |
| `LToolsExpandInEpsilon` | \( = 0\) to \({O}(^0)\). The \(\)-dependent conversion facto... |
| `LToolsFullResult` | only the finite part (standard output of LoopTools) will be... |
| `LToolsGetCmpBits` | See ?LoopTools GetCmpBits for further information regarding... |
| `LToolsGetDebugKey` | See ?LoopTools GetDebugKey for further information regarding... |
| `LToolsGetDelta` | See ?LoopTools GetDelta for further information regarding th... |
| `LToolsGetDiffEps` | See ?LoopTools GetDiffEps for further information regarding... |
| `LToolsGetErrDigits` | See ?LoopTools GetErrDigits for further information regardin... |
| `LToolsGetLambda` | See ?LoopTools GetLambda for further information regarding t... |
| `LToolsGetMaxDev` | See ?LoopTools GetMaxDev for further information regarding t... |
| `LToolsGetMinMass` | See ?LoopTools GetMinMass for further information regarding... |
| `LToolsGetMudim` | See ?LoopTools GetMudim for further information regarding th... |
| `LToolsGetUVDiv` | See ?LoopTools GetUVDiv for further information regarding th... |
| `LToolsGetVersionKey` | See ?LoopTools GetVersionKey for further information regardi... |
| `LToolsGetWarnDigits` | See ?LoopTools GetWarnDigits for further information regardi... |
| `LToolsGetZeroEps` | See ?LoopTools GetZeroEps for further information regarding... |
| `LToolsImplicitPrefactor` | of every Passarino-Veltman function. The default value is 1.... |
| `LToolsKeyA0` | regarding this LoopTools symbol.... |
| `LToolsKeyAll` | regarding this LoopTools symbol.... |
| `LToolsKeyBget` | regarding this LoopTools symbol.... |
| `LToolsKeyC0` | regarding this LoopTools symbol.... |
| `LToolsKeyCEget` | regarding this LoopTools symbol.... |
| `LToolsKeyD0` | regarding this LoopTools symbol.... |
| `LToolsKeyE0` | regarding this LoopTools symbol.... |
| `LToolsKeyEget` | regarding this LoopTools symbol.... |
| `LToolsLi2` | See ?LoopTools Li2 for further information regarding this Lo... |
| `LToolsLi2omx` | See ?LoopTools Li2omx for further information regarding this... |
| `LToolsLoadLibrary` | Configuration or utility function... |
| `LToolsMarkCache` | See ?LoopTools MarkCache for further information regarding t... |
| `LToolsPaVe` | See ?LoopTools PaVe for further information regarding this L... |
| `LToolsPath` | The default value is FileNameJoin[ \{ \$FeynHelpersDirectory... |
| `LToolsRestoreCache` | See ?LoopTools RestoreCache for further information regardin... |
| `LToolsSetCmpBits` | See ?LoopTools SetCmpBits for further information regarding... |
| `LToolsSetDebugKey` | See ?LoopTools SetDebugKey for further information regarding... |
| `LToolsSetDebugRange` | See ?LoopTools SetDebugRange for further information regardi... |
| `LToolsSetDelta` | See ?LoopTools SetDelta for further information regarding th... |
| `LToolsSetDiffEps` | See ?LoopTools SetDiffEps for further information regarding... |
| `LToolsSetErrDigits` | See ?LoopTools SetErrDigits for further information regardin... |
| `LToolsSetLambda` | See ?LoopTools SetLambda for further information regarding t... |
| `LToolsSetMaxDev` | See ?LoopTools SetMaxDev for further information regarding t... |
| `LToolsSetMinMass` | See ?LoopTools SetMinMass for further information regarding... |
| `LToolsSetMudim` | See ?LoopTools SetMudim for further information regarding th... |
| `LToolsSetUVDiv` | See ?LoopTools SetUVDiv for further information regarding th... |
| `LToolsSetVersionKey` | See ?LoopTools SetVersionKey for further information regardi... |
| `LToolsSetWarnDigits` | See ?LoopTools SetWarnDigits for further information regardi... |
| `LToolsUnLoadLibrary` | Configuration or utility function... |

### Detailed Reference

#### LToolsA0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsA00

**Description:**  
See ?LoopTools A00 for further information regarding this LoopTools symbol.

---

#### LToolsA0i

**Description:**  
See ?LoopTools A0i for further information regarding this LoopTools symbol.

---

#### LToolsB0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsB00

**Description:**  
See ?LoopTools B00 for further information regarding this LoopTools symbol.

---

#### LToolsB001

**Description:**  
See ?LoopTools B001 for further information regarding this LoopTools symbol.

---

#### LToolsB0i

**Description:**  
See ?LoopTools B0i for further information regarding this LoopTools symbol.

---

#### LToolsB1

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsB11

**Description:**  
See ?LoopTools B11 for further information regarding this LoopTools symbol.

---

#### LToolsB111

**Description:**  
See ?LoopTools B111 for further information regarding this LoopTools symbol.

---

#### LToolsC0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsC0i

**Description:**  
See ?LoopTools C0i for further information regarding this LoopTools symbol.

---

#### LToolsClearCache

**Description:**  
See ?LoopTools ClearCache for further information regarding this LoopTools symbol.

---

#### LToolsD0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsD0i

**Description:**  
See ?LoopTools D0i for further information regarding this LoopTools symbol.

---

#### LToolsDB0

**Description:**  
See ?LoopTools DB0 for further information regarding this LoopTools symbol.

---

#### LToolsDB00

**Description:**  
See ?LoopTools DB00 for further information regarding this LoopTools symbol.

---

#### LToolsDB1

**Description:**  
See ?LoopTools DB1 for further information regarding this LoopTools symbol.

---

#### LToolsDB11

**Description:**  
See ?LoopTools DB11 for further information regarding this LoopTools symbol.

---

#### LToolsDR1eps

**Description:**  
See ?LoopTools DR1eps for further information regarding this LoopTools symbol.

---

#### LToolsDRResult

**Description:**  
See ?LoopTools DRResult for further information regarding this LoopTools symbol.

---

#### LToolsDebugA

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsDebugAll

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsDebugB

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsDebugC

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsDebugD

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsDebugE

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsE0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsE0i

**Description:**  
See ?LoopToolsE0i` for further information regarding this LoopTools symbol.

---

#### LToolsEvaluate

**Description:**  
In contrast to the default behavior of LoopTools, the function returns not just the finite part but also the singular pieces proportional to \(1\) and \(1^2\). This behavior is controlled by the option LToolsFullResult.

**Related Functions:**

- LToolsExpandInEpsilon
- LToolsFullResult
- LToolsImplicitPrefactor
- LToolsSetMudim
- LToolsSetLambda

---

#### LToolsExpandInEpsilon

**Description:**  
\( = 0\) to \({O}(^0)\). The \(\)-dependent conversion factors arise from the differences in the normalization between Passarino-Veltman functions in FeynCalc and LoopTools. In addition to that, the prefactor specified via

**Related Functions:**

- LToolsEvaluate
- LToolsImplicitPrefactor

---

#### LToolsFullResult

**Description:**  
only the finite part (standard output of LoopTools) will be provided. The full result is assembled from pieces returned by LoopTools for the \(^2\)-parameter set to \(-2\), \(-1\) and \(0\) respectively.

**Related Functions:**

- LToolsEvaluate

---

#### LToolsGetCmpBits

**Description:**  
See ?LoopTools GetCmpBits for further information regarding this LoopTools symbol.

---

#### LToolsGetDebugKey

**Description:**  
See ?LoopTools GetDebugKey for further information regarding this LoopTools symbol.

---

#### LToolsGetDelta

**Description:**  
See ?LoopTools GetDelta for further information regarding this LoopTools symbol.

---

#### LToolsGetDiffEps

**Description:**  
See ?LoopTools GetDiffEps for further information regarding this LoopTools symbol.

---

#### LToolsGetErrDigits

**Description:**  
See ?LoopTools GetErrDigits for further information regarding this LoopTools symbol.

---

#### LToolsGetLambda

**Description:**  
See ?LoopTools GetLambda for further information regarding this LoopTools symbol.

---

#### LToolsGetMaxDev

**Description:**  
See ?LoopTools GetMaxDev for further information regarding this LoopTools symbol.

---

#### LToolsGetMinMass

**Description:**  
See ?LoopTools GetMinMass for further information regarding this LoopTools symbol.

---

#### LToolsGetMudim

**Description:**  
See ?LoopTools GetMudim for further information regarding this LoopTools symbol.

---

#### LToolsGetUVDiv

**Description:**  
See ?LoopTools GetUVDiv for further information regarding this LoopTools symbol.

---

#### LToolsGetVersionKey

**Description:**  
See ?LoopTools GetVersionKey for further information regarding this LoopTools symbol.

---

#### LToolsGetWarnDigits

**Description:**  
See ?LoopTools GetWarnDigits for further information regarding this LoopTools symbol.

---

#### LToolsGetZeroEps

**Description:**  
See ?LoopTools GetZeroEps for further information regarding this LoopTools symbol.

---

#### LToolsImplicitPrefactor

**Description:**  
of every Passarino-Veltman function. The default value is 1. You may want to use LToolsImplicitPrefactor->1/(2Pi)^D when working with 1-loop amplitudes, if no explicit prefactor has been introduced from the very beginning.

**Related Functions:**

- LToolsEvaluate

---

#### LToolsKeyA0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyAll

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyBget

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyC0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyCEget

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyD0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyE0

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsKeyEget

**Description:**  
regarding this LoopTools symbol.

---

#### LToolsLi2

**Description:**  
See ?LoopTools Li2 for further information regarding this LoopTools symbol.

---

#### LToolsLi2omx

**Description:**  
See ?LoopTools Li2omx for further information regarding this LoopTools symbol.

---

#### LToolsLoadLibrary

**Description:**  
Configuration or utility function

**Related Functions:**

- LToolsEvaluate
- LToolsUnLoadLibrary

---

#### LToolsMarkCache

**Description:**  
See ?LoopTools MarkCache for further information regarding this LoopTools symbol.

---

#### LToolsPaVe

**Description:**  
See ?LoopTools PaVe for further information regarding this LoopTools symbol.

---

#### LToolsPath

**Description:**  
The default value is FileNameJoin[ \{ \$FeynHelpersDirectory,\ "ExternalTools",\ "LoopTools",\ "LoopTools"\}]}.

**Related Functions:**

- LToolsLoadLibrary

---

#### LToolsRestoreCache

**Description:**  
See ?LoopTools RestoreCache for further information regarding this LoopTools symbol.

---

#### LToolsSetCmpBits

**Description:**  
See ?LoopTools SetCmpBits for further information regarding this LoopTools symbol.

---

#### LToolsSetDebugKey

**Description:**  
See ?LoopTools SetDebugKey for further information regarding this LoopTools symbol. Use LToolsSetDebugKey[ -1]} to obtain the most complete debugging output. This can be useful when investigating issues

**Related Functions:**

- LToolsGetDebugKey

---

#### LToolsSetDebugRange

**Description:**  
See ?LoopTools SetDebugRange for further information regarding this LoopTools symbol.

---

#### LToolsSetDelta

**Description:**  
See ?LoopTools SetDelta for further information regarding this LoopTools symbol.

---

#### LToolsSetDiffEps

**Description:**  
See ?LoopTools SetDiffEps for further information regarding this LoopTools symbol.

---

#### LToolsSetErrDigits

**Description:**  
See ?LoopTools SetErrDigits for further information regarding this LoopTools symbol.

---

#### LToolsSetLambda

**Description:**  
See ?LoopTools SetLambda for further information regarding this LoopTools symbol. LToolsSetLambda is also an option for LToolsEvaluate that sets the numerical value for the IR regularization parameter \(^2\).

**Warnings/Caveats:**

⚠️ to keep in mind that for \(^2 = -1\) LoopTools

**Related Functions:**

- LToolsEvaluate

---

#### LToolsSetMaxDev

**Description:**  
See ?LoopTools SetMaxDev for further information regarding this LoopTools symbol.

---

#### LToolsSetMinMass

**Description:**  
See ?LoopTools SetMinMass for further information regarding this LoopTools symbol.

---

#### LToolsSetMudim

**Description:**  
See ?LoopTools SetMudim for further information regarding this LoopTools symbol. LToolsSetMudim is also an option for LToolsEvaluate that sets the numerical value for the scale parameter \(^2\). The default value is 1.

**Related Functions:**

- LToolsEvaluate

---

#### LToolsSetUVDiv

**Description:**  
See ?LoopTools SetUVDiv for further information regarding this LoopTools symbol.

---

#### LToolsSetVersionKey

**Description:**  
See ?LoopTools SetVersionKey for further information regarding this LoopTools symbol.

---

#### LToolsSetWarnDigits

**Description:**  
See ?LoopTools SetWarnDigits for further information regarding this LoopTools symbol.

---

#### LToolsUnLoadLibrary

**Description:**  
Configuration or utility function

**Related Functions:**

- LToolsEvaluate
- LToolsLoadLibrary

---


## PSD Functions

**Description:** PySecDec integration and evaluation interface - Numerical integration of multi-dimensional integrals
**Functions:** 69

### Quick Reference

| Function | Description |
|----------|-------------|
| `PSDAddMonomialRegulatorPower` | factors regulating integrals arising from the expansion by r... |
| `PSDAdditionalPrefactor` | loop_package argument additional_prefactor. The value should... |
| `PSDCPUThreads` | function. Notice that this option applies only to the Qmc in... |
| `PSDCoefficients` | argument. The default value is None.... |
| `PSDComplexParameterRules` | for the complex parameters of the integral.... |
| `PSDComplexParameterValues` | IntegralLibrary function via the argument complex_parameters... |
| `PSDComplexParameters` | argument real_parameters.... |
| `PSDContourDeformation` | contour_deformation. The default value is True. However, if... |
| `PSDCreatePythonScripts` | the topology topo. The files are saved to the directory path... |
| `PSDDecompositionMethod` | loop_package argument decomposition_method. The default valu... |
| `PSDDecreaseToPercentage` | numerical integration library.... |
| `PSDDeformationParametersDecreaseFactor` | deformation_parameters_decrease_factor parameter to be passe... |
| `PSDDeformationParametersMaximum` | parameter to be passed to pySecDec's IntegralLibrary functio... |
| `PSDDeformationParametersMinimum` | parameter to be passed to pySecDec's IntegralLibrary functio... |
| `PSDDryRun` | When set to True, no files will be written to the disk.... |
| `PSDEnforceComplex` | though they might be purely real. The option value will be p... |
| `PSDEpsAbs` | IntegralLibrary function.... |
| `PSDEpsRel` | function.... |
| `PSDErrorMode` | library.... |
| `PSDErrorModeQmc` | integral_interface function. Notice that this option applies... |
| `PSDEvaluateMinn` | integral_interface function. Notice that this option applies... |
| `PSDExpansionByRegionsOrder` | expanded in a small parameter using the method of regions. T... |
| `PSDExpansionByRegionsParameter` | integral will be expanded using the method of regions. The d... |
| `PSDFitFunction` | integral\_interface function. Notice that this option applie... |
| `PSDFlags` | integral_interface function. Notice that this option applies... |
| `PSDFormExecutable` | form_executable argument. The default value is None.... |
| `PSDFormMemoryUse` | argument form_memory_use. The default value is None.... |
| `PSDFormOptimizationLevel` | passed to pySecDec's loop_package argument form\_optimizatio... |
| `PSDFormThreads` | form_threads argument. The default value is 2.... |
| `PSDFormWorkSpace` | argument form_work_space. The default value is "50M".... |
| `PSDGenerateFileName` | C++ package needed for the integral evaluation. The default... |
| `PSDGeneratingVectors` | integral_interface function. Notice that this option applies... |
| `PSDIntegrate` | PSDIntegrate is used by PSDCreatePythonScripts when assembli... |
| `PSDIntegrateFileName` | numerical integration using the previously generated C++ pac... |
| `PSDIntegrator` | is "Qmc".... |
| `PSDLoadNumericalResults` | is the output of PSDCreatePythonScripts that contains the fu... |
| `PSDLoopIntegralFromPropagators` | into input for pySecDec's LoopIntegralFromPropagators routin... |
| `PSDLoopIntegralName` | LoopIntegralFromPropagators function. The default value is "... |
| `PSDLoopPackage` | PSDLoopPackage is used by PSDCreatePythonScripts when assemb... |
| `PSDLoopRegions` | PSDLoopPackage is used by PSDCreatePythonScripts when assemb... |
| `PSDMaxEpsAbs` | integration library.... |
| `PSDMaxEpsRel` | integration library.... |
| `PSDMaxEval` | integration library.... |
| `PSDMaxIncreaseFac` | integration library.... |
| `PSDMinDecreaseFactor` | numerical integration library.... |
| `PSDMinEpsAbs` | integration library.... |
| `PSDMinEpsRel` | integration library.... |
| `PSDMinEval` | integration library.... |
| `PSDMinm` | integral_interface function. Notice that this option applies... |
| `PSDMinn` | integral_interface function. Notice that this option applies... |
| `PSDNormalizExecutable` | argument normaliz_executable.... |
| `PSDNumberOfPresamples` | IntegralLibrary function.... |
| `PSDNumberOfThreads` | numerical integration library.... |
| `PSDOutputDirectory` | default value is "loopint".... |
| `PSDOverwritePackageDirectory` | the generation of the integral will overwrite an existing C+... |
| `PSDPyLinkQMCTransforms` | pylink_qmc_transforms argument.... |
| `PSDRealParameterRules` | for the real parameters of the integral.... |
| `PSDRealParameterValues` | function via the argument real_parameters.... |
| `PSDRealParameters` | argument real_parameters.... |
| `PSDRegulators` | regulators.... |
| `PSDRequestedOrder` | \(\)-expansion. The default value is 0.... |
| `PSDResetCudaAfter` | integration library.... |
| `PSDResultFile` | It specifies the prefix of the file containing the result of... |
| `PSDSplit` | 1 to 0.... |
| `PSDSumPackage` | Configuration or utility function... |
| `PSDTransform` | integral_interface function. Notice that this option applies... |
| `PSDUsageExamples` | lists of FCTopology symbols). The main high-level function o... |
| `PSDVerbose` | integration library.... |
| `PSDVerbosity` | integral_interface function. Notice that this option applies... |

### Detailed Reference

#### PSDAddMonomialRegulatorPower

**Description:**  
factors regulating integrals arising from the expansion by regions.

**Related Functions:**

- PSDLoopRegions

---

#### PSDAdditionalPrefactor

**Description:**  
loop_package argument additional_prefactor. The value should be a string representing a valid pySecDec expression.

**Related Functions:**

- PSDLoopPackage

---

#### PSDCPUThreads

**Description:**  
function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDCoefficients

**Description:**  
argument. The default value is None.

**Related Functions:**

- PSDSumPackage

---

#### PSDComplexParameterRules

**Description:**  
for the complex parameters of the integral.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDComplexParameterValues

**Description:**  
IntegralLibrary function via the argument complex_parameters.

**Related Functions:**

- PSDIntegrate

---

#### PSDComplexParameters

**Description:**  
argument real_parameters.

**Related Functions:**

- PSDLoopPackage

---

#### PSDContourDeformation

**Description:**  
contour_deformation. The default value is True. However, if you know in advance that your integral has no imaginary part, setting this option to False will greatly improve the peformance.

**Related Functions:**

- PSDLoopPackage

---

#### PSDCreatePythonScripts

**Description:**  
the topology topo. The files are saved to the directory path/topoNameXindices. The function returns a list of two strings that point to the generation and integration scripts for pySecDec. One can also use the FeynAmpDenominator-representation as in

**Warnings/Caveats:**

⚠️ option that you most likely would like to specify is

**Related Functions:**

- PSDIntegrate
- PSDLoopIntegralFromPropagators
- PSDLoopPackage
- PSDLoopRegions

---

#### PSDDecompositionMethod

**Description:**  
loop_package argument decomposition_method. The default value is "geometric".

**Related Functions:**

- PSDLoopPackage

---

#### PSDDecreaseToPercentage

**Description:**  
numerical integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDDeformationParametersDecreaseFactor

**Description:**  
deformation_parameters_decrease_factor parameter to be passed to pySecDec's IntegralLibrary function.

**Related Functions:**

- PSDIntegrate

---

#### PSDDeformationParametersMaximum

**Description:**  
parameter to be passed to pySecDec's IntegralLibrary function.

**Related Functions:**

- PSDIntegrate

---

#### PSDDeformationParametersMinimum

**Description:**  
parameter to be passed to pySecDec's IntegralLibrary function.

**Related Functions:**

- PSDIntegrate

---

#### PSDDryRun

**Description:**  
When set to True, no files will be written to the disk.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDEnforceComplex

**Description:**  
though they might be purely real. The option value will be passed to the loop_package argument enforce_complex.

**Related Functions:**

- PSDLoopPackage

---

#### PSDEpsAbs

**Description:**  
IntegralLibrary function.

**Related Functions:**

- PSDIntegrate

---

#### PSDEpsRel

**Description:**  
function.

**Related Functions:**

- PSDIntegrate

---

#### PSDErrorMode

**Description:**  
library.

**Related Functions:**

- PSDIntegrate

---

#### PSDErrorModeQmc

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDEvaluateMinn

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDExpansionByRegionsOrder

**Description:**  
expanded in a small parameter using the method of regions. The default value is 0. The small parameter must be specified via the option PSDExpansionByRegionsParameter.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDExpansionByRegionsParameter

**Description:**  
integral will be expanded using the method of regions. The default value is None, meaning that no expansion takes place. The order up to which the expansion should be carried out must be specified via the option PSDExpansionByRegionsOrder.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDFitFunction

**Description:**  
integral\_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDFlags

**Description:**  
integral_interface function. Notice that this option applies only to the Vegas, Suave, Cuhre and Divonne integrators.

**Related Functions:**

- PSDIntegrate

---

#### PSDFormExecutable

**Description:**  
form_executable argument. The default value is None.

**Related Functions:**

- PSDSumPackage

---

#### PSDFormMemoryUse

**Description:**  
argument form_memory_use. The default value is None.

**Related Functions:**

- PSDLoopPackage

---

#### PSDFormOptimizationLevel

**Description:**  
passed to pySecDec's loop_package argument form\_optimization\_level. The default value is 2.

**Related Functions:**

- PSDLoopPackage

---

#### PSDFormThreads

**Description:**  
form_threads argument. The default value is 2.

**Related Functions:**

- PSDLoopPackage

---

#### PSDFormWorkSpace

**Description:**  
argument form_work_space. The default value is "50M".

**Related Functions:**

- PSDLoopPackage

---

#### PSDGenerateFileName

**Description:**  
C++ package needed for the integral evaluation. The default value "generate_int.py".

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDGeneratingVectors

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDIntegrate

**Description:**  
PSDIntegrate is used by PSDCreatePythonScripts when assembling the integration script.

**Related Functions:**

- PSDCreatePythonScripts
- PSDLoopIntegralFromPropagators
- PSDLoopPackage
- PSDLoopRegions

---

#### PSDIntegrateFileName

**Description:**  
numerical integration using the previously generated C++ package. The default value is "integrate_int.py".

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDIntegrator

**Description:**  
is "Qmc".

**Related Functions:**

- PSDIntegrate

---

#### PSDLoadNumericalResults

**Description:**  
is the output of PSDCreatePythonScripts that contains the full paths to generate_int.py and integrate_int.py. Furthermore, the function requires the options PSDComplexParameterRules and PSDRealParameterRules

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDLoopIntegralFromPropagators

**Description:**  
into input for pySecDec's LoopIntegralFromPropagators routine. The output is given as a list of two elements, containing a string and the prefactor of the integral. PSDLoopIntegralFromPropagators PSDLoopIntegralFromPropagators is used by

**Related Functions:**

- PSDCreatePythonScripts
- PSDIntegrate
- PSDLoopPackage
- PSDLoopRegions

---

#### PSDLoopIntegralName

**Description:**  
LoopIntegralFromPropagators function. The default value is "li".

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDLoopPackage

**Description:**  
PSDLoopPackage is used by PSDCreatePythonScripts when assembling the generation script.

**Related Functions:**

- PSDCreatePythonScripts
- PSDIntegrate
- PSDLoopIntegralFromPropagators
- PSDLoopRegions

---

#### PSDLoopRegions

**Description:**  
PSDLoopPackage is used by PSDCreatePythonScripts when assembling the generation script for an asymptotic expansion.

**Related Functions:**

- PSDCreatePythonScripts
- PSDIntegrate
- PSDLoopIntegralFromPropagators
- PSDLoopPackage

---

#### PSDMaxEpsAbs

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMaxEpsRel

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMaxEval

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMaxIncreaseFac

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinDecreaseFactor

**Description:**  
numerical integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinEpsAbs

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinEpsRel

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinEval

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinm

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDMinn

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDNormalizExecutable

**Description:**  
argument normaliz_executable.

**Related Functions:**

- PSDLoopPackage

---

#### PSDNumberOfPresamples

**Description:**  
IntegralLibrary function.

**Related Functions:**

- PSDIntegrate

---

#### PSDNumberOfThreads

**Description:**  
numerical integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDOutputDirectory

**Description:**  
default value is "loopint".

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDOverwritePackageDirectory

**Description:**  
the generation of the integral will overwrite an existing C++ package directory.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDPyLinkQMCTransforms

**Description:**  
pylink_qmc_transforms argument.

**Related Functions:**

- PSDSumPackage

---

#### PSDRealParameterRules

**Description:**  
for the real parameters of the integral.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDRealParameterValues

**Description:**  
function via the argument real_parameters.

**Related Functions:**

- PSDIntegrate

---

#### PSDRealParameters

**Description:**  
argument real_parameters.

**Related Functions:**

- PSDLoopPackage

---

#### PSDRegulators

**Description:**  
regulators.

**Related Functions:**

- PSDLoopIntegralFromPropagators

---

#### PSDRequestedOrder

**Description:**  
\(\)-expansion. The default value is 0.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDResetCudaAfter

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDResultFile

**Description:**  
It specifies the prefix of the file containing the result of the pySecDec run. The default value is numres.

**Related Functions:**

- PSDCreatePythonScripts

---

#### PSDSplit

**Description:**  
1 to 0.

**Related Functions:**

- PSDLoopPackage

---

#### PSDSumPackage

**Description:**  
Configuration or utility function

**Related Functions:**

- PSDCreatePythonScripts
- PSDIntegrate
- PSDLoopIntegralFromPropagators
- PSDLoopPackage

---

#### PSDTransform

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---

#### PSDUsageExamples

**Description:**  
lists of FCTopology symbols). The main high-level function of this interface is called PSDCreatePythonScripts. In the simplest case we need two provide following arguments and options {itemize} the 1st argument is some GLI

**Options/Parameters:**

- `the`
- `if`

---

#### PSDVerbose

**Description:**  
integration library.

**Related Functions:**

- PSDIntegrate

---

#### PSDVerbosity

**Description:**  
integral_interface function. Notice that this option applies only to the Qmc integrator.

**Related Functions:**

- PSDIntegrate

---


## Package-X Functions

**Description:** Package-X - A mathematica package for the analytic calculation of one-loop integrals
**Functions:** 28

### Quick Reference

| Function | Description |
|----------|-------------|
| `PaXAnalytic` | Configuration or utility function... |
| `PaXC0Expand` | Configuration or utility function... |
| `PaXContinuedDiLog` | Configuration or utility function... |
| `PaXD0Expand` | Configuration or utility function... |
| `PaXDiLog` | Configuration or utility function... |
| `PaXDiscB` | Configuration or utility function... |
| `PaXDiscExpand` | form.... |
| `PaXEpsilonBar` | Configuration or utility function... |
| `PaXEvaluate` | The evaluation is using H. Patel's Package-X.... |
| `PaXEvaluateIR` | Configuration or utility function... |
| `PaXEvaluateUV` | The evaluation is using H. Patel's Package-X.... |
| `PaXEvaluateUVIRSplit` | The evaluation is using H. Patel's Package-X.... |
| `PaXExpandInEpsilon` | PaXExpandInEpsilon determines whether the final result shoul... |
| `PaXImplicitPrefactor` | integral. For technical reasons, PaXImplicitPrefactor should... |
| `PaXKallenExpand` | its explicit form.... |
| `PaXKallenLambda` | Configuration or utility function... |
| `PaXKibbleExpand` | its explicit form.... |
| `PaXKibblePhi` | Configuration or utility function... |
| `PaXLn` | Configuration or utility function... |
| `PaXLoopRefineOptions` | expressions for loop integrals. The options should be given... |
| `PaXPath` | Configuration or utility function... |
| `PaXSeries` | The expansion is done by LoopRefineSeries and the syntax is... |
| `PaXSimplifyEpsilon` | parts of the expression. The default value is True.... |
| `PaXSubstituteEpsilon` | 1/Epsilon (see DimRegEpsilon in the Documentation of Package... |
| `PaXpvA` | Configuration or utility function... |
| `PaXpvB` | Configuration or utility function... |
| `PaXpvC` | Configuration or utility function... |
| `PaXpvD` | Configuration or utility function... |

### Detailed Reference

#### PaXAnalytic

**Description:**  
Configuration or utility function

**Related Functions:**

- PaXEvaluate

---

#### PaXC0Expand

**Description:**  
Configuration or utility function

**Related Functions:**

- PaXEvaluate

---

#### PaXContinuedDiLog

**Description:**  
Configuration or utility function

---

#### PaXD0Expand

**Description:**  
Configuration or utility function

**Related Functions:**

- PaXEvaluate

---

#### PaXDiLog

**Description:**  
Configuration or utility function

---

#### PaXDiscB

**Description:**  
Configuration or utility function

---

#### PaXDiscExpand

**Description:**  
form.

**Related Functions:**

- PaXEvaluate

---

#### PaXEpsilonBar

**Description:**  
Configuration or utility function

---

#### PaXEvaluate

**Description:**  
The evaluation is using H. Patel's Package-X.

**Related Functions:**

- PaXEvaluateIR
- PaXEvaluateUV
- PaXEvaluateUVIRSplit

---

#### PaXEvaluateIR

**Description:**  
Configuration or utility function

**Related Functions:**

- PaXEvaluate
- PaXEvaluateUV
- PaXEvaluateUVIRSplit

---

#### PaXEvaluateUV

**Description:**  
The evaluation is using H. Patel's Package-X.

**Related Functions:**

- PaXEvaluateIR
- PaXEvaluate
- PaXEvaluateUVIRSplit

---

#### PaXEvaluateUVIRSplit

**Description:**  
The evaluation is using H. Patel's Package-X.

**Related Functions:**

- PaXEvaluateIR
- PaXEvaluateUV
- PaXEvaluate

---

#### PaXExpandInEpsilon

**Description:**  
PaXExpandInEpsilon determines whether the final result should be again expanded in Epsilon. The expansion is done only up to \({O}(^0)\). The default value is True.

**Related Functions:**

- PaXEvaluate

---

#### PaXImplicitPrefactor

**Description:**  
integral. For technical reasons, PaXImplicitPrefactor should not depend on the number of dimensions D. Instead you should explicitly specify what D is (e.g.~4-2 Epsilon). The default value is 1. If the standard prefactor \(1/(2 )^D\) is implicit in y

**Related Functions:**

- PaXEvaluate

---

#### PaXKallenExpand

**Description:**  
its explicit form.

**Related Functions:**

- PaXEvaluate

---

#### PaXKallenLambda

**Description:**  
Configuration or utility function

---

#### PaXKibbleExpand

**Description:**  
its explicit form.

**Related Functions:**

- PaXEvaluate

---

#### PaXKibblePhi

**Description:**  
Configuration or utility function

---

#### PaXLn

**Description:**  
Configuration or utility function

---

#### PaXLoopRefineOptions

**Description:**  
expressions for loop integrals. The options should be given using X context, i.e.~PaXLoopRefineOptions -> \{ X ExplicitC0 -> All\}}.

**Related Functions:**

- PaXEvaluate

---

#### PaXPath

**Description:**  
Configuration or utility function

**Related Functions:**

- PaXEvaluate

---

#### PaXSeries

**Description:**  
The expansion is done by LoopRefineSeries and the syntax is the same as with the ordinary Series, e.g.~PaXSeries -> \{ \{ m0,\ 0,\ 2\}\}} or PaXSeries -> \{ \{ SPD[ p1,\ p1],\ pp1,\ 0\},\ \{ SPD[ p2,\ p2],\ pp2,\ 0\}\}}.

**Related Functions:**

- PaXEvaluate

---

#### PaXSimplifyEpsilon

**Description:**  
parts of the expression. The default value is True.

**Related Functions:**

- PaXEvaluate

---

#### PaXSubstituteEpsilon

**Description:**  
1/Epsilon (see DimRegEpsilon in the Documentation of Package-X). When SubstituteEpsilon is set to True, PaXEvaluate will undo this abbreviation to obtain the full result.

**Related Functions:**

- PaXEvaluate

---

#### PaXpvA

**Description:**  
Configuration or utility function

---

#### PaXpvB

**Description:**  
Configuration or utility function

---

#### PaXpvC

**Description:**  
Configuration or utility function

---

#### PaXpvD

**Description:**  
Configuration or utility function

---


## QG/QGRAF Functions

**Description:** QG - Interface to QGRAF (Quick Graph Analysis For Feynman diagrams)
**Functions:** 31

### Quick Reference

| Function | Description |
|----------|-------------|
| `QGAmplitudeStyle` | directory containing style files (\$QGStylesDirectory). If y... |
| `QGBinaryFile` | macOS or "qgraf.exe" on Windows, which resides in FileNameJo... |
| `QGCleanUpOutputDirectory` | QGRAF run. The default value is True.... |
| `QGConvertToFC` | using FeynCalc.... |
| `QGCreateAmp` | The function returns a list with the paths to two files, whe... |
| `QGDiagramStyle` | directory containing model and style files (\$QGStylesDirect... |
| `QGExtraStyles` | For example, one can use QGExtraStyles -> \{ "every vertex/.... |
| `QGFieldStyles` | Configuration or utility function... |
| `QGInsertionRule` | via QGLoadInsertions. Running QGInsertionRule[ ]} returns a... |
| `QGLoadInsertions` | Specifying only the file name means that QGLoadInsertions wi... |
| `QGLoopMomentum` | LoopMom1, LoopMom2, etc.... |
| `QGModel` | If you provide only the file name, they model will be loaded... |
| `QGOptionalStatements` | Configuration or utility function... |
| `QGOptions` | Configuration or utility function... |
| `QGOutputAmplitudes` | the current working directory.... |
| `QGOutputDiagrams` | the current working directory.... |
| `QGOutputDirectory` | the current working directory (Directory[ ]})... |
| `QGOverwriteExistingAmplitudes` | is True, which means that the file will be silently overwrit... |
| `QGOverwriteExistingDiagrams` | True, which means that the file will be silently overwritten... |
| `QGPolarization` | particle). It is introduced in the QGARF style file ``feynca... |
| `QGPrepareDiagramsTeX` | LaTeX code. Following styles (to be set via the option Style... |
| `QGPropagator` | Configuration or utility function... |
| `QGRAFUsageExamples` | Configuration or utility function... |
| `QGSaveInputFile` | QGCreateAmp but it must be located in the same directory as... |
| `QGShowOutput` | Configuration or utility function... |
| `QGTZFCreateFieldStyles` | set via tikzset and tikzfeynmansetis saved to output. It is... |
| `QGTZFCreateTeXFiles` | diagrams file generated by QGCreateAmp. The function can be... |
| `QGTeXEpilog` | If you provide only the file name, they file will be loaded... |
| `QGTeXProlog` | If you provide only the file name, they file will be loaded... |
| `QGTruncatedPolarization` | "feyncalc.sty".... |
| `QGVertex` | in the QGARF style file "feyncalc.sty".... |

### Detailed Reference

#### QGAmplitudeStyle

**Description:**  
directory containing style files (\$QGStylesDirectory). If you specify the full path, the style file will be loaded from there. The default value is a custom style file for FeynCalc "feyncalc.sty".

**Related Functions:**

- QGCreateAmp

---

#### QGBinaryFile

**Description:**  
macOS or "qgraf.exe" on Windows, which resides in FileNameJoin[ \{ \$FeynHelpersDirectory,\ "ExternalTools",\ "QGRAF",\ "Binary"\}]}. If you provide a different location, you must ensure that the containing

**Related Functions:**

- QGCreateAmp

---

#### QGCleanUpOutputDirectory

**Description:**  
QGRAF run. The default value is True.

**Related Functions:**

- QGCreateAmp

---

#### QGConvertToFC

**Description:**  
using FeynCalc.

**Related Functions:**

- QGCreateAmp

---

#### QGCreateAmp

**Description:**  
The function returns a list with the paths to two files, where the first file contains the amplitudes and the second file the diagrams (graphical representations of the amplitudes).

**Related Functions:**

- QGConvertToFC
- QGLoadInsertions

---

#### QGDiagramStyle

**Description:**  
directory containing model and style files (\$QGStylesDirectory). If you specify the full path, the style file will be loaded from there. The default value is a custom style file for FeynMP "latex.sty". If the option value is set to an empty string, 

**Related Functions:**

- QGCreateAmp

---

#### QGExtraStyles

**Description:**  
For example, one can use QGExtraStyles -> \{ "every vertex/.style=\{ small,\ dot\}"\}} to add a small dot to every vertex.

**Related Functions:**

- QGTZFCreateFieldStyles

---

#### QGFieldStyles

**Description:**  
Configuration or utility function

**Related Functions:**

- QGTZFCreateFieldStyles

---

#### QGInsertionRule

**Description:**  
via QGLoadInsertions. Running QGInsertionRule[ ]} returns a list of the already loaded sets of rules.

---

#### QGLoadInsertions

**Description:**  
Specifying only the file name means that QGLoadInsertions will search for the file first in \$QGInsertionsDirectory and then in the current directory. Specifying the full path will force the function to load the file from there directly.

**Related Functions:**

- QGConvertToFC
- QGCreateAmp

---

#### QGLoopMomentum

**Description:**  
LoopMom1, LoopMom2, etc.

**Related Functions:**

- QGCreateAmp

---

#### QGModel

**Description:**  
If you provide only the file name, they model will be loaded from the standard directory containing model files (\$QGModelsDirectory). If you specify the full path, the model file will be loaded from there. The default value is a model for one

**Related Functions:**

- QGCreateAmp

---

#### QGOptionalStatements

**Description:**  
Configuration or utility function

**Related Functions:**

- QGCreateAmp

---

#### QGOptions

**Description:**  
Configuration or utility function

**Related Functions:**

- QGCreateAmp

---

#### QGOutputAmplitudes

**Description:**  
the current working directory.

**Related Functions:**

- QGCreateAmp

---

#### QGOutputDiagrams

**Description:**  
the current working directory.

**Related Functions:**

- QGCreateAmp

---

#### QGOutputDirectory

**Description:**  
the current working directory (Directory[ ]})

**Related Functions:**

- QGCreateAmp

---

#### QGOverwriteExistingAmplitudes

**Description:**  
is True, which means that the file will be silently overwritten. Setting it to False will prevent the overwriting by aborting the evaluation.

**Related Functions:**

- QGCreateAmp

---

#### QGOverwriteExistingDiagrams

**Description:**  
True, which means that the file will be silently overwritten. Setting it to False will prevent the overwriting by aborting the evaluation.

**Related Functions:**

- QGCreateAmp

---

#### QGPolarization

**Description:**  
particle). It is introduced in the QGARF style file ``feyncalc.sty''

---

#### QGPrepareDiagramsTeX

**Description:**  
LaTeX code. Following styles (to be set via the option Style) are supported: {itemize} "TikZ-Feynman" - uses tikz-feynmann packages to visualize Feynman diagrams created with tikz-feynman.sty {itemize}

**Options/Parameters:**

- `"TikZ-Feynman"`

**Related Functions:**

- QGConvertToFC
- QGCreateAmp

---

#### QGPropagator

**Description:**  
Configuration or utility function

---

#### QGRAFUsageExamples

**Description:**  
Configuration or utility function

**Options/Parameters:**

- `the`

---

#### QGSaveInputFile

**Description:**  
QGCreateAmp but it must be located in the same directory as the QGRAF binary when QGRAF is invoked. The default value is False, which means that "qgraf.dat" will be deleted after the successful QGRAF run. When set to True, "qgraf.dat" will be

**Related Functions:**

- QGCreateAmp

---

#### QGShowOutput

**Description:**  
Configuration or utility function

**Related Functions:**

- QGCreateAmp

---

#### QGTZFCreateFieldStyles

**Description:**  
set via tikzset and tikzfeynmansetis saved to output. It is also possible to invoke the function via QGTZFCreateTeXFiles[ model,\ qgOutput]} where qgOutput is the output QGCreateAmp. The stylings can be generated in a semi-automatic fashion but for h

**Related Functions:**

- QGConvertToFC
- QGCreateAmp
- QGTZFCreateTeXFiles

---

#### QGTZFCreateTeXFiles

**Description:**  
diagrams file generated by QGCreateAmp. The function can be also invoked via QGTZFCreateTeXFiles[ qgOutput]} where qgOutput is the output of QGCreateAmp. Notice that to complete the creation of T EX files it is also necessary

**Related Functions:**

- QGConvertToFC
- QGCreateAmp
- QGTZFCreateFieldStyles

---

#### QGTeXEpilog

**Description:**  
If you provide only the file name, they file will be loaded from the standard directory containing .tex files (\$QGTeXDirectory). If you specify the full path, the file will be loaded from there.

**Related Functions:**

- QGPrepareDiagramsTeX

---

#### QGTeXProlog

**Description:**  
If you provide only the file name, they file will be loaded from the standard directory containing .tex files (\$QGTeXDirectory). If you specify the full path, the file will be loaded from there.

**Related Functions:**

- QGPrepareDiagramsTeX

---

#### QGTruncatedPolarization

**Description:**  
"feyncalc.sty".

---

#### QGVertex

**Description:**  
in the QGARF style file "feyncalc.sty".

---


## Utility Functions

**Description:** General utility and helper functions
**Functions:** 7

### Quick Reference

| Function | Description |
|----------|-------------|
| `Cite` | V. Shtabovenko, {FeynHelpers: Connecting FeynCalc to FIRE an... |
| `FeynHelpers` | Cite Install {itemize} {tutorials}{ {Tutorials}{tutorials}{T... |
| `FeynHelpersHowToCite` | Configuration or utility function... |
| `Install` | interfaces (step 2). Due to the fact that these tools are wr... |
| `LoopToolsUsageExamples` | Given an amplitude written in terms of PaVe-functions {Shade... |
| `PackageXUsageExamples` | Let us start with something simple, e.g.~the \(A_0\) functio... |
| `TensorReductionWithFermat` | equations. A typical situation where one needs to solve such... |

### Detailed Reference

#### Cite

**Description:**  
V. Shtabovenko, {FeynHelpers: Connecting FeynCalc to FIRE and Package-X}, Comput. Phys. Commun., 218, 48-65, 2017, {https://arxiv.org/abs/1611.06793}{arXiv:1611.06793} {itemize} Apart from that, you should also provide the proper academic attribution

**Options/Parameters:**

- `V.`
- `{https://home.bway.net/lewis/}{FERMAT}`
- `{https://bitbucket.org/feynmanIntegrals/fire/}{FIRE}`
- `{https://gitlab.com/kira-pyred/kira/}{Kira}`
- `{http://www.feynarts.de/looptools/}{LoopTools}`
- `{https://packagex.hepforge.org/}{Package-X}`
- `{https://secdec.readthedocs.io/en/stable/}{pySecDec}`
- `{http://cfif.ist.utl.pt/~paulo/qgraf.html}{QGRAF}`

---

#### FeynHelpers

**Description:**  
Cite Install {itemize} {tutorials}{ {Tutorials}{tutorials}{Tutorials}} {itemize} FiestaUsageExamples FireUsageExamples KiraUsageExamples LoopToolsUsageExamples PackageXUsageExamples PSDUsageExamples QGRAFUsageExamples

**Options/Parameters:**

- `Cite`
- `FiestaUsageExamples`
- `KiraUsageExamples`
- `PackageXUsageExamples`
- `QGRAFUsageExamples`
- `../FeynHelpersHowToCite`
- `../\$FeynHelpersDirectory,`
- `../FerImportArrayAsSparseMatrix`
- `../FerMatrixToFermatArray`
- `../FerCommand`

**Related Functions:**

- Cite
- Install

---

#### FeynHelpersHowToCite

**Description:**  
Configuration or utility function

---

#### Install

**Description:**  
interfaces (step 2). Due to the fact that these tools are written in different programming languages and usually must be compiled on user's machine, it is not possible to fully automatize this second step. Instead, we expect the

**Warnings/Caveats:**

⚠️ the current version numbers

---

#### LoopToolsUsageExamples

**Description:**  
Given an amplitude written in terms of PaVe-functions {Shaded} {Highlighting}[] {amp }{=} {Get}{[}{FileNameJoin}{[\{$FeynHelpersDirectory}{,} {"Documentation"}{,} {"Examples"}{,} {"ampHToGG.m"}{\}]]}{;}

---

#### PackageXUsageExamples

**Description:**  
Let us start with something simple, e.g.~the \(A_0\) function in the standard normalization of Denner et al.~(used in LoopTools and many other packages) {Shaded} {Highlighting}[] {res}{=}{PaXEvaluateUVIRSplit}{[}{A0}{[}{m}{\^}{2}{]]}

**Warnings/Caveats:**

⚠️ for renormalization or

---

#### TensorReductionWithFermat

**Description:**  
equations. A typical situation where one needs to solve such equations is the derivation of tensor decomposition formulas. To this aim FeynCalc's Tdec can directly use FerSolve, once FeynHelpers is loaded. One just needs to set the option Solve to

---

