# FeynCalc QCD Functions Reference

## Overview

QCD-specific functions for quantum chromodynamics calculations including quark-gluon interactions, color algebra, and hadronic processes.

## QCD Process Functions

### Quark-Gluon Interactions

- **Q → Q** - Quark self-energy
- **Gl → Gl** - Gluon self-energy
- **Q → Gl Q** - Quark-gluon vertex
- **Gh → Gh** - Ghost self-energy
- **GhGl → Gh** - Ghost-gluon vertex
- **Gl → GlGl** - Triple gluon vertex

### Tree-Level Scattering Processes

- **QQ̄ → Gl Gl** - Quark pair to gluons
- **Q Gl → Q Gl** - Quark-gluon elastic scattering
- **Gl Gl → Q Q̄** - Gluon fusion to quarks
- **Q Q̄ → l l̄** - Quark pair to leptons (Drell-Yan)
- **Q Q̄ → Ga** - Quark pair to photon
- **Gl Gl → Gl Gl** - Gluon-gluon scattering

### One-Loop Processes

- **Q → Q (1-loop)** - One-loop quark self-energy
- **Gl → Gl (1-loop)** - One-loop gluon self-energy
- **Q → Gl Q (1-loop)** - One-loop quark-gluon vertex
- **Renormalization** - QCD one-loop renormalization

### Two-Loop Processes

- **Gh → Gh (2-loop)** - Two-loop ghost self-energy
- **Gl → Gl (2-loop)** - Two-loop gluon self-energy
- **Reduction** - Two-loop IBP reduction examples
- **Renormalization (2-loop)** - Higher-order renormalization

## QCD Gauge Structures and Color Algebra

- **SU3F** - SU(3) structure constants f^abc
- **SU3D** - SU(3) symmetric tensors d^abc
- **ColorTrace** - Trace over color matrices
- **ColorSimplify** - Simplify color expressions
- **SU2F** - SU(2) for weak QCD

### Color Simplification

- **SUNSimplify** - Simplify SU(N) color structures
- **FCColorIf** - Conditional color algebra
- **SUNT** - SU(N) generators
- **SUNF** - SU(N) structure constants

## Running Coupling Constants

- **AlphaS** - Strong coupling constant αs(μ)
- **BetaFunction** - RGE beta function for αs
- **AsymptoticFreedom** - QCD running behavior
- **RunningCoupling** - Scale evolution of αs

## QCD Calculational Tools

- **Collect** - Organize by color structures
- **Collect2** - Advanced collection routines
- **PropagatorDenominator** - Quark and gluon propagators
- **LorentzToCartesian** - Coordinate transformations

## Feynman Diagram Tools

- **QGRAFUsageExamples** - Diagram generation with QGRAF
- **ColouredMonomials** - Color-ordered amplitudes
- **DiagramStructure** - Organize diagrams systematically

## Renormalization Schemes in QCD

- **DimensionalRegularization** - ε-expansion in d = 4 - 2ε
- **MSbar** - Modified minimal subtraction
- **BackgroundFieldGauge** - Background field method
- **Landau Gauge** - Landau gauge (ξ = 0)

## Advanced QCD Features

- **SoftGluonThreshold** - Soft gluon resummation
- **Collinear Limit** - Collinear divergences
- **MasterIntegral** - QCD master integral identification
