from math import exp, cos, pi

f1 = lambda x: exp(-1*x**2)
f2 = lambda x: 1/(2+cos(x))

def t_int(f, a, b, n):
    total = 0
    prev = f(a)
    h = (b-a)/n
    for i in range(n):
        new = f(1.0*a + (1.0*b-a)*(i+1.0)/n)
        total += 0.5*h*(prev + new)
        prev = new
    return total

print("Part (a) with 128 subdivisions:   " + str(t_int(f1, 0, 1, 128)))
print("              256             :   " + str(t_int(f1, 0, 1, 256)))
print("              512             :   " + str(t_int(f1, 0, 1, 512)))
print()
print("Part (b) with 128 subdivisions:   " + str(t_int(f2, 0, 2*pi, 128)))
print("              256             :   " + str(t_int(f2, 0, 2*pi, 256)))
print("              512             :   " + str(t_int(f2, 0, 2*pi, 512)))

