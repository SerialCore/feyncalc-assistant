# FeynCalc QED Functions Reference

## Overview

QED-specific functions for quantum electrodynamics calculations including photon, electron, and lepton interactions.

## QED Process Functions

### Tree-Level Processes

- **ElAel → ElAel** - Electron-positron elastic scattering (Bhabha scattering)
- **ElAel → GaGa** - Pair annihilation to photons
- **ElAel → MuAmu** - Dilepton production
- **ElEl → ElEl** - Electron-electron scattering
- **ElGa → ElGa** - Compton scattering
- **Ga → FF̄** - Photon to fermion-antifermion

### One-Loop Processes

- **El → El** - Electron self-energy
- **Ga → Ga** - Photon self-energy (vacuum polarization)
- **El → Ga El** - Electron-photon vertex correction
- **π(GaGa)** - Photon polarization tensor
- **Renormalization** - QED renormalization schemes

### Two-Loop Processes

- **El → El (2-loop)** - Two-loop electron self-energy
- **Ga → Ga (2-loop)** - Two-loop photon vacuum polarization
- **Renormalization (2-loop)** - Higher-order renormalization

## QED Gauge Structures

- **QEDModel** - Standard QED coupling and structure constants
- **ElectronMass** - Electron mass parameters
- **FineStructureConstant** - α = 1/137...
- **GaugeXi** - Gauge parameter for gauge fixing

## QED Calculational Tools

- **DiracTrace** - Trace over Dirac matrices for fermion loops
- **FCColorIf** - Color structure handling (reduced in QED)
- **SUNSimplify** - Gauge algebra simplification
- **PropagatorDenominator** - Photon and electron propagators

## Renormalization Schemes in QED

- **DimensionalRegularization** - ε-expansion in d = 4 - 2ε
- **MSbar** - Modified minimal subtraction
- **OnShellRenormalization** - On-shell subtraction scheme

## Cross Sections and Amplitudes

- **MandelstamVariables** - s, t, u invariants
- **SquaredAmplitude** - Spin-averaged squared matrix elements
- **PolarizationSum** - External photon polarization vectors
- **SpinorProduct** - Fermion spinor products
