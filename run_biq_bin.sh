#!/bin/bash

if [[ $# -lt 3 ]]; then 
    echo "Three arguments must be passed: source file with encoded bp w/ lc problem, intermediate file and output"
    exit 1
fi

bp_w_lc_filepath=$1
intermediate_filepath=$2
output_filepath=$3 

matlab_src_code_suite_path=/app/submodules/biq-bin/matlab

octave --no-gui --silent --eval "addpath('$matlab_src_code_suite_path'); prepare_MC('$bp_w_lc_filepath', '$intermediate_filepath'); exit;"

# exit 0

# For now we're assuming that we always pass feasible problems

echo "Running max cut..."

echo "--allow-run-as-root -n 4 ./biqbin $intermediate_filepath params 0 start.log temp.log"
# exit 0
mpirun --allow-run-as-root -n 4 ./biqbin $intermediate_filepath params 0 start.log temp.log

echo "Successfully ran max cut"
mv ${intermediate_filepath}_0.output $intermediate_filepath

echo "Running conversion to bq w lc..."
octave --no-gui --silent --eval "cd('$matlab_src_code_suite_path'); interpret_MC('$intermediate_filepath', '$output_filepath'); exit;"
echo "Successfully ran conversion to bq w lc"
