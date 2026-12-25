# -*- coding: utf-8 -*-
"""Build a fresh N16 (16x16) NACA-6420 conformal array WITH the solid wing
body, in its own NEW CST Design Environment (the running N20 batch is not
touched).  Saved and left open for screenshots.

    python build_n16_wing_demo.py
"""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")

import cst.interface
import r42r5_airfoil as AF
import run_bas_case as RB

OUT = r"D:\META_r42r5_airfoil_NACA6420_n16_wingbody.cst"


def main():
    vba = AF.build_vba(n_side=16)
    work = os.path.join(HERE, "work_airfoil")
    os.makedirs(work, exist_ok=True)
    bas = os.path.join(work, "airfoil_n16_wingdemo.bas")
    with open(bas, "w", encoding="ascii") as fh:
        fh.write(vba)
    geom, solver, export, selfcheck = RB.split_bas(bas)
    print("macro %.1f KB (geom %d lines)" % (len(vba) / 1024.0, len(geom)), flush=True)

    de = cst.interface.DesignEnvironment.new()
    de.set_quiet_mode(True)
    print("new CST DE pid", de.pid(), flush=True)
    prj = de.new_mws()
    m = prj.model3d

    t = time.time()
    m.add_to_history("r42r5 NACA6420 conformal array (generated VBA)",
                     "\n".join(geom), timeout=3600)
    print("geometry built %.0f s" % (time.time() - t), flush=True)

    try:
        m.add_to_history("switch to HF TLM", "\n".join(solver), timeout=600)
    except Exception as exc:
        print("solver via history failed:", str(exc)[:80], flush=True)
        m._execute_vba_code(RB.as_sub(solver))

    t = time.time()
    m.add_to_history("wing body (NACA 6420 solid)", AF.wing_body_vba(), timeout=3600)
    print("wing body added %.0f s" % (time.time() - t), flush=True)

    tree = list(m.get_tree_items())
    arr = [x for x in tree if x.startswith("Components\\Array\\")]
    npat = sum(1 for x in arr if x.split("\\")[-1].startswith("patch_"))
    print("solids %d | patches %d | wing_body %s"
          % (len(arr), npat, any(x.endswith("wing_body") for x in arr)), flush=True)

    t = time.time()
    m.add_to_history("mesh", "Mesh.Update", timeout=1800)
    print("mesh %.0f s | cells %d | %dx%dx%d"
          % (time.time() - t, m.Mesh.GetNumberOfMeshCells(),
             m.Mesh.GetNx(), m.Mesh.GetNy(), m.Mesh.GetNz()), flush=True)

    m._execute_vba_code("Sub Main()\n    Plot.ZoomToStructure\nEnd Sub")
    prj.save(OUT, include_results=False, allow_overwrite=True)
    print("saved and left OPEN:", OUT, "| pid", de.pid(), flush=True)


if __name__ == "__main__":
    main()
