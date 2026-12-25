# -*- coding: utf-8 -*-
"""Build the NACA-6420 conformal r42r5 array model (build + mesh only),
save the CST project and leave it open for inspection."""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")

import cst.interface
import r42r5_airfoil as AF
import run_bas_case as RB


def main():
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 16
    if n == AF.N:
        vba = AF.build_vba(n_side=n)
    else:
        nb = n // AF.BLOCK
        rng = __import__("numpy").random.default_rng(7)
        code = "".join(str(int(v)) for v in rng.integers(0, 2, size=(nb, nb)).ravel())
        vba = AF.build_vba(n_side=n, code=code)
    work = os.path.join(HERE, "work_airfoil")
    os.makedirs(work, exist_ok=True)
    bas = os.path.join(work, "airfoil_n%d.bas" % n)
    with open(bas, "w", encoding="ascii") as fh:
        fh.write(vba)
    print("macro: %s  %.1f KB, %d lines" % (bas, len(vba) / 1024.0, vba.count("\n")), flush=True)

    geom, solver, export, selfcheck = RB.split_bas(bas)
    print("segments: geometry %d lines, solver %d, export %d, selfcheck %d"
          % (len(geom), len(solver), len(export), len(selfcheck)), flush=True)

    de = cst.interface.DesignEnvironment.connect_to_any_or_new()
    de.set_quiet_mode(True)
    for p in de.get_open_projects():
        try:
            p.close()
        except Exception:
            pass

    work_vol = os.path.join(work, "selfcheck_airfoil_n%d.txt" % n)
    prj = de.new_mws()
    time.sleep(0.5)
    m = prj.model3d

    t0 = time.time()
    m.add_to_history("r42r5 NACA6420 conformal array (generated VBA)", "\n".join(geom), timeout=3600)
    print("built in %.0f s" % (time.time() - t0), flush=True)

    try:
        m.add_to_history("switch to HF TLM", "\n".join(solver), timeout=600)
    except Exception as exc:
        print("solver block via history failed (%s) -> _execute_vba_code" % str(exc)[:100], flush=True)
        m._execute_vba_code(RB.as_sub(solver))

    m._execute_vba_code(RB.as_sub(RB.redirect(selfcheck, "VOL_OUT", work_vol)))

    tree = list(m.get_tree_items())
    sol = [x for x in tree if x.startswith("Components\\Array\\")]
    npatch = sum(1 for x in sol if x.split("\\")[-1].startswith("patch_"))
    print("solids: %d (patches %d)" % (len(sol), npatch), flush=True)
    print("solver type name:", m.get_active_solver_name(), flush=True)

    t0 = time.time()
    m.add_to_history("mesh", "Mesh.Update", timeout=1800)
    print("mesh %.0f s | cells %d | Nx %d Ny %d Nz %d"
          % (time.time() - t0, m.Mesh.GetNumberOfMeshCells(),
             m.Mesh.GetNx(), m.Mesh.GetNy(), m.Mesh.GetNz()), flush=True)

    if os.path.isfile(work_vol):
        txt = open(work_vol, encoding="utf-8", errors="replace").read()
        lines = txt.strip().splitlines()
        print("--- selfcheck (first 4 + last 2) ---")
        for l in lines[:4] + lines[-2:]:
            print("  ", l)

    out = r"D:\META_r42r5_airfoil_NACA6420_n%d.cst" % n
    prj.save(out, include_results=False, allow_overwrite=True)
    print("saved and left OPEN:", out, flush=True)


if __name__ == "__main__":
    main()
