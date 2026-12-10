#!/bin/bash
#SBATCH --job-name=bigscape_full
#SBATCH --account=mavrodi   
#SBATCH --partition=kamiak
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=1-00:00:00
#SBATCH --output=bigscape_full_%j.out
#SBATCH --error=bigscape_full_%j.err

# Stop if a command fails
set -e

# Navigate to our analysis directory
cd /weka/data/lab/mavrodi/bigscape_analysis

# Load BiG-SCAPE environment
module use "$HOME/apps/modulefiles/"
module load conda-env/bigscape-py3.14.6
module load anaconda3

# Run BiG-SCAPE on all genomes
bigscape cluster \
    -i antismash_data \
    -o full_results_singletons \
    -p pfam/Pfam-A.hmm \
    -c 8 \
    --include-singletons

