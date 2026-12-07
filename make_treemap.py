#!/usr/bin/env python3
"""Build disk_treemap.html from du -k output files (one per project)."""
import sys, os, json

MIN_TB = 0.01      # drop folders smaller than 10 GB ...
MIN_FRAC = 0.01    # ... or smaller than 1% of their parent

def load(fn):
    sizes = {}
    for line in open(fn, errors="replace"):
        k, _, p = line.rstrip("\n").partition("\t")
        if k.isdigit():
            sizes[p.rstrip("/")] = int(k) / 1e9          # KB -> TB
    root = min(sizes, key=len)
    kids = {}
    for p in sizes:
        if p != root:
            kids.setdefault(os.path.dirname(p), []).append(p)
    def build(p):
        v = sizes[p]
        node = {"n": os.path.basename(p), "v": round(v, 4)}
        c = [build(q) for q in kids.get(p, []) if sizes[q] >= max(MIN_FRAC * v, MIN_TB)]
        if c:
            node["c"] = sorted(c, key=lambda x: -x["v"])
        return node
    return build(root)

if len(sys.argv) < 2:
    sys.exit("usage: make_treemap.py du_p1290.txt [du_p1291.txt ...]")
proj = {}
for fn in sys.argv[1:]:
    t = load(fn)
    proj[t["n"]] = t

here = os.path.dirname(os.path.abspath(__file__))
html = open(os.path.join(here, "template.html")).read()
open("disk_treemap.html", "w").write(html.replace("__DATA__", json.dumps(proj)))
print("wrote disk_treemap.html for", ", ".join(proj))
