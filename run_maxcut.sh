#!/bin/bash
#SBATCH --partition=westmere
#SBATCH --nodes=2
#SBATCH --job-name=biqbin
#SBATCH --output=output_file.txt
#SBATCH --error=error_file.txt

#unset LD_PRELOAD
#source setupenv.sh

mpirun --allow-run-as-root -n 4 ./biqbin $1 params $2 5 30

