# disk-treemap

Interactive treemap of disk use for the GDC projects (p1290, p1291, p1292, p1293) on Euler.

1. On Euler, collect the sizes (batch job, one array task per project; `du` over tens of TB is slow):

       mkdir -p logs && sbatch du_report.sbatch

   This writes `du_<project>.txt` (`du -k --max-depth=8`) and `du_<project>.err` (permission errors, if any).

2. Build the page (plain Python 3, no packages):

       python3 make_treemap.py du_p1290.txt du_p1291.txt du_p1292.txt du_p1293.txt

3. Open `disk_treemap.html` in a browser (it loads d3 from cdnjs). Use the dropdown to switch project,
   click a box to zoom in, "Up one level" or the breadcrumb to go back, hover for exact sizes.

Folders under 10 GB or under 1% of their parent are dropped from the tree and shown as "(rest)";
change `MIN_TB` / `MIN_FRAC` in `make_treemap.py` to adjust.
