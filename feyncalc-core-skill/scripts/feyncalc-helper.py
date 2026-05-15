#!/usr/bin/env python3
"""
FeynCalc Core Skill: Helper Script for Setup and Validation

Provides utilities for:
- Checking FeynCalc installation
- Validating kinematics definitions
- Testing basic operations
"""

import sys
import subprocess
from pathlib import Path


def check_feyncalc_installation():
    """Check if FeynCalc is installed in Mathematica"""
    print("=" * 50)
    print("Checking FeynCalc Installation")
    print("=" * 50)
    
    math_code = """
    Quiet[Check[
        Get["FeynCalc`"],
        Print["ERROR: FeynCalc not found"];
        Quit[1]
    ]];
    Print["✓ FeynCalc loaded successfully"];
    Quit[0]
    """
    
    try:
        result = subprocess.run(
            ["wolframscript", "-code", math_code],
            capture_output=True,
            text=True,
            timeout=30
        )
        
        print(result.stdout)
        if result.returncode == 0:
            print("Installation: OK")
            return True
        else:
            print("Installation: FAILED")
            print(result.stderr)
            return False
    except Exception as e:
        print(f"Error: {e}")
        print("Install FeynCalc from: https://feyncalc.github.io")
        return False


def validate_kinematics(particles):
    """
    Validate kinematic definitions for a particle list
    
    Args:
        particles: dict like {"p1": (mass, is_vector), "p2": (mass, is_vector)}
    
    Returns:
        bool: True if kinematics are valid
    """
    print("\n" + "=" * 50)
    print("Validating Kinematics")
    print("=" * 50)
    
    # Build Mathematica code
    setup = "FCClearScalarProducts[];\n"
    for p, (m, is_vector) in particles.items():
        mass_val = 0 if is_vector else f"{m}^2"
        setup += f"ScalarProduct[{p}, {p}] = {mass_val};\n"
    
    code = f"""
    << FeynCalc`
    {setup}
    Print["Particles:"];
    {'; '.join([f'Print["{p}: m² = ", SP[{p},{p}]]' for p in particles.keys()])};
    Quit[0]
    """
    
    try:
        result = subprocess.run(
            ["wolframscript", "-code", code],
            capture_output=True,
            text=True,
            timeout=30
        )
        
        print(result.stdout)
        return result.returncode == 0
    except Exception as e:
        print(f"Error: {e}")
        return False


def test_contraction():
    """Test basic index contraction"""
    print("\n" + "=" * 50)
    print("Testing Index Contraction")
    print("=" * 50)
    
    code = """
    << FeynCalc`
    FCClearScalarProducts[];
    ScalarProduct[p, p] = m^2;
    ScalarProduct[q, q] = 0;
    ScalarProduct[p, q] = s/2;
    
    expr = FV[p, μ] * FV[q, μ];
    result = Contract[expr];
    
    Print["Expression: FV[p,μ] * FV[q,μ]"];
    Print["Result: ", result];
    
    Quit[0]
    """
    
    try:
        result = subprocess.run(
            ["wolframscript", "-code", code],
            capture_output=True,
            text=True,
            timeout=30
        )
        
        print(result.stdout)
        return result.returncode == 0
    except Exception as e:
        print(f"Error: {e}")
        return False


def test_dirac():
    """Test Dirac matrix algebra"""
    print("\n" + "=" * 50)
    print("Testing Dirac Algebra")
    print("=" * 50)
    
    code = """
    << FeynCalc`
    
    (* Test anticommutation *)
    expr1 = GA[μ] * GA[μ];
    result1 = Contract[expr1];
    Print["Test 1: γ^μ γ_μ = ", result1, " (should be 4*I)"];
    
    (* Test trace *)
    expr2 = DiracTrace[GA[μ]*GA[ν]*GA[ρ]*GA[σ]];
    Print["Test 2: Trace computed"];
    
    Quit[0]
    """
    
    try:
        result = subprocess.run(
            ["wolframscript", "-code", code],
            capture_output=True,
            text=True,
            timeout=30
        )
        
        print(result.stdout)
        return result.returncode == 0
    except Exception as e:
        print(f"Error: {e}")
        return False


def generate_kinematics_file(process_name, particles):
    """
    Generate a Mathematica file with kinematic setup
    
    Args:
        process_name: str, name of process (e.g., "Compton_scattering")
        particles: dict, particle definitions
    
    Returns:
        Path to generated file
    """
    print(f"\n" + "=" * 50)
    print(f"Generating Kinematics for {process_name}")
    print("=" * 50)
    
    content = f"""(*
FeynCalc Kinematics: {process_name}
Auto-generated kinematics file
*)

<< FeynCalc`

(* Clear previous definitions *)
FCClearScalarProducts[];

(* Define particle masses *)
"""
    
    for p, (m, is_vector) in particles.items():
        if is_vector:
            content += f"m_{p} = 0;  (* massless *)\n"
        else:
            content += f"m_{p} = {m};  (* massive *)\n"
    
    content += "\n(* Define scalar products *)\n"
    for p, (m, is_vector) in particles.items():
        mass_sq = "0" if is_vector else f"m_{p}^2"
        content += f"ScalarProduct[{p}, {p}] = {mass_sq};\n"
    
    content += "\n(* Ready for amplitude calculation *)\n"
    
    filename = Path(f"kinematics_{process_name}.m")
    filename.write_text(content)
    
    print(f"Created: {filename}")
    return filename


def main():
    """Run all validation checks"""
    import argparse
    
    parser = argparse.ArgumentParser(
        description="FeynCalc Core Skill Helper"
    )
    parser.add_argument(
        "--check", 
        action="store_true",
        help="Check FeynCalc installation"
    )
    parser.add_argument(
        "--test-contraction",
        action="store_true",
        help="Test index contraction"
    )
    parser.add_argument(
        "--test-dirac",
        action="store_true",
        help="Test Dirac algebra"
    )
    parser.add_argument(
        "--all",
        action="store_true",
        help="Run all tests"
    )
    
    args = parser.parse_args()
    
    all_pass = True
    
    if args.check or args.all:
        if not check_feyncalc_installation():
            all_pass = False
    
    if args.test_contraction or args.all:
        if not test_contraction():
            all_pass = False
    
    if args.test_dirac or args.all:
        if not test_dirac():
            all_pass = False
    
    if not (args.check or args.test_contraction or args.test_dirac or args.all):
        print("FeynCalc Core Skill Helper")
        print("=" * 50)
        print("Use --all to run all tests")
        print("Use --check to verify installation")
        print("Use --test-contraction to test contractions")
        print("Use --test-dirac to test Dirac algebra")
    
    sys.exit(0 if all_pass else 1)


if __name__ == "__main__":
    main()
