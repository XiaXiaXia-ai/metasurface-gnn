# -*- coding: utf-8 -*-
"""Solve the reversed n=12 cylindrical model and export the 6-col far field."""
import os
import sys
import time

sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")
import cst.interface
import numpy as np

FF_PATH = r"D:\DSHNESS\GNN\r42r5_bundle\view\ff_cyl_rev_n12_run.txt"
FREQ = 10.0
STEP = 2.0
C0 = 299.792458


def main():
    de = cst.interface.DesignEnvironment.connect_to_any_or_new()
    de.set_quiet_mode(True)
    prj = None
    for p in de.get_open_projects():
        if "cyl_rev" in p.filename().lower():
            prj = p
            break
    if prj is None:
        prj = de.open_project(r"D:\META_r42r5_cyl_rev_R200_n12.cst")
        time.sleep(2)
    m = prj.model3d
    print("project:", prj.filename(), flush=True)
    print("solver:", m.get_active_solver_name(), flush=True)

    t0 = time.time()
    m.run_solver()
    print("solved in %.0f s" % (time.time() - t0), flush=True)

    nt = int(round(90.0 / STEP))
    nphi = int(round(360.0 / STEP))
    vba = r'''Sub Main()
    Dim it, ip, i
    Dim a1, a2, a3, a4
    SelectTreeItem ("Farfields\farfield (f=%g) [pw]")
    FarfieldPlot.Reset
    For it = 0 To %d
        For ip = 0 To %d
            FarfieldPlot.AddListEvaluationPoint it*%g, ip*%g, 0, "spherical", "frequency", %.0f
        Next ip
    Next it
    FarfieldPlot.CalculateList ""
    a1 = FarfieldPlot.GetList("Spherical linear theta abs")
    a2 = FarfieldPlot.GetList("Spherical linear theta phase")
    a3 = FarfieldPlot.GetList("Spherical linear phi abs")
    a4 = FarfieldPlot.GetList("Spherical linear phi phase")
    Open "%s" For Output As #1
    For it = 0 To %d
        For ip = 0 To %d
            i = it * %d + ip
            Print #1, (it*%g) & " " & (ip*%g) & " " & a1(i) & " " & a2(i) & " " & a3(i) & " " & a4(i)
        Next ip
    Next it
    Close #1
End Sub''' % (FREQ, nt, nphi - 1, STEP, STEP, FREQ * 1e9, FF_PATH,
             nt, nphi - 1, nphi, STEP, STEP)
    m._execute_vba_code(vba)
    print("exported:", FF_PATH, flush=True)

    d = np.loadtxt(FF_PATH)
    sig = 10.0 * np.log10(10.0 ** (d[:, 2] / 10.0) + 10.0 ** (d[:, 4] / 10.0))
    th = d[:, 0]
    far = (th >= 10.0) & (th <= 90.0)
    lam = C0 / FREQ
    a = 168.0 * 1e-3  # 12 x 14 mm
    plate = 10.0 * np.log10(4.0 * np.pi * a ** 4 / (lam * 1e-3) ** 2)
    print("specular  %8.3f dBsm" % sig[0])
    print("max       %8.3f dBsm" % sig.max())
    print("mean_far  %8.3f dBsm" % (10.0 * np.log10(np.mean(10.0 ** (sig[far] / 10.0)))))
    print("arg_Eth(theta=0) %+8.2f deg" % d[0, 3])
    print("plate(168mm)     %8.2f dBsm" % plate)
    print("reduction %8.3f dB" % (sig[0] - plate))


if __name__ == "__main__":
    main()
