# disk-treemap

Interactive treemap of disk use for the GDC projects (p1290, p1291, p1292, p1293) on Euler.

1. On Euler, from this folder, run one job that does everything:

       sbatch du_report.sbatch

   It runs `du -k --max-depth=8` on all projects in parallel (one CPU each; over tens of TB this takes hours),
   then builds `disk_treemap.html`. Along the way it writes `du_<project>.txt`, `du_<project>.err`
   (permission errors, if any) and a log `disk_treemap_<jobid>.log`.

2. Copy `disk_treemap.html` to your computer and open it in a browser (it loads d3 from cdnjs).
   Use the dropdown to switch project, click a box to zoom in, "Up one level" or the breadcrumb to go back,
   hover for exact sizes.

To add or remove projects, edit `projects=(...)` in `du_report.sbatch` and set `--cpus-per-task` to match.
To rebuild the page from existing `du_*.txt` files without rerunning `du`:

    python3 make_treemap.py du_*.txt

Folders under 10 GB or under 1% of their parent are dropped from the tree and shown as "(rest)";
change `MIN_TB` / `MIN_FRAC` in `make_treemap.py` to adjust.
