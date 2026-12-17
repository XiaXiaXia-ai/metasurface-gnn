import sys
sys.path.insert(0, r"D:\DSHNESS\GNN\cst\r42r5_bundle")
import numpy as np
import importlib
import r42r5_airfoil as AF
print("CHORD =", AF.CHORD)
af=AF.AirfoilUpper(AF.CHORD); print("L=%.3f"%af.L)
pts=np.array(AF.wing_body_polygon())
x,z=pts[:,0],pts[:,1]
A=0.5*abs(np.dot(x,np.roll(z,-1))-np.dot(z,np.roll(x,-1)))
print("wing body polygon points",len(pts)," area %.1f mm2  vol x224 %.0f"%(A,A*224))
print("bbox x %.2f..%.2f z %.2f..%.2f"%(x.min(),x.max(),z.min(),z.max()))
def seg_int(p1,p2,p3,p4):
    def ccw(a,b,c): return (c[1]-a[1])*(b[0]-a[0]) - (b[1]-a[1])*(c[0]-a[0])
    return ((ccw(p1,p2,p3)>0)!=(ccw(p1,p2,p4)>0)) and ((ccw(p3,p4,p1)>0)!=(ccw(p3,p4,p2)>0))
n=len(pts); bad=0
for i in range(n):
    for j in range(i+2,n):
        if i==0 and j==n-1: continue
        if seg_int(pts[i],pts[(i+1)%n],pts[j],pts[(j+1)%n]): bad+=1
print("self-intersections:",bad)
d=np.hypot(np.diff(x),np.diff(z)); print("seg len min %.4f max %.3f"%(d.min(),d.max()))
# substrate band polygon check
import numpy as np
s_c=af.L/2; half=112
ss=np.linspace(s_c-half,s_c+half,221)
P=af.at(ss)
bot=np.column_stack([P['x']-1.5*P['nx'],P['z']-1.5*P['nz']])
top=np.column_stack([P['x'],P['z']])
poly=np.vstack([bot,top[::-1]])
x=poly[:,0]; z=poly[:,1]
A2=0.5*abs(np.dot(x,np.roll(z,-1))-np.dot(z,np.roll(x,-1)))
print("substrate poly points",len(poly),"area %.1f vol %.0f"%(A2,A2*224))
bad2=0
for i in range(len(poly)):
    for j in range(i+2,len(poly)):
        if i==0 and j==len(poly)-1: continue
        if seg_int(poly[i],poly[(i+1)%len(poly)],poly[j],poly[(j+1)%len(poly)]): bad2+=1
print("substrate self-intersections:",bad2)
