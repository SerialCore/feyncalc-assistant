#!/usr/bin/env python3
"""
Cross Section Calculator
Computes differential and integrated cross sections from amplitudes
"""

import os
import json
import math
import logging
from pathlib import Path
from typing import Dict, Tuple, Any

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class CrossSectionCalculator:
    """Calculate cross sections from matrix elements"""
    
    # Physical constants (in natural units where c = hbar = 1)
    HBAR_C = 197.3  # MeV·fm
    ALPHA = 1/137.036  # Fine structure constant
    GF = 1.166e-5  # Fermi constant (GeV^-2)
    
    def __init__(self, process_config: Dict[str, Any]):
        """Initialize calculator with process configuration"""
        self.config = process_config
        self.process_name = process_config.get('name', 'process')
        self.cm_energy = process_config.get('center_of_mass_energy', 1000)  # GeV
        self.coupling = process_config.get('coupling_constant', 0.0)
        
    def calculate_differential_cross_section(self, amplitude_squared: float, 
                                            theta: float) -> float:
        """
        Calculate dσ/dΩ
        
        Args:
            amplitude_squared: |M|^2 for the process
            theta: Scattering angle
            
        Returns:
            Differential cross section in fb/sr
        """
        s = self.cm_energy ** 2
        
        # Phase space factor: 1/(8π·s) for 2->2 processes
        phase_space = 1.0 / (8 * math.pi * s)
        
        # Differential cross section
        dsigma_dOmega = phase_space * amplitude_squared
        
        return dsigma_dOmega
        
    def integrate_cross_section(self, amplitude_func, num_points: int = 100) -> Tuple[float, float]:
        """
        Integrate dσ/dΩ over solid angle
        
        Args:
            amplitude_func: Function of theta returning |M|^2
            num_points: Number of integration points
            
        Returns:
            (total_cross_section, error_estimate)
        """
        total = 0.0
        error = 0.0
        
        dtheta = math.pi / num_points
        
        for i in range(num_points):
            theta = (i + 0.5) * dtheta
            dsigma = self.calculate_differential_cross_section(
                amplitude_func(theta), theta
            )
            
            # Integrate over phi automatically (2π)
            # sin(theta) dtheta dphi
            weight = 2 * math.pi * math.sin(theta) * dtheta
            total += dsigma * weight
            
            # Simple error estimate
            error += (dsigma * weight) ** 2
            
        error = math.sqrt(error) / num_points
        
        return total, error
        
    def save_results(self, results: Dict[str, Any], output_file: str):
        """Save cross section results to file"""
        Path(output_file).parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_file, 'w') as f:
            f.write(f"Process: {self.process_name}\n")
            f.write(f"Center-of-mass energy: {self.cm_energy} GeV\n")
            f.write("=" * 50 + "\n\n")
            
            for key, value in results.items():
                if isinstance(value, (int, float)):
                    f.write(f"{key}: {value:.6e}\n")
                else:
                    f.write(f"{key}: {value}\n")
                    
        logger.info(f"Results saved to: {output_file}")
        
    def generate_report(self, results: Dict[str, Any]) -> str:
        """Generate human-readable report"""
        report = f"""
Cross Section Calculation Report
================================

Process: {self.process_name}
Center-of-mass Energy: {self.cm_energy} GeV
Coupling: {self.coupling:.6e}

Results:
--------
Total Cross Section: {results.get('total_cross_section', 0):.6e} fb
Differential Cross Section at θ=90°: {results.get('diff_cs_90', 0):.6e} fb/sr
Integration Error: {results.get('integration_error', 0):.6e} fb

Kinematics:
-----------
Mandelstam Variables:
  s = {results.get('s', self.cm_energy**2):.2e} GeV²
  t (at θ=90°) = {results.get('t_90', -self.cm_energy**2/2):.2e} GeV²
  u (at θ=90°) = {results.get('u_90', -self.cm_energy**2/2):.2e} GeV²
"""
        return report

def main():
    # Example usage
    config = {
        'name': 'e+e- -> μ+μ-',
        'center_of_mass_energy': 100,  # GeV
        'coupling_constant': 0.3
    }
    
    calculator = CrossSectionCalculator(config)
    
    # Example: constant amplitude (Born level)
    def amplitude_squared_func(theta):
        return 1.0  # Placeholder
        
    # Calculate
    total_cs, error = calculator.integrate_cross_section(amplitude_squared_func)
    
    results = {
        'total_cross_section': total_cs,
        'integration_error': error,
        's': calculator.cm_energy ** 2,
        'diff_cs_90': calculator.calculate_differential_cross_section(1.0, math.pi/2)
    }
    
    # Save and report
    calculator.save_results(results, './cross_section_results.txt')
    print(calculator.generate_report(results))

if __name__ == '__main__':
    main()
