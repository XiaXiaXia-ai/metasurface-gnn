# -*- coding: utf-8 -*-
"""Batch dataset: r42r5 coding array conformal to the NACA 2420 upper surface.

16x16 cells (block=2 -> 8x8 macro, 64-bit random code), LE-aligned array
(s = 0..224 mm on the 300 mm-chord airfoil), TLM, farfield monitors and
6-column complex exports at 9.0, 9.6, 9.8, 10.0, 10.2, 10.4, 11.0 GHz.

Output layout (same style as the curved-array batch):
    <out>/meta.json
    <out>/codes/code_XXXX.txt
    <out>/results/res_XXXX.json          metrics for all 7 frequencies
    <out>/results/ff/ff_XXXX.txt         10 GHz, 8280 x 6
    <out>/results/ff/ff_XXXX_9GHz.txt     other frequencies (suffix _<f>GHz.txt)
    <out>/work/...                       per-case macro, run json, selfcheck
    <out>/logs/progress.jsonl

Usage:
    python airfoil_batch.py --count 1000 --out D:\\dataset_r42r5_airfoil_n16
    python airfoil_batch.py --count 1 --out <testdir>     # 1-case smoke test
"""
from __future__ import annotations

import argparse
import glob
import hashlib
import json
import os
import shutil
import subprocess
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)

import r42r5_airfoil2420 as B                              # noqa: E402

UNIT_ID = "r42r5_airfoil2420_le"
FREQS = tuple(B.FF_FREQS)
FF_STEP = float(B.FF_STEP)
C0 = 299.792458
TOLSHAPE = (8280, 6)


def make_code(n_side, block, index, seed):
    nbit = n_side // block
    rng = np.random.default_rng([seed, index])
    bits = rng.integers(0, 2, size=(nbit, nbit))
    return "".join(str(int(v)) for v in bits.ravel())


def fingerprint(params):
    blob = json.dumps(params, sort_keys=True, ensure_ascii=True)
    return hashlib.sha256(blob.encode("utf-8")).hexdigest()[:16]


def plate_dbsm(n_side, period, freq_ghz):
    lam = C0 / freq_ghz
    a = (n_side * period) * 1e-3
    return float(10.0 * np.log10(4.0 * np.pi * a ** 4 / (lam * 1e-3) ** 2))


def ff_name(ff_prefix, f):
    """ff_prefix is the 10 GHz path (results/ff/ff_XXXX.txt)."""
    if f == 10.0:
        return ff_prefix
    return ff_prefix[:-4] + "_%gGHz.txt" % f


def analyse(path):
    d = np.loadtxt(path)
    if d.ndim != 2 or d.shape != TOLSHAPE:
        raise ValueError("expected %s, got %r" % (TOLSHAPE, d.shape))
    if not np.isfinite(d).all():
        raise ValueError("non-finite values in %s" % path)
    sig = 10.0 * np.log10(10.0 ** (d[:, 2] / 10.0) + 10.0 ** (d[:, 4] / 10.0))
    th = d[:, 0]
    far = (th >= 10.0) & (th <= 90.0)
    return {
        "specular_dbsm": float(sig[0]),
        "max_dbsm": float(sig.max()),
        "mean_far_dbsm": float(10.0 * np.log10(np.mean(10.0 ** (sig[far] / 10.0)))),
        "arg_Eth_deg": float(d[0, 3]),
    }


