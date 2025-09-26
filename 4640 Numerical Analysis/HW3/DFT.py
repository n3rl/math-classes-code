import numpy as np
from math import sin, cos, pi, sqrt
import matplotlib.pyplot as plt
import warnings
warnings.filterwarnings("ignore")

#np.set_printoptions(linewidth=np.inf)

f1 = lambda x: (sin(3*x))**2
f2 = lambda x: (cos(2*x))**3 + cos(x*sqrt(2))
N = 200

def DFT(f, N, depth, part):
    xpoints = [2*pi*k/N for k in range(N)]
    c = np.fft.fft([f(k) for k in xpoints])/N
    print("---\nFourier coefficients for part {}:\n---\n ".format(part) + str(c))
    print("---\n ^ Above are the Fourier coefficients for part {}\n---".format(part))

    newc = np.zeros(N,)
    for k in range(-1*depth, depth + 1):
        newc = np.add(newc, np.array([c[k]*np.exp(k*1j*x) for x in xpoints]))

    plt.title("DFT approximation to a function- part " + part)
    plt.plot(xpoints, [f(2*pi*k/N) for k in range(N)], '-', label="Original Function", color="BLUE")
    plt.plot(xpoints, newc, '.', label="DFT approximation", color="RED")
    print("    *** EXIT THE PLOT WINDOW TO CONTINUE ***")
    plt.show()

DFT(f1,N,6,"(a)")
DFT(f2,N,10,"(b)")