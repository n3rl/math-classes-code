from math import exp, pow, cos, sin

def newton(f, deriv, x0, M, d, e):
    v = f(x0)
    if (abs(v) < e):
        return x0
    for k in range(M):
        x1 = x0 - (v/deriv(x0))
        v = f(x1)
        if abs(x1 - x0) < d or abs(v) < e:
            return x1
        x0 = x1

M = 100
d = 0.000000001
e = 0.000000001

f1 = lambda x: exp(x) - 3 * pow(x,2)
deriv1 = lambda x: exp(x) - 6 * x

f2 = lambda x: 1 + 0.3 * cos(x)
deriv2 = lambda x: -0.3 * sin(x)

# We want to minimize G(x) so we will find where G'(x) = 0
f3 = lambda x: 4 * pow(x, 3) + 2
deriv3 = lambda x: 12 * pow(x, 2)

# Perform the iterations with maximum of 100 iterations,
print("---\nf(x) = e^x - 3x^2:")
print("starting at x = {}: {}".format(0, newton(f1, deriv1, 0, M, d, e)))
print("starting at x = {}: {}".format(1, newton(f1, deriv1, 1, M, d, e)))
print("starting at x = {}: {}".format(4, newton(f1, deriv1, 4, M, d, e)))

print("---\nf(x) = 1 + 0.3cos(x):")
print("starting at x = {}: {}".format(1, newton(f2, deriv2, 1, M, d, e)))
print("starting at x = {}: {}".format(2, newton(f2, deriv2, 2, M, d, e)))
print("starting at x = {}: {}".format(3, newton(f2, deriv2, 3, M, d, e)))

print("---\nf(x) = 4x^3 + 2:")
print("starting at x = {}: {}".format(-1, newton(f3, deriv3, -1, M, d, e)))
print("starting at x = {}: {}".format(1, newton(f3, deriv3, 1, M, d, e)))
print("starting at x = {}: {}".format(3, newton(f3, deriv3, 3, M, d, e)))
print("\nIt seems that we get a single value for this method, so now we need to "
      "check that the second derivative at this point is positive:")
v = deriv3(newton(f3, deriv3, -1, M, d, e)) # ~7.56
print("second derivative of G(x) at the convergence point: \n{}".format(v))
print("This value is clearly positive so we have found a minimizer of the function.\n---")

print("We claim that the first and third fixed point iterations converge quadratically.")
print("This is because they are fixed point iterations on a function p(x) = x - f(x)/f'(x).")
print("If we take the derivative we see that p'(x) = -f(x)*f''(x)/(f'(x))^2.")
print("And if x is a fixed point of p, it must be a root of f so f(x) = 0. This implies p'(x)=0.")
print("So for the first and third iterations we have that the derivative of our fixed point function")
print("evaluated at the fixed point is equal to 0 so convergence will be quadratic.")