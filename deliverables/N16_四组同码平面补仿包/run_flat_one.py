# -*- coding: utf-8 -*-
"""Run one paired planar control case from the N16 supplementary package.

    python run_flat_one.py 0005

Steps (README of the package):
  1. fresh blank CST Microwave Studio project
  2. execute build_flat.bas (geometry only: substrate/ground/256 patches,
     monitors, mesh settings, HF TLM switch)  -> geometry via history
  3. check the model (256 patches, substrate+ground, 224x224 mm, TLM)
  4. mesh + solve
  5. export the 10 GHz 6-column far field to <case>/flat_10GHz.txt
     (same list evaluation as export_10GHz.bas, with pathOut hard-wired
      because there is no interactive InputBox here)
"""
import json
import os
import sys
import time
from datetime import datetime

sys.path.insert(0, r"C:\Program Files\CST Studio Suite 2026\AMD64\python_cst_libraries")
import cst.interface as ci

ROOT = os.path.dirname(os.path.abspath(__file__))
PAIR = os.path.join(ROOT, "paired_CST")
WORK = os.path.join(ROOT, "_work")
os.makedirs(WORK, exist_ok=True)


def split_flat(text):
    lines = text.splitlines()
    i0 = next(i for i, l in enumerate(lines) if l.strip().lower().startswith("sub main"))
    i1 = max(i for i, l in enumerate(lines) if l.strip().lower() == "end sub")
    body = lines[i0 + 1:i1]
    ic = next(i for i, l in enumerate(body) if l.strip().startswith("ChangeSolverType"))
    return "\n".join(body[:ic]), "\n".join(body[ic:])


def export_vba(path):
    txt = open(os.path.join(PAIR, "export_10GHz.bas"), encoding="utf-8").read()
    out = []
    for line in txt.splitlines():
        if "InputBox" in line and "pathOut" in line:
            line = '    pathOut = "%s"' % path.replace("\\", "/")
        out.append(line)
    return "\n".join(out) + "\n"


def main():
    case = sys.argv[1]
    folder = os.path.join(PAIR, case)
    bas = os.path.join(folder, "build_flat.bas")
    ff = os.path.join(folder, "flat_10GHz.txt")
    rec = {"case": case, "started": datetime.now().isoformat(timespec="seconds"),
           "steps": {}}
    if os.path.exists(ff):
        print("case %s: flat_10GHz.txt already exists - skip" % case)
        return 0
    text = open(bas, encoding="ascii").read()
    geom, solver = split_flat(text)
    code = "".join(open(os.path.join(folder, "code.txt"), encoding="utf-8-sig").read().split())
    rec["code_match"] = code in text
    print("case %s: geom %d chars, solver %d chars, code in macro: %s"
          % (case, len(geom), len(solver), rec["code_match"]), flush=True)

    de = ci.DesignEnvironment.new()
    try:
        de.set_quiet_mode(True)
    except Exception:
        pass
    rec["cst_pid"] = de.pid()
    ok = False
    try:
        prj = de.new_mws()
        m = prj.model3d

        t = time.time()
        m.add_to_history("N16 paired flat control (build_flat.bas)", geom, timeout=3600)
        rec["steps"]["build_s"] = round(time.time() - t, 1)
        print("  built in %.0f s" % rec["steps"]["build_s"], flush=True)

        tree = list(m.get_tree_items())
        arr = [x for x in tree if x.startswith("Components\\Array\\")]
        npat = sum(1 for x in arr if x.split("\\")[-1].startswith("patch_"))
        rec["solids"] = len(arr)
        rec["patches"] = npat
        rec["has_substrate"] = any(x.endswith("substrate") for x in arr)
        rec["has_ground"] = any(x.endswith("ground") for x in arr)
        rec["monitors"] = [x.split("\\")[-1] for x in tree if "farfield (f=" in x]
        try:
            bb = m.Solid.GetLooseBoundingBoxOfShape("Array:substrate")
            rec["substrate_bbox"] = [round(float(v), 2) for v in bb]
        except Exception as exc:
            rec["substrate_bbox_err"] = str(exc)[:120]
        print("  solids %d (patches %d), substrate %s, ground %s, monitors %d"
              % (len(arr), npat, rec["has_substrate"], rec["has_ground"],
                 len(rec["monitors"])), flush=True)
        if npat != 256 or not rec["has_substrate"] or not rec["has_ground"]:
            raise RuntimeError("geometry check failed")

        t = time.time()
        try:
            m.add_to_history("switch to HF TLM", solver, timeout=600)
        except Exception as exc:
            print("  solver block via history failed (%s) -> _execute_vba_code" % str(exc)[:80])
            m._execute_vba_code("Sub Main()\n" + solver + "\nEnd Sub\n")
        rec["steps"]["solver_switch_s"] = round(time.time() - t, 1)

        t = time.time()
        m.add_to_history("mesh", "Mesh.Update", timeout=1800)
        rec["steps"]["mesh_s"] = round(time.time() - t, 1)
        rec["cells"] = int(m.Mesh.GetNumberOfMeshCells())
        rec["nx"] = int(m.Mesh.GetNx())
        rec["ny"] = int(m.Mesh.GetNy())
        rec["nz"] = int(m.Mesh.GetNz())
        print("  mesh %.0f s: %d cells (%dx%dx%d)"
              % (rec["steps"]["mesh_s"], rec["cells"], rec["nx"], rec["ny"], rec["nz"]), flush=True)

        t = time.time()
        m.run_solver()
        rec["steps"]["solve_s"] = round(time.time() - t, 1)
        print("  solved in %.0f s" % rec["steps"]["solve_s"], flush=True)

        t = time.time()
        m._execute_vba_code(export_vba(ff))
        rec["steps"]["export_s"] = round(time.time() - t, 1)
        print("  exported %s (%d bytes) in %.0f s"
              % (ff, os.path.getsize(ff) if os.path.exists(ff) else -1, rec["steps"]["export_s"]),
              flush=True)
        if not os.path.exists(ff):
            raise RuntimeError("flat_10GHz.txt not written")

        prj.save(os.path.join(WORK, "flat_%s.cst" % case),
                 include_results=True, allow_overwrite=True)
        rec["cst"] = os.path.join(WORK, "flat_%s.cst" % case)
        rec["status"] = "ok"
        ok = True
        try:
            prj.close()
        except Exception:
            pass
    except Exception as exc:
        rec["status"] = "failed"
        rec["error"] = "%s: %s" % (type(exc).__name__, exc)
        print("  FAILED:", rec["error"], flush=True)
    try:
        de.close()
    except Exception:
        pass
    rec["finished"] = datetime.now().isoformat(timespec="seconds")
    with open(os.path.join(WORK, "run_flat_%s.json" % case), "w", encoding="utf-8") as fh:
        json.dump(rec, fh, ensure_ascii=False, indent=2)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
