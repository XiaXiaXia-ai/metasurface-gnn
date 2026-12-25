# -*- coding: utf-8 -*-
"""Solve the NACA-6420 conformal n=16 model and export the 6-col far field."""
import os
import sys
import time

HERE = r"D:\DSHNESS\GNN\cst\r42r5_bundle"
sys.path.insert(0, HERE)
sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")

import cst.interface
import numpy as np
import run_bas_case as RB

FREQ = 10.0
C0 = 299.792458
FF = os.path.join(HERE, "work_airfoil", "ff_airfoil_n16_run.txt")


def main():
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

    t0 = time.time()
    m.run_solver()
    print("solved in %.0f s" % (time.time() - t0), flush=True)

    # export block from the generated macro
    bas = os.path.join(HERE, "work_airfoil", "airfoil_n16.bas")
    geom, solver, export, selfcheck = RB.split_bas(bas)
    export = RB.redirect(export, "FF_OUT", FF)
    m._execute_vba_code(RB.as_sub(export))
    print("exported:", FF, flush=True)

    d = np.loadtxt(FF)
    sig = 10.0 * np.log10(10.0 ** (d[:, 2] / 10.0) + 10.0 ** (d[:, 4] / 10.0))
    th = d[:, 0]
    far = (th >= 10.0) & (th <= 90.0)
    lam = C0 / FREQ
    a = 224.0 * 1e-3
    plate = 10.0 * np.log10(4.0 * np.pi * a ** 4 / (lam * 1e-3) ** 2)
    print("rows:", d.shape)
    print("specular  %8.3f dBsm" % sig[0])
    print("max       %8.3f dBsm" % sig.max())
    print("mean_far  %8.3f dBsm" % (10.0 * np.log10(np.mean(10.0 ** (sig[far] / 10.0)))))
    print("arg_Eth(theta=0) %+8.2f deg" % d[0, 3])
    print("plate(224mm) %8.2f dBsm" % plate)
    print("reduction %8.3f dB" % (sig[0] - plate))


if __name__ == "__main__":
    main()
