# -*- coding: utf-8 -*-
"""Build ONE cylindrical R=200 r42r5 array (n=8, checkered code) in CST,
mesh it, save the project and LEAVE IT OPEN for inspection (no solve)."""
import os
import sys
import time

HERE = r"D:\DSHNESS\GNN\r42r5_bundle"
sys.path.insert(0, HERE)
sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")

import cst.interface
import r42r5_curved_rev as C


def main():
    code = "010101101010010101101010010101101010"   # 6x6 checkered macro
    work = r"D:\DSHNESS\GNN\r42r5_bundle\view"
    os.makedirs(work, exist_ok=True)
    vol_out = os.path.join(work, "selfcheck_cyl_rev_n12.txt")
    vba = C.build_vba(n_side=12, radius=200.0, period=14.0, sub_h=1.5, er=2.65,
                      tan_d=0.0013, r0=5.0, r1=4.2, code=code, block=2,
                      solver="tlm", run_solver=False, run_export=False,
                      run_selfcheck=True,
                      ff_out=os.path.join(work, "ff_cyl_rev_n12.txt"), vol_out=vol_out)
    print("VBA size: %.1f KB" % (len(vba) / 1024.0))

    de = cst.interface.DesignEnvironment.connect_to_any_or_new()
    de.set_quiet_mode(True)
    prj = de.new_mws()
    time.sleep(1.0)
    m = prj.model3d
    t0 = time.time()
    m._execute_vba_code(vba)
    print("built in %.0f s" % (time.time() - t0))

    objs = [i.split("\\")[-1] for i in m.get_tree_items()
            if i.startswith("Components\\Array\\")]
    print("solids: %d (substrate + ground + %d patches)"
          % (len(objs), sum(1 for o in objs if o.startswith("patch_"))))

    t0 = time.time()
    m.add_to_history("mesh", "Mesh.Update", timeout=1800)
    print("mesh %.0f s | cells %d | Nx %d Ny %d Nz %d"
          % (time.time() - t0, m.Mesh.GetNumberOfMeshCells(),
             m.Mesh.GetNx(), m.Mesh.GetNy(), m.Mesh.GetNz()))

    if os.path.isfile(vol_out):
        print("--- selfcheck ---")
        print(open(vol_out, encoding="utf-8").read().strip())

    out = r"D:\META_r42r5_cyl_rev_R200_n12.cst"
    prj.save(out, include_results=False, allow_overwrite=True)
    print("saved and left OPEN:", out)


if __name__ == "__main__":
    main()
