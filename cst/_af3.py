import numpy as np
m,p,t=0.06,0.4,0.2
n=20001
beta=np.linspace(0,np.pi,n); x=0.5*(1-np.cos(beta))
yt=5*t*(0.2969*np.sqrt(x)-0.1260*x-0.3516*x**2+0.2843*x**3-0.1015*x**4)
yc=np.where(x<p, m/p**2*(2*p*x-x**2), m/(1-p)**2*((1-2*p)+2*p*x-x**2))
dyc=np.where(x<p, 2*m/p**2*(p-x), 2*m/(1-p)**2*(p-x))
th=np.arctan(dyc)
xu=x-yt*np.sin(th); yu=yc+yt*np.cos(th)
print("min xu:", xu.min(), " at beta idx", xu.argmin())
print("first few: ")
for i in (0,1,2,5,10,50,200,1000,2000):
    print(i, x[i], xu[i], yu[i])
d=np.diff(xu); print("non-monotonic count:", (d<0).sum(), "of", len(d))
print("at x=0.0001 xu=", np.interp(0.0001,x,xu))
