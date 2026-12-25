# -*- coding: utf-8 -*-
"""r42r5 1-bit coding array conformal to the UPPER surface of a NACA 6420 wing.

NACA 6420 (4-digit series): max camber 6 % at 40 % chord, thickness 20 %.
The two middle digits "64" give camber/position: m=0.06, p=0.40, t=0.20.

Conformal layout: 16 cells chordwise (arc-length pitch 14 mm -> 224 mm of arc)
x 16 cells spanwise (224 mm, straight along y).  Chord 300 mm; the array is
ALIGNED WITH THE LEADING EDGE: it starts at s=0 (LE) and covers s = 0..224 mm
(x/c = 0 .. ~0.68); the rest of the upper surface stays bare.
Unit cell, substrate, ground, TLM solver, plane wave, monitors, mesh and
export are identical to r42r5_curved.py.

Geometry (wave-side normal N):
    substrate : from S(s) to S(s) - sub_h*N
    ground    : zero-thickness PEC sheet at S(s) - sub_h*N
    patch     : 0.2 mm shell from S(s) - embed*N to S(s) + (patch_t-embed)*N,
                circular footprint radius r (5.0 / 4.2), cut by a cylinder
                along the local normal.
"""
from __future__ import annotations

import math
import os

import numpy as np

# --- helper functions (inlined from r42r5_curved.py; no external import) ---
def _fmt(x: float) -> str:
    return "%.6f" % float(x)


