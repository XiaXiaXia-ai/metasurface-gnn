import numpy as np

def naca4(m, p, t, n=4001):
    x = 0.5*(1-np.cos(np.linspace(0,np.pi,n)))
    yt = 5*t*(0.2969*np.sqrt(x) - 0.1260*x - 0.3516*x**2 + 0.2843*x**3 - 0.1015*x**4)
    if m > 0:
        yc = np.where(x < p, m/p**2*(2*p*x - x**2), m/(1-p)**2*((1-2*p) + 2*p*x - x**2))
        dyc = np.where(x < p, 2*m/p**2*(p-x), 2*m/(1-p)**2*(p-x))
        th = np.arctan(dyc)
        xu = x - yt*np.sin(th); yu = yc + yt*np.cos(th)
        xl = x + yt*np.sin(th); yl = yc - yt*np.cos(th)
    return x, xu, yu, xl, yl, yt

x, xu, yu, xl, yl, yt = naca4(0.06, 0.4, 0.20)
# arc length of upper surface along increasing x
ds = np.hypot(np.diff(xu), np.diff(yu))
s = np.concatenate([[0], np.cumsum(ds)])
print("upper arc length (c=1): %.4f ; max thick %.4f at x=%.3f" % (s[-1], yt.max(), x[np.argmax(yt)]))
print("max camber %.4f at x=%.3f" % (yu.max(), x[np.argmax(yu)]))
# curvature radius along upper surface
dx = np.gradient(xu); dy = np.gradient(yu)
ddx = np.gradient(dx); ddy = np.gradient(dy)
k = np.abs(dx*ddy - dy*ddx)/(dx*dx+dy*dy)**1.5
R = 1/np.maximum(k,1e-12)
for q in (0.02,0.05,0.1,0.2,0.3,0.4,0.5,0.6,0.8,0.95):
    i = np.argmin(abs(x-q))
    print("x=%.2f  yu=%.4f  arclen=%.4f  R=%.3f" % (x[i], yu[i], s[i], R[i]))
