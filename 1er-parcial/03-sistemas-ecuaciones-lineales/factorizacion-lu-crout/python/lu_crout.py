"""Factorización LU (métodos de Crout y Doolittle) para sistemas Ax = b.

Expone la variante principal de la cátedra (Crout, con diag(U) = 1, como en
`5_Crout/main.f90`) y la variante de Doolittle (diag(L) = 1, con pivoteo
parcial opcional para alinear con `scipy.linalg.lu`), junto con sustitución
progresiva/regresiva, determinante e inversa.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

import numpy as np
from scipy.linalg import lu as scipy_lu


LUMethod = Literal["crout", "doolittle"]


@dataclass
class LUResult:
    L: np.ndarray
    U: np.ndarray
    P: np.ndarray
    x: np.ndarray
    det: float
    swaps: int
    residual: float


def lu_crout(
    A: np.ndarray,
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, np.ndarray]:
    """Factoriza A = L @ U mediante el algoritmo de Crout (diag(U) = 1)."""
    A_t = np.asarray(A, dtype=dtype)
    if A_t.ndim != 2 or A_t.shape[0] != A_t.shape[1]:
        raise ValueError("La matriz A debe ser cuadrada.")
    n = A_t.shape[0]
    L = np.zeros((n, n), dtype=dtype)
    U = np.eye(n, dtype=dtype)

    for i in range(n):
        for fila in range(i, n):
            suma = np.dot(L[fila, :i], U[:i, i]) if i > 0 else dtype(0.0)
            L[fila, i] = (A_t[fila, i] - suma).astype(dtype)

        if L[i, i] == 0:
            raise ZeroDivisionError(f"Pivote nulo L[{i},{i}] en Crout.")

        for col in range(i + 1, n):
            suma = np.dot(L[i, :i], U[:i, col]) if i > 0 else dtype(0.0)
            U[i, col] = ((A_t[i, col] - suma) / L[i, i]).astype(dtype)

    return L, U


def lu_doolittle(
    A: np.ndarray,
    pivoting: bool = False,
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, np.ndarray, np.ndarray, int]:
    """Factoriza P @ A = L @ U mediante Doolittle (diag(L) = 1)."""
    A_t = np.array(A, dtype=dtype, copy=True)
    if A_t.ndim != 2 or A_t.shape[0] != A_t.shape[1]:
        raise ValueError("La matriz A debe ser cuadrada.")
    n = A_t.shape[0]
    L = np.eye(n, dtype=dtype)
    U = np.zeros((n, n), dtype=dtype)
    P = np.eye(n, dtype=dtype)
    swaps = 0

    M = A_t.copy()
    for i in range(n):
        # Actualizar la columna i (complemento de Schur) antes de pivotear
        if i > 0:
            for fila in range(i, n):
                M[fila, i] = (M[fila, i] - np.dot(L[fila, :i], U[:i, i])).astype(dtype)

        if pivoting:
            pivot_row = i + int(np.argmax(np.abs(M[i:, i])))
            if pivot_row != i:
                M[[i, pivot_row]] = M[[pivot_row, i]]
                P[[i, pivot_row]] = P[[pivot_row, i]]
                if i > 0:
                    L[[i, pivot_row], :i] = L[[pivot_row, i], :i]
                swaps += 1

        U[i, i] = M[i, i]
        for col in range(i + 1, n):
            suma = np.dot(L[i, :i], U[:i, col]) if i > 0 else dtype(0.0)
            U[i, col] = (M[i, col] - suma).astype(dtype)

        if U[i, i] == 0:
            raise ZeroDivisionError(f"Pivote nulo U[{i},{i}] en Doolittle.")

        for fila in range(i + 1, n):
            L[fila, i] = (M[fila, i] / U[i, i]).astype(dtype)

    return P, L, U, swaps


def forward_substitution(
    L: np.ndarray,
    b: np.ndarray,
    unit_diag: bool = False,
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Resuelve L y = b mediante sustitución progresiva."""
    L_t = np.asarray(L, dtype=dtype)
    b_t = np.asarray(b, dtype=dtype)
    n = L_t.shape[0]
    y_shape = (n,) if b_t.ndim == 1 else (n, b_t.shape[1])
    y = np.zeros(y_shape, dtype=dtype)

    for i in range(n):
        if b_t.ndim == 1:
            suma = np.dot(L_t[i, :i], y[:i]) if i > 0 else dtype(0.0)
            rhs = b_t[i] - suma
            y[i] = rhs if unit_diag else rhs / L_t[i, i]
        else:
            suma = L_t[i, :i] @ y[:i, :] if i > 0 else dtype(0.0)
            rhs = b_t[i, :] - suma
            y[i, :] = rhs if unit_diag else rhs / L_t[i, i]

    return y.astype(dtype)


