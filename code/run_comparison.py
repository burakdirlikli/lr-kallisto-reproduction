"""Run the authors' Figure 1 comparison (panels d-g) on locally produced kb count outputs.

The function comparison() is taken unchanged from lines 1-92 of
Figures/Figure1/comparison.py (pachterlab/LSRRSRLFKOTWMWMP_2024, commit 97bd0aa).
Only the input paths of the calls were adapted.

Usage: python run_comparison.py f g d e
Figures are written to the current working directory.
"""
import sys
from pathlib import Path

AUTHORS_SCRIPT = Path("/loctmp/dib56838/lrk/authors/LSRRSRLFKOTWMWMP_2024/Figures/Figure1/comparison.py")
RUNS = Path.home() / "lrk-results" / "runs"

# Only the imports and the definition of comparison() (lines 1-92) are executed;
# the module-level calls at the end of the authors' script are not executed.
source = AUTHORS_SCRIPT.read_text().splitlines()
exec("\n".join(source[:92]))

# Panel -> (subpool, genome directory suffix, reference label), as in lines 315-318
PANELS = {
    "f": ("13H", "mm39", "C57BL/6J"),
    "d": ("13G", "mm39", "C57BL/6J"),
    "g": ("13H", "casteij", "CAST/EiJ"),
    "e": ("13G", "casteij", "CAST/EiJ"),
}

for panel in sys.argv[1:]:
    subpool, genome, ref = PANELS[panel]
    long = RUNS / f"b01_nanopore_{subpool}_bulk_k63_{genome}" / "quant_unfiltered"
    short = RUNS / f"b01_next1_{subpool}_bulk_k31_{genome}" / "quant_unfiltered"
    print(f"=== Panel {panel} ===")
    comparison(str(long), str(short), ref)
    