import sys
sys.path.insert(0, r"D:\DSHNESS\GNN\cst\r42r5_bundle")
import numpy as np
import r42r5_airfoil as AF
xu,yu = AF.upper_profile(300.0)
xl,zl = AF.lower_profile(300.0)
area = np.trapz(yu,xu) - np.trapz(zl,xl)
print("trapz area upper-lower (x param): %.1f mm^2" % area)
print("max thick: %.2f mm at x=%.1f" % ((yu-zl).max()/1.0, xu[np.argmax(yu-zl)]))
# shoelace independent: polygon = upper from 0 to sa etc; simple check by constructing full closed curve (upper LE->TE, lower TE->LE)
pts = np.column_stack([xu,yu]); pts2=np.column_stack([xl,zl])[::-1]
full = np.vstack([pts, pts2[1:-1]])
x=full[:,0]; z=full[:,1]
A=0.5*abs(np.dot(x,np.roll(z,-1))-np.dot(z,np.roll(x,-1)))
print("full airfoil shoelace area: %.1f" % A)
