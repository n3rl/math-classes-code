# runs in PyCharm using Python 3.6


from matplotlib import pyplot as plt

# applies the divdif algorithm to x (list of x-values)
# and f (list of function values at the x-values)
# returns the coefficients of a polynomial in Newton form
# which interpolates the given points.
def divdif(x, f):
    if len(x) != len(f):
        return
    n = len(x)
    for i in range(n):
        for j in range(n - 1, i, -1):
            f[j] = (f[j] - f[j-1])/(x[j] - x[j-i-1])
    return f

# takes in  x (the x-values of the interpolating points),
# d (the coefficients of a polynomial in Newton's form),
# xbar (the value at which to evaluate the polynomial)
# returns the polynomial value at the given point xbar.
def interp(x, d, xbar):
    if len(x) != len(d):
        return
    n = len(x)
    sum = d[n-1]
    for i in range(n - 2, -1, -1):
        sum = d[i] + sum * (xbar - x[i])
    return sum


# QUESTION 4 CODE:
x = [-1,0,1,2,3]
f = [2,1,0,2,3]
d = divdif(x, f.copy())

print('\n\n\nQuestion 4:')
print("x:    " + str(x))
print("f(x): " + str(f))
print("Newton form coefficients: " + str(d))

print("\nTesting the interpolation:")
print("f(-1) = " + str(interp(x,d, -1)))
print("f(0)  = " + str(interp(x,d, 0)))
print("f(1)  = " + str(interp(x,d, 1)))
print("f(2)  = " + str(interp(x,d, 2)))
print("f(3)  = " + str(interp(x,d, 3)))


#QUESTION 5 CODE:
# takes in a function and a range [a,b] and graphs
# the function, the interpolating polynomial of degree n,
# and the error at the endpoints and 200 interior points
# of the interval [a,b].
def interp_fun(func, a, b, n):
    step = (b - a) / n
    x, f = [], []
    for i in range(n + 1):
        newx = a + step * i
        x.append(newx)
        f.append(func(newx))
    d = divdif(x, f)

    points = [i * 0.05 - 5 for i in range(201)]
    p = lambda xbar: interp(x, d, xbar)
    y = [p(xbar) for xbar in points]
    yT = [func(xbar) for xbar in points]
    diff = [abs(y[i] - yT[i]) for i in range(len(y))]
    fig, axs = plt.subplots(2)
    fig.suptitle('Question 5: Interpolation with degree ' + str(n) + ' polynomial (200 interior points)')
    axs[0].set_title('Actual vs interpolation')
    axs[0].plot(points, yT, label="given function", color="RED")
    axs[0].plot(points, y, ".", label="interpolating polynomial", color="BLUE")
    axs[0].legend(loc="upper left")
    axs[0].axhline(0, color='BLACK')
    axs[0].axvline(0, color='BLACK')
    axs[1].set_title('error in interpolation')
    axs[1].plot(points, diff, '.', label="error in interpolation", color="BLUE")
    axs[1].legend(loc="upper left")
    axs[1].axhline(0, color='BLACK')
    axs[1].axvline(0, color='BLACK')
    plt.show()


f = lambda x: 1/(1 + x**2)
interp_fun(f, -5, 5, 2)
interp_fun(f, -5, 5, 4)

input('Press ENTER to exit')