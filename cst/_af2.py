import numpy as np
m,p,t = 0.06,0.4,0.20
n=20001
beta=np.linspace(0,np.pi,n); x=0.5*(1-np.cos(beta))
yt=5*t*(0.2969*np.sqrt(x)-0.1260*x-0.3516*x**2+0.2843*x**3-0.1015*x**4)
yc=np.where(x<p, m/p**2*(2*p*x-x**2), m/(1-p)**2*((1-2*p)+2*p*x-x**2))
dyc=np.where(x<p, 2*m/p**2*(p-x), 2*m/(1-p)**2*(p-x))
th=np.arctan(dyc)
xu=x-yt*np.sin(th); yu=yc+yt*np.cos(th)
ds=np.hypot(np.diff(xu),np.diff(yu)); s=np.concatenate([[0],np.cumsum(ds)])
print("S_tot(chord=1) = %.5f" % s[-1])
for C in (300.0, 224.0, 205.5):
    S=s[-1]*C; sc=S/2; half=112.0
    xs=np.interp([sc-half, sc-105, sc-7, sc, sc+7, sc+105, sc+half], s*C, xu*C)
    zs=np.interp([sc-half, sc-105, sc-7, sc, sc+7, sc+105, sc+half], s*C, yu*C)
    print("C=%.1f: S=%.1f sc=%.1f | s bounds x/c: %.3f .. %.3f ; cell0 %.3f, cell15 %.3f | z range %.1f..%.1f"
          % (C, S, sc, xs[0]/C, xs[-1]/C, xs[1]/C, xs[5]/C, zs.min(), zs.max()))
    # n at cell centres angles
    idx=[np.searchsorted(s*C, sc+(k-7.5)*14) for k in (0,15)]
    for k,i in zip((0,15),idx):
        dx=xu[i+1]-xu[i-1]; dz=yu[i+1]-yu[i-1]
        print("   cell%02d x/c=%.3f, normal angle from z: %.1f deg"%(k,xu[i], np.degrees(np.arctan2(-dz,dx))))
# curv radius in array region for C=300
C=300.0
sx=s*C
dx=np.gradient(xu*C); dz=np.gradient(yu*C)
ddx=np.gradient(dx); ddz=np.gradient(dz)
kcur=np.abs(dx*ddz-dz*ddx)/(dx*dx+dz*dz)**1.5
for ss in (51.5,80,110,140,163.5,200,240,275.5):
    i=np.searchsorted(sx,ss)
    print("s=%.1f  x/c=%.3f z=%.1f  R_curv=%.1f mm" % (ss, xu[i], yu[i]*C, 1/kcur[i]))
