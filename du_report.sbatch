#!/bin/bash
#SBATCH --job-name=du_report
#SBATCH --array=0-3
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=2G
#SBATCH --time=24:00:00
#SBATCH --output=logs/du_%A_%a.log
# One array task per project; edit the list to add or remove projects (and --array).
projects=(p1290 p1291 p1292 p1293)
p=${projects[$SLURM_ARRAY_TASK_ID]}
du -k --max-depth=8 /cluster/work/gdc/shared/$p 2> du_$p.err > du_$p.tmp
mv du_$p.tmp du_$p.txt