def backward_substitution(
    U: np.ndarray,
    y: np.ndarray,
    unit_diag: bool = False,
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Resuelve U x = y mediante sustitución regresiva."""
    U_t = np.asarray(U, dtype=dtype)
    y_t = np.asarray(y, dtype=dtype)
    n = U_t.shape[0]
    x_shape = (n,) if y_t.ndim == 1 else (n, y_t.shape[1])
    x = np.zeros(x_shape, dtype=dtype)

    for i in range(n - 1, -1, -1):
        if y_t.ndim == 1:
            suma = np.dot(U_t[i, i + 1 :], x[i + 1 :]) if i < n - 1 else dtype(0.0)
            rhs = y_t[i] - suma
            x[i] = rhs if unit_diag else rhs / U_t[i, i]
        else:
            suma = U_t[i, i + 1 :] @ x[i + 1 :, :] if i < n - 1 else dtype(0.0)
            rhs = y_t[i, :] - suma
            x[i, :] = rhs if unit_diag else rhs / U_t[i, i]

    return x.astype(dtype)


def solve_lu(
    A: np.ndarray,
    b: np.ndarray,
    method: LUMethod = "crout",
    pivoting: bool = False,
    dtype: type[np.floating] = np.float64,
) -> LUResult:
    """Resuelve Ax = b mediante factorización LU (Crout o Doolittle)."""
    A_t = np.asarray(A, dtype=dtype)
    b_t = np.asarray(b, dtype=dtype)
    n = A_t.shape[0]

    if method == "crout":
        if pivoting:
            raise ValueError("Crout sin permutación no usa pivoteo; use method='doolittle'.")
        L, U = lu_crout(A_t, dtype=dtype)
        P = np.eye(n, dtype=dtype)
        swaps = 0
        y = forward_substitution(L, b_t, unit_diag=False, dtype=dtype)
        x = backward_substitution(U, y, unit_diag=True, dtype=dtype)
        det = float(np.prod(np.diag(L), dtype=np.float64))
    elif method == "doolittle":
        P, L, U, swaps = lu_doolittle(A_t, pivoting=pivoting, dtype=dtype)
        b_perm = P @ b_t
        y = forward_substitution(L, b_perm, unit_diag=True, dtype=dtype)
        x = backward_substitution(U, y, unit_diag=False, dtype=dtype)
        det = float(((-1) ** swaps) * np.prod(np.diag(U), dtype=np.float64))
    else:
        raise ValueError(f"Método LU desconocido: {method}")

    res = float(np.linalg.norm(A_t @ x - b_t, ord=np.inf))
    return LUResult(L=L, U=U, P=P, x=x, det=det, swaps=swaps, residual=res)


def lu_inverse(
    A: np.ndarray,
    method: LUMethod = "crout",
    pivoting: bool = False,
    dtype: type[np.floating] = np.float64,
) -> np.ndarray:
    """Calcula la inversa de A reutilizando la factorización LU."""
    A_t = np.asarray(A, dtype=dtype)
    n = A_t.shape[0]
    return solve_lu(A_t, np.eye(n, dtype=dtype), method=method, pivoting=pivoting, dtype=dtype).x


def main() -> None:
    # Sistema tridiagonal de 5_Crout/main.f90
    A = np.array(
        [
            [2.0, 1.0, 0.0, 0.0, 0.0],
            [5.0, 3.0, 4.0, 0.0, 0.0],
            [0.0, 1.0, 2.0, 3.0, 0.0],
            [0.0, 0.0, 5.0, 1.0, 3.0],
            [0.0, 0.0, 0.0, 1.0, 2.0],
        ],
        dtype=np.float64,
    )
    b = np.array([9.0, 37.0, 23.0, 22.0, 6.0], dtype=np.float64)
    x_ref = np.linalg.solve(A, b)

    # Crout
    res_c = solve_lu(A, b, method="crout")
    assert np.allclose(res_c.L @ res_c.U, A, atol=1e-12)
    assert np.allclose(np.diag(res_c.U), np.ones(5), atol=1e-12)
    assert np.allclose(res_c.x, x_ref, atol=1e-12)
    assert np.isclose(res_c.det, np.linalg.det(A), atol=1e-12)

    # Doolittle sin y con pivoteo, contrastado contra scipy.linalg.lu
    res_d = solve_lu(A, b, method="doolittle", pivoting=True)
    assert np.allclose(res_d.P @ A, res_d.L @ res_d.U, atol=1e-12)
    assert np.allclose(res_d.x, x_ref, atol=1e-12)

    P_sp, L_sp, U_sp = scipy_lu(A)
    assert np.allclose(P_sp @ L_sp @ U_sp, A, atol=1e-12)
    assert np.allclose(res_d.L, L_sp, atol=1e-12)
    assert np.allclose(res_d.U, U_sp, atol=1e-12)

    # Inversa
    assert np.allclose(lu_inverse(A, method="crout"), np.linalg.inv(A), atol=1e-12)

    print("lu_crout.py: todas las verificaciones pasaron correctamente.")
    print(f"x (Crout) = {res_c.x}")


if __name__ == "__main__":
    main()