def expand_code(code, n_side: int = 16, block: int = 2):
    """Expand "uniform0" / "uniform1" / a binary string to n_side x n_side bits."""
    nbit = n_side // block
    if nbit * block != n_side:
        raise ValueError("n_side=%d must be divisible by block=%d" % (n_side, block))
    s = str(code).strip().lower()
    if s in ("uniform0", "uniform", "u0", "zeros", "all0"):
        macro = [[0] * nbit for _ in range(nbit)]
        label = "uniform0"
    elif s in ("uniform1", "u1", "ones", "all1"):
        macro = [[1] * nbit for _ in range(nbit)]
        label = "uniform1"
    else:
        s2 = "".join(ch for ch in s if ch in "01")
        if len(s2) != nbit * nbit:
            raise ValueError("code %r is not a %d-bit binary string (%dx%d macro)"
                             % (code, nbit * nbit, nbit, nbit))
        macro = [[int(s2[i * nbit + j]) for j in range(nbit)] for i in range(nbit)]
        label = s2
    bits = [[macro[m // block][nn // block] for nn in range(n_side)]
            for m in range(n_side)]
    return bits, macro, label

HERE = os.path.dirname(os.path.abspath(__file__))

N = 16
P = 14.0
BLOCK = 2
R0 = 5.0
R1 = 4.2
SUB_H = 1.5
ER = 2.65
TAN_D = 0.0013
BG = 15.0
PATCH_T = 0.2
EMBED = 0.02
FMIN, FMAX, FMON = 9.0, 11.0, 10.0
FF_STEP = 2.0
MESH_STEPS = 20
FF_FREQS = (9.0, 9.6, 9.8, 10.0, 10.2, 10.4, 11.0)   # monitors + exports (GHz)
NACA_M, NACA_P, NACA_T = 0.06, 0.40, 0.20

# 8x8 macro code (block=2 -> 16x16 cells); random, seed 20261216
_rng = np.random.default_rng(202612160)
CODE = "".join(str(int(v)) for v in _rng.integers(0, 2, size=(N // BLOCK, N // BLOCK)).ravel())


def upper_profile(chord=1.0, m=NACA_M, p=NACA_P, t=NACA_T, n=20001):
    """NACA 4-digit upper surface (exact formula incl. the yt*sin(theta) term)."""
    beta = np.linspace(0.0, np.pi, n)
    x = 0.5 * (1.0 - np.cos(beta))
    yt = 5.0 * t * (0.2969 * np.sqrt(x) - 0.1260 * x - 0.3516 * x ** 2
                    + 0.2843 * x ** 3 - 0.1015 * x ** 4)
    yc = np.where(x < p, m / p ** 2 * (2 * p * x - x ** 2),
                  m / (1 - p) ** 2 * ((1 - 2 * p) + 2 * p * x - x ** 2))
    dyc = np.where(x < p, 2 * m / p ** 2 * (p - x),
                   2 * m / (1 - p) ** 2 * (p - x))
    th = np.arctan(dyc)
    xu = x - yt * np.sin(th)
    yu = yc + yt * np.cos(th)
    return xu * chord, yu * chord


def _unit_upper_arc():
    xu, zu = upper_profile(1.0, n=20001)
    return float(np.sum(np.hypot(np.diff(xu), np.diff(zu))))


# Chord 300 mm (unchanged).  The 16-cell array (224 mm of arc) is NOT centred:
# its first row starts at the leading edge s=0 and ends at s=224 mm.
CHORD = 300.0


class AirfoilUpper:
    """Upper surface arc-length parameterisation (s in mm, increasing LE -> TE)."""

    def __init__(self, chord=CHORD, n=20001):
        self.chord = float(chord)
        self.x, self.z = upper_profile(self.chord, n=n)
        d = np.hypot(np.diff(self.x), np.diff(self.z))
        self.s = np.concatenate([[0.0], np.cumsum(d)])
        self.L = float(self.s[-1])
        tx = np.gradient(self.x, self.s)
        tz = np.gradient(self.z, self.s)
        h = np.hypot(tx, tz)
        self.tx, self.tz = tx / h, tz / h
        self.nx, self.nz = -self.tz, self.tx     # outward (wave-side) normal

    def at(self, s):
        s = np.clip(np.asarray(s, dtype=float), 0.0, self.L)
        return {
            "x": np.interp(s, self.s, self.x),
            "z": np.interp(s, self.s, self.z),
            "tx": np.interp(s, self.s, self.tx),
            "tz": np.interp(s, self.s, self.tz),
            "nx": np.interp(s, self.s, self.nx),
            "nz": np.interp(s, self.s, self.nz),
        }


def lower_profile(chord=CHORD, m=NACA_M, p=NACA_P, t=NACA_T, n=20001):
    """NACA 4-digit lower surface (x,z) from LE to TE, same parameterisation."""
    beta = np.linspace(0.0, np.pi, n)
    x = 0.5 * (1.0 - np.cos(beta))
    yt = 5.0 * t * (0.2969 * np.sqrt(x) - 0.1260 * x - 0.3516 * x ** 2
                    + 0.2843 * x ** 3 - 0.1015 * x ** 4)
    yc = np.where(x < p, m / p ** 2 * (2 * p * x - x ** 2),
                  m / (1 - p) ** 2 * ((1 - 2 * p) + 2 * p * x - x ** 2))
    dyc = np.where(x < p, 2 * m / p ** 2 * (p - x),
                   2 * m / (1 - p) ** 2 * (p - x))
    th = np.arctan(dyc)
    return ((x + yt * np.sin(th)) * chord, (yc - yt * np.cos(th)) * chord)


def wing_body_polygon(chord=CHORD, n_side=N, period=P, sub_h=SUB_H,
                      upp_n=70, aft_n=90, low_n=160, sub_seg=300):
    """Closed (x,z) polygon of the wing body.

    The array now spans the whole upper arc (s = 0 .. 224 mm), so the body is
    bounded above by the offset curve S - sub_h*N (the underside of the
    laminate) and below by the lower surface.  Near the trailing edge the
    1.5 mm offset would leave the airfoil (thickness < 1.5 mm there), so the
    ceiling stops where it meets the lower surface.
    """
    af = AirfoilUpper(chord)
    L = n_side * period
    half = L / 2.0
    s_c = half          # array starts at the leading edge s=0 (aligned with LE)
    sa = max(0.0, s_c - half)
    sb = min(af.L, s_c + half)

    xl, zl = lower_profile(chord)
    o = np.argsort(xl)
    xs, zs = xl[o], zl[o]

    sd = np.linspace(sa, sb, 4001)
    pd = af.at(sd)
    oxd = pd["x"] - sub_h * pd["nx"]
    ozd = pd["z"] - sub_h * pd["nz"]
    ok = ozd > np.interp(oxd, xs, zs)
    if ok.all():
        sb_eff = sb
    else:
        k = int(np.argmin(ok))
        sb_eff = float(sd[max(0, k - 1)])

    pts = []
    if sa > 1e-9:
        su1 = np.linspace(0.0, sa, upp_n)
        p1 = af.at(su1)
        pts += [(float(x), float(z)) for x, z in zip(p1["x"], p1["z"])]

    so = np.linspace(sa, sb_eff, sub_seg + 1)
    po = af.at(so)
    pts += [(float(x - sub_h * nx), float(z - sub_h * nz))
            for x, z, nx, nz in zip(po["x"], po["z"], po["nx"], po["nz"])]

    if sb_eff < sb - 1e-9:
        # ceiling met the lower surface: follow the lower surface back to LE
        ic = int(np.argmin(np.abs(xl - pts[-1][0])))
        for i in range(ic - 1, 0, -1):
            pts.append((float(xl[i]), float(zl[i])))
    else:
        if sb < af.L - 1e-9:
            su2 = np.linspace(sb, af.L, aft_n)
            p2 = af.at(su2)
            pts += [(float(x), float(z)) for x, z in zip(p2["x"], p2["z"])]
            low_idx = np.linspace(len(xl) - 1, 0, low_n).astype(int)[:-1]
        else:
            low_idx = np.linspace(len(xl) - 1, 0, low_n).astype(int)[:-1]
        for i in low_idx:
            pts.append((float(xl[i]), float(zl[i])))
    return pts


def wing_body_vba(chord=CHORD, n_side=N, period=P, sub_h=SUB_H):
    """VBA statements (no Sub wrapper) that create the wing body solid."""
    pts = wing_body_polygon(chord, n_side, period, sub_h)
    L = n_side * period
    return extrude_pointlist("wing_body", "PEC", pts, -L / 2.0, L)


# ------------------------------------------------------------------ VBA helpers
def extrude_pointlist(name, material, pts, y0, height, indent="    "):
    """Extrude a closed (x,z) polygon along +y from y0 to y0+height."""
    x0, z0 = pts[0]
    L = [indent + "With Extrude",
         indent + "    .Reset",
         indent + '    .Name "%s"' % name,
         indent + '    .Component "Array"',
         indent + '    .Material "%s"' % material,
         indent + '    .Mode "Pointlist"',
         indent + '    .Height "%s"' % _fmt(height),
         indent + '    .Origin "0", "%s", "0"' % _fmt(y0),
         indent + '    .Uvector "1", "0", "0"',
         indent + '    .Vvector "0", "0", "1"',
         indent + '    .Point "%s", "%s"' % (_fmt(x0), _fmt(z0))]
    for x, z in pts[1:]:
        L.append(indent + '    .LineTo "%s", "%s"' % (_fmt(x), _fmt(z)))
    L.append(indent + '    .LineTo "%s", "%s"' % (_fmt(x0), _fmt(z0)))
    L += [indent + "    .Create", indent + "End With"]
    return "\n".join(L)


def ground_loft_vba(name, pts, half, indent="    "):
    """Zero-thickness PEC sheet: two Polygon3D curves at y=+-half, lofted."""
    L = [indent + 'Curve.NewCurve "ground_curve"']
    for item, y in (("ground_arc_a", -half), ("ground_arc_b", half)):
        L += [indent + "With Polygon3D",
              indent + "    .Reset",
              indent + '    .Name "%s"' % item,
              indent + '    .Curve "ground_curve"']
        for x, z in pts:
            L.append(indent + '    .Point "%s", "%s", "%s"'
                     % (_fmt(x), _fmt(y), _fmt(z)))
        L += [indent + "    .Create", indent + "End With"]
    L += [indent + "With LoftCurves",
          indent + "    .Reset",
          indent + '    .Name "%s"' % name,
          indent + '    .Component "Array"',
          indent + '    .Material "PEC"',
          indent + '    .Solid "False"',
          indent + '    .MinimizeTwist "True"',
          indent + '    .AddCurve "ground_curve:ground_arc_a"',
          indent + '    .AddCurve "ground_curve:ground_arc_b"',
          indent + "    .Create",
          indent + "End With"]
    return "\n".join(L)


# ------------------------------------------------------------------ main builder
def build_vba(n_side=N, chord=CHORD, period=P, block=BLOCK, code=CODE,
              sub_h=SUB_H, er=ER, tan_d=TAN_D, r0=R0, r1=R1,
              bg=BG, patch_t=PATCH_T, embed=EMBED,
              fmin=FMIN, fmax=FMAX, fmon=FMON, ff_step=FF_STEP,
              freqs=FF_FREQS,
              mesh_steps=MESH_STEPS, sub_seg=220, ground_seg=260,
              patch_seg=12, solver="tlm", run_solver=False, run_export=False,
              run_selfcheck=True, ff_out="", vol_out="") -> str:
    """Return the complete VBA macro (Sub Main ... End Sub)."""
    if solver not in ("tlm", "fit"):
        raise ValueError("solver must be 'tlm' or 'fit'")
    bits, macro, label = expand_code(code, n_side, block)
    af = AirfoilUpper(chord)
    L = n_side * period
    half = L / 2.0
    s_c = half           # array starts at the leading edge (s=0 .. 224 mm)
    nt = int(round(90.0 / ff_step))
    nphi = int(round(360.0 / ff_step))
    if not ff_out:
        ff_out = os.path.join(HERE, "out", "ff_airfoil_%s.txt" % label)
    if not vol_out:
        vol_out = os.path.join(HERE, "out", "selfcheck_airfoil_%s.txt" % label)

    A = []
    add = A.append
    add("'=====================================================================")
    add("'  r42r5 conformal coding array on NACA 6420 upper surface")
    add("'  chord %.1f mm, %dx%d cells (period %.1f mm), block=%d, %s"
        % (chord, n_side, n_side, period, block, solver.upper()))
    add("'  upper-surface arc length %.2f mm; array arc 224 mm centred at s=%.2f"
        % (af.L, s_c))
    add("'  patch radii: bit0 -> %.2f mm, bit1 -> %.2f mm; substrate %.2f mm"
        % (r0, r1, sub_h))
    add("'  generated by cst/r42r5_bundle/r42r5_airfoil.py")
    add("'=====================================================================")
    add("Sub Main()")
    add("")
    add("    Dim RUN_SOLVER As Boolean")
    add("    Dim RUN_EXPORT As Boolean")
    add("    Dim RUN_SELFCHECK As Boolean")
    add("    Dim FF_OUT As String")
    add("    Dim VOL_OUT As String")
    add("    RUN_SOLVER = %s" % ("True" if run_solver else "False"))
    add("    RUN_EXPORT = %s" % ("True" if run_export else "False"))
    add("    RUN_SELFCHECK = %s" % ("True" if run_selfcheck else "False"))
    add('    FF_OUT = "%s"' % ff_out)
    add('    VOL_OUT = "%s"' % vol_out)
    add("")
    add("    With Units")
    add('        .SetUnit "Length", "mm"')
    add('        .SetUnit "Frequency", "GHz"')
    add('        .SetUnit "Time", "ns"')
    add("    End With")
    add('    Solver.FrequencyRange "%g", "%g"' % (fmin, fmax))
    add("")
    add("    With Material")
    add("        .Reset")
    add('        .Name "material1"')
    add('        .Folder ""')
    add('        .FrqType "all"')
    add('        .Type "Normal"')
    add('        .MaterialUnit "Frequency", "GHz"')
    add('        .MaterialUnit "Geometry", "mm"')
    add('        .MaterialUnit "Time", "ns"')
    add('        .Epsilon "%g"' % er)
    add('        .Mu "1"')
    add('        .Sigma "0.0"')
    add('        .TanD "%g"' % tan_d)
    add('        .TanDFreq "0.0"')
    add('        .TanDGiven "True"')
    add('        .TanDModel "ConstTanD"')
    add('        .Colour "0", "1", "1"')
    add("        .Create")
    add("    End With")
    add("")
    add("    With Boundary")
    add('        .Xmin "expanded open"')
    add('        .Xmax "expanded open"')
    add('        .Ymin "expanded open"')
    add('        .Ymax "expanded open"')
    add('        .Zmin "expanded open"')
    add('        .Zmax "expanded open"')
    add('        .Xsymmetry "none"')
    add('        .Ysymmetry "none"')
    add('        .Zsymmetry "none"')
    add('        .MinimumDistanceType "Fraction"')
    add('        .MinimumDistancePerWavelengthNewMeshEngine "4"')
    add('        .MinimumDistanceReferenceFrequencyType "Center"')
    add('        .FrequencyForMinimumDistance "%g"' % ((fmin + fmax) / 2.0))
    add("    End With")
    add("")
    add("    With Background")
    add("        .ResetBackground")
    add('        .Type "Normal"')
    add('        .Epsilon "1.0"')
    add('        .Mu "1.0"')
    for key in ("XminSpace", "XmaxSpace", "YminSpace", "YmaxSpace",
                "ZminSpace", "ZmaxSpace"):
        add('        .%s "%g"' % (key, bg))
    add("    End With")
    add("")
    # ---- substrate: band between surface S(s) and S(s) - sub_h*N(s)
    add("    ' ---------------- substrate: NACA6420 upper-surface band --------")
    ss = np.linspace(s_c - half, s_c + half, sub_seg + 1)
    P = af.at(ss)
    bot = list(zip(P["x"] - sub_h * P["nx"], P["z"] - sub_h * P["nz"]))
    top = list(zip(P["x"], P["z"]))
    poly = [(float(x), float(z)) for x, z in bot] + [(float(x), float(z)) for x, z in top[::-1]]
    add(extrude_pointlist("substrate", "material1", poly, -half, L))
    add("")
    # ---- ground: zero-thickness PEC at S(s) - sub_h*N(s)
    add("    ' ---------------- ground: 0 mm PEC sheet at offset -%.2f mm -------" % sub_h)
    sg = np.linspace(s_c - half, s_c + half, ground_seg + 1)
    Pg = af.at(sg)
    gpts = [(float(x), float(z)) for x, z in zip(Pg["x"] - sub_h * Pg["nx"], Pg["z"] - sub_h * Pg["nz"])]
    add(ground_loft_vba("ground", gpts, half))
    add("")
    add("    ' ---------------- %d patches (curved discs on the airfoil) --------"
        % (n_side * n_side))
    for mi in range(n_side):
        for ni in range(n_side):
            s_m = s_c + (mi - (n_side - 1) / 2.0) * period
            ym = (ni - (n_side - 1) / 2.0) * period
            bit = bits[mi][ni]
            r = r1 if bit else r0
            p0 = af.at(s_m)
            xm, zm = float(p0["x"]), float(p0["z"])
            nxm, nzm = float(p0["nx"]), float(p0["nz"])
            txm, tzm = float(p0["tx"]), float(p0["tz"])
            name = "patch_%02d_%02d" % (mi, ni)
            add("    ' ---- %s : bit=%d r=%.2f mm" % (name, bit, r))
            # local band: chordwise window [s_m-(r+1), s_m+(r+1)], offsets +top / -embed
            s1, s2 = s_m - r - 1.0, s_m + r + 1.0
            st = np.linspace(s1, s2, patch_seg + 1)
            Pt = af.at(st)
            top_off = patch_t - embed
            bot_off = -embed
            upper = [(float(x + top_off * nx), float(z + top_off * nz))
                     for x, z, nx, nz in zip(Pt["x"], Pt["z"], Pt["nx"], Pt["nz"])]
            lower = [(float(x + bot_off * nx), float(z + bot_off * nz))
                     for x, z, nx, nz in zip(Pt["x"], Pt["z"], Pt["nx"], Pt["nz"])]
            poly = upper + lower[::-1]
            add(extrude_pointlist(name, "PEC", poly, ym - r - 1.0, 2.0 * (r + 1.0)))
            add("    With WCS")
            add('        .SetOrigin "%s", "%s", "%s"' % (_fmt(xm), _fmt(ym), _fmt(zm)))
            add('        .SetNormal "%s", "0", "%s"' % (_fmt(nxm), _fmt(nzm)))
            add('        .SetUVector "%s", "0", "%s"' % (_fmt(txm), _fmt(tzm)))
            add('        .ActivateWCS "local"')
            add("    End With")
            add("    With Cylinder")
            add("        .Reset")
            add('        .Name "tmp_cut"')
            add('        .Component "Array"')
            add('        .Material "Vacuum"')
            add('        .OuterRadius "%s"' % _fmt(r))
            add('        .InnerRadius "0"')
            add('        .Axis "z"')
            add('        .Zrange "-1", "%s"' % _fmt(patch_t + embed + 1.0))
            add('        .Xcenter "0"')
            add('        .Ycenter "0"')
            add('        .Segments "0"')
            add("        .Create")
            add("    End With")
            add('    WCS.ActivateWCS "global"')
            add('    Solid.Intersect "Array:%s", "Array:tmp_cut"' % name)
    add("")
    add("    Plot.ZoomToStructure")
    add("")
    add("    With PlaneWave")
    add("        .Reset")
    add('        .Normal "0", "0", "-1"')
    add('        .EVector "1", "0", "0"')
    add('        .Polarization "Linear"')
    add('        .ReferenceFrequency "%g"' % fmon)
    add('        .PhaseDifference "0.0"')
    add('        .CircularDirection "Left"')
    add('        .AxialRatio "0.0"')
    add('        .SetUserDecouplingPlane "False"')
    add("        .Store")
    add("    End With")
    add("")
    for f in freqs:
        add("    With Monitor")
        add("        .Reset")
        add('        .Name "farfield (f=%g)"' % f)
        add('        .Domain "Frequency"')
        add('        .FieldType "Farfield"')
        add('        .MonitorValue "%g"' % f)
        add('        .UseSubvolume "False"')
        add('        .ExportFarfieldSource "False"')
        add("        .Create")
        add("    End With")
        add("")
    add("    With MeshSettings")
    add('        .SetMeshType "Hex"')
    add('        .Set "StepsPerWaveNear", "%d"' % int(mesh_steps))
    add('        .Set "StepsPerWaveFar", "%d"' % int(mesh_steps))
    add("    End With")
    add("")
    if solver == "tlm":
        add('    ChangeSolverType "HF TLM"')
        add("    With Solver")
        add('        .StimulationPort "Plane wave"')
        add('        .StimulationMode "1"')
        add('        .HardwareAcceleration "True"')
        add('        .StoreTDResultsInCache "False"')
        add("    End With")
    else:
        add('    ChangeSolverType "HF Time Domain"')
        add("    With Solver")
        add('        .Method "Hexahedral"')
        add('        .StimulationPort "Plane wave"')
        add('        .StimulationMode "1"')
        add('        .SteadyStateLimit "-40"')
        add('        .MeshAdaption "False"')
        add('        .HardwareAcceleration "True"')
        add('        .StoreTDResultsInCache "False"')
        add("    End With")
    add("")
    add("    ' ---------------- optional: solve ------------------------------")
    add("    If RUN_SOLVER Then")
    add("        Solver.Start")
    add("    End If")
    add("")
    add("    ' ---------------- optional: 6-column complex far field ---------")
    add("    If RUN_EXPORT Then")
    add("        Dim it, ip, i")
    add("        Dim a1, a2, a3, a4")
    for f in freqs:
        suffix = "" if f == fmon else ' & "_%gGHz.txt"' % f
        add('        SelectTreeItem ("Farfields\\farfield (f=%g) [pw]")' % f)
        add("        FarfieldPlot.Reset")
        add("        For it = 0 To %d" % nt)
        add("            For ip = 0 To %d" % (nphi - 1))
        add('                FarfieldPlot.AddListEvaluationPoint it*%g, ip*%g, 0, "spherical", "frequency", %.0f'
            % (ff_step, ff_step, f * 1e9))
        add("            Next ip")
        add("        Next it")
        add('        FarfieldPlot.CalculateList ""')
        add('        a1 = FarfieldPlot.GetList("Spherical linear theta abs")')
        add('        a2 = FarfieldPlot.GetList("Spherical linear theta phase")')
        add('        a3 = FarfieldPlot.GetList("Spherical linear phi abs")')
        add('        a4 = FarfieldPlot.GetList("Spherical linear phi phase")')
        add("        Open FF_OUT%s For Output As #1" % suffix)
        add("        For it = 0 To %d" % nt)
        add("            For ip = 0 To %d" % (nphi - 1))
        add("                i = it * %d + ip" % nphi)
        add('                Print #1, (it*%g) & " " & (ip*%g) & " " & a1(i) & " " & a2(i) & " " & a3(i) & " " & a4(i)'
            % (ff_step, ff_step))
        add("            Next ip")
        add("        Next it")
        add("        Close #1")
    add("    End If")
    add("")
    add("    If RUN_SELFCHECK Then")
    add("        On Error Resume Next")
    add("        Dim v As Double")
    add("        Dim lab As String")
    add("        Open VOL_OUT For Output As #2")
    add('        v = Solid.GetVolume("Array:substrate")')
    add('        Print #2, "substrate " & v')
    add('        v = Solid.GetVolume("Array:ground")')
    add('        Print #2, "ground " & v')
    for mi in range(n_side):
        for ni in range(n_side):
            name = "patch_%02d_%02d" % (mi, ni)
            bit = bits[mi][ni]
            add('        lab = "%s r=%.2f bit=%d"' % (name, r1 if bit else r0, bit))
            add('        v = Solid.GetVolume("Array:%s")' % name)
            add('        Print #2, lab & " vol=" & v')
    add('        Print #2, "patches = %d  (objects expected: %d)"'
        % (n_side * n_side, 2 + n_side * n_side))
    add("        Close #2")
    add("        On Error GoTo 0")
    add("    End If")
    add("")
    add("End Sub")
    return "\n".join(A) + "\n"


if __name__ == "__main__":
    import sys
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "out", "airfoil_n16.bas")
    v = build_vba()
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, "w", encoding="ascii") as fh:
        fh.write(v)
    af = AirfoilUpper()
    print("wrote %s  (%d bytes, %d lines)" % (out, len(v), v.count("\n")))
    print("upper arc %.2f mm | s_c %.2f | array s %.2f .. %.2f"
          % (af.L, af.L / 2, af.L / 2 - 112, af.L / 2 + 112))
    print("patches %d | intersects %d | code %s" % (v.count('.Name "patch_'), v.count("Solid.Intersect"), CODE))
