# -*- coding: utf-8 -*-
"""Run all 16 possible 2x2 macro codes (block=10) on the planar 20x20 r42r5
array (TLM, same unit cell and settings as the block=2 datasets)."""
import json
import os
import sys
import time

import numpy as np

sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")
import cst.interface

import r42r5_dataset as R

N = 20
BLOCK = 10
ROOT = r"D:\dataset_r42r5_20_b10"
RESULTS = os.path.join(ROOT, "results")
FFD = os.path.join(RESULTS, "ff")


def log(msg):
    line = "[%s] %s" % (time.strftime("%H:%M:%S"), msg)
    print(line, flush=True)


def main():
    R.N = N
    R.BLOCK = BLOCK
    R.NB = N // BLOCK
    R.L = N * R.P
    R.half = R.L / 2.0
    os.makedirs(RESULTS, exist_ok=True)
    os.makedirs(FFD, exist_ok=True)

    lam = R.C0 / R.FMON
    plate = 10 * np.log10(4 * np.pi * (R.L * 1e-3) ** 4 / (lam * 1e-3) ** 2)
    log("planar 20x20, block=%d -> %dx%d macro (4 bits), 16 codes | plate %.2f dBsm"
        % (BLOCK, R.NB, R.NB, plate))

    de = cst.interface.DesignEnvironment.connect_to_any_or_new()
    de.set_quiet_mode(True)

    for k in range(16):
        res_path = os.path.join(RESULTS, "res_%02d.json" % k)
        if os.path.isfile(res_path):
            log("code %02d skip (done)" % k)
            continue
        # k -> 2x2 macro bits (row-major)
        bits = [[(k >> (3 - (m * 2 + n))) & 1 for n in range(2)] for m in range(2)]
        code = [[bits[m // BLOCK][n // BLOCK] for n in range(N)] for m in range(N)]
        label = "".join(str(b) for row in bits for b in row)
        ff_path = os.path.join(FFD, "ff_%02d.txt" % k)
        ff_tmp = ff_path + ".tmp"
        prj = None
        t0 = time.time()
        try:
            prj = de.new_mws()
            time.sleep(0.5)
            R.build_case(prj, code)
            prj.model3d.add_to_history("mesh", "Mesh.Update", timeout=1800)
            cells = prj.model3d.Mesh.GetNumberOfMeshCells()
            t_solve = time.time()
            prj.model3d.run_solver()
            solve_s = time.time() - t_solve
            prj.model3d._execute_vba_code(R.ff_vba(ff_tmp))
            spec, mean_far, mx = R.analyse_ff(ff_tmp)
            os.replace(ff_tmp, ff_path)
            rec = dict(code=label, k=k, n=N, block=BLOCK, r0=R.R0, r1=R.R1,
                       cells=cells, specular_dbsm=round(spec, 3),
                       reduction_db=round(spec - plate, 3),
                       mean_far_dbsm=round(mean_far, 3), max_dbsm=round(mx, 3),
                       solve_s=round(solve_s, 1), wall_s=round(time.time() - t0, 1),
                       done=time.strftime("%Y-%m-%d %H:%M:%S"))
            R.atomic_write(res_path, json.dumps(rec) + "\n")
            log("code %s  spec %8.3f  red %7.3f  %4.0f s"
                % (label, spec, spec - plate, time.time() - t0))
            prj.close()
            prj = None
        except Exception as exc:
            log("code %s FAILED after %.0fs: %s"
                % (label, time.time() - t0, str(exc).replace("\n", " ")[:160]))
            try:
                if prj is not None:
                    prj.close()
            except Exception:
                pass
    log("done")


if __name__ == "__main__":
    main()
