#!/bin/bash
#SBATCH --job-name=disk_treemap
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=2G
#SBATCH --time=24:00:00
#SBATCH --output=disk_treemap_%j.log
# One job does everything: du on every project in parallel, then builds disk_treemap.html.
# Submit from the repo folder:  sbatch du_report.sbatch
# Edit the list to add or remove projects (and set --cpus-per-task to the number of projects).
projects=(p1290 p1291 p1292 p1293)
root=/cluster/work/gdc/shared

cd "${SLURM_SUBMIT_DIR:-.}"

for p in "${projects[@]}"; do
    (
        echo "$(date '+%F %T') du $p started"
        du -k --max-depth=8 "$root/$p" 2> "du_$p.err" > "du_$p.tmp"
        mv "du_$p.tmp" "du_$p.txt"
        echo "$(date '+%F %T') du $p done ($(wc -l < "du_$p.err") permission errors, see du_$p.err)"
    ) &
done
wait

files=()
for p in "${projects[@]}"; do
    if [ -s "du_$p.txt" ]; then files+=("du_$p.txt"); else echo "WARNING: no output for $p, left out"; fi
done
[ ${#files[@]} -gt 0 ] || { echo "ERROR: no du output at all"; exit 1; }

python3 make_treemap.py "${files[@]}"
echo "$(date '+%F %T') all done: $(pwd)/disk_treemap.html"
