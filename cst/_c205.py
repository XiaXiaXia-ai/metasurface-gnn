import sys
sys.path.insert(0, r"D:\DSHNESS\GNN\cst\r42r5_bundle")
import numpy as np
import r42r5_airfoil as AF
c = 224.0/1.08985
print("chord for arc=224:", c)
af = AF.AirfoilUpper(c)
xl,zl = AF.lower_profile(c)
# thickness along normal at several s
for ss in (0,2,5,7,10,20,50,100,112,150,200,210,217,220,224):
    p=af.at(ss); x=float(p['x']); z=float(p['z']); nx=float(p['nx']); nz=float(p['nz'])
    # offset point at -1.5 along N
    ox=x-1.5*nx; oz=z-1.5*nz
    # lower surface z at that x (interp)   (x may not monotonic near LE for lower)
    print("s=%5.1f  x=%7.2f z=%6.2f  N=(%.2f,%.2f) offsetpt=(%.2f,%.2f)  lower??" % (ss,x,z,nx,nz,ox,oz))
# lower surface near TE / LE
for i in (0,1,2,5,10,100,500,2000,5000):
    print("lower[%d] x=%.3f z=%.3f"%(i,xl[i],zl[i]))
print("TE upper", af.x[-1],af.z[-1],"lower",xl[-1],zl[-1])
# thickness at x near TE
for xfrac in (0.90,0.92,0.94,0.95,0.96,0.97,0.98,0.99):
    i=np.searchsorted(af.x,xfrac*c)
    print("x/c=%.2f yt=%.2f"%(xfrac, af.z[i]-zl[i]))
print("LE region")
for xfrac in (0.001,0.003,0.005,0.01,0.02,0.03,0.05):
    i=np.searchsorted(af.x,xfrac*c); print("x/c=%.3f yt=%.2f"%(xfrac, af.z[i]-zl[i]))
