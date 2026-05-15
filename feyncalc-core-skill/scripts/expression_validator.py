#!/usr/bin/env python3
"""
FeynCalc Expression Validator
Validates FeynCalc expressions for dimensional analysis and symmetries
"""

import re
import logging
from typing import Dict, List, Tuple, Any

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class ExpressionValidator:
    """Validate FeynCalc expressions"""
    
    # Dimension database (in units of GeV)
    DIMENSIONS = {
        'mass': 1,
        'momentum': 1,
        'energy': 1,
        'coupling': 0,  # dimensionless
        'g_e': 0,  # electric coupling (dimensionless in natural units)
        'g_s': 0,  # strong coupling (dimensionless)
        'alpha': 0,  # fine structure constant
    }
    
    def __init__(self):
        self.errors = []
        self.warnings = []
        
    def check_dimensional_analysis(self, expression: str, expected_dim: int) -> bool:
        """Check if expression has correct dimension"""
        # Parse expression and determine dimension
        detected_dim = self._parse_dimension(expression)
        
        if detected_dim != expected_dim:
            msg = f"Dimension mismatch: expected {expected_dim}, got {detected_dim}"
            self.errors.append(msg)
            logger.error(msg)
            return False
            
        return True
        
    def _parse_dimension(self, expr: str) -> int:
        """Parse dimension from expression"""
        # Simple parser - looks for mass and momentum terms
        dimension = 0
        
        # Count mass/momentum terms
        mass_count = len(re.findall(r'\b(mass|m|M)\b', expr, re.IGNORECASE))
        momentum_count = len(re.findall(r'\b(p|q|k|p1|p2|p3|p4)\b', expr))
        
        dimension = mass_count + momentum_count
        
        # Subtract for denominators
        denominator_matches = re.findall(r'1/\(.*?\)', expr)
        for denom in denominator_matches:
            dimension -= self._parse_dimension(denom[3:-1])
            
        return dimension
        
    def check_lorentz_symmetry(self, expression: str) -> bool:
        """Check if expression respects Lorentz symmetry"""
        # Check for contracted indices
        indices = re.findall(r'([a-z]).*?\1', expression, re.IGNORECASE)
        
        if not indices:
            self.warnings.append("No contracted indices found - check if intended")
            
        return len(indices) > 0
        
    def check_gauge_invariance(self, expression: str) -> bool:
        """Check expression for gauge invariance properties"""
        # Look for transverse conditions on photons
        if 'Pair[p, eps]' in expression:
            if 'p.p = 0' not in expression:
                self.warnings.append("Photon propagation vector not null - check gauge")
                
        return True
        
    def validate_integral_structure(self, expression: str) -> bool:
        """Validate loop integral structure"""
        # Check for proper FAD structure
        if 'FeynAmpDenominator' not in expression and 'FAD' not in expression:
            if 'Loop' in expression.upper():
                self.errors.append("Loop integral missing proper denominator structure")
                return False
                
        return True
        
    def get_report(self) -> str:
        """Generate validation report"""
        report = "Expression Validation Report\n"
        report += "=" * 40 + "\n\n"
        
        if self.errors:
            report += f"ERRORS ({len(self.errors)}):\n"
            for err in self.errors:
                report += f"  - {err}\n"
            report += "\n"
            
        if self.warnings:
            report += f"WARNINGS ({len(self.warnings)}):\n"
            for warn in self.warnings:
                report += f"  - {warn}\n"
            report += "\n"
                
        if not self.errors and not self.warnings:
            report += "PASSED: All checks successful\n"
            
        return report

def main():
    validator = ExpressionValidator()
    
    # Example expression
    test_expr = "Contract[Pair[p1, p2] Pair[p3, p4]]"
    
    logger.info(f"Validating: {test_expr}")
    
    validator.check_dimensional_analysis(test_expr, 2)
    validator.check_lorentz_symmetry(test_expr)
    validator.check_gauge_invariance(test_expr)
    
    print(validator.get_report())

if __name__ == '__main__':
    main()