def run_case_subprocess(bas_path, tag, workdir, ff_path, vol_path):
    runner = os.path.join(HERE, "run_bas_case.py")
    cmd = [sys.executable, runner, "--bas", bas_path, "--tag", tag,
           "--outdir", workdir, "--ff", ff_path, "--vol", vol_path]
    p = subprocess.run(cmd, capture_output=True, text=True)
    rec_path = os.path.join(workdir, "run_%s.json" % tag)
    rec = {}
    if os.path.exists(rec_path):
        try:
            rec = json.load(open(rec_path, encoding="utf-8"))
        except Exception:
            rec = {}
    rec["returncode"] = p.returncode
    if p.returncode != 0 or rec.get("status") != "ok":
        rec["status"] = "failed"
        rec["stderr_tail"] = (p.stderr or "")[-1200:]
    return rec


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=16)
    ap.add_argument("--count", type=int, default=1000)
    ap.add_argument("--start", type=int, default=0)
    ap.add_argument("--seed", type=int, default=20261216)
    ap.add_argument("--out", required=True)
    ap.add_argument("--block", type=int, default=2)
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    n_side = args.n
    out = os.path.abspath(args.out)
    for sub in ("codes", "results", "results/ff", "work", "logs"):
        os.makedirs(os.path.join(out, sub), exist_ok=True)

    params = dict(unit_id=UNIT_ID, n_side=n_side, block=args.block,
                  chord_mm=B.CHORD, naca="NACA 2420 (4-digit)",
                  camber=0.02, camber_pos=0.40, thickness=0.20,
                  period_mm=B.P, r0=B.R0, r1=B.R1, sub_h=B.SUB_H,
                  er=B.ER, tand=B.TAN_D, solver="tlm",
                  array_arc_mm=[0.0, n_side * B.P],
                  freqs=list(FREQS), ff_step_deg=FF_STEP,
                  layout="LE-aligned, upper surface, no wing body")
    fp = fingerprint(params)
    meta_path = os.path.join(out, "meta.json")
    if os.path.exists(meta_path):
        old = json.load(open(meta_path, encoding="utf-8"))
        if old.get("fingerprint") != fp:
            raise SystemExit("meta.json fingerprint mismatch: %s != %s"
                             % (old.get("fingerprint"), fp))
    else:
        json.dump(dict(params, fingerprint=fp,
                       created=time.strftime("%Y-%m-%d %H:%M:%S")),
                  open(meta_path, "w", encoding="utf-8"), indent=2)

    prog = open(os.path.join(out, "logs", "progress.jsonl"), "a", encoding="utf-8")

    def log(**kw):
        kw["t"] = time.strftime("%Y-%m-%d %H:%M:%S")
        prog.write(json.dumps(kw, ensure_ascii=True) + "\n")
        prog.flush()

    print("airfoil batch: n=%d block=%d chord=%.1f mm freqs=%s out=%s"
          % (n_side, args.block, B.CHORD, ",".join("%g" % f for f in FREQS), out), flush=True)

    for i in range(args.start, args.start + args.count):
        res_path = os.path.join(out, "results", "res_%04d.json" % i)
        ff10 = os.path.join(out, "results", "ff", "ff_%04d.txt" % i)
        if os.path.exists(res_path):
            ok = all(os.path.exists(ff_name(ff10, f)) for f in FREQS)
            if ok:
                print("case %04d  skip (done)" % i, flush=True)
                continue
        code = make_code(n_side, args.block, i, args.seed)
        open(os.path.join(out, "codes", "code_%04d.txt" % i), "w").write(code + "\n")
        tag = "c%04d" % i
        bas = os.path.join(out, "work", "case_%04d.bas" % i)
        vba = B.build_vba(n_side=n_side, code=code, block=args.block,
                          solver="tlm", run_solver=True, run_export=True,
                          run_selfcheck=True, ff_out=ff10.replace("\\", "/"),
                          vol_out=os.path.join(out, "work", "selfcheck_%04d.txt" % i).replace("\\", "/"))
        open(bas, "w", encoding="ascii", newline="\r\n").write(vba)
        if args.dry_run:
            print("case %04d  wrote %s" % (i, bas), flush=True)
            continue
        t0 = time.time()
        try:
            rr = run_case_subprocess(bas, tag, os.path.join(out, "work"), ff10,
                                     os.path.join(out, "work", "selfcheck_%04d.txt" % i))
            if rr.get("status") != "ok":
                raise RuntimeError(rr.get("error") or rr.get("stderr_tail") or "runner failed")
            for f in FREQS:      # VBA writes ff_XXXX.txt_<f>GHz.txt -> move to ff_XXXX_<f>GHz.txt
                if f == 10.0:
                    continue
                alt = ff10 + "_%gGHz.txt" % f
                tgt = ff_name(ff10, f)
                if os.path.exists(alt) and not os.path.exists(tgt):
                    os.replace(alt, tgt)
            by = {}
            for f in FREQS:
                by["%g" % f] = analyse(ff_name(ff10, f))
            wall = time.time() - t0
        except Exception as exc:
            print("case %04d  FAILED: %r" % (i, exc), flush=True)
            log(index=i, error=repr(exc))
            continue

        main10 = by["10"]
        rec = dict(index=i, n=n_side, block=args.block, chord_mm=B.CHORD,
                   code=code, unit_id=UNIT_ID, fingerprint=fp,
                   specular_dbsm=round(main10["specular_dbsm"], 3),
                   max_dbsm=round(main10["max_dbsm"], 3),
                   mean_far_dbsm=round(main10["mean_far_dbsm"], 3),
                   arg_Eth_deg=round(main10["arg_Eth_deg"], 2),
                   plate_dbsm=round(plate_dbsm(n_side, B.P, 10.0), 3),
                   wall_s=round(wall, 1), solver="tlm",
                   cells=rr.get("cells_from_file") or rr.get("cells"),
                   tlm_lines=(rr.get("model_log") or {}).get("tlm_solver_lines"),
                   solve_s=rr.get("steps", {}).get("solve_s"),
                   by_freq={k: {kk: round(vv, 4) for kk, vv in v.items()} for k, v in by.items()},
                   done=time.strftime("%Y-%m-%d %H:%M:%S"))
        rec["reduction_db"] = round(rec["specular_dbsm"] - rec["plate_dbsm"], 3)
        json.dump(rec, open(res_path, "w", encoding="utf-8"), indent=2)
        print("case %04d  spec10 %8.3f  red10 %7.3f  %5.0f s" %
              (i, rec["specular_dbsm"], rec["reduction_db"], wall), flush=True)
        log(**rec)
        # free disk space: res json + 7 ff files are saved; the per-case CST
        # Result directory (~200 MB) is no longer needed (2026-12-23 disk full)
        cdir = os.path.join(out, "work", "c%04d" % i)
        if os.path.isdir(cdir):
            shutil.rmtree(cdir, ignore_errors=True)

    prog.close()
    print("records: %d" % len(glob.glob(os.path.join(out, "results", "res_*.json"))), flush=True)


if __name__ == "__main__":
    main()
