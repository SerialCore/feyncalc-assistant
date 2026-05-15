#!/usr/bin/env python3
"""
QED Process Analyzer
Analyzes QED scattering processes and calculates observables
"""

import math
import json
import logging
from typing import Dict, List, Tuple, Any
from pathlib import Path

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class QEDProcessAnalyzer:
    """Analyze QED scattering processes"""
    
    # Physical constants
    ALPHA = 1/137.036  # Fine structure constant
    ME = 0.511  # Electron mass in MeV
    MU = 105.7  # Muon mass in MeV
    
    PROCESSES = {
        'Bhabha': 'e+ e- -> e+ e-',
        'MollerScattering': 'e- e- -> e- e-',
        'Compton': 'e- gamma -> e- gamma',
        'PairProduction': 'gamma -> e+ e-',
        'DileptionProduction': 'e+ e- -> l+ l-'
    }
    
    def __init__(self, process_name: str, cms_energy: float):
        """Initialize QED process analyzer"""
        if process_name not in self.PROCESSES:
            raise ValueError(f"Unknown process: {process_name}")
            
        self.process_name = process_name
        self.cms_energy = cms_energy  # GeV
        self.s = (cms_energy * 1000) ** 2  # MeV^2
        
        logger.info(f"Analyzing: {self.PROCESSES[process_name]}")
        logger.info(f"CM Energy: {cms_energy} GeV")
        
    def calculate_mandelstam_variables(self, theta: float) -> Tuple[float, float, float]:
        """
        Calculate Mandelstam variables at given scattering angle
        
        Args:
            theta: Scattering angle in radians
            
        Returns:
            (s, t, u) in GeV^2
        """
        s_gev2 = self.cms_energy ** 2
        t = -s_gev2 * math.sin(theta/2) ** 2
        u = -s_gev2 * math.cos(theta/2) ** 2
        
        return s_gev2, t, u
        
    def calculate_born_amplitude_bhabha(self, theta: float) -> float:
        """
        Born level Bhabha amplitude squared
        
        FeynCalc formula: |M|^2 = (2α²/s²) * (u²+t²)/s² + (u⁴+t⁴)/(s*u*t)
        
        Args:
            theta: Scattering angle
            
        Returns:
            |M|^2 in appropriate units
        """
        s, t, u = self.calculate_mandelstam_variables(theta)
        
        # Born amplitude squared
        term1 = (2 * self.ALPHA**2 / s**2) * (u**2 + t**2) / s**2
        term2 = (u**4 + t**4) / (s * u * t)
        
        amplitude_squared = term1 + term2
        
        return amplitude_squared
        
    def calculate_differential_cross_section(self, theta: float, 
                                             amplitude_squared: float) -> float:
        """
        Calculate dσ/dΩ at given angle
        
        Args:
            theta: Scattering angle
            amplitude_squared: |M|^2 value
            
        Returns:
            dσ/dΩ in barns/steradian
        """
        s_mev2 = self.s
        
        # Convert to barns (1 barn = 10^-24 cm^2)
        # Phase space factor: 1/(64π^2·s)
        phase_space = 1.0 / (64 * math.pi**2 * s_mev2)
        
        # Convert MeV^-2 to barn
        # 1 GeV^-2 = 0.389 × 10^-2 barns
        conversion = 0.389e-2 * (1000)**4  # MeV^-2 to barns
        
        dsigma_domega = phase_space * amplitude_squared * conversion
        
        return dsigma_domega
        
    def integrate_cross_section(self, process_func, 
                                theta_min: float = 0.1,
                                theta_max: float = math.pi - 0.1,
                                num_points: int = 100) -> Tuple[float, float]:
        """
        Integrate cross section over solid angle
        
        Args:
            process_func: Function computing |M|^2(theta)
            theta_min, theta_max: Integration limits
            num_points: Number of integration points
            
        Returns:
            (total_cross_section, error_estimate)
        """
        total = 0.0
        sum_sq = 0.0
        
        dtheta = (theta_max - theta_min) / num_points
        
        for i in range(num_points):
            theta = theta_min + (i + 0.5) * dtheta
            
            amplitude_sq = process_func(theta)
            dsigma = self.calculate_differential_cross_section(theta, amplitude_sq)
            
            # Integrate: ∫ dσ/dΩ × 2π sin(θ) dθ
            weight = 2 * math.pi * math.sin(theta) * dtheta
            contribution = dsigma * weight
            
            total += contribution
            sum_sq += contribution ** 2
            
        error = math.sqrt(sum_sq) / num_points
        
        return total, error
        
    def generate_analysis_report(self) -> str:
        """Generate comprehensive analysis report"""
        report = f"""
QED Process Analysis Report
===========================

Process: {self.PROCESSES.get(self.process_name, self.process_name)}
Center-of-mass Energy: {self.cms_energy} GeV

QED Parameters:
  α (fine structure constant) = {self.ALPHA:.6e}
  s (Mandelstam) = {self.cms_energy**2:.2f} GeV²

Scattering Angles:
  θ = 30°:  s = {self.cms_energy**2:.2f}, t = {-self.cms_energy**2 * math.sin(math.pi/12)**2:.2f}, u = {-self.cms_energy**2 * math.cos(math.pi/12)**2:.2f}
  θ = 90°:  s = {self.cms_energy**2:.2f}, t = {-self.cms_energy**2/2:.2f}, u = {-self.cms_energy**2/2:.2f}
  θ = 150°: s = {self.cms_energy**2:.2f}, t = {-self.cms_energy**2 * math.sin(5*math.pi/12)**2:.2f}, u = {-self.cms_energy**2 * math.cos(5*math.pi/12)**2:.2f}

Note: This is a template analysis. Fill in with actual FeynCalc calculations.
"""
        return report

def main():
    # Example: Bhabha scattering at 100 GeV
    analyzer = QEDProcessAnalyzer('Bhabha', 100.0)
    
    print(analyzer.generate_analysis_report())
    
    # Test amplitude calculation
    theta_90 = math.pi / 2
    amp_sq = analyzer.calculate_born_amplitude_bhabha(theta_90)
    dsigma = analyzer.calculate_differential_cross_section(theta_90, amp_sq)
    
    logger.info(f"|M|^2 at 90°: {amp_sq:.6e}")
    logger.info(f"dσ/dΩ at 90°: {dsigma:.6e} barn/sr")

if __name__ == '__main__':
    main()
