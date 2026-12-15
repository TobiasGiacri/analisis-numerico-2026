"""Método de Thomas (algoritmo TDMA) para sistemas tridiagonales Ax = b.

Expone la interfaz vectorial por diagonales (l, d, u) equivalente a los
programas Fortran de la cátedra (`5_Thomas/main.f90`), un extractor desde
matriz completa, soporte para múltiples términos independientes y precisión
configurable (float32/float64).
"""

from __future__ import annotations

from dataclasses import dataclass

import numpy as np


@dataclass
class ThomasResult:
    x: np.ndarray
    l: np.ndarray
    d: np.ndarray
    u: np.ndarray
    residual: float


def is_tridiagonal(A: np.ndarray, tol: float = 0.0) -> bool:
    """Verifica si la matriz cuadrada A es tridiagonal dentro de una tolerancia."""
    A_arr = np.asarray(A)
    if A_arr.ndim != 2 or A_arr.shape[0] != A_arr.shape[1]:
        return False
    n = A_arr.shape[0]
    for i in range(n):
        for j in range(n):
            if abs(i - j) > 1 and abs(A_arr[i, j]) > tol:
                return False
    return True


def extract_tridiagonal(
    A: np.ndarray,
    dtype: type[np.floating] = np.float64,
    validate: bool = True,
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    """Extrae los vectores subdiagonal `l`, diagonal `d` y superdiagonal `u`."""
    A_t = np.asarray(A, dtype=dtype)
    if A_t.ndim != 2 or A_t.shape[0] != A_t.shape[1]:
        raise ValueError("La matriz A debe ser cuadrada.")
    if validate and not is_tridiagonal(A_t, tol=1e-12):
        raise ValueError("La matriz A no es tridiagonal.")

    n = A_t.shape[0]
    l = np.zeros(n, dtype=dtype)
    d = np.diag(A_t).astype(dtype, copy=True)
    u = np.zeros(n, dtype=dtype)
    if n > 1:
        l[1:] = np.diag(A_t, k=-1)
        u[:-1] = np.diag(A_t, k=1)
    return l, d, u


def solve_thomas(
    l: np.ndarray,
    d: np.ndarray,
    u: np.ndarray,
    b: np.ndarray,
    dtype: type[np.floating] = np.float64,
) -> ThomasResult:
    """Resuelve un sistema tridiagonal mediante el algoritmo de Thomas."""
    l_t = np.array(l, dtype=dtype, copy=True)
    d_t = np.array(d, dtype=dtype, copy=True)
    u_t = np.array(u, dtype=dtype, copy=True)
    b_t = np.array(b, dtype=dtype, copy=True)

    n = d_t.shape[0]
    if l_t.shape[0] != n or u_t.shape[0] != n or b_t.shape[0] != n:
        raise ValueError("Los vectores l, d, u y b deben tener la misma longitud n.")

    is_1d = b_t.ndim == 1
    rhs = b_t[:, np.newaxis].copy() if is_1d else b_t.copy()

    # Eliminación hacia adelante
    for i in range(n - 1):
        if d_t[i] == 0:
            raise ZeroDivisionError(f"Pivote nulo d[{i}] en Thomas.")
        u_t[i] = (u_t[i] / d_t[i]).astype(dtype)
        rhs[i, :] = (rhs[i, :] / d_t[i]).astype(dtype)
        d_t[i] = dtype(1.0)

        d_t[i + 1] = (d_t[i + 1] - l_t[i + 1] * u_t[i]).astype(dtype)
        rhs[i + 1, :] = (rhs[i + 1, :] - l_t[i + 1] * rhs[i, :]).astype(dtype)
        l_t[i + 1] = dtype(0.0)

    if d_t[n - 1] == 0:
        raise ZeroDivisionError(f"Pivote nulo d[{n - 1}] en Thomas.")

    # Sustitución regresiva
    rhs[n - 1, :] = (rhs[n - 1, :] / d_t[n - 1]).astype(dtype)
    for i in range(n - 2, -1, -1):
        rhs[i, :] = (rhs[i, :] - u_t[i] * rhs[i + 1, :]).astype(dtype)

    x = rhs[:, 0] if is_1d else rhs

    # Reconstruir residuo usando los vectores originales
    l_orig = np.asarray(l, dtype=dtype)
    d_orig = np.asarray(d, dtype=dtype)
    u_orig = np.asarray(u, dtype=dtype)
    Ax = d_orig[:, np.newaxis] * rhs if not is_1d else d_orig * x
    if n > 1:
        if is_1d:
            Ax[1:] += l_orig[1:] * x[:-1]
            Ax[:-1] += u_orig[:-1] * x[1:]
        else:
            Ax[1:, :] += l_orig[1:, np.newaxis] * rhs[:-1, :]
            Ax[:-1, :] += u_orig[:-1, np.newaxis] * rhs[1:, :]

    res = float(np.linalg.norm(Ax - b_t, ord=np.inf))
    return ThomasResult(x=x, l=l_t, d=d_t, u=u_t, residual=res)


def solve_thomas_matrix(
    A: np.ndarray,
    b: np.ndarray,
    dtype: type[np.floating] = np.float64,
    validate: bool = True,
) -> ThomasResult:
    """Resuelve Ax = b por Thomas extrayendo las diagonales de la matriz A."""
    l, d, u = extract_tridiagonal(A, dtype=dtype, validate=validate)
    return solve_thomas(l, d, u, b, dtype=dtype)


def main() -> None:
    # Sistema de 5_Thomas/main.f90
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

    res = solve_thomas_matrix(A, b)
    assert np.allclose(res.x, x_ref, atol=1e-12)
    assert res.residual < 1e-12

    # Múltiples términos independientes
    B = np.column_stack([b, np.ones(5)])
    res_multi = solve_thomas_matrix(A, B)
    assert np.allclose(res_multi.x, np.linalg.solve(A, B), atol=1e-12)

    # float32
    res_32 = solve_thomas_matrix(A, b, dtype=np.float32)
    assert np.allclose(res_32.x, x_ref, atol=1e-4)

    print("thomas.py: todas las verificaciones pasaron correctamente.")
    print(f"x = {res.x}")


if __name__ == "__main__":
    main()
