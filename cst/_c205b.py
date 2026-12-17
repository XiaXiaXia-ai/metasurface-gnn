import sys
sys.path.insert(0, r"D:\DSHNESS\GNN\cst\r42r5_bundle")
import numpy as np
import r42r5_airfoil as AF
c=224.0/1.08985
af=AF.AirfoilUpper(c); xl,zl=AF.lower_profile(c)
# lower z as a function of x (increasing part; lower x non-monotonic near LE so sort)
o=np.argsort(xl); xs=xl[o]; zs=zl[o]
ss=np.linspace(0,224,22401)
p=af.at(ss)
ox=p['x']-1.5*p['nx']; oz=p['z']-1.5*p['nz']
lz=np.interp(ox, xs, zs, left=1e9, right=1e9)
inside = oz > lz
print("offset inside airfoil (above lower): fraction %.4f"%inside.mean())
bad=ss[~inside]
print("first bad s:", bad[:5] if len(bad) else None, " range:", (bad.min(),bad.max()) if len(bad) else None)
print("s with inside=False count:",len(bad))
if len(bad):
    print("near TE from s=%.2f to %.2f"%(bad.min(),bad.max()))
# check thickness (along normal) via distance from offset point to lower surface maybe simpler: find where offset z == lower z
i0=np.where(~inside)[0]
if len(i0):
    k=i0[0]
    print("s=%.2f: offset (%.2f,%.2f) lower z=%.2f ; x=%.2f"%(ss[k],ox[k],oz[k],lz[k],ox[k]))
print("chord=%.3f; s_c=112; cell centres 7,21,...,217"%c)
for m in range(16):
    s=7+14*m; pp=af.at(s); print("cell %2d s=%5.1f x=%7.2f z=%6.2f nx=%5.2f nz=%5.2f"%(m,s,float(pp['x']),float(pp['z']),float(pp['nx']),float(pp['nz'])))
