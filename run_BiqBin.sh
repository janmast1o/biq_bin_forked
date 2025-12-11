#!/bin/bash

#unset LD_PRELOAD
#module load MATLAB/2019a

#if [[ $HOSTNAME == "X1-Carbon-Gen-8" ]] 
#then
#    biqbin=/home/mesiebenhofe/Dokumente/01_Dissertation/02_Code/biqbin-expedis
#    mosekpath=/home/mesiebenhofe/software/mosek/9.2/toolbox/r2015a
#else
#    biqbin=/home/users/mesiebenhofe/Dokumente/Mathematik/01_Dissertation/02_Code/biqbin-expedis
#    mosekpath=/home/users/mesiebenhofe/software/mosek/8/toolbox/r2014a
#fi

# biqbin = /home/mesiebenhofe/Dokumente/01_Dissertation/02_Code/biqbin-expedis
biqbin=/app/submodules/
mosekpath = mosekpath=/home/users/mesiebenhofe/software/mosek/8/toolbox/r2014a

rpath=$biqbin/Instances/
filename=$1
ID=$2

# remove output file if already exists
if [ -f $user_folder$ID.output ] ; then
	rm $user_folder$ID.output
fi

# run matlab script to prepare max-cut instance
matlab -nodisplay -nosplash -nodesktop -r "addpath('$mosekpath');cd('$biqbin/matlab/');prepare_MC('$rpath','$filename');exit"


# check for infeasibility
line=$(sed -n '2p' $biqbin/matlab/data/data.txt) # gets second line of file

if [[ $line == -1 ]]
then
	echo '{"Message": "The problem is infeasible."}' > $ID.output 
else

	# run biqbin max-cut solver on the same file name located in matlab/data
	./run_maxcut.sh $filename $ID

	# check when max-cut solver finished!
	until [ -f "$biqbin/matlab/data/${filename}_$ID.output" ]
	do
		sleep 5
	done
	# remove temporaty files from data folder (data.txt must NOT be deleted)
	rm $biqbin/matlab/data/$filename
	
	# prepare output file with transformed results
	matlab -nodisplay -nosplash -nodesktop -r "cd('$biqbin/matlab/');interpret_MC('$biqbin/matlab/data/','${filename}_$ID.output');exit"

	# delete max-cut output and rename temp file
	# rm $user_folder/matlab/data/${filename}_${ID}_*
    rm $biqbin/matlab/data/${filename}_${ID}*
	
	#name=temp_sol
	mv $biqbin/matlab/data/temp_sol $rpath${filename}_$ID.output
	
fi





