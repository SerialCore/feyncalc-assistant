#!/usr/bin/env python3
"""
FeynCalc Batch Runner: Execute multiple FeynCalc jobs in parallel

Features:
- JSON configuration for batch runs
- Parallel execution with multiprocessing
- Result aggregation and logging
- Error handling and recovery
"""

import json
import sys
import subprocess
import argparse
from pathlib import Path
from multiprocessing import Pool, cpu_count
from datetime import datetime
import logging


# Setup logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


class FeynCalcJob:
    """Represents a single FeynCalc calculation"""
    
    def __init__(self, job_id, mathematica_code, output_file=None, timeout=300):
        self.job_id = job_id
        self.code = mathematica_code
        self.output_file = output_file or f"output_{job_id}.txt"
        self.timeout = timeout
        self.result = None
        self.error = None
        self.status = "pending"
    
    def execute(self):
        """Execute the FeynCalc calculation"""
        logger.info(f"[Job {self.job_id}] Starting...")
        
        try:
            result = subprocess.run(
                ["wolframscript", "-code", self.code],
                capture_output=True,
                text=True,
                timeout=self.timeout
            )
            
            self.result = result.stdout
            
            if result.returncode != 0:
                self.error = result.stderr
                self.status = "failed"
                logger.error(f"[Job {self.job_id}] Failed: {result.stderr[:100]}")
            else:
                self.status = "completed"
                logger.info(f"[Job {self.job_id}] Completed")
            
            # Write output
            Path(self.output_file).write_text(self.result)
            
        except subprocess.TimeoutExpired:
            self.error = f"Timeout after {self.timeout}s"
            self.status = "timeout"
            logger.error(f"[Job {self.job_id}] Timeout")
        except Exception as e:
            self.error = str(e)
            self.status = "error"
            logger.error(f"[Job {self.job_id}] Exception: {e}")
    
    def to_dict(self):
        """Convert job to dictionary"""
        return {
            "job_id": self.job_id,
            "status": self.status,
            "output_file": self.output_file,
            "error": self.error
        }


def run_job(job):
    """Wrapper for multiprocessing"""
    job.execute()
    return job


class BatchRunner:
    """Manage batch of FeynCalc jobs"""
    
    def __init__(self, config_file, num_workers=None):
        self.config_file = Path(config_file)
        self.num_workers = num_workers or cpu_count()
        self.jobs = []
        self.results = []
        self.load_config()
    
    def load_config(self):
        """Load configuration from JSON file"""
        logger.info(f"Loading config from {self.config_file}")
        
        with open(self.config_file) as f:
            config = json.load(f)
        
        # Create jobs
        for job_config in config.get("jobs", []):
            job = FeynCalcJob(
                job_id=job_config["id"],
                mathematica_code=job_config["code"],
                output_file=job_config.get("output"),
                timeout=job_config.get("timeout", 300)
            )
            self.jobs.append(job)
        
        logger.info(f"Loaded {len(self.jobs)} jobs")
    
    def run_parallel(self):
        """Execute jobs in parallel"""
        logger.info(f"Starting parallel execution with {self.num_workers} workers")
        
        with Pool(self.num_workers) as pool:
            self.results = pool.map(run_job, self.jobs)
        
        logger.info("All jobs completed")
    
    def run_sequential(self):
        """Execute jobs sequentially (debugging)"""
        logger.info("Starting sequential execution")
        
        for job in self.jobs:
            job.execute()
            self.results.append(job)
        
        logger.info("All jobs completed")
    
    def summarize(self):
        """Print summary of results"""
        print("\n" + "=" * 60)
        print("BATCH RUN SUMMARY")
        print("=" * 60)
        
        status_counts = {}
        for job in self.results:
            s = job.status
            status_counts[s] = status_counts.get(s, 0) + 1
        
        print(f"\nTotal jobs: {len(self.results)}")
        for status, count in sorted(status_counts.items()):
            print(f"  {status}: {count}")
        
        print("\nDetailed results:")
        print("-" * 60)
        for job in self.results:
            print(f"Job {job.job_id:3d} | {job.status:10s} | {job.output_file}")
            if job.error:
                print(f"              ERROR: {job.error[:50]}")
        
        print("=" * 60 + "\n")
    
    def export_results(self, output_file):
        """Export results to JSON"""
        results_dict = {
            "timestamp": datetime.now().isoformat(),
            "total_jobs": len(self.results),
            "jobs": [job.to_dict() for job in self.results]
        }
        
        with open(output_file, "w") as f:
            json.dump(results_dict, f, indent=2)
        
        logger.info(f"Results exported to {output_file}")


def create_sample_config(output_file="batch_config.json"):
    """Create a sample configuration file"""
    
    config = {
        "metadata": {
            "description": "Sample FeynCalc batch job configuration",
            "timestamp": datetime.now().isoformat()
        },
        "jobs": [
            {
                "id": "job_001",
                "description": "Compton scattering - tree level",
                "code": """
<< FeynCalc`
FCClearScalarProducts[]
ScalarProduct[k, k] = 0
ScalarProduct[p, p] = m^2
ScalarProduct[k, p] = s/2 - m^2/2
expr = FV[k, μ] * FV[p, μ]
result = Contract[expr]
Print["Result: ", result]
""",
                "output": "output_compton_tree.txt",
                "timeout": 30
            },
            {
                "id": "job_002",
                "description": "Electron self-energy - 1-loop",
                "code": """
<< FeynCalc`
FCClearScalarProducts[]
ScalarProduct[p, p] = m^2
expr = GA[μ] * GA[μ]
result = Contract[expr]
Print["Dirac trace result: ", result]
""",
                "output": "output_self_energy.txt",
                "timeout": 30
            },
            {
                "id": "job_003",
                "description": "IBP reduction test",
                "code": """
<< FeynCalc`
<< FeynHelpers`
FCClearScalarProducts[]
Print["IBP reduction ready"]
""",
                "output": "output_ibp_test.txt",
                "timeout": 30
            }
        ]
    }
    
    with open(output_file, "w") as f:
        json.dump(config, f, indent=2)
    
    print(f"Created sample config: {output_file}")


def main():
    """Main entry point"""
    parser = argparse.ArgumentParser(
        description="FeynCalc Batch Job Runner"
    )
    parser.add_argument(
        "config",
        nargs="?",
        help="Path to batch configuration JSON file"
    )
    parser.add_argument(
        "--create-sample",
        action="store_true",
        help="Create sample configuration file"
    )
    parser.add_argument(
        "--workers",
        type=int,
        help=f"Number of parallel workers (default: {cpu_count()})"
    )
    parser.add_argument(
        "--sequential",
        action="store_true",
        help="Run sequentially (useful for debugging)"
    )
    parser.add_argument(
        "--results",
        default="batch_results.json",
        help="Output file for results summary"
    )
    
    args = parser.parse_args()
    
    if args.create_sample:
        create_sample_config()
        return
    
    if not args.config:
        parser.print_help()
        return
    
    # Run batch
    runner = BatchRunner(args.config, num_workers=args.workers)
    
    if args.sequential:
        runner.run_sequential()
    else:
        runner.run_parallel()
    
    runner.summarize()
    runner.export_results(args.results)


if __name__ == "__main__":
    main()
