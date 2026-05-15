#!/usr/bin/env python3
"""
QCD Color Algebra Helper
Assists with QCD color structure calculations and simplifications
"""

import math
import logging
from typing import Dict, List, Tuple, Any
from itertools import combinations

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class QCDColorAlgebra:
    """Handle QCD color algebra calculations"""
    
    # SU(3) constants
    NC = 3  # Number of colors
    CF = 4/3  # Casimir invariant for fundamental representation
    CA = 3  # Casimir invariant for adjoint representation
    TF = 1/2  # Trace normalization for fundamental
    
    # Structure constants f^abc (antisymmetric)
    F_CONSTANTS = {
        (1,2,3): 1.0,
        (1,4,7): 0.5,
        (2,4,6): 0.5,
        (2,5,7): -0.5,
        (3,4,5): 0.5,
        (1,6,8): math.sqrt(3)/2,
        (2,7,8): math.sqrt(3)/2,
        (3,8,8): 0.0,  # Specific structure
    }
    
    # Symmetric tensor d^abc
    D_CONSTANTS = {
        (1,4,7): 1/math.sqrt(3),
        (2,4,6): 1/math.sqrt(3),
        (2,5,7): 1/math.sqrt(3),
        (3,4,5): 1/math.sqrt(3),
        (1,1,8): 1/math.sqrt(3),
        (2,2,8): 1/math.sqrt(3),
        (3,3,8): 1/math.sqrt(3),
    }
    
    def __init__(self):
        logger.info("QCD Color Algebra initialized (SU(3))")
        
    def compute_color_factor(self, diagram_type: str, num_loops: int = 1) -> float:
        """
        Compute color factor for typical QCD diagrams
        
        Args:
            diagram_type: Type of diagram (e.g., 'vertex', 'box', 'triangle')
            num_loops: Number of loops
            
        Returns:
            Color factor
        """
        color_factors = {
            'vertex': self.CA,
            'box': self.CA ** num_loops,
            'triangle': self.CA ** (num_loops - 1),
            'loop': self.CA ** num_loops if num_loops > 0 else 1,
            'fermion_loop': self.CF,
        }
        
        factor = color_factors.get(diagram_type, 1.0)
        logger.info(f"Color factor for {diagram_type} ({num_loops}-loop): {factor:.4f}")
        
        return factor
        
    def trace_color_matrix(self, path: List[int]) -> float:
        """
        Compute trace of color matrix product
        
        Tr(T^{a₁} T^{a₂} ... T^{aₙ})
        
        Args:
            path: Sequence of color indices
            
        Returns:
            Trace value
        """
        if len(path) == 0:
            return 1.0
            
        if len(path) == 1:
            return 0.0  # Tr(T^a) = 0
            
        if len(path) == 2:
            # Tr(T^a T^b) = 1/2 δ^ab for fundamental
            return self.TF
            
        # For longer chains, use recursion
        trace = self._compute_matrix_trace(path)
        
        return trace
        
    def _compute_matrix_trace(self, path: List[int]) -> float:
        """Recursively compute matrix trace"""
        if len(path) <= 2:
            return self.TF if len(path) == 2 else 0.0
            
        # Contraction: sum over intermediate index
        total = 0.0
        for i in range(len(path) - 2):
            # Contract indices i and i+2
            contracted_path = path[:i] + path[i+2:]
            total += self._compute_matrix_trace(contracted_path)
            
        return total
        
    def compute_amplitude_squared_color_sum(self, num_external_gluons: int,
                                            num_external_quarks: int) -> float:
        """
        Compute color-summed |M|² for given external particles
        
        Args:
            num_external_gluons: Number of external gluon legs
            num_external_quarks: Number of external quark legs
            
        Returns:
            Color normalization factor
        """
        # Average over initial state colors
        # Sum over final state colors
        
        # Initial: gluons have 8 states, quarks have 3 states
        initial_states = (8 ** num_external_gluons if num_external_gluons > 0 else 1) * \
                        (3 ** num_external_quarks if num_external_quarks > 0 else 1)
        
        # For simplicity, assume all external particles are identical
        normalization = 1.0 / initial_states
        
        logger.info(f"Color averaging factor: {normalization:.6e}")
        
        return normalization
        
    def color_ordering_basis(self, num_gluons: int) -> List[Tuple[int, ...]]:
        """
        Generate color-ordering basis for gluon amplitudes
        
        For n gluons, there are (n-2)! independent color orderings
        
        Args:
            num_gluons: Number of external gluons
            
        Returns:
            List of color orderings
        """
        if num_gluons < 2:
            return []
            
        # Fix first and last gluon, permute middle ones
        middle_gluons = list(range(1, num_gluons - 1))
        orderings = []
        
        for perm in self._permutations(middle_gluons):
            ordering = (0,) + perm + (num_gluons - 1,)
            orderings.append(ordering)
            
        logger.info(f"Generated {len(orderings)} color orderings for {num_gluons} gluons")
        
        return orderings
        
    def _permutations(self, items: List[int]) -> List[Tuple[int, ...]]:
        """Generate all permutations of items"""
        if len(items) <= 1:
            return [tuple(items)]
            
        perms = []
        for i, item in enumerate(items):
            remaining = items[:i] + items[i+1:]
            for perm in self._permutations(remaining):
                perms.append((item,) + perm)
                
        return perms
        
    def generate_color_report(self) -> str:
        """Generate comprehensive color algebra report"""
        report = f"""
QCD Color Algebra Reference
============================

SU(3) Constants:
  Nc (number of colors) = {self.NC}
  CF (fundamental Casimir) = {self.CF:.4f}
  CA (adjoint Casimir) = {self.CA:.4f}
  TF (trace normalization) = {self.TF:.4f}

Typical Color Factors:
  Single vertex: CA = {self.CA:.4f}
  Fermion loop: CF = {self.CF:.4f}
  One-loop box: CA² = {self.CA**2:.4f}
  Two-loop: CA³ = {self.CA**3:.4f}

Structure Constants:
  f^abc - antisymmetric (structure constants)
  d^abc - symmetric tensors

Trace Formulas:
  Tr(1) = Nc = {self.NC}
  Tr(T^a) = 0
  Tr(T^a T^b) = TF δ^ab = {self.TF} δ^ab
  Tr(T^a T^b T^c) = (i/2)(f^abc + d^abc)
"""
        return report

def main():
    algebra = QCDColorAlgebra()
    
    print(algebra.generate_color_report())
    
    # Test color factor computation
    logger.info("Testing color factors:")
    algebra.compute_color_factor('vertex', 1)
    algebra.compute_color_factor('box', 1)
    algebra.compute_color_factor('loop', 2)
    
    # Test color orderings
    orderings = algebra.color_ordering_basis(4)
    logger.info(f"Color orderings for 4 gluons: {orderings}")

if __name__ == '__main__':
    main()
