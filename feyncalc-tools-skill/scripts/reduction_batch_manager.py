#!/usr/bin/env python3
"""
Integral Reduction Batch Manager
Manages batch IBP reduction jobs using FIRE via FeynCalc
"""

import os
import json
import sys
import argparse
from pathlib import Path
from typing import Dict, List, Any
import subprocess
import logging

logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class ReductionBatchManager:
    """Manages batch IBP reduction calculations"""
    
    def __init__(self, config_file: str, output_dir: str = None):
        """Initialize batch manager with configuration"""
        self.config = self._load_config(config_file)
        self.output_dir = output_dir or self.config.get('output_directory', './reductions')
        self.jobs = []
        self._setup_output_directory()
        
    def _load_config(self, config_file: str) -> Dict[str, Any]:
        """Load configuration from JSON file"""
        try:
            with open(config_file, 'r') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"Failed to load config: {e}")
            sys.exit(1)
            
    def _setup_output_directory(self):
        """Create output directory if needed"""
        Path(self.output_dir).mkdir(parents=True, exist_ok=True)
        logger.info(f"Output directory: {self.output_dir}")
        
    def create_reduction_script(self, job_name: str, topology: Dict[str, Any], 
                                output_file: str) -> str:
        """Create Mathematica script for reduction job"""
        
        script_template = f'''(*
    Automated IBP Reduction: {job_name}
    Generated for FIRE reduction
*)

$LoadFeynCalc = True;
<< FeynCalc`
<< FeynHelpers`

(* Job configuration *)
jobName = "{job_name}";
workingDirectory = "{self.output_dir}/{job_name}/";

If[!DirectoryQ[workingDirectory], CreateDirectory[workingDirectory]];

(* Define topology *)
topology = FCTopology[
    {topology.get('name', 'topo1')},
    {{{topology.get('denominator', 'FeynAmpDenominator[]')}}},
    {{{topology.get('loop_momenta', 'p')}}},
    {{{topology.get('external_momenta', 'Q')}}},
    {{}}
];

Print["Reduction job: ", jobName];
Print["Working directory: ", workingDirectory];

(* Run FIRE reduction *)
FIRECreateConfigFile[workingDirectory, topology];
FIRECreateIntegralFile[workingDirectory, topology];

Print["Configuration files created"];

(* Export job info *)
Export[workingDirectory <> "job_info.txt", {{
    "Status" -> "configured",
    "Timestamp" -> Now,
    "Topology" -> ToString[topology]
}}];
'''
        
        script_path = os.path.join(self.output_dir, job_name, f"{job_name}_reduction.m")
        os.makedirs(os.path.dirname(script_path), exist_ok=True)
        
        with open(script_path, 'w') as f:
            f.write(script_template)
            
        logger.info(f"Created reduction script: {script_path}")
        return script_path
        
    def submit_job(self, job_name: str, topology: Dict[str, Any]):
        """Submit a reduction job"""
        output_file = f"{self.output_dir}/{job_name}/results.txt"
        script_file = self.create_reduction_script(job_name, topology, output_file)
        
        self.jobs.append({
            'name': job_name,
            'script': script_file,
            'status': 'created'
        })
        
        logger.info(f"Job submitted: {job_name}")
        
    def run_all_jobs(self, parallel: int = 1, mathematica_kernel: str = "math"):
        """Execute all submitted jobs"""
        logger.info(f"Running {len(self.jobs)} jobs (parallel={parallel})")
        
        for job in self.jobs:
            try:
                logger.info(f"Executing job: {job['name']}")
                result = subprocess.run(
                    [mathematica_kernel, "-script", job['script']],
                    capture_output=True,
                    timeout=3600
                )
                job['status'] = 'completed' if result.returncode == 0 else 'failed'
                logger.info(f"Job {job['name']}: {job['status']}")
            except Exception as e:
                logger.error(f"Job {job['name']} failed: {e}")
                job['status'] = 'error'
                
    def save_summary(self, filename: str = "batch_summary.json"):
        """Save job summary to file"""
        summary = {
            'total_jobs': len(self.jobs),
            'jobs': self.jobs,
            'config': self.config
        }
        
        summary_file = os.path.join(self.output_dir, filename)
        with open(summary_file, 'w') as f:
            json.dump(summary, f, indent=2, default=str)
            
        logger.info(f"Summary saved to: {summary_file}")

def main():
    parser = argparse.ArgumentParser(description='Batch IBP Reduction Manager')
    parser.add_argument('config', help='Configuration JSON file')
    parser.add_argument('--output', '-o', help='Output directory')
    parser.add_argument('--parallel', '-p', type=int, default=1, help='Parallel jobs')
    parser.add_argument('--kernel', '-k', default='math', help='Mathematica kernel')
    parser.add_argument('--dry-run', action='store_true', help='Prepare without executing')
    
    args = parser.parse_args()
    
    manager = ReductionBatchManager(args.config, args.output)
    
    # Load jobs from config
    for job in manager.config.get('jobs', []):
        manager.submit_job(job['name'], job['topology'])
    
    if not args.dry_run:
        manager.run_all_jobs(args.parallel, args.kernel)
    
    manager.save_summary()

if __name__ == '__main__':
    main()
