from math import ceil, log2
def bisection(f, a, b, e):
    while (abs(a - b) > e):
        m = (a + b)/2
        if (f(m)*f(a) == 0):
            return m
        elif (f(m)*f(a) < 0):
            b = m
        else:
            a = m
    return (a+b)/2

f = lambda x: 2*x**3 - 3*x - 4

print("Note f(0) = -4, f(1) = -5, f(2) = 6. Also note f''(x) = 12x^2 is positive on (0, inf).")
print("So f is strictly convex on this interval and thus the smallest positive root is ")
print("on [1, 2] (otherwise a line between the two roots cannot lie above the graph.)")
print("Finally for 3 digits of accuracy we want epsilon = 10^-2 = 0.01.")


print("\nRoot to 3 significant figures is: {}".format(bisection(f, 1, 2, 0.01)))