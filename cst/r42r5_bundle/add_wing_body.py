# -*- coding: utf-8 -*-
"""Add the solid NACA-6420 wing body to the open airfoil-array project."""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")

import cst.interface
import r42r5_airfoil as AF


def main():
    vba = AF.wing_body_vba()
    print("wing body VBA: %d bytes" % len(vba), flush=True)

    de = cst.interface.DesignEnvironment.connect_to_any_or_new()
    de.set_quiet_mode(True)
    prj = None
    for p in de.get_open_projects():
        if "airfoil" in p.filename().lower():
            prj = p
            break
    if prj is None:
        prj = de.open_project(r"D:\META_r42r5_airfoil_NACA6420_n16.cst")
        time.sleep(2)
    m = prj.model3d
    print("project:", prj.filename(), flush=True)

    names = [i for i in m.get_tree_items() if i.startswith("Components\\Array\\")]
    print("solids before:", len(names), "| wing_body present:",
          any("wing_body" in n for n in names), flush=True)

    t0 = time.time()
    m.add_to_history("wing body (NACA 6420 solid)", vba, timeout=3600)
    print("wing body added in %.0f s" % (time.time() - t0), flush=True)

    names = [i for i in m.get_tree_items() if i.startswith("Components\\Array\\")]
    print("solids after:", len(names), "| wing_body present:",
          any("wing_body" in n for n in names), flush=True)

    # volume via VBA to a file (same style as the selfcheck)
    vol = os.path.join(HERE, "work_airfoil", "wingbody_volume.txt")
    try:
        m._execute_vba_code('Sub Main()\n    Dim v As Double\n    Open "%s" For Output As #1\n'
                            '    v = Solid.GetVolume("Array:wing_body")\n'
                            '    Print #1, "wing_body " & v\n    Close #1\nEnd Sub' % vol)
        print(open(vol).read().strip(), flush=True)
    except Exception as e:
        print("volume read err:", str(e)[:120], flush=True)

    try:
        bb = m.Solid.GetLooseBoundingBoxOfShape("Array:wing_body")
        print("wing_body bbox:", [round(float(v), 1) for v in bb], flush=True)
    except Exception as e:
        print("bbox err:", str(e)[:100], flush=True)

    t0 = time.time()
    m.add_to_history("mesh", "Mesh.Update", timeout=1800)
    print("mesh %.0f s | cells %d | Nx %d Ny %d Nz %d"
          % (time.time() - t0, m.Mesh.GetNumberOfMeshCells(),
             m.Mesh.GetNx(), m.Mesh.GetNy(), m.Mesh.GetNz()), flush=True)

    prj.save(include_results=False, allow_overwrite=True)
    print("saved:", prj.filename(), flush=True)


if __name__ == "__main__":
    main()
