import sys
sys.path.insert(0, r"D:\DSHNESS\GNN\cst\r42r5_bundle")
import numpy as np
import r42r5_airfoil as AF

pts = np.array(AF.wing_body_polygon())
x,z = pts[:,0], pts[:,1]
area = 0.5*abs(np.dot(x, np.roll(z,-1)) - np.dot(z, np.roll(x,-1)))
print("polygon points:", len(pts))
print("bbox x %.2f..%.2f  z %.2f..%.2f" % (x.min(),x.max(),z.min(),z.max()))
print("section area: %.2f mm^2 -> volume x224: %.1f mm^3" % (area, area*224))
print("substrate volume selfcheck: 75080.65 mm^3")
print("wing body volume expected: %.1f" % (area*224 - 75080.65))
# self-intersection check (brute force on segments)
n=len(pts); bad=0
def seg_int(p1,p2,p3,p4):
    def ccw(a,b,c): return (c[1]-a[1])*(b[0]-a[0]) - (b[1]-a[1])*(c[0]-a[0])
    d1=ccw(p1,p2,p3); d2=ccw(p1,p2,p4); d3=ccw(p3,p4,p1); d4=ccw(p3,p4,p2)
    return ((d1>0)!=(d2>0)) and ((d3>0)!=(d4>0))
for i in range(n):
    a,b=pts[i],pts[(i+1)%n]
    for j in range(i+2,n):
        if i==0 and j==n-1: continue
        c,d=pts[j],pts[(j+1)%n]
        if seg_int(a,b,c,d): bad+=1
print("self intersections:", bad)
# check consecutive duplicate distances
d=np.hypot(np.diff(x),np.diff(z)); print("min seg len %.4f, max %.4f"%(d.min(),d.max()))
