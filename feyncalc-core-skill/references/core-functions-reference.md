# FeynCalc Core Functions Reference

## Overview

This reference covers fundamental FeynCalc functions for basic quantum field theory calculations including Lorentz algebra, Dirac matrices, and general computational structures.

## Core Lorentz and Vector Functions

### Metric Tensors

- **MetricTensor** - Minkowski metric g^μν with signature {1, -1, -1, -1}
- **CartesianPair** - Scalar product in Cartesian coordinates
- **EpsEvaluate** - Evaluate Levi-Civita symbols

### Four-Vectors and Momenta

- **FourVector** - Represent 4-vectors (p^μ)
- **Pair** - Scalar product of 4-vectors
- **TensorProduct** - Tensor products of momenta and metrics
- **Contract** - Contraction of indices in tensor expressions

### Dirac Matrix Functions

- **DiracGamma** - γμ matrices (Clifford algebra)
- **DiracTrace** - Evaluate traces of Dirac matrices
- **DiracChain** - Sequences of Dirac matrices
- **DiracSimplify** - Simplify Dirac matrix chains

## Data Structure Operators

- **FeynAmpDenominator (FAD)** - Represent propagators
- **LoopMass** - Specify loop integration masses
- **NumeratorFunction** - Custom numerator functions
- **PropagatorDenominator** - Individual propagator terms

## Renormalization and Symmetries

- **OneLoop** - One-loop integration patterns
- **TID** - Tensor integral decomposition
- **ApartFF** - Partial fraction decomposition
- **Simplify** - General expression simplification

## Key References

These core functions form the foundation for all higher-level calculations in QED and QCD.
