import numpy as np
import matplotlib.pyplot as plt

def jacobi(A, b, num):
    D = np.diag(np.diag(A))
    T = np.matmul(np.linalg.inv(D), D - A)
    f = np.matmul(np.linalg.inv(D), b)
    e = []

    x = np.zeros((len(A),1))
    e.append(np.linalg.norm(np.matmul(A, x) - b))

    for i in range(num):
        x = np.matmul(T, x) + f
        e.append(np.linalg.norm(np.matmul(A, x)-b))

    return x, e

def gauss(A, b, num):
    D = np.diag(np.diag(A))
    DML = np.zeros((len(A), len(A)))
    DML[np.tril_indices(DML.shape[0])] = A[np.tril_indices(A.shape[0])]
    T = np.matmul(np.linalg.inv(DML), DML - A)
    f = np.matmul(np.linalg.inv(DML), b)
    e = []

    x = np.zeros((len(A),1))
    e.append(np.linalg.norm(np.matmul(A, x) - b))

    for i in range(num):
        x = np.matmul(T, x) + f
        e.append(np.linalg.norm(np.matmul(A, x)-b))

    return x, e

A = np.array([
    [4, -1, 0, -1, 0, 0],
    [-1, 4, -1, 0, -1, 0],
    [0, -1, 4, 0, 0, -1],
    [-1, 0, 0, 4, -1, 0],
    [0, -1, 0, -1, 4, -1],
    [0, 0, -1, 0, -1, 4]
])

b = np.array([
    [2],
    [1],
    [2],
    [2],
    [1],
    [2]
])

xj, ej = jacobi(A, b, 20)
xg, eg = gauss(A, b, 20)

print("---\nJacobi Iteration:\n{}\n---\nGauss-Seidel Iteration:\n{}\n---".format(xj,xg))


fig = plt.figure()
plt.plot(ej, label="Jacobi Iteration")
plt.plot(eg, label="Gauss-Seidel Iteration")
plt.legend()
plt.xticks(range(0, 21))
fig.suptitle('Comparing Iterative Methods', fontsize=20)
plt.xlabel('iteration number', fontsize=18)
plt.ylabel('magnitude of error', fontsize=16)
plt.show()